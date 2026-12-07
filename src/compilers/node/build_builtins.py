"""Build the private Debian builtin locator for a 32-bit AssemblyScript host."""
import argparse
from pathlib import Path
import subprocess


HERE = Path(__file__).resolve().parent
TARGETS = {"linux-i686": "i686-linux-gnu", "linux-arm": "armv7-linux-gnueabi"}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", required=True, choices=TARGETS)
    parser.add_argument("--cc", type=Path, required=True)
    parser.add_argument("--sysroot", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    sysroot = args.sysroot.resolve(strict=True)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    command = [str(args.cc), "--target=" + TARGETS[args.host], "--sysroot=" + str(sysroot),
               "--gcc-toolchain=" + str(sysroot / "usr"), "-fuse-ld=lld", "-std=c11", "-O2",
               "-fPIC", "-fvisibility=hidden", "-Wall", "-Wextra", "-Werror", "-shared",
               "-Wl,-z,relro,-z,now,-z,defs", "-Wl,-soname,wras-node-builtins",
               "-I" + str(HERE / "upstream/deps/uv/include"),
               str(HERE / "debian_builtins.c"), "-ldl", "-o", str(args.output)]
    subprocess.run(command, check=True)


if __name__ == "__main__":
    main()
