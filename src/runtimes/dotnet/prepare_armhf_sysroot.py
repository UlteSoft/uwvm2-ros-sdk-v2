#!/usr/bin/env python3
"""Assemble the Debian 12 development sysroot for the ARM hard-float Mono producer."""

import argparse
import json
import os
from pathlib import Path
import runpy
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parent


def prepare(output, cache):
    """Verify pinned packages and keep absolute Debian library links inside the cross sysroot."""
    if output.exists():
        raise ValueError(f"the output directory already exists: {output}")
    output.parent.mkdir(parents=True, exist_ok=True)
    scratch = output.parent / ".tmp"
    scratch.mkdir(exist_ok=True)
    fetch = runpy.run_path(str(ROOT.parents[1] / "compilers/official_dist.py"))["fetch_archive"]
    records = json.loads((ROOT / "armhf-sysroot.json").read_bytes())["packages"]
    with tempfile.TemporaryDirectory(dir=scratch, prefix="mono-armhf-") as temp:
        work = Path(temp)
        tree = work / "sysroot"
        tree.mkdir()
        env = dict(os.environ, TMPDIR=str(work), TMP=str(work), TEMP=str(work))
        for record in records.values():
            archive = fetch(record["url"], record["sha256"], cache, size=record["bytes"])
            subprocess.run(["dpkg-deb", "--extract", archive, tree], env=env, check=True)
        for link in tree.rglob("*"):
            if link.is_symlink() and (target := link.readlink()).is_absolute():
                resolved = tree / target.relative_to("/")
                if not resolved.exists():
                    raise ValueError(f"missing target {target} of Debian link {link}")
                link.unlink()
                link.symlink_to(os.path.relpath(resolved, link.parent))
        loader = tree / "lib/ld-linux-armhf.so.3"
        if not loader.is_file() or not (tree / "usr/include/stdio.h").is_file():
            raise ValueError("the ARM hard-float libc development sysroot is incomplete")
        tree.rename(output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--cache", type=Path, required=True, help="project-disk content-addressed download cache")
    args = parser.parse_args()
    prepare(args.output.resolve(), args.cache.resolve())
