"""Rebuild the ARMv7 hard-float Linux LDC frontend and its native D runtime libraries."""
import argparse
import os
from pathlib import Path
import shlex
import subprocess


TARGET = "arm-linux-gnueabihf"
ARM_FLAGS = "-march=armv7-a -mfpu=vfpv3-d16 -mfloat-abi=hard"


def build(args):
    work = args.build_dir.resolve()
    scratch = work / "tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, TMPDIR=str(scratch), TMP=str(scratch), TEMP=str(scratch))
    source = Path(__file__).resolve().parent / "upstream"
    sysroot = args.sysroot.resolve()
    bootstrap = args.bootstrap.resolve() / "bin"
    llvm = args.llvm_config.absolute()
    linker = args.linker.absolute()
    host_lib = args.host_lib.resolve()

    def output(*cmd):
        return subprocess.check_output(cmd, env=env, text=True).strip()

    def run(*cmd):
        subprocess.run(cmd, env=env, check=True)

    version, triple = output(llvm, "--version", "--host-target").splitlines()
    if version != "21.1.8" or not triple.startswith("arm") or "gnueabihf" not in triple:
        raise ValueError("the armhf frontend requires the hard-float ARM LLVM 21.1.8 development package")
    if "LLVM D compiler (1.43.0)" not in output(bootstrap / "ldc2", "--version"):
        raise ValueError("the armhf producer requires the LDC 1.43.0 bootstrap")

    cross = [
        "-G", "Ninja", "-DCMAKE_BUILD_TYPE=Release", "-DCMAKE_SYSTEM_NAME=Linux",
        "-DCMAKE_SYSTEM_PROCESSOR=armv7", "-DCMAKE_SYSROOT=" + str(sysroot),
        "-DCMAKE_C_COMPILER=" + args.cc, "-DCMAKE_C_COMPILER_TARGET=" + TARGET,
        "-DCMAKE_C_COMPILER_EXTERNAL_TOOLCHAIN=" + str(sysroot / "usr"),
        "-DCMAKE_EXE_LINKER_FLAGS=--ld-path=" + str(linker),
        "-DCMAKE_FIND_ROOT_PATH_MODE_PROGRAM=NEVER", "-DBUILD_TESTING=OFF",
    ]
    jobs = str(args.jobs)
    runtime = work / "runtime"
    # On ARM EHABI, libgcc's _Unwind_GetIPInfo is a macro. Compile the native
    # druntime shim with the unwinder headers paired with the target libgcc.
    libgcc = Path(output(args.cc, "--target=" + TARGET, "--sysroot=" + str(sysroot),
                         "--gcc-toolchain=" + str(sysroot / "usr"), "--rtlib=libgcc", "--print-libgcc-file-name")).resolve(strict=True)
    gcc_include = libgcc.parent / "include"
    if not (gcc_include / "unwind-arm-common.h").is_file():
        raise ValueError("the target libgcc ARM EHABI development headers are missing")
    run("cmake", "-S", source / "runtime", "-B", runtime, *cross,
        "-DCMAKE_C_FLAGS=" + ARM_FLAGS + " -isystem " + shlex.quote(str(gcc_include)),
        "-DCMAKE_ASM_COMPILER=" + args.cc, "-DCMAKE_ASM_COMPILER_TARGET=" + TARGET,
        "-DCMAKE_ASM_FLAGS=" + ARM_FLAGS, "-DCMAKE_TRY_COMPILE_TARGET_TYPE=STATIC_LIBRARY",
        "-DLDC_EXE_FULL=" + str(bootstrap / "ldc2"), "-DLDMD_EXE_FULL=" + str(bootstrap / "ldmd2"),
        "-DDMDFE_MINOR_VERSION=113", "-DDMDFE_PATCH_VERSION=0", "-DLLVM_VERSION_MAJOR=21",
        "-DBUILD_SHARED_LIBS=OFF", "-DBUILD_LTO_LIBS=OFF", "-DCOMPILE_ALL_D_FILES_AT_ONCE=OFF",
        "-DD_EXTRA_FLAGS=-mtriple=armv7-linux-gnueabihf;-float-abi=hard;-mattr=+vfp3d16;-relocation-model=pic")
    run("cmake", "--build", runtime, "--parallel", jobs, "--target", "druntime-ldc", "phobos2-ldc")
    frontend = work / "frontend"
    run("cmake", "-S", source, "-B", frontend, *cross,
        "-DCMAKE_C_FLAGS=" + ARM_FLAGS,
        "-DCMAKE_CXX_COMPILER=" + args.cxx, "-DCMAKE_CXX_COMPILER_TARGET=" + TARGET,
        "-DCMAKE_CXX_COMPILER_EXTERNAL_TOOLCHAIN=" + str(sysroot / "usr"), "-DCMAKE_CXX_FLAGS=" + ARM_FLAGS,
        "-DLLVM_CONFIG=" + str(llvm), "-DLLVM_IS_SHARED=ON", "-DD_COMPILER=" + str(bootstrap / "ldmd2"),
        "-DD_COMPILER_FLAGS=-mtriple=armv7-linux-gnueabihf -float-abi=hard -mattr=+vfp3d16",
        "-DD_LINKER_ARGS=", "-DLDC_BUILD_RUNTIME=OFF")
    run("cmake", "--build", frontend, "--parallel", jobs, "--target", "obj/ldc2.o", "lib/libldc.a")

    destination = work / "bin/ldc2"
    destination.parent.mkdir(exist_ok=True)
    temporary = destination.with_suffix(".new")
    try:
        run(args.cxx, "--target=" + TARGET, *ARM_FLAGS.split(), "--sysroot=" + str(sysroot),
            "--gcc-toolchain=" + str(sysroot / "usr"), "--ld-path=" + str(linker),
            "-Wl,--threads=" + jobs, "-Wl,-s", "-Wl,--gc-sections", "-Wl,--allow-shlib-undefined",
            frontend / "obj/ldc2.o", frontend / "lib/libldc.a", host_lib / "libLLVM.so.21.1",
            "-Wl,--start-group", runtime / "lib/libphobos2-ldc.a", runtime / "lib/libdruntime-ldc.a",
            "-Wl,--end-group", "-lrt", "-ldl", "-lpthread", "-lm", "-o", temporary)
        desc = output("readelf", "-hAW", "-dW", temporary)
        if not all(text in desc for text in ("Machine:", "ARM", "hard-float ABI", "[libLLVM.so.21.1]")):
            raise ValueError("expected an ARM hard-float ELF linked against LLVM 21")
        cmd = [args.qemu, host_lib / "ld-linux-armhf.so.3", "--inhibit-cache", "--library-path", host_lib,
               temporary, "-conf="]
        if "--wros-wasi-threads" not in output(*cmd, "--help-hidden"):
            raise ValueError("the frontend is missing WASIp1 thread-local storage support")
        if "LLVM 21.1.8" not in output(*cmd, "--version"):
            raise ValueError("unexpected target LLVM runtime version")
        temporary.replace(destination)
    finally:
        temporary.unlink(missing_ok=True)
    print(destination)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("build-dir", "bootstrap", "llvm-config", "sysroot", "host-lib", "linker", "qemu"):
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
        parser.exit(1, f"armhf D frontend build failed: {error}\n")
