"""Cross-build the Linux i686 LDC frontend using the release bootstrap's 32-bit D libraries."""
import argparse
import os
from pathlib import Path
import subprocess


def build(args):
    work = args.build_dir.resolve()
    scratch = work / "tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, TMPDIR=str(scratch), TMP=str(scratch), TEMP=str(scratch))
    bootstrap = args.bootstrap.resolve()
    sysroot = args.sysroot.resolve()
    host_lib = args.host_lib.resolve()
    llvm = args.llvm_config.absolute()
    linker = args.linker.absolute()
    target = "i686-linux-gnu"
    if subprocess.check_output([llvm, "--version"], env=env, text=True).strip() != "21.1.8":
        raise ValueError("the i686 release uses LLVM 21.1.8")
    source = Path(__file__).resolve().parent / "upstream"
    subprocess.run([
        "cmake", "-S", source, "-B", work, "-G", "Ninja", "-DCMAKE_BUILD_TYPE=Release",
        "-DCMAKE_SYSTEM_NAME=Linux", "-DCMAKE_SYSTEM_PROCESSOR=i686", "-DCMAKE_SYSROOT=" + str(sysroot),
        "-DCMAKE_C_COMPILER=" + args.cc, "-DCMAKE_CXX_COMPILER=" + args.cxx,
        "-DCMAKE_C_COMPILER_TARGET=" + target, "-DCMAKE_CXX_COMPILER_TARGET=" + target,
        "-DCMAKE_C_COMPILER_EXTERNAL_TOOLCHAIN=" + str(sysroot / "usr"),
        "-DCMAKE_CXX_COMPILER_EXTERNAL_TOOLCHAIN=" + str(sysroot / "usr"),
        "-DCMAKE_EXE_LINKER_FLAGS_INIT=--ld-path=" + str(linker), "-DCMAKE_FIND_ROOT_PATH_MODE_PROGRAM=NEVER",
        "-DLLVM_CONFIG=" + str(llvm), "-DLLVM_IS_SHARED=ON", "-DD_COMPILER=" + str(bootstrap / "bin/ldmd2"),
        "-DD_COMPILER_FLAGS=-m32", "-DD_LINKER_ARGS=", "-DLDC_BUILD_RUNTIME=OFF",
    ], env=env, check=True)
    subprocess.run(["cmake", "--build", work, "--parallel", str(args.jobs), "--target",
                    "obj/ldc2.o", "lib/libldc.a"], env=env, check=True)
    # Both D libraries come from the same bootstrap. libLLVM is supplied by
    # the pinned Debian private loader and dependency closure in the installer.
    runtime = bootstrap / "lib32"
    output = work / "bin/ldc2"
    output.parent.mkdir(exist_ok=True)
    temporary = output.with_suffix(".new")
    try:
        subprocess.run([
            args.cxx, "--target=" + target, "--sysroot=" + str(sysroot), "--gcc-toolchain=" + str(sysroot / "usr"),
            "--ld-path=" + str(linker), "-Wl,--threads=" + str(args.jobs), "-Wl,-s", "-Wl,--gc-sections",
            "-Wl,--allow-shlib-undefined", work / "obj/ldc2.o", work / "lib/libldc.a",
            host_lib / "libLLVM.so.21.1", "-Wl,--start-group", runtime / "libphobos2-ldc.a",
            runtime / "libdruntime-ldc.a", "-Wl,--end-group", "-lrt", "-ldl", "-lpthread", "-lm", "-o", temporary,
        ], env=env, check=True)
        header = subprocess.check_output(["readelf", "-hW", "-dW", temporary], env=env, text=True)
        if "Intel 80386" not in header or "[libLLVM.so.21.1]" not in header:
            raise ValueError("unexpected i686 frontend ELF or LLVM dependency")
        help_text = subprocess.check_output([host_lib / "ld-linux.so.2", "--inhibit-cache", "--library-path",
                                             host_lib, temporary, "-conf=", "--help-hidden"], env=env, text=True)
        if "--wros-wasi-threads" not in help_text:
            raise ValueError("frontend is missing the WASIp1 TLS option")
        temporary.replace(output)
    finally:
        temporary.unlink(missing_ok=True)
    print(output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("build-dir", "bootstrap", "llvm-config", "sysroot", "host-lib", "linker"):
        parser.add_argument("--" + option, type=Path, required=True)
    parser.add_argument("--cc", default="clang-22")
    parser.add_argument("--cxx", default="clang++-22")
    parser.add_argument("--jobs", type=int, default=2)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    try:
        build(args)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"i686 D frontend build failed: {error}\n")
