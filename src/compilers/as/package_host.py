"""Publish the verified AssemblyScript backend and optional Debian resource locator."""
import argparse
import hashlib
import json
from pathlib import Path
import sys


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from package_native import package


def digest(path):
    with path.open("rb") as data:
        return hashlib.file_digest(data, "sha256").hexdigest()


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--host", required=True, choices=("linux-x86_64", "linux-i686", "linux-aarch64", "linux-arm", "linux-armhf"))
    cli.add_argument("--build", type=Path, required=True, help="completed build_memory.py directory")
    cli.add_argument("--builtin-locator", type=Path, help="build_builtins.py output for Debian Node")
    cli.add_argument("--output", type=Path, required=True, help="SDK bin/packages/<host>/wras directory or a staging equivalent")
    args = cli.parse_args()
    needs_locator = args.host in ("linux-i686", "linux-arm")
    if bool(args.builtin_locator) != needs_locator:
        cli.error("i686 and soft-float ARM require a prebuilt Node resource locator")
    backend = args.build / "wras-memory"
    producer = json.loads((args.build / "wras-memory.json").read_bytes())
    if (producer["host"] != args.host or producer["static"] is not True
            or producer["sha256"] != digest(backend) or producer["bytes"] != backend.stat().st_size
            or producer["source_sha256"] != digest(HERE / "memory.cpp")
            or producer["cmake_sha256"] != digest(HERE / "CMakeLists.txt")
            or producer["binaryen_manifest_sha256"] != digest(HERE.parent / "binaryen/UPSTREAM.json")):
        raise ValueError("the native backend does not match its producer receipt")
    programs = {"wras-memory": backend}
    if needs_locator:
        programs["wras-node-builtins"] = args.builtin_locator
    args.output.mkdir(parents=True, exist_ok=True)
    packages = {}
    for name, elf in programs.items():
        archive = args.output / (name + ".tar.xz")
        metadata = package(elf, name, archive, host=args.host)
        metadata["path"] = f"bin/packages/{args.host}/wras/{archive.name}"
        packages[name] = metadata
    receipt = dict(schema=1, host=args.host, producer=producer, packages=packages)
    if needs_locator:
        receipt["locator_source_sha256"] = digest(HERE.parent / "node/debian_builtins.c")
    (args.output / "release.json").write_text(json.dumps(receipt, indent=2) + "\n")


if __name__ == "__main__":
    main()
