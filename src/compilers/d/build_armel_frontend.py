"""Build the WROS D frontend for ARMv5TE Linux with the soft-float calling convention."""
import argparse
import os
from pathlib import Path
import shlex
import subprocess


TARGET = "arm-linux-gnueabi"


def build(args):
    source = Path(__file__).resolve().parent / "upstream"
    work = args.build_dir.resolve()
    scratch = work / "tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    gdmd = args.gdmd.absolute()
    target_libs = args.llvm_lib.resolve()
    sysroot = args.sysroot.resolve()
    env = dict(os.environ, TMPDIR=str(scratch), TMP=str(scratch), TEMP=str(scratch),
               PATH=str(gdmd.parent) + os.pathsep + os.environ["PATH"])
    llvm = args.llvm_config.absolute()
    version, triple = subprocess.check_output([llvm, "--version", "--host-target"], env=env, text=True).splitlines()
    if version != "21.1.8" or not triple.startswith("arm") or not triple.endswith("gnueabi"):
        raise ValueError("the soft-float ARM frontend requires the armel LLVM 21.1.8 package")
    if not (gdmd.parent / "gdc").is_file():
        raise ValueError("gdmd requires its companion cross-GDC under the name gdc")

    flags = "-march=armv5te -mfloat-abi=soft"
    opts = ["--ld-path=" + str(args.linker.absolute()), "-L" + str(target_libs),
            "-Wl,-rpath-link," + str(target_libs), "-Wl,-rpath-link," + str(sysroot / "usr/lib" / TARGET),
            "-Wl,-s", "-latomic"]
    cmake = ["cmake", "-S", source, "-B", work, "-G", "Ninja", "-DCMAKE_BUILD_TYPE=Release",
             "-DCMAKE_SYSTEM_NAME=Linux", "-DCMAKE_SYSTEM_PROCESSOR=arm", "-DCMAKE_SYSROOT=" + str(sysroot),
             "-DCMAKE_FIND_ROOT_PATH_MODE_PROGRAM=NEVER", "-DCMAKE_C_COMPILER=" + args.cc,
             "-DCMAKE_CXX_COMPILER=" + args.cxx, "-DCMAKE_C_COMPILER_TARGET=" + TARGET,
             "-DCMAKE_CXX_COMPILER_TARGET=" + TARGET, "-DCMAKE_C_COMPILER_EXTERNAL_TOOLCHAIN=" + str(sysroot / "usr"),
             "-DCMAKE_CXX_COMPILER_EXTERNAL_TOOLCHAIN=" + str(sysroot / "usr"), "-DCMAKE_C_FLAGS=" + flags,
             "-DCMAKE_CXX_FLAGS=" + flags, "-DCMAKE_EXE_LINKER_FLAGS=" + shlex.join(opts),
             "-DLLVM_CONFIG=" + str(llvm), "-DLLVM_IS_SHARED=ON", "-DD_COMPILER=" + str(gdmd),
             "-DLDC_BUILD_RUNTIME=OFF", "-DBUILD_TESTING=OFF"]
    subprocess.run(cmake, env=env, check=True)
    subprocess.run(["cmake", "--build", work, "--target", "ldc2", "--parallel", str(args.jobs)], env=env, check=True)
    binary = work / "bin/ldc2"
    desc = subprocess.check_output(["readelf", "-h", "-l", "-A", "-d", binary], env=env, text=True)
    if not all(text in desc for text in ("soft-float ABI", "interpreter: /lib/ld-linux.so.3", "Tag_CPU_arch: v5TE", "[libLLVM.so.21.1]")):
        raise ValueError("the resulting frontend does not match the ARMv5TE Linux soft-float ABI")
    libs = args.host_lib.resolve()
    command = [args.qemu, libs / "ld-linux.so.3", "--inhibit-cache", "--library-path", libs, binary, "-conf="]
    if "--wros-wasi-threads" not in subprocess.check_output([*command, "--help-hidden"], env=env, text=True):
        raise ValueError("the frontend lacks WASIp1 thread-local storage support")
    if "LLVM 21.1.8" not in subprocess.check_output([*command, "--version"], env=env, text=True):
        raise ValueError("unexpected target LLVM runtime version")
    print(binary)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("build-dir", "gdmd", "llvm-config", "llvm-lib", "sysroot", "linker", "host-lib", "qemu"):
        parser.add_argument("--" + name, type=Path, required=True)
    parser.add_argument("--cc", default="clang-22")
    parser.add_argument("--cxx", default="clang++-22")
    parser.add_argument("--jobs", type=int, default=2)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    try:
        build(args)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"armel D frontend build failed: {error}\n")
