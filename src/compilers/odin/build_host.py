#!/usr/bin/env python3
"""Build the Odin frontend and WROS LLVM IR helper for one Linux host ABI."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import runpy
import shlex
import shutil
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from verify_source import verify


PROGRAMS = ("odin", "wros-odin-prepare-ir")


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def source_pins():
    return {name: digest(HERE / name) for name in ("upstream.json", "build_host.py", "mark_mte.cpp")}


def llvm_flags(config, *arguments):
    return shlex.split(subprocess.check_output([config, *arguments], text=True))


def compile_tool(cxx, config, sources, output, components, linkage, flags, env, extra_include=None, target_prefix=None):
    # Build-tree llvm-config can retain the source directory of its original
    # mount. The generated headers and archives live alongside the program.
    prefix = target_prefix.resolve(strict=True) if target_prefix else config.parent.parent
    includes = ["-I" + str(extra_include)] if extra_include else []
    libraries = llvm_flags(config, "--link-" + linkage, "--libs", *components, "--system-libs")
    compiler_flags = llvm_flags(config, "--cxxflags")
    linker_flags = llvm_flags(config, "--ldflags")
    if target_prefix:
        # llvm-config executes on the build machine. Resolve its library names
        # and generated headers exclusively in the selected target installation.
        compiler_flags = [arg for arg in compiler_flags if not arg.startswith("-I")]
        linker_flags = [arg for arg in linker_flags if not arg.startswith("-L")]
        if any(os.path.isabs(arg) for arg in libraries):
            raise ValueError("cross LLVM libraries must resolve by name in the target prefix")
    mapped = [f"-ffile-prefix-map={HERE}=wros/odin", f"-ffile-prefix-map={prefix}=llvm"]
    if extra_include:
        mapped.append(f"-ffile-prefix-map={extra_include}=llvm/include")
    command = [cxx, *mapped, *includes, "-I" + str(prefix / "include"), *compiler_flags,
               "-std=c++17", "-O2", "-g0", *flags, *sources, "-L" + str(prefix / "lib"),
               *linker_flags, *libraries, "-pthread", "-lm", "-ldl", "-o", output]
    subprocess.run(command, check=True, cwd=output.parent, env=env)


def main():
    installer = runpy.run_path(str(HERE.parents[2] / "install/install.py"))
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", choices=installer["HOSTS"], help="expected executable ABI (default: current host)")
    parser.add_argument("--llvm20-config", required=True, type=Path, help="LLVM 20.1.8 llvm-config")
    parser.add_argument("--llvm23-config", required=True, type=Path, help="WROS LLVM 23.1.5 llvm-config")
    parser.add_argument("--llvm23-include", type=Path, help="llvm/include in the WROS LLVM source tree for a build-tree llvm-config")
    parser.add_argument("--llvm20-target-prefix", type=Path, help="LLVM 20 headers and libraries for the target host when cross-compiling")
    parser.add_argument("--llvm23-target-prefix", type=Path, help="WROS LLVM 23 build or install tree for the target host when cross-compiling")
    parser.add_argument("--cxx", default="clang++", help="host C++ compiler or cross-toolchain launcher")
    parser.add_argument("--frontend-link", choices=("shared", "static"), default="static",
                        help="how to link the frontend to LLVM 20 (default: static)")
    parser.add_argument("--output", type=Path, required=True, help="new Odin toolchain directory")
    args = parser.parse_args()
    upstream = verify()
    config20 = args.llvm20_config.resolve(strict=True)
    config23 = args.llvm23_config.resolve(strict=True)
    for config, version in ((config20, upstream["host_llvm"]), (config23, upstream["marker_llvm"])):
        if llvm_flags(config, "--version") != [version]:
            parser.error(f"{config} must report LLVM {version}")
    cxx = shutil.which(args.cxx)
    if not cxx:
        parser.error("missing host C++ compiler: " + args.cxx)
    host = args.host or installer["current_host"]()
    output = args.output.absolute()
    if output.exists():
        parser.error("--output must name a new directory")
    output.parent.mkdir(parents=True, exist_ok=True)
    source = HERE / "upstream"
    with tempfile.TemporaryDirectory(dir=output.parent, prefix=".odin-host-") as directory:
        work = Path(directory)
        stage = work / "toolchain"
        binary = stage / "bin"
        binary.mkdir(parents=True)
        env = dict(os.environ, TMPDIR=str(work), TMP=str(work), TEMP=str(work), SOURCE_DATE_EPOCH="0", LC_ALL="C", TZ="UTC")
        compile_tool(cxx, config20, [source / "src/main.cpp", source / "src/libtommath.cpp"],
                     binary / "odin", ["core", "native", "passes", "arm", "aarch64", "x86", "webassembly", "riscv"],
                     args.frontend_link, ["-Wno-switch", "-Wno-macro-redefined", "-Wno-unused-value",
                     '-DGIT_SHA="' + upstream["commit"] + '"', '-DODIN_VERSION_RAW="' + upstream["tag"] + '"'], env,
                     target_prefix=args.llvm20_target_prefix)
        compile_tool(cxx, config23, [HERE / "mark_mte.cpp"], binary / "wros-odin-prepare-ir",
                     ["analysis", "irreader", "bitwriter"], "static", [], env,
                     args.llvm23_include.resolve(strict=True) if args.llvm23_include else None, args.llvm23_target_prefix)
        for program in binary.iterdir():
            installer["require_host"](program, host)
        if host == installer["current_host"]():
            # LLVM reports 23.1.5 for versions from both sides of the WROS
            # address-space range change. Exercise the linked IR reader.
            probe = work / "address-spaces.ll"
            probe.write_text('target datalayout = "e-p:64:64-p65536..65537:32:32"\n'
                             'target triple = "wasm64-unknown-wasip1"\n'
                             'define i32 @size32(ptr addrspace(65537) %p) {\n'
                             '  %bits = ptrtoint ptr addrspace(65537) %p to i32\n'
                             '  ret i32 %bits\n}\n')
            subprocess.run([binary / "wros-odin-prepare-ir", "--live-slices", probe, work / "address-spaces.bc"],
                           check=True, env=env)
        for collection in ("base", "core", "shared"):
            shutil.copytree(source / collection, stage / collection)
        shutil.copy2(source / "LICENSE", stage / "LICENSE")
        receipt = dict(host=host, odin_release=upstream["tag"], odin_commit=upstream["commit"],
                       frontend_llvm=upstream["host_llvm"], frontend_link=args.frontend_link,
                       marker_llvm=upstream["marker_llvm"], sources=source_pins(),
                       programs={name: digest(binary / name) for name in PROGRAMS})
        (stage / "build.json").write_text(json.dumps(receipt, indent=2) + "\n")
        stage.rename(output)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"build_host: {error}")
