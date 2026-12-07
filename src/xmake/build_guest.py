"""Build one guest with the compiler selected by the installed Xmake adapter."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

CFAMILY = {"c": ("wrc", "c", (".c",)), "cpp": ("wrcc", "c++", (".cpp", ".cxx", ".cc", ".C")),
           "objc": ("wroc", "objc", (".m",)), "objcpp": ("wrocxx", "objc", (".m", ".mm", ".cc", ".cpp", ".cxx", ".C"))}
GO_BACKENDS = ("go", "tinygo")
DOTNET = {"csharp": "wrcs.py", "fsharp": "wrfs.py", "visual-basic": "wrvb.py"}
NATIVE_FRONTENDS = {"nim": "wrnim.py", "fortran": "wrf.py", "moonbit": "wrmoonbit.py",
                    "pascal": "wrpascaliso.py", "d": "wrd.py", "ada": "wrada.py", "swift": "wrswift.py", "odin": "wrodin.py", "zig": "wrzig"}
SCRIPT_COMMANDS = {"as": "wras.py", "js": "wrjs.py", "typescript": "wrts.py"}


def upstream_rust(args, env):
    if (len(args.sources) != 1 or args.sources[0].suffix != ".rs" or args.mte or args.eh or args.threads
            or args.abi != "wasm32" or args.core != "3.0"):
        raise ValueError("experimental Rust requires one wasm32, no_std, panic-abort crate root with MTE and EH disabled")
    rustc = os.environ.get("WROS_RUSTC", "rustc")
    env.update(RUSTUP_AUTO_INSTALL="0", CARGO_NET_OFFLINE="true")
    common = [rustc, "--target", "wasm32-unknown-unknown", "--edition=2021",
              "-C", "panic=abort", "-C", "opt-level=" + (args.O or "2")]
    if args.g:
        common.append("-g")
    with tempfile.TemporaryDirectory(dir=args.output.parent, prefix="rust-") as directory:
        scratch = Path(directory)
        env["TMPDIR"] = str(scratch)
        libs = [("uwrosv2", args.sdk / "include/u2rosv2/universal/rust/uwrosv2/src/lib.rs")]
        externs = []
        if args.platform != "generic":
            name = "unitree_go2" if args.platform == "unitree" else "wros_observation"
            libs.append((name, args.sdk / "include/u2rosv2/platform" / args.platform / "rust/lib.rs"))
        for name, source in libs:
            archive = scratch / f"lib{name}.rlib"
            subprocess.run([*common, "--crate-name", name, "--crate-type", "rlib", source, "-o", archive],
                           check=True, env=env)
            externs += ["--extern", f"{name}={archive}"]
            if args.platform != "generic" and name != "uwrosv2":
                externs += ["--extern", f"wros_robot={archive}"]
                if args.platform == "unitree":
                    externs += ["--extern", f"wros_observation={archive}"]
        result = scratch / "guest.wasm"
        subprocess.run([*common, "--crate-name", "guest", "--crate-type", "cdylib", *externs,
                        args.sources[0], "-o", result], check=True, env=env)
        os.replace(result, args.output)


def script_command(args):
    """Translate the Xmake profile into the selected frontend's actual command line."""
    ecmascript = args.language in ("js", "typescript")
    if args.core != "3.0":
        raise ValueError("the selected frontend requires Wasm Core 3.0")
    if args.O not in (None, "2" if ecmascript else "3"):
        raise ValueError("the requested optimization level differs from the interpreter build")
    flags = ["--platform", args.platform, "--target", args.abi, "--mte" if args.mte else "--no-mte",
             "--threads" if args.threads else "--no-threads", "--eh" if args.eh else "--no-eh",
             "--memory64" if args.memory64 else "--no-memory64"]
    if ecmascript:
        if args.g:
            raise ValueError("the prebuilt QuickJS interpreter requires its Core 3 release profile")
    if args.language == "as":
        if len(args.sources) != 1:
            raise ValueError("wras takes one AssemblyScript application source")
        if args.as_driver:
            flags.append("--ros-driver")
        elif args.operation == ["abi"]:
            flags.append("--ros-abi")
        elif args.operation:
            raise ValueError("the scalar AssemblyScript profile supports only the abi import")
        if args.g:
            flags.append("-g")
        sources = args.sources
    else:
        sources = [path.resolve() for path in args.sources]
        if args.entry:
            entry = args.entry.resolve()
            if entry not in sources:
                raise ValueError("the script entry must be declared with add_files")
            sources.remove(entry)
            sources.insert(0, entry)
        elif len(sources) != 1:
            raise ValueError("use set_wros_entry to identify the entry in a multi-file script project")
        root = Path(os.path.commonpath([source.parent for source in sources]))
        if args.language == "js":
            flags += ["--entry-name", sources[0].relative_to(root).as_posix()]
            for path in sources[1:]:
                flags += ["--module", path.relative_to(root).as_posix() + "=" + str(path)]
            sources = sources[:1]
        else:
            flags += ["--project-root", str(root)]
    if args.language != "as" or args.as_driver:
        for name in args.operation:
            flags += ["--ros-operation", name]
    return [args.sdk / "bin" / SCRIPT_COMMANDS[args.language], *flags, *sources, "-o", args.output]


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--sdk", type=Path, required=True)
    p.add_argument("--language", choices=(*CFAMILY, "wat", "rust", "py", "lua", "tcl", "ruby", "php", "r", "perl", "cl", "java", "kotlin", *DOTNET, *SCRIPT_COMMANDS, *GO_BACKENDS, *NATIVE_FRONTENDS), required=True)
    p.add_argument("--platform", required=True)
    p.add_argument("--abi", required=True, help="guest pointer ABI for the selected language")
    p.add_argument("--core", choices=("mvp", "3.0"), required=True)
    for key in ("eh", "mte", "memory64", "threads"):
        p.add_argument("--" + key, action=argparse.BooleanOptionalAction, required=True)
    p.add_argument("--herbceptions", action=argparse.BooleanOptionalAction)
    p.add_argument("--max-memory-pages", type=int)
    p.add_argument("--sjlj", action=argparse.BooleanOptionalAction)
    p.add_argument("--reactor", action="store_true")
    p.add_argument("--as-driver", action="store_true")
    p.add_argument("--freestanding", action="store_true")
    p.add_argument("--betterc", action="store_true", help="use D's BetterC entry and omit druntime")
    p.add_argument("--zig-module", action="append", default=[])
    p.add_argument("--entry", type=Path)
    p.add_argument("--main-class")
    p.add_argument("--swift-package")
    p.add_argument("--class-path", type=Path, action="append", default=[])
    p.add_argument("--reference", type=Path, action="append", default=[])
    p.add_argument("--project-root", type=Path)
    p.add_argument("--std")
    p.add_argument("-O", choices=list("0123sz"))
    p.add_argument("-g", action="store_true")
    p.add_argument("--operation", action="append", default=[])
    p.add_argument("--wasip1-import", action="append", default=[])
    p.add_argument("--export", action="append", default=[])
    p.add_argument("--link-library", action="append", default=[])
    p.add_argument("-I", action="append", default=[], type=Path)
    p.add_argument("-D", action="append", default=[])
    p.add_argument("-o", "--output", type=Path, required=True)
    p.add_argument("sources", nargs="+", type=Path)
    args = p.parse_args()
    selection = json.loads((args.sdk / "selection.json").read_bytes())
    installed_language = "go" if args.language in GO_BACKENDS else args.language
    if args.platform != selection["platform"] or installed_language != selection["language"]:
        p.error("the requested platform and language must match the installed SDK selection")
    # wrwat validates its import ABI. Each C-family driver checks the ABI against its installed sysroot.
    if args.betterc and args.language != "d":
        p.error("--betterc requires D")
    if (args.language not in (*CFAMILY, "wat", "as", "go") and not args.betterc and not (args.language in ("zig", "odin") and args.freestanding) and args.abi not in ("wasm32", "wasm64")
            and (args.language not in ("rust", "tinygo", "java", "kotlin", "lua", "tcl", "ruby", "php", "r", "perl", "cl", "py", "js", "typescript", *DOTNET, *NATIVE_FRONTENDS) or args.abi != "wasm64_adm16")):
        p.error("this language supports wasm32 or wasm64 guest ABIs")
    env = dict(os.environ, TMPDIR=str(args.output.parent.resolve()), PYTHONDONTWRITEBYTECODE="1")
    if args.swift_package is not None and args.language != "swift":
        p.error("--swift-package requires Swift")
    if (args.language not in CFAMILY and (args.export or args.std or args.link_library)
            or args.language not in (*CFAMILY, "swift") and args.D
            or args.language not in (*CFAMILY, "fortran", "d", "ada") and args.I):
        p.error("these include, define, link or standard settings are unavailable for the selected frontend")
    if args.as_driver and args.language != "as":
        p.error("--as-driver applies to AssemblyScript")
    if args.wasip1_import and args.language != "wat":
        p.error("--wasip1-import applies to WAT")
    if args.entry and args.language not in ("js", "typescript", "py", "lua", "tcl", "ruby", "php", "r", "perl", "cl", "zig", "ada"):
        p.error("this language does not select an entry source")
    if args.freestanding and args.language not in ("zig", "odin") and not args.betterc:
        p.error("--freestanding requires Zig, Odin or D BetterC")
    if args.zig_module and args.language != "zig":
        p.error("--zig-module requires Zig")
    if args.project_root and args.language not in ("py", "lua", "tcl", "ruby", "php", "r", "perl", "cl"):
        p.error("--project-root requires an interpreter project")
    if args.main_class and args.language not in ("java", "kotlin"):
        p.error("--main-class applies to Java and Kotlin")
    if args.class_path and args.language not in ("java", "kotlin"):
        p.error("--class-path selects JARs and class directories for Java and Kotlin")
    if args.reference and args.language not in DOTNET:
        p.error("--reference selects managed .NET assemblies")
    if args.language in DOTNET:
        if (args.core != "3.0" or not args.eh or args.threads or args.operation or args.g or args.O not in (None, "2")):
            p.error("the published managed AOT profiles require Core 3.0, EH, no threads and standard optimized output")
        flags = ["--target", args.abi, "--core", args.core, "--platform", args.platform, "--eh", "--no-threads",
                 "--mte" if args.mte else "--no-mte", "--memory64" if args.memory64 else "--no-memory64"]
        for reference in args.reference:
            flags.extend(("--reference", reference))
        subprocess.run([sys.executable, "-I", "-B", args.sdk / "bin" / DOTNET[args.language],
                        *flags, "-o", args.output, "--", *args.sources], env=env, check=True)
        return
    if args.language in NATIVE_FRONTENDS:
        if args.core != "3.0" or (args.abi.startswith("wasm64") and not args.memory64) or args.operation:
            p.error("native frontends require Core 3.0 and an enabled memory width matching the target ABI")
        if args.language == "nim" and (len(args.sources) != 1 or args.sources[0].suffix != ".nim"):
            p.error("Nim requires one .nim entry")
        if args.language == "pascal" and (len(args.sources) != 1 or args.sources[0].suffix.lower() not in (".p", ".pas")):
            p.error("Pascal requires one .p or .pas entry")
        sources = args.sources
        if args.language == "odin":
            if any(source.suffix != ".odin" or not source.is_file() for source in sources):
                p.error("Odin requires .odin source files from one package")
            parents = {source.resolve().parent for source in sources}
            if len(parents) != 1:
                p.error("Odin files in one target must share a package directory")
            if len(sources) > 1:
                sources = list(parents)
        if args.language == "moonbit":
            if len(sources) != 1 or sources[0].name != "moon.mod" or not sources[0].is_file():
                p.error("declare the MoonBit application directory with add_files('moon.mod')")
            sources = [sources[0].resolve().parent]
        flags = ["--target", args.abi, "--eh" if args.eh else "--no-eh",
                 "--threads" if args.threads else "--no-threads", "--mte" if args.mte else "--no-mte",
                 "--platform", args.platform]
        d_freestanding = args.betterc and (args.freestanding or args.abi not in ("wasm32", "wasm64", "wasm64_adm16"))
        if args.threads and not d_freestanding and (args.language != "zig" or args.max_memory_pages is not None):
            flags += ["--shared-memory-pages", str(args.max_memory_pages or 256)]
        if args.freestanding:
            flags.append("--freestanding")
        if args.language in ("odin", "zig", "d") and args.max_memory_pages is not None and (not args.threads or d_freestanding):
            flags.extend(("--max-memory-pages", str(args.max_memory_pages)))
        if args.language == "zig":
            if any(source.suffix != ".zig" for source in sources):
                p.error("Zig target sources must be .zig files")
            if args.entry is not None:
                if args.entry.resolve() not in {source.resolve() for source in sources}:
                    p.error("the Zig entry must be a declared source")
                sources = [args.entry]
            if len(sources) != 1:
                p.error("select one Zig root source with set_wros_entry")
            for module in args.zig_module:
                flags.extend(("--module", module))
        if args.language == "fortran":
            flags.append("--memory64" if args.memory64 else "--no-memory64")
            if args.max_memory_pages is not None and not args.threads:
                flags += ["--max-memory-pages", str(args.max_memory_pages)]
            for directory in args.I:
                flags += ["-I", directory]
        if args.language in ("moonbit", "pascal", "d", "swift", "odin", "zig"):
            flags.append("--memory64" if args.memory64 else "--no-memory64")
        if args.language == "d":
            if args.betterc:
                flags.append("--betterc")
            for directory in args.I:
                flags += ["-I", directory]
        if args.O:
            if args.language == "swift":
                if args.O != "2":
                    p.error("Embedded Swift uses the level-2 optimization profile")
            else:
                flags.append("-O" + args.O)
        if args.g:
            flags.append("-g")
        if args.language == "ada":
            mains = [source for source in sources if source.suffix == ".c"]
            if mains:
                if len(mains) != 1 or args.entry:
                    p.error("an Ada target with a C entry requires exactly one C main")
                entry = mains[0]
                flags += ["--c-main", entry]
            else:
                entry = args.entry or (sources[0] if len(sources) == 1 else None)
                if not entry or entry.resolve() not in {source.resolve() for source in sources}:
                    p.error("select the Ada main from add_files using set_wros_entry")
                flags += ["--main", entry]
            flags.append("--memory64" if args.memory64 else "--no-memory64")
            for directory in args.I:
                flags += ["-I", directory]
            sources = [source for source in sources if source.resolve() != entry.resolve()]
        if args.language == "swift":
            if args.swift_package is not None:
                flags += ["--package-name", args.swift_package]
            flags += ["-D" + name for name in args.D]
            for source in sources:
                if source.suffix == ".c":
                    flags.extend(("--c-source", source))
            sources = [source for source in sources if source.suffix != ".c"]
        subprocess.run([args.sdk / "bin" / NATIVE_FRONTENDS[args.language], *flags, *sources, "-o", args.output],
                       check=True, env=env)
        return
    if args.language in ("java", "kotlin"):
        if not args.main_class or args.operation:
            p.error("the JVM frontend requires a main class and resolves scene imports from reachable bindings")
        if args.core != "3.0" or args.threads:
            p.error("the TeaVM C runtime requires a serial Core 3.0 profile")
        flags = ["--main-class", args.main_class, "--platform", args.platform, "--target", args.abi,
                 "--memory64" if args.memory64 else "--no-memory64", "--eh" if args.eh else "--no-eh",
                 "--mte" if args.mte else "--no-mte"]
        if args.O:
            flags.append("-O" + args.O)
        if args.g:
            flags.append("-g")
        for entry in args.class_path:
            flags.extend(("--class-path", entry))
        tool = "wrjava" if args.language == "java" else "wrkt.py"
        subprocess.run([args.sdk / "bin" / tool, *flags, "-o", args.output, "--", *args.sources], check=True, env=env)
        return
    if args.language in ("py", "lua", "tcl", "ruby", "php", "r", "perl", "cl"):
        if args.language == "py" and args.O not in (None, "3"):
            p.error("the published CPython runtime uses the level-3 C compiler profile")
        level = "1" if args.language == "php" else "2"
        if args.language in ("lua", "tcl", "ruby", "php", "r", "perl", "cl") and (args.g or args.O not in (None, level) or args.operation):
            p.error(f"the precompiled {args.language} interpreter uses -O{level} and accepts source files and a release profile")
        flags = ["--platform", args.platform, "--target", args.abi, "--core", args.core]
        for name in ("memory64", "eh", "mte", "threads"):
            flags.append(("--" if getattr(args, name) else "--no-") + name)
        if args.g:
            flags.append("-g")
        if args.entry:
            flags += ["--entry", args.entry]
        if args.project_root:
            flags += ["--project-root", args.project_root]
        for name in args.operation:
            flags += ["--ros-operation", name]
        driver = f"wr{args.language}.py"
        subprocess.run([sys.executable, "-I", "-B", args.sdk / "bin" / driver, *flags,
                        "-o", args.output, "--", *args.sources], env=env, check=True)
        return
    if args.language in GO_BACKENDS:
        if len(args.sources) != 1 or args.sources[0].name != "go.mod" or not args.sources[0].is_file():
            p.error("declare the Go application module with add_files(\"go.mod\")")
        if args.operation:
            p.error("Go imports are selected by reachable //go:wasmimport declarations")
        flags = ["--platform", args.platform, "--target", args.abi, "--core", args.core]
        for key in ("memory64", "eh", "mte", "threads"):
            flags.append(("--" if getattr(args, key) else "--no-") + key)
        if args.O:
            flags.append("-O" + args.O)
        if args.g:
            flags.append("-g")
        subprocess.run([args.sdk / "bin/wrgo", "--" + args.language, *flags, args.sources[0].parent,
                        "-o", args.output], env=env, check=True)
        return
    if args.language in SCRIPT_COMMANDS:
        subprocess.run(script_command(args), env=env, check=True)
        return
    if args.language == "rust":
        if selection["mode"] == "bindings":
            return upstream_rust(args, env)
        if len(args.sources) != 1 or args.sources[0].suffix != ".rs":
            p.error("native wrrs takes one Rust crate root; declare its modules with mod")
        flags = ["--platform", args.platform, "--target", args.abi, "--core", args.core]
        if args.reactor:
            flags.append("--reactor")
        for key in ("memory64", "eh", "mte", "threads"):
            flags.append(("--" if getattr(args, key) else "--no-") + key)
        if args.O:
            flags.append("-O" + args.O)
        if args.g:
            flags.append("-g")
        subprocess.run([args.sdk / "bin/wrrs", *flags, args.sources[0], "-o", args.output], env=env, check=True)
        return
    flags = ["--core", args.core, "--mte" if args.mte else "--no-mte", "--eh" if args.eh else "--no-eh"]
    if args.g:
        flags.append("-g")
    if args.language == "wat":
        if len(args.sources) != 1 or args.sources[0].suffix != ".wat" or args.O:
            p.error("wrwat takes one WAT source and does not optimize it")
        program = "wrwat"
        flags += ["--target", args.abi, "--memory64" if args.memory64 else "--no-memory64"]
        if args.threads:
            flags.append("--threads")
        for operation in args.operation:
            flags += ["--ros-operation", operation]
        for field in args.wasip1_import:
            flags += ["--wasip1-import", field]
    else:
        program, includedir, suffixes = CFAMILY[args.language]
        if any(source.suffix not in suffixes for source in args.sources):
            p.error("input extension does not match the selected C/C++ driver")
        flags += ["--target", args.abi, "--memory64" if args.memory64 else "--no-memory64",
                  "--reactor", "--export", "_start",
                  "-I", str(args.sdk / "include/u2rosv2/universal" / includedir)]
        if args.language in ("objc", "objcpp"):
            flags += ["--platform", args.platform, "-I", str(args.sdk / "include/u2rosv2/universal/c")]
            if args.language == "objcpp":
                flags += ["-I", str(args.sdk / "include/u2rosv2/universal/c++"),
                          "-I", str(args.sdk / "include/u2rosv2/universal/objcpp")]
        if args.platform != "generic":
            flags += ["-I", str(args.sdk / "include/u2rosv2/platform" / args.platform / includedir)]
            if args.language == "cpp":
                flags += ["-I", str(args.sdk / "include/u2rosv2/platform" / args.platform / "c")]
            elif args.language == "objc":
                flags += ["-I", str(args.sdk / "include/u2rosv2/platform" / args.platform / "c")]
            elif args.language == "objcpp":
                flags += ["-I", str(args.sdk / "include/u2rosv2/platform" / args.platform / "objcpp"),
                          "-I", str(args.sdk / "include/u2rosv2/platform" / args.platform / "c++"),
                          "-I", str(args.sdk / "include/u2rosv2/platform" / args.platform / "c")]
        flags.append("--threads" if args.threads else "--no-threads")
        if args.std:
            flags += ["--std", args.std]
        if args.herbceptions is not None:
            flags.append("--herbceptions" if args.herbceptions else "--no-herbceptions")
        if args.max_memory_pages is not None:
            flags += ["--max-memory-pages", str(args.max_memory_pages)]
        if args.sjlj is not None:
            flags.append("--sjlj" if args.sjlj else "--no-sjlj")
        if args.O:
            flags.append("-O" + args.O)
        for key, values in (("-I", args.I), ("-D", args.D), ("--export", args.export),
                            ("--link-library", args.link_library)):
            for value in values:
                flags += [key, str(value)]
    subprocess.run([args.sdk / "bin" / program, *flags, *args.sources, "-o", args.output], env=env, check=True)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"Guest build failed: {error}")
