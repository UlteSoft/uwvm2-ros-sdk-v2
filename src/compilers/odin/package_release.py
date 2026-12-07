#!/usr/bin/env python3
"""Publish the two locally modified Linux Odin executables for a verified source revision."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent))
sys.path.insert(0, str(HERE))
from build_host import PROGRAMS, digest, source_pins
from package_native import INSTALLER, package
from verify_source import verify


def publish(toolchain, revision, output):
    if not re.fullmatch(r"[0-9a-f]{40}", revision):
        raise ValueError("pass the full SDK source commit that produced the host tools")
    pins = source_pins()
    for name, checksum in pins.items():
        data = subprocess.check_output(["git", "-C", ROOT, "show", revision + ":src/compilers/odin/" + name])
        if hashlib.sha256(data).hexdigest() != checksum:
            raise ValueError("source revision differs from the host producer: " + name)
    upstream = verify()
    build = json.loads((toolchain / "build.json").read_bytes())
    if (build["host"] not in INSTALLER["HOSTS"] or build["frontend_link"] != "shared" or
            build["odin_commit"] != upstream["commit"] or build["frontend_llvm"] != upstream["host_llvm"] or
            build["marker_llvm"] != upstream["marker_llvm"] or build["sources"] != pins or
            set(build["programs"]) != set(PROGRAMS)):
        raise ValueError("the Odin build receipt does not match the pinned frontend and LLVM providers")
    location = Path(build["host"], "wrodin")
    directory = output / location
    directory.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix=".odin-release-", dir=directory) as temp:
        work = Path(temp)
        release = dict(schema=1, host=build["host"], source=revision, packages={})
        for name in PROGRAMS:
            binary = toolchain / "bin" / name
            if digest(binary) != build["programs"][name]:
                raise ValueError("Odin executable differs from its build receipt: " + name)
            archive = work / (name + ".tar.xz")
            record = package(binary, name, archive, host=build["host"])
            path = location / (name + "-" + record["compressed_sha256"][:20] + ".tar.xz")
            target = output / path
            if target.exists():
                if digest(target) != record["compressed_sha256"]:
                    raise ValueError("conflicting existing native archive: " + str(target))
            else:
                archive.replace(target)
            release["packages"][name] = dict(record, host=build["host"], path="bin/packages/" + path.as_posix())
        manifest = work / "release.json"
        manifest.write_text(json.dumps(release, indent=2) + "\n")
        os.replace(manifest, directory / manifest.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--toolchain", type=Path, required=True)
    parser.add_argument("--source-revision", required=True)
    parser.add_argument("--output", type=Path, default=ROOT / "bin/packages")
    args = parser.parse_args()
    publish(args.toolchain, args.source_revision, args.output)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        sys.exit(f"package_release: {error}")
