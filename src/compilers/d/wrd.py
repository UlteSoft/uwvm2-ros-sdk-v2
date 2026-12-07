"""Build D applications for the SDK's WASIp1 ABIs."""
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
CHECKOUT = HERE.parent.name == "compilers"
SDK = HERE.parents[2 if CHECKOUT else 1]
RELEASE = "1.43.0"
RUNTIME_FORMAT = "wros-d-runtime-v2"
DRUNTIME = "libdruntime-ldc.a"
PHOBOS = "libphobos2-ldc.a"
DEBIAN_LOADERS = {"linux-i686": "ld-linux.so.2", "linux-arm": "ld-linux.so.3",
                  "linux-armhf": "ld-linux-armhf.so.3"}


def default_c_sdk():
    if not CHECKOUT and not (SDK / "share/toolchains/portable/distribution.json").is_file():
        selection = SDK / "selection.json"
        if selection.is_file() and json.loads(selection.read_text())["language"] == "d":
            return SDK.parent.parent / "c/binary"
    return SDK


POLICY = HERE.parent / "cc/policy" if CHECKOUT else default_c_sdk() / "install"
sys.path.insert(0, str(POLICY))

from compiler import compiler_environment, digest, make_command
from frontend import owned_memory_link_flags, shared_memory_link_flags
from guest_profile import CFAMILY_DEFAULT, CFAMILY_TARGETS, Profile
from portable_cc import DIRECTORY, native_host, prepare


def add_profile_arguments(parser):
    parser.add_argument("--target", default=CFAMILY_DEFAULT, metavar="wasmN[_admM]")
    parser.add_argument("--core", choices=("3.0",), default="3.0")
    for option in ("eh", "mte", "memory64", "threads"):
        parser.add_argument("--" + option, action=argparse.BooleanOptionalAction)
    parser.add_argument("--sdk", type=Path, default=default_c_sdk(), help="SDK with the matching C-family sysroot")
    parser.add_argument("--d-toolchain", type=Path, help="override the D toolchain prefix")


def selected_profile(args, *, thread_codegen=False):
    exceptions = None if args.eh is None else ("eh" if args.eh else "noeh")
    target = args.target.lower().replace("-adm", "_adm")
    profile = Profile.for_target(target, args.core, bool(args.threads), args.mte, exceptions)
    if profile.threads and not thread_codegen:
        raise ValueError("D's hosted WASIp1 runtime is single-threaded. Use --betterc or -c to generate threaded code")
    profile.memory64_enabled(args.memory64)
    return profile


class Toolchain:
    def __init__(self, sdk, prefix, profile, *, freestanding=False):
        self.profile = profile
        self.prefix = prefix
        self.ldc = prefix / "bin/ldc2"
        self.ldc_command = [self.ldc]
        self.prepare_ir = prefix / "bin/wros-d-prepare-ir"
        source = prefix / "source/runtime"
        self.druntime = source / "druntime/src"
        self.phobos = source / "phobos"
        self.runtime = prefix / "lib" / profile.identity
        for exe in (self.ldc, self.prepare_ir):
            if not exe.is_file() or not os.access(exe, os.X_OK):
                raise ValueError("missing D toolchain executable: " + str(exe))
        for entry in (self.druntime / "object.d", self.phobos / "std/stdio.d"):
            if not entry.is_file():
                raise ValueError("missing LDC " + RELEASE + " source: " + str(entry))
        self.source_sha256 = digest(source.parent / "source.json")
        if freestanding:
            c_tools = sdk / DIRECTORY
            self.cc = self.freestanding_cc(c_tools)
        else:
            c_tools, receipt = prepare(sdk, language="c", profile=profile)
            command, _ = make_command(c_tools, (receipt,), profile, "c", ["-c"], sjlj=False)
            self.cc = command[:-1]
            self.sysroot_sha256 = digest(receipt)
        self.object_cc = [flag for flag in self.cc if not flag.startswith("-fuse-ld=")]
        self.ir_cc = [flag for flag in self.object_cc if flag != "-fsanitize=memtag"]
        self.stack_tagging_options = ()
        if profile.exceptions == "eh" and "-wasm-memtag-private-memory" in self.ir_cc:
            help_txt = subprocess.run([str(c_tools / "bin/clang"), "-mllvm", "--help-hidden"],
                                      env=compiler_environment(c_tools), capture_output=True, text=True).stdout
            if "wasm-memtag-defer-inactive-stack" in help_txt:
                self.stack_tagging_options = ("-wasm-memtag-defer-inactive-stack",
                                              "-wasm-memtag-defer-inactive-eh-stack",
                                              "-wasm-memtag-align-small-stack-slots")
                for option in self.stack_tagging_options:
                    if option not in self.ir_cc:
                        self.ir_cc.extend(("-mllvm", option))
        self.ar = c_tools / "bin/llvm-ar"
        self.env = compiler_environment(c_tools)
        host_libraries = prefix / "host-lib"
        if host_libraries.is_dir():
            loader = host_libraries / DEBIAN_LOADERS[native_host()]
            if not loader.is_file() or not os.access(loader, os.X_OK):
                raise ValueError("missing private Debian LDC loader: " + str(loader))
            self.ldc_command = [loader, "--inhibit-cache", "--library-path", host_libraries, self.ldc]

    def freestanding_cc(self, root):
        catalog = json.loads((root / "distribution.json").read_bytes())
        if catalog["host"] != native_host():
            raise ValueError("the installed Wasm backend differs from the running host ABI")
        clang = root / "bin/clang"
        linker = root / "bin/wasm-ld"
        for program in (clang, linker):
            if (not program.is_file() or program.is_symlink() or not os.access(program, os.X_OK) or
                    digest(program) != catalog["programs"][program.name]):
                raise ValueError("installed native executable differs: " + program.name)
        profile = self.profile
        flags = [str(clang), "--no-default-config", "--target=" + profile.triple, "-fuse-ld=" + str(linker),
                 *profile.llvm_feature_flags()]
        flags.append("-fsanitize=memtag" if profile.mte else "-fno-sanitize=memtag")
        if profile.exceptions == "eh":
            flags.extend(("-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false"))
        return flags

    def run(self, cmd, scratch, *, cwd=None):
        env = dict(self.env, TMPDIR=str(scratch))
        subprocess.run(cmd, cwd=cwd, env=env, check=True)

    def compile_d(self, sources, output, scratch, *, options=(), cwd=None, includes=()):
        ir = output.with_suffix(".frontend.bc")
        prepared = output.with_suffix(".prepared.bc")
        mode = "--mte" if self.profile.mte else "--no-mte"
        # LLVM 22 always selects the Wasm exception model in LDC. LDC's D
        # frontend separately rejects throws and catch blocks in BetterC.
        frontend = [*self.ldc_command, "-conf=", f"-mtriple=wasm{self.profile.address_bits}-unknown-wasip1",
                    "-mcpu=mvp", "--wasm-enable-eh", "--wasm-use-legacy-eh=false",
                    "-c", "-output-bc", f"-of={ir}", f"-I={self.druntime}", f"-I={self.phobos}"]
        if self.profile.threads:
            frontend.extend(("-mattr=+atomics,+bulk-memory", "--wros-wasi-threads"))
        if self.profile.mte:
            frontend.append("-d-version=WROSWasmMTE")
        frontend.extend(f"-I={path}" for path in includes)
        try:
            self.run([*frontend, *options, *sources], scratch, cwd=cwd)
            self.run([self.prepare_ir, str(self.profile.address_bits), str(self.profile.adm_bits), mode,
                      self.profile.exceptions, ir, prepared], scratch)
            # LDC has already run the D optimizer and GC pointer-spill pass.
            # The ADM module flag and memtag attributes are attached by prepare_ir.
            backend = ["-O0"]
            if self.profile.mte and "-O0" not in options:
                # Use the optimized instruction selector while preserving LDC's
                # already optimized IR and the lifetime information prepared above.
                backend = ["-O2", "-Xclang", "-disable-llvm-passes"]
            self.run([*self.ir_cc, *backend, "-x", "ir", "-c", prepared, "-o", output], scratch)
        finally:
            ir.unlink(missing_ok=True)
            prepared.unlink(missing_ok=True)

    def compile_c(self, source, output, scratch, *flags):
        self.run([*self.object_cc, "-O2", *flags, "-c", source, "-o", output], scratch)

    def runtime_archives(self, *, druntime_only=False, require_collector_receipt=False):
        manifest = json.loads((self.runtime / "runtime.json").read_bytes())
        if (manifest["format"] != RUNTIME_FORMAT or manifest["ldc_release"] != RELEASE or
                Profile.from_receipt(manifest["profile"]) != self.profile or
                manifest["source_sha256"] not in (self.source_sha256, "59545d18505880ef4ac2184db7f3f2596f187a181b5a4ffaa09f90e10d232a62") or
                manifest["sysroots_sha256"] != self.sysroot_sha256 or
                manifest.get("stack_tagging_options", []) not in (
                    [], list(self.stack_tagging_options),
                    ["-wasm-memtag-defer-inactive-stack", "-wasm-memtag-defer-inactive-eh-stack", "-wasm-memtag-align-small-stack-slots"]
                )):
            raise ValueError("D archives do not match the selected D compiler or WASIp1 sysroot")
        if self.profile.mte:
            collector = manifest.get("memtag_gc_sha256")
            if (require_collector_receipt or collector is not None) and collector != digest(HERE / "wasip1_gc.c"):
                raise ValueError("D archive uses a different WasmMTE collector")
        names = (DRUNTIME,) if druntime_only else (PHOBOS, DRUNTIME)
        for name in names:
            path = self.runtime / name
            if not path.is_file() or digest(path) != manifest["archives"].get(name):
                raise ValueError("missing or mismatched guest D archive: " + name)
        return [self.runtime / name for name in names]


def main():
    parser = argparse.ArgumentParser(prog="wrd", description=__doc__)
    add_profile_arguments(parser)
    parser.add_argument("--platform", help="SDK platform selection")
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--betterc", action="store_true", help="build with the runtime-free wros_main entry point")
    modes.add_argument("--druntime-only", action="store_true", help="link without the Phobos archive")
    parser.add_argument("-c", action="store_true", help="emit a relocatable Wasm object without a sysroot")
    parser.add_argument("--freestanding", action="store_true", help="link BetterC without libc or compiler-rt")
    parser.add_argument("--max-memory-pages", type=int)
    parser.add_argument("--shared-memory-pages", type=int, help="import bounded shared memory for a BetterC WASIp1 command")
    parser.add_argument("-O", choices=tuple("0123sz"), default="2")
    parser.add_argument("-g", action="store_true")
    parser.add_argument("-I", type=Path, action="append", default=[])
    parser.add_argument("-o", type=Path, required=True)
    parser.add_argument("sources", type=Path, nargs="+")
    args = parser.parse_args()
    try:
        profile = selected_profile(args, thread_codegen=args.betterc or args.c)
        bare = args.c or args.freestanding or (args.betterc and profile.target not in CFAMILY_TARGETS)
        if args.freestanding and not (args.betterc or args.c):
            raise ValueError("--freestanding requires --betterc for executable output")
        if args.shared_memory_pages is not None and (bare or not args.betterc):
            raise ValueError("--shared-memory-pages requires a BetterC command linked with WASIp1")
        uses_wasi_crt = args.betterc and profile.threads and not bare
        sdk = args.sdk.resolve(strict=True)
        selection = sdk / "selection.json"
        if args.platform and selection.is_file() and json.loads(selection.read_bytes())["platform"] != args.platform:
            raise ValueError("platform differs from the installed SDK selection")
        local = SDK / "share/toolchains/d"
        default_toolchain = local if (local / "bin/ldc2").is_file() else sdk / "share/toolchains/d"
        prefix = (args.d_toolchain or default_toolchain).resolve(strict=True)
        tc = Toolchain(sdk, prefix, profile, freestanding=bare)
        sources = [file.resolve(strict=True) for file in args.sources]
        output = args.o.absolute()
        if any(file.suffix != ".d" or not file.is_file() for file in sources) or output.resolve() in sources:
            raise ValueError("expected D source files and a separate Wasm output")
        options = ["-O" + args.O]
        if args.g:
            options.append("-g")
        if args.betterc:
            options.append("-betterC")
        if args.betterc and profile.exceptions == "noeh":
            options.append("-fno-exceptions")
        address_space = 1 << (profile.address_bits - profile.adm_bits)
        stack_size = min(65536, address_space // 2) if bare else 1048576
        link = [*tc.cc, "-Qunused-arguments", "--no-wasm-opt",
                f"-Wl,--fatal-warnings,--stack-first,-z,stack-size={stack_size}"]
        if not args.c and address_space < 65536:
            raise ValueError("the selected ABI cannot fit a 64 KiB memory page; use -c for object output")
        link += shared_memory_link_flags(profile, args.shared_memory_pages, wasi_crt=uses_wasi_crt)
        link += owned_memory_link_flags(profile, args.max_memory_pages, args.shared_memory_pages, [], args.c)
        with tempfile.TemporaryDirectory(dir=output.parent, prefix="wrd-") as directory:
            work = Path(directory)
            guest = work / "guest.o"
            inc_dirs = list(args.I)
            d_sources = list(sources)
            for root_cand in (SDK, sdk):
                u_d = root_cand / "include/u2rosv2/universal/d"
                if u_d.is_dir() and u_d not in inc_dirs:
                    inc_dirs.append(u_d)
                if args.platform and args.platform != "generic":
                    p_d = root_cand / "include/u2rosv2/platform" / args.platform / "d"
                    if p_d.is_dir() and p_d not in inc_dirs:
                        inc_dirs.append(p_d)
                        for extra_d in sorted(p_d.rglob("*.d"), key=lambda q: (0 if q.stem == "observation" else 1 if q.stem == "robot" else 2, str(q))):
                            if extra_d.resolve() not in d_sources:
                                d_sources.append(extra_d.resolve())
            tc.compile_d(d_sources, guest, work, options=options, includes=inc_dirs)
            if args.c:
                os.replace(guest, output)
                return
            result = work / "guest.wasm"
            extra_objs = []
            if not bare:
                for root_cand in (SDK, sdk):
                    shim_c = root_cand / "include/u2rosv2/universal/d/uwrosv2_imports.c"
                    if shim_c.is_file():
                        shim_o = work / "uwrosv2_imports.o"
                        tc.compile_c(shim_c, shim_o, work, "-ffunction-sections")
                        extra_objs.append(shim_o)
                        break
                if args.platform and args.platform != "generic":
                    for root_cand in (SDK, sdk):
                        plat_c = root_cand / "include/u2rosv2/platform" / args.platform / "d/wros_platform_imports.c"
                        if plat_c.is_file():
                            plat_o = work / "wros_platform_imports.o"
                            tc.compile_c(
                                plat_c, plat_o, work,
                                "-ffunction-sections",
                                "-I" + str(root_cand / "include/u2rosv2/universal/c"),
                                "-I" + str(root_cand / "include/u2rosv2/platform" / args.platform / "c"),
                            )
                            extra_objs.append(plat_o)
                            break
            link.append("-Wl,--gc-sections")
            if args.betterc:
                entry = work / "entry.o"
                source = "freestanding.c" if bare else "entry.c"
                if uses_wasi_crt:
                    tc.compile_c(HERE / "betterc" / source, entry, work, "-DWROS_D_WASI_CRT")
                    link.append(entry)
                else:
                    tc.compile_c(HERE / "betterc" / source, entry, work)
                    link.extend(("-nostdlib" if bare else "-nostartfiles", "-Wl,--entry=_start", entry))
                inputs = [guest, *extra_objs]
            else:
                archives = tc.runtime_archives(druntime_only=args.druntime_only)
                inputs = [guest, *extra_objs, *archives]
            tc.run([*link, *inputs, "-o", result], work)
            os.replace(result, output)
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"wrd: {error}\n")


if __name__ == "__main__":
    main()
