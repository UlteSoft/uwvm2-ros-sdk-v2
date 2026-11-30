#!/usr/bin/env python3
"""Build the SDK's Nim frontend from its source and a Nim 2.2.4 bootstrap."""

import argparse
from pathlib import Path
import subprocess


CPUS = {
    "linux-x86_64": "amd64",
    "linux-i686": "i386",
    "linux-aarch64": "arm64",
    "linux-arm": "arm",
    "linux-armhf": "arm",
}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--nim", required=True, type=Path, help="Nim 2.2.4 bootstrap compiler")
    parser.add_argument("--host", required=True, choices=CPUS)
    parser.add_argument("--cc", required=True, type=Path,
                        help="Clang executable or cross-toolchain launcher for the selected host ABI")
    parser.add_argument("--work", required=True, type=Path)
    parser.add_argument("--jobs", type=int, default=2)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")

    bootstrap = args.nim.resolve(strict=True)
    compiler = args.cc.resolve(strict=True)
    version = subprocess.check_output([bootstrap, "--version"], text=True).splitlines()[0].split()
    if version[:4] != ["Nim", "Compiler", "Version", "2.2.4"]:
        parser.error("the source build requires a Nim 2.2.4 bootstrap")
    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    source = Path(__file__).resolve().parent / "upstream"
    subprocess.run([bootstrap, "c", "--skipUserCfg", "--skipParentCfg", "--threads:off",
                    "-d:release", "-d:leanCompiler", "-d:nimcore", "--os:linux",
                    "--cpu:" + CPUS[args.host], "--cc:clang", "--clang.exe:" + str(compiler),
                    "--clang.linkerexe:" + str(compiler), "--parallelBuild:" + str(args.jobs),
                    "--lib:" + str(source / "lib"), "--nimcache:" + str(work / "cache"),
                    "--out:" + str(work / "wrnim-lower"), source / "compiler/wrnim_lower.nim"],
                   cwd=work, check=True)


if __name__ == "__main__":
    main()
