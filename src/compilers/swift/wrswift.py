#!/usr/bin/env python3
"""Compile Embedded Swift to Core Wasm using a selected WROS WASIp1 sysroot."""

from __future__ import annotations

import argparse
import os
from pathlib import Path
import subprocess
import sys
import tempfile


def build(args):
    sdk = args.sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    from compiler import compiler_environment, digest, make_command, select_closure
    from frontend import shared_memory_link_flags
    from guest_profile import Profile
    from imports import inspect
    from portable_cc import prepare

    exceptions = None if args.eh is None else ("eh" if args.eh else "noeh")
    profile = Profile.for_target(args.target.replace("-adm", "_adm"), "3.0", args.threads,
                                 args.mte, exceptions)
    profile.memory64_enabled(args.memory64)
    if args.threads != (args.shared_memory_pages is not None):
        raise ValueError("--threads and --shared-memory-pages must be supplied together")
    if args.freestanding and args.threads:
        raise ValueError("freestanding Swift uses its own memory and has no WASIp1 thread startup")
    # The official swiftc symlink selects compiler mode by its argv[0] name.
    swiftc = args.swiftc.absolute()
    if not swiftc.is_file() or not os.access(swiftc, os.X_OK):
        raise ValueError("missing Swift compiler executable")
    prepare_ir = args.ir_preparer.resolve(strict=True)
    output = args.output.absolute()
    installed_root = Path(__file__).resolve().parents[1]
    sources = [path.resolve(strict=True) for path in args.sources]
    c_sources = [path.resolve(strict=True) for path in args.c_source]
    extra_c_flags = []
    swift_includes = []
    if not args.freestanding:
        for root_cand in (installed_root, sdk):
            u_sw = root_cand / "include/u2rosv2/universal/swift/UwRosV2.swift"
            u_c = root_cand / "include/u2rosv2/universal/swift/uwrosv2_imports.c"
            if u_sw.is_file() and u_sw.resolve() not in sources:
                sources.insert(0, u_sw.resolve())
                if u_c.is_file() and u_c.resolve() not in c_sources:
                    c_sources.append(u_c.resolve())
                break
        if args.platform and args.platform != "generic":
            for root_cand in (installed_root, sdk):
                p_dir = root_cand / "include/u2rosv2/platform" / args.platform / "swift"
                if args.platform == "robot_state" and p_dir.is_dir():
                    state = root_cand / "platform/robot_state"
                    swift_includes = ["-I", p_dir]
                    c_sources.extend([state / "session.c", state / "projection.c"])
                p_c = p_dir / "wros_platform_c.c"
                p_inc = root_cand / "include/u2rosv2/platform" / args.platform / "c"
                p_swifts = sorted(p_dir.glob("*.swift"), key=lambda q: (0 if q.stem == "Observation" else 1 if q.stem == "Robot" else 2, str(q))) if p_dir.is_dir() else []
                if p_swifts:
                    for idx_s, p_sw in enumerate(p_swifts):
                        if p_sw.resolve() not in sources:
                            sources.insert(idx_s, p_sw.resolve())
                    if p_c.is_file() and p_c.resolve() not in c_sources:
                        u_inc = root_cand / "include/u2rosv2/universal/c"
                        c_sources.append(p_c.resolve())
                        extra_c_flags.extend(["-I", str(u_inc), "-I", str(p_inc)])
                    break
    if output.resolve() in (*sources, *c_sources):
        raise ValueError("the Wasm output must differ from all inputs")
    if any(not path.is_file() or path.suffix != ".swift" for path in sources):
        raise ValueError("expected one or more regular .swift files")
    if any(not path.is_file() or path.suffix != ".c" for path in c_sources):
        raise ValueError("--c-source expects a regular .c file")

    headers_profile = Profile(profile.address_bits, exceptions=profile.exceptions, mte=False)
    backend, receipt = prepare(sdk, language="c", profile=headers_profile if args.freestanding else profile)
    freestanding = None
    if args.freestanding:
        clang = backend / "bin/clang"
        _, _, _, headers, resource = select_closure([receipt], headers_profile, digest(clang), backend)
        freestanding = [str(clang), "--no-default-config", "--target=" + profile.triple,
                        "--sysroot=" + str(headers), "-resource-dir=" + str(resource),
                        "-fuse-ld=" + str(backend / "bin/wasm-ld"), *profile.llvm_feature_flags(),
                        "-fsanitize=memtag" if profile.mte else "-fno-sanitize=memtag", "-ffreestanding"]
        if profile.exceptions == "eh":
            freestanding += ["-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false"]

    def command(arguments):
        if freestanding is not None:
            return [*freestanding, *arguments]
        return make_command(backend, (receipt,), profile, "c", arguments, sjlj=False)[0]

    with tempfile.TemporaryDirectory(dir=output.parent, prefix="wrswift-") as scratch:
        work = Path(scratch)
        env = dict(compiler_environment(backend), TMPDIR=scratch, TMP=scratch, TEMP=scratch)
        raw_ir = work / "module.ll"
        ir = work / "module.bc"
        obj = work / "module.o"
        wasm = work / "application.wasm"
        debug = ["-g"] if args.debug else []
        package = ["-package-name", args.package_name] if args.package_name else []
        conditions = ["-D" + name for name in args.defines]
        cmd = [swiftc, "-target", f"wasm{profile.address_bits}-unknown-none-wasm", "-wmo",
               "-parse-as-library", "-enable-experimental-feature", "Embedded",
               "-enable-experimental-feature", "Extern", "-O",
               "-module-cache-path", work / "clang-module-cache", *package, *conditions, *debug,
               *swift_includes, "-emit-ir", *sources, "-o", raw_ir]
        swift_env = dict(env)
        host_libraries = sdk / "libexec/xmake/lib"
        if host_libraries.is_dir():
            paths = [str(host_libraries)]
            if previous := swift_env.get("LD_LIBRARY_PATH"):
                paths.append(previous)
            swift_env["LD_LIBRARY_PATH"] = os.pathsep.join(paths)
        subprocess.run(cmd, env=swift_env, check=True)
        mode = "--mte" if profile.mte else "--no-mte"
        subprocess.run([prepare_ir, str(profile.address_bits), str(profile.adm_bits), mode,
                        profile.exceptions, raw_ir, ir], env=env, check=True)
        lower = command(["-O2", "-Xclang", "-disable-llvm-passes", *debug,
                         "-c", "-x", "ir", str(ir), "-o", str(obj)])
        # The IR preparer marks the functions and globals eligible for tagging.
        subprocess.run([flag for flag in lower if flag != "-fsanitize=memtag"], env=env, check=True)
        shared = shared_memory_link_flags(profile, args.shared_memory_pages, wasi_crt=True)
        if args.freestanding:
            shared = ["-nostdlib", "-Wl,--entry=_start", str(sdk / "install/scalar_memory.c")]
        link = command(["-O2", "-ffunction-sections", "-Wl,--gc-sections", *debug, *extra_c_flags, *map(str, c_sources), str(obj), *shared, "-o", str(wasm)])
        subprocess.run(link, env=env, check=True)
        if args.freestanding:
            memory, exports = [], {}
            imports = inspect(wasm.read_bytes(), memory_layouts=memory, defined_function_exports=exports)
            if imports or memory != [(profile.address_bits, profile.adm_bits, profile.mte, 16)]:
                raise ValueError("freestanding Swift must define the selected memory and have no imports")
            if exports.get("_start") != ([], []):
                raise ValueError("freestanding Swift requires a () -> () export named _start")
        os.replace(wasm, output)


def main():
    installed = Path(__file__).resolve().parents[1]
    toolchain = installed / "share/toolchains/swift"
    parser = argparse.ArgumentParser(prog="wrswift", description=__doc__)
    parser.add_argument("--package-name", "-package-name", help="Swift package identity for package-scoped declarations")
    parser.add_argument("-D", dest="defines", action="append", default=[],
                        help="enable a Swift conditional compilation identifier")
    parser.add_argument("--sdk", type=Path, default=installed.parent.parent / "c/binary",
                        help="installed WROS C SDK prefix")
    parser.add_argument("--swiftc", type=Path, default=toolchain / "usr/bin/swiftc",
                        help="Swift 6.4.3 compiler executable")
    parser.add_argument("--ir-preparer", type=Path, default=toolchain / "bin/wros-d-prepare-ir",
                        help="WROS LLVM IR preparation executable")
    parser.add_argument("--target", default="wasm64_adm16", help="guest pointer ABI")
    parser.add_argument("--platform", default="generic")
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--freestanding", action="store_true", help="link a self-contained Core Wasm command")
    parser.add_argument("--memory64", action=argparse.BooleanOptionalAction)
    parser.add_argument("--shared-memory-pages", type=int, help="maximum number of pages for imported shared memory")
    parser.add_argument("--c-source", action="append", type=Path, default=[])
    parser.add_argument("-g", dest="debug", action="store_true")
    parser.add_argument("-o", dest="output", type=Path, required=True)
    parser.add_argument("sources", type=Path, nargs="+")
    try:
        build(parser.parse_args())
    except (ImportError, KeyError, OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"wrswift: {error}\n")


if __name__ == "__main__":
    main()
