"""Build the native Zig bitcode frontend and the LLVM IR storage pass."""
import argparse
import os
from pathlib import Path
import shlex
import shutil
import subprocess


HOST_TARGETS = {
    "linux-x86_64": "x86_64-linux-musl",
    "linux-i686": "x86-linux-musl",
    "linux-aarch64": "aarch64-linux-musl",
    "linux-arm": "arm-linux-musleabi",
    "linux-armhf": "arm-linux-musleabihf",
}


def build_frontend(source, bootstrap, destination, work, jobs=2, host="linux-x86_64"):
    work.mkdir(parents=True, exist_ok=True)
    temp = work / "tmp"
    temp.mkdir(exist_ok=True)
    environment = dict(os.environ, TMPDIR=str(temp), ZIG_GLOBAL_CACHE_DIR=str(work / "global"),
                       ZIG_LOCAL_CACHE_DIR=str(work / "local"))
    subprocess.run([bootstrap, "build", "--cache-dir", work / "local", "--global-cache-dir", work / "global",
                    "--prefix", work / "output", "-j" + str(jobs), "-Dtarget=" + HOST_TARGETS[host],
                    "-Doptimize=ReleaseSmall", "-Dstrip=true", "-Dno-lib=true", "-Denable-llvm=false",
                    "-Duse-llvm=true", "-Ddev=wros", "-Dversion-string=0.16.0"],
                   check=True, cwd=source, env=environment)
    destination.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(work / "output/bin/zig", destination)


def build_marker(source, config, cxx, destination, work, *, target_build=None, llvm_source=None, sysroot=None):
    """Link the IR adapter with the LLVM libraries for the selected compiler host."""
    def flags(*args):
        return shlex.split(subprocess.check_output([config, *args], text=True))
    work.mkdir(parents=True, exist_ok=True)
    destination.parent.mkdir(parents=True, exist_ok=True)
    if target_build is None:
        compile_flags, link_flags = flags("--cxxflags"), flags("--ldflags")
    else:
        cache = {line.split(":", 1)[0]: line.split("=", 1)[1] for line in
                 (target_build / "CMakeCache.txt").read_text().splitlines()
                 if line and not line.startswith(("#", "//")) and ":" in line and "=" in line}
        original_root = cache["CMAKE_SYSROOT"]
        if not original_root or not sysroot or not llvm_source:
            raise ValueError("supply the target Linux sysroot and LLVM source for a cross build")
        compile_flags = ["-std=c++17", f"--target={cache['CMAKE_CXX_COMPILER_TARGET']}", f"--sysroot={sysroot}",
                         *[f.replace(original_root, str(sysroot)) for f in shlex.split(cache["CMAKE_CXX_FLAGS"])],
                         "-I" + str(target_build / "include"), "-I" + str(llvm_source / "include")]
        link_flags = ["-L" + str(target_build / "lib"), *shlex.split(cache["CMAKE_EXE_LINKER_FLAGS"])]
    subprocess.run([cxx, *compile_flags, "-Os", "-g0", source, *link_flags,
                    *flags("--link-static", "--libs", "core", "irreader", "bitwriter", "--system-libs"),
                    "-o", destination], check=True, cwd=work, env=dict(os.environ, TMPDIR=str(work)))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--dest", type=Path, required=True)
    parser.add_argument("--jobs", type=int, default=2)
    sub = parser.add_subparsers(dest="part", required=True)
    frontend = sub.add_parser("frontend")
    frontend.add_argument("--zig", type=Path, required=True)
    frontend.add_argument("--host", choices=HOST_TARGETS, required=True)
    marker = sub.add_parser("marker")
    marker.add_argument("--llvm-config", type=Path, required=True)
    marker.add_argument("--cxx", default="c++")
    marker.add_argument("--target-build", type=Path, help="configured, built LLVM directory for the Linux execution host")
    marker.add_argument("--llvm-source", type=Path, help="the matching LLVM source directory")
    marker.add_argument("--sysroot", type=Path, help="the target Linux C/C++ development sysroot")
    options = parser.parse_args()
    here = Path(__file__).resolve().parent
    if options.part == "frontend":
        build_frontend(here / "upstream", options.zig.resolve(strict=True),
                       options.dest.resolve(), options.work.resolve(), options.jobs, options.host)
    else:
        build_marker(here / "mark_mte.cpp", options.llvm_config.resolve(strict=True), options.cxx,
                     options.dest.resolve(), options.work.resolve(), target_build=options.target_build,
                     llvm_source=options.llvm_source, sysroot=options.sysroot)
