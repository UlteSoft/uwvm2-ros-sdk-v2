#!/usr/bin/env python3
"""Rebuild the two asc host bundles from the pinned source tree on a producer machine."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess


HERE = Path(__file__).resolve().parent
GENERATED = ("dist/asc.js", "dist/assemblyscript.js", "dist/asc.generated.d.ts",
             "dist/assemblyscript.generated.d.ts")
STDLIB = ("std/assembly/index.d.ts", "std/assembly/memory.ts", "std/assembly/rt/stub.ts",
          "std/assembly/rt/stub-object.ts", "std/assembly/rt/index-wros-tagged-stub.ts",
          "std/assembly/rt/wros-tagged-stub.ts")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--work", type=Path, required=True, help="new private producer directory")
    parser.add_argument("--npm-cache", type=Path, required=True)
    parser.add_argument("--node", type=Path, required=True, help="pinned release producer Node.js executable")
    parser.add_argument("--offline", action="store_true")
    parser.add_argument("--update", action="store_true", help="copy build outputs and update their consumer hashes")
    args = parser.parse_args()
    lockfile = HERE / "compiler.json"
    lock = json.loads(lockfile.read_bytes())
    node = args.node.resolve(strict=True)
    if hashlib.sha256(node.read_bytes()).hexdigest() != lock["node"]["binary_sha256"]:
        parser.error("producer Node.js differs from the pinned upstream binary")
    npm = node.parents[1] / "lib/node_modules/npm/bin/npm-cli.js"
    env = dict(os.environ, PATH=str(node.parent) + os.pathsep + os.defpath,
               TMPDIR=str(args.work.resolve()), TZ="UTC", SOURCE_DATE_EPOCH="1767225600",
               npm_config_cache=str(args.npm_cache.resolve()), npm_config_update_notifier="false")
    pkg = args.work.resolve() / "assemblyscript"
    args.work.mkdir(parents=True, exist_ok=False)
    shutil.copytree(HERE / "upstream/assemblyscript", pkg)
    package = pkg / "package.json"
    fields = json.loads(package.read_bytes())
    fields["version"] = lock["upstream"]["assemblyscript"]["version"]
    package.write_text(json.dumps(fields, indent=2) + "\n")
    install = [str(node), str(npm), "ci", "--ignore-scripts", "--no-fund", "--no-audit"]
    subprocess.run(install + (["--offline"] if args.offline else []), cwd=pkg, env=env, check=True)
    subprocess.run([node, "scripts/build.js"], cwd=pkg, env=env, check=True)
    for name in (*GENERATED, *STDLIB):
        key = "assemblyscript/" + name
        digest = hashlib.sha256((pkg / name).read_bytes()).hexdigest()
        if args.update:
            shutil.copyfile(pkg / name, HERE / "compiler" / key)
            lock["files"][key] = digest
        elif digest != lock["files"][key]:
            raise ValueError("rebuild differs from the pinned compiler: " + key)
    if args.update:
        lockfile.write_text(json.dumps(lock, indent=2) + "\n")


if __name__ == "__main__":
    main()
