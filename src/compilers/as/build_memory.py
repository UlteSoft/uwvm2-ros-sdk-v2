#!/usr/bin/env python3
"""Producer-only native build of the AssemblyScript memory backend for a Linux host ABI."""
import argparse
import hashlib
import json
from pathlib import Path
import runpy
import shutil
import subprocess

HERE = Path(__file__).resolve().parent
HOSTS = {"linux-x86_64": ("x86_64", "x86_64-linux-gnu"), "linux-i686": ("i686", "i686-linux-gnu"),
         "linux-aarch64": ("aarch64", "aarch64-linux-gnu"), "linux-arm": ("arm", "arm-linux-gnueabi"),
         "linux-armhf": ("arm", "arm-linux-gnueabihf")}


def hash_file(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def source_inputs():
    """Verify the checked-in Binaryen closure before configuring CMake."""
    root = HERE.parent / "binaryen"
    source = root / "upstream"
    upstream = json.loads((root / "UPSTREAM.json").read_bytes())
    lock = json.loads((HERE / "UPSTREAM.json").read_bytes())["memory_backend"]
    for name, digest in lock["binaryen_inventory"].items():
        if hash_file(root / name) != digest:
            raise ValueError("unexpected SDK Binaryen source inventory: " + name)
    files = {}
    for line in (root / "upstream.sha256").read_text().splitlines():
        original, name = line.split("  ", 1)
        change = upstream["local_modifications"].get(name)
        if change and change["upstream_sha256"] != original:
            raise ValueError("unexpected upstream Binaryen file: " + name)
        files[name] = change["modified_sha256"] if change else original
    files.update(upstream["added_files"])
    actual = {str(path.relative_to(source)) for path in source.rglob("*") if path.is_file()}
    if actual != set(files):
        raise ValueError("the Binaryen source tree differs from its file inventory")
    for name, digest in files.items():
        if hash_file(source / name) != digest:
            raise ValueError("unexpected Binaryen file: " + name)
    return upstream["commit"]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", choices=HOSTS, required=True)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--cc", help="C compiler matching the selected Linux ABI")
    parser.add_argument("--cxx", help="C++20 compiler matching the selected Linux ABI")
    parser.add_argument("--clang-target", help="Clang target triple when using a single cross compiler")
    parser.add_argument("--sysroot", type=Path, help="Linux development sysroot for the host executable")
    parser.add_argument("--jobs", type=int, default=2)
    parser.add_argument("--configure-only", action="store_true")
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    commit = source_inputs()
    machine, triple = HOSTS[args.host]
    cc, cxx = args.cc or triple + "-gcc", args.cxx or triple + "-g++"
    ninja = shutil.which("ninja")
    if not ninja:
        parser.error("Ninja is required on the build host")
    settings = ["-DCMAKE_MAKE_PROGRAM=" + ninja, "-DCMAKE_FIND_ROOT_PATH_MODE_PROGRAM=NEVER"]
    if args.sysroot:
        sysroot = args.sysroot.resolve(strict=True)
        settings.append("-DCMAKE_SYSROOT=" + str(sysroot))
    if args.clang_target:
        # CMake can otherwise find the target machine's ar inside its sysroot.
        # Both tools run on the producer, including when every input is ARM ELF.
        for option, tool in (("AR", "llvm-ar"), ("RANLIB", "llvm-ranlib")):
            executable = shutil.which(tool)
            if not executable:
                parser.error(f"the build host needs {tool} on PATH for a Clang cross build")
            settings.append(f"-DCMAKE_{option}={executable}")
        if not args.sysroot:
            parser.error("--clang-target requires the target Linux development --sysroot")
        for lang in ("C", "CXX"):
            settings.extend((f"-DCMAKE_{lang}_COMPILER_TARGET={args.clang_target}",
                             f"-DCMAKE_{lang}_COMPILER_EXTERNAL_TOOLCHAIN={sysroot / 'usr'}"))
        settings.append("-DCMAKE_EXE_LINKER_FLAGS=-fuse-ld=lld")
    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    subprocess.run(["cmake", "-G", "Ninja", "-S", str(HERE), "-B", str(work),
                    "-DCMAKE_SYSTEM_NAME=Linux", "-DCMAKE_SYSTEM_PROCESSOR=" + machine,
                    "-DCMAKE_BUILD_TYPE=Release", "-DCMAKE_C_COMPILER=" + cc,
                    "-DCMAKE_CXX_COMPILER=" + cxx, *settings], check=True)
    if args.configure_only:
        return
    subprocess.run(["cmake", "--build", str(work), "--target", "wras-memory",
                    "--parallel", str(args.jobs)], check=True)
    executable = work / "wras-memory"
    sdk = HERE.parents[2]
    runpy.run_path(str(sdk / "install/install.py"))["require_host"](executable, args.host)
    segments = subprocess.check_output(["readelf", "-lW", executable], text=True)
    dynamic = subprocess.check_output(["readelf", "-dW", executable], text=True)
    if any(line.lstrip().startswith("INTERP ") for line in segments.splitlines()) or "(NEEDED)" in dynamic:
        raise ValueError("the published AssemblyScript memory backend must be a standalone executable")
    version = subprocess.check_output([cxx, "--version"], text=True).splitlines()[0]
    receipt = dict(host=args.host, binaryen=commit, source_sha256=hash_file(HERE / "memory.cpp"),
                   cmake_sha256=hash_file(HERE / "CMakeLists.txt"), compiler=version,
                   clang_target=args.clang_target, static=True,
                   binaryen_manifest_sha256=hash_file(HERE.parent / "binaryen/UPSTREAM.json"),
                   bytes=executable.stat().st_size, sha256=hash_file(executable))
    (work / "wras-memory.json").write_text(json.dumps(receipt, indent=2) + "\n")


if __name__ == "__main__":
    main()
