// wrgo compiles an application module with the selected Go toolchain.
package main

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
)

const moduleRoot = "github.com/UlteSoft/uwvm2-ros-sdk-v2/"

type options struct {
	project, out, platform, target, core, opt   string
	backend, sysroot                            string
	wordBits, addressBits, ignoredBits          int
	mte, eh, memory64, threads, debug, show     bool
	simd128, bulkMemory, referenceTypes, wasmGC bool
	version                                     bool
}

func parse(args []string) (options, error) {
	o := options{target: "wasm64_adm16", core: "3.0", eh: true, memory64: true, bulkMemory: true, referenceTypes: true, wasmGC: true}
	var explicitMTE, explicitSIMD, explicitGC bool
	for i := 0; i < len(args); i++ {
		key := args[i]
		if target, ok := strings.CutPrefix(key, "--target="); ok {
			o.target = target
			continue
		}
		switch key {
		case "--go", "--tinygo":
			backend := key[2:]
			if o.backend != "" && o.backend != backend {
				return o, errors.New("select one of --go and --tinygo")
			}
			o.backend = backend
		case "-o", "--output", "--platform", "--target", "--core", "--go-word-bits", "--sysroot":
			i++
			if i == len(args) {
				return o, fmt.Errorf("%s requires a value", key)
			}
			value := args[i]
			switch key {
			case "-o", "--output":
				o.out = value
			case "--platform":
				o.platform = value
			case "--target":
				o.target = value
			case "--sysroot":
				o.sysroot = value
			case "--core":
				o.core = value
			case "--go-word-bits":
				if value != "32" && value != "64" {
					return o, errors.New("--go-word-bits expects 32 or 64")
				}
				o.wordBits, _ = strconv.Atoi(value)
			}
		case "--mte", "--no-mte":
			o.mte = key == "--mte"
			explicitMTE = true
		case "--eh", "--no-eh":
			o.eh = key == "--eh"
		case "--memory64", "--no-memory64":
			o.memory64 = key == "--memory64"
		case "--threads", "--no-threads":
			o.threads = key == "--threads"
		case "--simd", "--simd128", "--no-simd", "--no-simd128":
			o.simd128 = !strings.HasPrefix(key, "--no-")
			explicitSIMD = true
		case "--bulk-memory", "--no-bulk-memory", "--bulk-memory-opt", "--no-bulk-memory-opt":
			o.bulkMemory = !strings.HasPrefix(key, "--no-")
		case "--reference-types", "--no-reference-types":
			o.referenceTypes = key == "--reference-types"
		case "--wasm-gc", "--no-wasm-gc":
			o.wasmGC = key == "--wasm-gc"
			explicitGC = true
		case "-O0", "-O1", "-O2", "-O3", "-Os", "-Oz":
			o.opt = key[2:]
		case "-g":
			o.debug = true
		case "--print-target":
			o.show = true
		case "--version":
			o.version = true
		default:
			if strings.HasPrefix(key, "-") || o.project != "" {
				return o, fmt.Errorf("unexpected argument %q", key)
			}
			o.project = key
		}
	}
	o.target = strings.Replace(o.target, "-", "_", 1)
	width, ignored, err := targetGeometry(o.target)
	if err != nil {
		return o, err
	}
	o.addressBits, o.ignoredBits = width, ignored
	if !explicitMTE {
		o.mte = o.ignoredBits >= 4
	}
	if o.backend == "" {
		o.backend = "go"
	}
	if !explicitSIMD {
		o.simd128 = o.backend == "tinygo"
	}
	if !o.referenceTypes {
		if explicitGC && o.wasmGC {
			return o, errors.New("the Wasm GC feature requires reference types")
		}
		o.wasmGC = false
	}
	return o, nil
}

func targetGeometry(name string) (width, ignored int, err error) {
	primary, suffix, adm := strings.Cut(name, "_adm")
	switch primary {
	case "wasm32":
		width = 32
	case "wasm64":
		width = 64
	default:
		return 0, 0, fmt.Errorf("unknown Go guest ABI %q", name)
	}
	if adm {
		ignored, err = strconv.Atoi(suffix)
		if err != nil || ignored < 0 || ignored >= width || strconv.Itoa(ignored) != suffix {
			return 0, 0, fmt.Errorf("ADM ignored bits for %s must be an integer in [0,%d]", primary, width-1)
		}
	}
	return width, ignored, nil
}

func (o options) releaseABI() bool {
	return o.ignoredBits == 0 || o.addressBits == 64 && o.ignoredBits == 16
}

func (o options) sysrootDir(root string) string {
	if o.sysroot != "" {
		return o.sysroot
	}
	triple := fmt.Sprintf("wasm%d-wasip1", o.addressBits)
	if o.threads {
		triple += "-threads"
	}
	flavor := "core" + o.core
	if o.eh {
		flavor += "-eh"
	} else {
		flavor += "-noeh"
	}
	if o.mte {
		flavor += "-mte"
	} else {
		flavor += "-nomte"
	}
	if o.ignoredBits != 0 {
		flavor += "-adm" + strconv.Itoa(o.ignoredBits)
	}
	return filepath.Join(root, "lib", triple, flavor)
}

func (o options) standardLibrary(root string) (string, error) {
	name := "go"
	if o.simd128 {
		name += "-simd"
	}
	if !o.bulkMemory {
		name += "-no-bulk"
	}
	directory := filepath.Join(o.sysrootDir(root), name)
	var receipt struct {
		Profile struct {
			Width      int    `json:"address_bits"`
			ADM        int    `json:"adm_bits"`
			Core       string `json:"wasm_version"`
			Exceptions string `json:"exceptions"`
			MTE        bool   `json:"mte"`
			Threads    bool   `json:"threads"`
		} `json:"guest_profile"`
		Codegen *struct {
			SIMD128    bool `json:"simd128"`
			BulkMemory bool `json:"bulk_memory"`
		} `json:"codegen"`
	}
	data, err := os.ReadFile(filepath.Join(directory, "profile.json"))
	if err != nil {
		return "", err
	}
	if err := json.Unmarshal(data, &receipt); err != nil {
		return "", err
	}
	p := receipt.Profile
	if p.Width != o.addressBits || p.ADM != o.ignoredBits || p.Core != o.core ||
		p.MTE != o.mte || p.Threads != o.threads || (p.Exceptions == "eh") != o.eh ||
		(p.Exceptions != "eh" && p.Exceptions != "noeh") {
		return "", fmt.Errorf("standard package archive profile in %s does not match %s", directory, o.target)
	}
	if receipt.Codegen == nil {
		if o.simd128 || !o.bulkMemory {
			return "", fmt.Errorf("missing code generation profile in %s", directory)
		}
	} else if receipt.Codegen.SIMD128 != o.simd128 || receipt.Codegen.BulkMemory != o.bulkMemory {
		return "", fmt.Errorf("SIMD or bulk memory setting differs from the standard package archives in %s", directory)
	}
	return directory, nil
}

func command(env []string, dir, program string, args ...string) *exec.Cmd {
	cmd := exec.Command(program, args...)
	cmd.Dir, cmd.Env, cmd.Stderr = dir, env, os.Stderr
	return cmd
}

func run(env []string, dir, program string, args ...string) error {
	cmd := command(env, dir, program, args...)
	cmd.Stdout = os.Stdout
	if err := cmd.Run(); err != nil {
		return fmt.Errorf("%s: %w", filepath.Base(program), err)
	}
	return nil
}

type modVersion struct{ Path, Version string }
type workfile struct {
	Go      string
	Use     []struct{ DiskPath string }
	Replace []struct{ Old, New modVersion }
}

func rooted(root, path string) string {
	if filepath.IsAbs(path) {
		return path
	}
	return filepath.Join(root, path)
}

// Preserve the user's local workspace modules and dependency replacements.
// SDK module paths always refer to this installation's public packages.
func workspace(env []string, root, project, scratch, platform string) (string, error) {
	goexe := filepath.Join(root, "libexec/go/bin/go")
	work, err := command(env, project, goexe, "env", "GOWORK").Output()
	if err != nil {
		return "", err
	}
	w := workfile{}
	active := strings.TrimSpace(string(work))
	if active != "" && active != "off" {
		data, err := command(env, project, goexe, "work", "edit", "-json", active).Output()
		if err != nil {
			return "", err
		}
		if err := json.Unmarshal(data, &w); err != nil {
			return "", err
		}
	}
	var output strings.Builder
	output.WriteString("go 1.24.2\n\nuse (\n")
	seen := make(map[string]bool)
	use := func(p string) {
		if !seen[p] {
			fmt.Fprintln(&output, "\t"+strconv.Quote(p))
			seen[p] = true
		}
	}
	use(project)
	for _, u := range w.Use {
		use(rooted(filepath.Dir(active), u.DiskPath))
	}
	output.WriteString(")\n\n")
	modules := []string{moduleRoot + "u2rosv2"}
	locals := map[string]string{modules[0]: filepath.Join(root, "include/u2rosv2/universal/go")}
	if platform != "generic" {
		if platform == "" || strings.Trim(platform, "abcdefghijklmnopqrstuvwxyz0123456789_-") != "" {
			return "", fmt.Errorf("invalid installed platform %q", platform)
		}
		mod := moduleRoot + platform
		modules = append(modules, mod)
		locals[mod] = filepath.Join(root, "include/u2rosv2/platform", platform, "go")
	}
	for _, replace := range w.Replace {
		if _, installed := locals[replace.Old.Path]; installed {
			continue
		}
		dst := replace.New.Path
		if replace.New.Version == "" {
			dst = rooted(filepath.Dir(active), dst)
		}
		fmt.Fprintf(&output, "replace %s %s => %s %s\n", strconv.Quote(replace.Old.Path), replace.Old.Version,
			strconv.Quote(dst), replace.New.Version)
	}
	for _, mod := range modules {
		dir := locals[mod]
		if _, err := os.Stat(filepath.Join(dir, "go.mod")); err != nil {
			return "", err
		}
		// A membership in the user's workspace already gives the identical
		// module main-module status. Avoid an illegal wildcard replacement.
		if !seen[dir] {
			fmt.Fprintf(&output, "replace %s => %s\n", mod, strconv.Quote(dir))
		}
	}
	path := filepath.Join(scratch, "go.work")
	return path, os.WriteFile(path, []byte(output.String()), 0600)
}

func buildStandard(env []string, root, project, output string, o options) error {
	tags := []string{"u2ros"}
	if o.eh {
		tags = append(tags, "u2ros_eh")
	}
	features := []string{"satconv", "signext"}
	if o.addressBits == 64 {
		features = append(features, "memory64")
	}
	if o.ignoredBits != 0 {
		features = append(features, "adm"+strconv.Itoa(o.ignoredBits))
	}
	if o.mte {
		features = append(features, "memtag")
	}
	if o.simd128 {
		features = append(features, "simd128")
	}
	if !o.bulkMemory {
		features = append(features, "nobulk")
	}
	env = append(env, "GOWASM="+strings.Join(features, ","))
	ldflags := "-buildid="
	if !o.debug {
		ldflags += " -s -w"
	}
	flags := []string{"build", "-trimpath", "-buildvcs=false", "-pgo=off", "-tags", strings.Join(tags, ","), "-ldflags", ldflags}
	if o.releaseABI() || o.sysroot != "" {
		sysroot, err := o.standardLibrary(root)
		if err != nil {
			return fmt.Errorf("Go standard library for %s: %w", o.target, err)
		}
		env = append(env, "WROS_GO_STDLIB="+sysroot)
	}
	switch o.opt {
	case "0":
		flags = append(flags, "-gcflags=-N -l")
	case "", "2":
	default:
		return errors.New("standard Go accepts -O0 or its normal optimization profile -O2")
	}
	return run(env, project, filepath.Join(root, "libexec/go/bin/go"), append(flags, "-o", output, ".")...)
}

func buildTiny(env []string, root, project, work, output string, o options) error {
	tiny := filepath.Join(root, "libexec/tinygo")
	back := filepath.Join(root, "share/toolchains/tinygo-llvm")
	if hostLib := filepath.Join(tiny, "hostlib"); isDirectory(hostLib) {
		env = append(env, "LD_LIBRARY_PATH="+hostLib)
	}
	sysroot := o.sysrootDir(root)
	input := filepath.Join(work, "app.bc")
	ir := filepath.Join(work, "lower.bc")
	object := filepath.Join(work, "app.o")
	opt := o.opt
	if opt == "" {
		opt = "2"
	}
	target := "wros-wasip1"
	if o.addressBits == 64 {
		target += "-memory64"
	}
	flags := []string{"build", "-target=" + target, "-scheduler=none", "-gc=conservative", "-panic=print",
		"-buildmode=wasi-legacy", "-opt=" + opt}
	tags := []string{"u2ros"}
	if o.eh {
		tags = append(tags, "u2ros_eh")
	}
	mode := "--no-mte"
	if o.mte {
		tags = append(tags, "u2ros_mte")
		mode = "--mte"
	}
	flags = append(flags, "-tags="+strings.Join(tags, ","), "-o", input, ".")
	if err := run(env, project, filepath.Join(tiny, "bin/tinygo"), flags...); err != nil {
		return err
	}
	prepare := []string{strconv.Itoa(o.addressBits), strconv.Itoa(o.ignoredBits), mode, input, ir}
	if o.mte && o.sysroot == "" {
		prepare = append(prepare, "--sdk-wasi-runtime")
	}
	if err := run(env, work, filepath.Join(back, "prepare-ir"), prepare...); err != nil {
		return err
	}
	abi := []string{"--no-default-config", fmt.Sprintf("--target=wasm%d-unknown-wasip1", o.addressBits),
		"-madm", "-mmte", fmt.Sprintf("-mwasm-adm-bits=%d", o.ignoredBits)}
	codegen := append(append([]string{}, abi...), "-mcpu=mvp",
		"-mmultivalue", "-mmutable-globals", "-mnontrapping-fptoint", "-msign-ext",
		"-mextended-const", "-mtail-call", "-mmultimemory", "-mno-atomics", "-O"+opt)
	if o.bulkMemory {
		codegen = append(codegen, "-mbulk-memory", "-mbulk-memory-opt")
	} else {
		codegen = append(codegen, "-mno-bulk-memory", "-mno-bulk-memory-opt", "-mllvm", "-wasm-disable-bulk-memory-opt")
	}
	if o.simd128 {
		codegen = append(codegen, "-msimd128", "-mrelaxed-simd")
	} else {
		codegen = append(codegen, "-mno-simd128", "-mno-relaxed-simd")
	}
	if o.referenceTypes {
		codegen = append(codegen, "-mreference-types")
	} else {
		codegen = append(codegen, "-mno-reference-types")
	}
	if o.wasmGC {
		codegen = append(codegen, "-mgc")
	} else {
		codegen = append(codegen, "-mno-gc")
	}
	stackSize := 64 << 10
	if o.mte && o.addressBits-o.ignoredBits >= 21 {
		// Larger tagged frames need more room. Keep the compact stack when
		// the address window cannot hold a MiB of stack and a MiB of data.
		stackSize = 1 << 20
	}
	if o.eh {
		codegen = append(codegen, "-mexception-handling")
		if o.mte && o.referenceTypes {
			// Native EH lets LLVM release tagged stack owners on unwind edges.
			codegen = append(codegen, "-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false")
		}
	} else {
		codegen = append(codegen, "-fno-exceptions", "-mno-exception-handling")
	}
	if o.debug {
		codegen = append(codegen, "-g")
	}
	clang := filepath.Join(back, "clang")
	// prepare-ir has already selected the sanitizer before LLVM consumes the bitcode.
	if err := run(env, work, clang, append(codegen, "-c", ir, "-o", object)...); err != nil {
		return err
	}
	link := append(abi, "-fuse-ld="+filepath.Join(back, "wasm-ld"), "-nostdlib",
		"-Wl,--fatal-warnings,--gc-sections,--no-entry,--export=_start,--stack-first,-z,stack-size="+strconv.Itoa(stackSize))
	if o.mte {
		link = append(link, "-fsanitize=memorytag")
	}
	if !o.debug {
		link = append(link, "-Wl,--strip-debug")
	}
	link = append(link, object)
	for _, name := range []string{"libtinygo_runtime.a", "libc.a", "libclang_rt.builtins.a"} {
		archive := filepath.Join(sysroot, name)
		if _, err := os.Stat(archive); err != nil {
			return fmt.Errorf("TinyGo library for %s: %w", o.target, err)
		}
		link = append(link, archive)
	}
	return run(env, work, clang, append(link, "-o", output)...)
}

func isDirectory(path string) bool {
	info, err := os.Stat(path)
	return err == nil && info.IsDir()
}

func execute(o options) error {
	if o.version {
		version := "Go 1.24.2"
		if o.backend == "tinygo" {
			version = "TinyGo 0.38.0 / Go 1.24.2"
		}
		fmt.Println("wrgo", version)
		return nil
	}
	if o.core != "3.0" {
		return errors.New("Go guest toolchains require Wasm Core 3.0")
	}
	if o.mte && o.ignoredBits < 4 {
		return errors.New("WasmMTE requires at least four ADM ignored bits")
	}
	if o.addressBits == 64 && !o.memory64 {
		return errors.New("the selected ABI requires the memory64 feature")
	}
	if o.threads {
		return fmt.Errorf("%s guest runtime does not yet support WASIp1 threads", o.backend)
	}
	bits := 64
	if o.backend == "tinygo" {
		bits = o.addressBits
		if o.opt == "3" {
			return errors.New("TinyGo accepts -O0, -O1, -O2, -Os or -Oz")
		}
	}
	if o.wordBits != 0 && o.wordBits != bits {
		return fmt.Errorf("%s has %d-bit Go int, pointer and uintptr on this target", o.backend, bits)
	}
	if o.show {
		return json.NewEncoder(os.Stdout).Encode(map[string]any{"language": "go", "backend": o.backend, "target": o.target, "wasm_index_bits": o.addressBits,
			"go_word_bits": bits, "go_pointer_bits": bits, "adm_bits": o.ignoredBits, "core": o.core,
			"mte": o.mte, "eh": o.eh, "threads": o.threads, "memory64_feature": o.memory64,
			"simd128": o.simd128, "bulk_memory": o.bulkMemory, "reference_types": o.referenceTypes, "wasm_gc_feature": o.wasmGC})
	}
	if o.project == "" || filepath.Ext(o.out) != ".wasm" {
		return errors.New("supply a Go module directory and -o FILE.wasm")
	}
	project, err := filepath.Abs(o.project)
	if err != nil {
		return err
	}
	if _, err := os.Stat(filepath.Join(project, "go.mod")); err != nil {
		return err
	}
	if o.sysroot != "" {
		o.sysroot, err = filepath.Abs(o.sysroot)
		if err != nil {
			return err
		}
	}
	exe, err := os.Executable()
	if err != nil {
		return err
	}
	exe, err = filepath.EvalSymlinks(exe)
	if err != nil {
		return err
	}
	root := filepath.Dir(filepath.Dir(exe))
	var selection struct{ Language, Platform string }
	info, err := os.ReadFile(filepath.Join(root, "selection.json"))
	if err != nil {
		return err
	}
	if err := json.Unmarshal(info, &selection); err != nil {
		return err
	}
	if selection.Language != "go" || (o.platform != "" && selection.Platform != o.platform) {
		return errors.New("requested target differs from the installed language/platform selection")
	}
	out, err := filepath.Abs(o.out)
	if err != nil {
		return err
	}
	parent := filepath.Dir(out)
	if err := os.MkdirAll(parent, 0755); err != nil {
		return err
	}
	work, err := os.MkdirTemp(parent, ".u2ros-go-")
	if err != nil {
		return err
	}
	defer os.RemoveAll(work)
	goroot := filepath.Join(root, "libexec/go")
	env := append(os.Environ(), "GOENV=off", "GOTOOLCHAIN=local", "GOFLAGS=", "GOEXPERIMENT=", "WROS_GO_STDLIB=", "GOOS=wasip1", "GOARCH=wasm", "CGO_ENABLED=0",
		"GOWASM=satconv,signext", "GOROOT="+goroot, "TMPDIR="+work, "GOTMPDIR="+work, "XDG_CACHE_HOME="+filepath.Join(work, "cache"),
		"PATH="+filepath.Join(goroot, "bin")+string(os.PathListSeparator)+os.Getenv("PATH"))
	if os.Getenv("GOPROXY") == "" {
		env = append(env, "GOPROXY=off")
	}
	if os.Getenv("GOCACHE") == "" {
		env = append(env, "GOCACHE="+filepath.Join(work, "gocache"))
	}
	ws, err := workspace(env, root, project, work, selection.Platform)
	if err != nil {
		return err
	}
	env = append(env, "GOWORK="+ws)
	result := filepath.Join(work, "application.wasm")
	if o.backend == "go" {
		err = buildStandard(env, root, project, result, o)
	} else {
		env = append(env, "TINYGOROOT="+filepath.Join(root, "libexec/tinygo"))
		err = buildTiny(env, root, project, work, result, o)
	}
	if err != nil {
		return err
	}
	return os.Rename(result, out)
}

func main() {
	if len(os.Args) == 2 {
		switch os.Args[1] {
		case "-h", "--help":
			fmt.Println(filepath.Base(os.Args[0]), "[--go|--tinygo] PROJECT -o FILE.wasm [--platform NAME] [--target wasm32|wasm64|wasm{32,64}_admM] [--sysroot DIR] [--core 3.0] [--go-word-bits N] [--[no-]mte] [--[no-]eh] [--[no-]memory64] [--[no-]threads] [--[no-]simd] [--[no-]bulk-memory] [--[no-]reference-types] [--[no-]wasm-gc] [-Olevel] [-g] [--print-target]")
			return
		}
	}
	o, err := parse(os.Args[1:])
	if err == nil {
		err = execute(o)
	}
	if err != nil {
		fmt.Fprintln(os.Stderr, filepath.Base(os.Args[0])+":", err)
		os.Exit(1)
	}
}
