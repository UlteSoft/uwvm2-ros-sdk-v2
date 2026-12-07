#!/usr/bin/env python3
"""Build the native GNAT storage lowering against the matching WROS LLVM 23 build."""

import argparse
from pathlib import Path
import shlex
import subprocess


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-source", type=Path, required=True, help="LLVM source directory containing include/llvm")
    parser.add_argument("--llvm-build", type=Path, required=True, help="LLVM build with static archives and llvm-config")
    parser.add_argument("--cxx", default="clang++")
    parser.add_argument("--strip", default="strip")
    parser.add_argument("-o", "--output", type=Path, required=True)
    args = parser.parse_args()
    llvm = args.llvm_build.resolve(strict=True)
    config = llvm / "bin/llvm-config"
    def query(*switches):
        return shlex.split(subprocess.check_output([config, *switches], text=True))
    if not query("--version")[0].startswith("23."):
        parser.error("use an LLVM 23 development build")
    components = ["analysis", "irreader", "bitwriter"]
    libs = [llvm / "lib" / name for name in query("--link-static", "--libnames", *components)]
    source = Path(__file__).resolve().with_name("scoped_storage.cpp")
    subprocess.run([args.cxx, "-std=c++17", "-O2", "-DNDEBUG", "-fno-exceptions", "-fno-rtti",
                    "-I" + str(llvm / "include"), "-I" + str(args.llvm_source.resolve(strict=True) / "include"),
                    "-ffunction-sections", "-fdata-sections", source, "-Wl,--gc-sections", "-static",
                    "-o", args.output, *libs, *query("--link-static", "--system-libs", *components)], check=True)
    subprocess.run([args.strip, "--strip-unneeded", args.output], check=True)


if __name__ == "__main__":
    main()
