"""Build the standalone Linux x86-64 LDC frontend from the editable SDK sources."""
import argparse
import os
from pathlib import Path
import subprocess


def build(args):
    work = args.build_dir.resolve()
    work.mkdir(parents=True, exist_ok=True)
    scratch = work / "tmp"
    scratch.mkdir(exist_ok=True)
    env = dict(os.environ, TMPDIR=str(scratch), TEMP=str(scratch), TMP=str(scratch))

    def output(*command):
        return subprocess.check_output(command, env=env, text=True).strip()

    if output(args.llvm_config, "--version") != "22.1.8":
        raise ValueError("the release frontend requires LLVM 22.1.8")
    bootstrap = args.bootstrap.resolve()
    if "LLVM D compiler (1.43.0)" not in output(bootstrap / "bin/ldc2", "--version"):
        raise ValueError("the release frontend requires the LDC 1.43.0 bootstrap")
    if not output(args.cxx, "-dumpmachine").startswith("x86_64-"):
        raise ValueError("this producer builds the Linux x86-64 frontend")
    source = Path(__file__).resolve().parent / "upstream"
    subprocess.run([
        "cmake", "-S", source, "-B", work, "-G", "Ninja", "-DCMAKE_BUILD_TYPE=Release",
        "-DCMAKE_C_COMPILER=" + args.cc, "-DCMAKE_CXX_COMPILER=" + args.cxx,
        "-DLLVM_CONFIG=" + str(args.llvm_config.resolve()), "-DLLVM_IS_SHARED=ON",
        "-DD_COMPILER=" + str(bootstrap / "bin/ldmd2"), "-DLDC_BUILD_RUNTIME=OFF", "-DBUILD_TESTING=OFF",
    ], env=env, check=True)
    subprocess.run(["cmake", "--build", work, "--parallel", str(args.jobs), "--target",
                    "obj/ldc2.o", "lib/libldc.a"], env=env, check=True)

    # CMake uses the development LLVM shared library for build tools. The release
    # executable links the selected archive members and the bootstrap D runtime.
    libdir = Path(output(args.llvm_config, "--libdir"))
    archives = sorted(libdir.glob("libLLVM*.a"))
    if not (libdir / "libLLVMWebAssemblyCodeGen.a").is_file():
        raise ValueError("WebAssembly backend archives are missing from the LLVM development installation")
    executable = work / "bin/ldc2"
    executable.parent.mkdir(exist_ok=True)
    temporary = executable.with_suffix(".new")
    try:
        subprocess.run([
            args.cxx, "--ld-path=" + os.path.abspath(args.linker), "-static", "-Wl,--gc-sections",
            "-Wl,--threads=" + str(args.jobs), "-Wl,-s", work / "obj/ldc2.o", "-Wl,--start-group",
            work / "lib/libldc.a", *archives, bootstrap / "lib/libphobos2-ldc.a",
            bootstrap / "lib/libdruntime-ldc.a", "-lz", "-lzstd", "-ltinfo", "-lxml2", "-lffi",
            "-llzma", "-ldl", "-lm", "-lpthread", "-lrt", "-Wl,--end-group", "-o", temporary,
        ], env=env, check=True)
        segments = output("readelf", "-lW", "-dW", temporary)
        if " INTERP " in segments or "(NEEDED)" in segments:
            raise ValueError("release frontend requires a host dynamic library")
        if "--wros-wasi-threads" not in output(temporary, "-conf=", "--help-hidden"):
            raise ValueError("release frontend is missing the WASIp1 TLS option")
        temporary.replace(executable)
    finally:
        temporary.unlink(missing_ok=True)
    print(executable)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build-dir", type=Path, required=True)
    parser.add_argument("--bootstrap", type=Path, required=True)
    parser.add_argument("--llvm-config", type=Path, required=True)
    parser.add_argument("--cc", default="clang-22")
    parser.add_argument("--cxx", default="clang++-22")
    parser.add_argument("--linker", type=Path, required=True, help="path to the ELF ld.lld linker")
    parser.add_argument("--jobs", type=int, default=2)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    try:
        build(args)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"D frontend build failed: {error}\n")
