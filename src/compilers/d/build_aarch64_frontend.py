"""Rebuild the static Linux AArch64 D frontend from the SDK's editable LDC source."""
import argparse
import os
from pathlib import Path
import subprocess


def build(args):
    work = args.build_dir.resolve()
    scratch = work / "tmp"
    scratch.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, TMPDIR=str(scratch), TMP=str(scratch), TEMP=str(scratch))

    def output(*cmd):
        return subprocess.check_output(cmd, env=env, text=True).strip()

    llvm = args.llvm_config.absolute()
    if output(llvm, "--version") != "21.1.8" or not output(llvm, "--host-target").startswith("aarch64-"):
        raise ValueError("the AArch64 release uses the target's LLVM 21.1.8 development package")
    bootstrap = args.bootstrap.resolve()
    if "LLVM D compiler (1.43.0)" not in output(bootstrap / "bin/ldc2", "--version"):
        raise ValueError("the release requires the LDC 1.43.0 bootstrap")
    libdir = Path(output(llvm, "--libdir"))
    if not (libdir / "libLLVMWebAssemblyCodeGen.a").is_file():
        raise ValueError("the target LLVM WebAssembly archives are missing")
    source = Path(__file__).resolve().parent / "upstream"
    sysroot = args.sysroot.resolve()
    linker = args.linker.absolute()
    target = "aarch64-linux-gnu"
    subprocess.run([
        "cmake", "-S", source, "-B", work, "-G", "Ninja", "-DCMAKE_BUILD_TYPE=Release",
        "-DCMAKE_SYSTEM_NAME=Linux", "-DCMAKE_SYSTEM_PROCESSOR=aarch64", "-DCMAKE_SYSROOT=" + str(sysroot),
        "-DCMAKE_C_COMPILER=" + args.cc, "-DCMAKE_CXX_COMPILER=" + args.cxx,
        "-DCMAKE_C_COMPILER_TARGET=" + target, "-DCMAKE_CXX_COMPILER_TARGET=" + target,
        "-DCMAKE_C_COMPILER_EXTERNAL_TOOLCHAIN=" + str(sysroot / "usr"),
        "-DCMAKE_CXX_COMPILER_EXTERNAL_TOOLCHAIN=" + str(sysroot / "usr"),
        "-DCMAKE_EXE_LINKER_FLAGS_INIT=--ld-path=" + str(linker), "-DCMAKE_FIND_ROOT_PATH_MODE_PROGRAM=NEVER",
        "-DLLVM_CONFIG=" + str(llvm), "-DLLVM_IS_SHARED=ON", "-DD_COMPILER=" + str(bootstrap / "bin/ldmd2"),
        "-DD_COMPILER_FLAGS=-mtriple=aarch64-unknown-linux-gnu", "-DD_LINKER_ARGS=", "-DLDC_BUILD_RUNTIME=OFF",
        "-DBUILD_TESTING=OFF",
    ], check=True, env=env)
    subprocess.run(["cmake", "--build", work, "--parallel", str(args.jobs), "--target",
                    "obj/ldc2.o", "lib/libldc.a"], check=True, env=env)
    runtime = args.target_runtime.resolve()
    dest = work / "bin/ldc2"
    dest.parent.mkdir(exist_ok=True)
    temporary = dest.with_suffix(".new")
    try:
        subprocess.run([
            args.cxx, "--target=" + target, "--sysroot=" + str(sysroot), "--gcc-toolchain=" + str(sysroot / "usr"),
            "--ld-path=" + str(linker), "-static", "-Wl,--threads=" + str(args.jobs), "-Wl,--gc-sections", "-Wl,-s",
            work / "obj/ldc2.o", "-Wl,--start-group", work / "lib/libldc.a", *sorted(libdir.glob("libLLVM*.a")),
            runtime / "libphobos2-ldc.a", runtime / "libdruntime-ldc.a", "-L" + str(args.target_libdir.resolve()),
            "-lz", "-lzstd", "-ltinfo", "-lxml2", "-lffi", "-llzma", "-ldl", "-lm", "-lpthread", "-lrt",
            "-Wl,--end-group", "-o", temporary,
        ], check=True, env=env)
        header = output("readelf", "-hW", "-lW", "-dW", temporary)
        if "AArch64" not in header or " INTERP " in header or "(NEEDED)" in header:
            raise ValueError("expected a static AArch64 ELF frontend")
        if "--wros-wasi-threads" not in output(args.qemu, temporary, "-conf=", "--help-hidden"):
            raise ValueError("the frontend is missing WASIp1 TLS support")
        temporary.replace(dest)
    finally:
        temporary.unlink(missing_ok=True)
    print(dest)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("build-dir", "bootstrap", "llvm-config", "sysroot", "target-runtime", "target-libdir", "linker", "qemu"):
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
        parser.exit(1, f"AArch64 D frontend build failed: {error}\n")
