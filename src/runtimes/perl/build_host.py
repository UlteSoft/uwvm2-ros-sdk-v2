"""Build the release-matched native Perl tools used while cross-compiling the interpreter."""

import argparse
import hashlib
import json
import os
import shutil
import subprocess
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent


def verify_source(component="upstream"):
    """Verify upstream Git identities and every explicitly recorded WROS change."""
    inventory = HERE / (component + ".git-blobs")
    release = json.loads((HERE / (component + ".json")).read_bytes())
    if hashlib.sha256(inventory.read_bytes()).hexdigest() != release["git_blobs_sha256"]:
        raise ValueError("Perl source inventory differs from upstream.json")
    root = HERE / component
    changes = {item["path"]: item for item in release["local_changes"]}
    seen = set()
    for line in inventory.read_text(encoding="utf-8").splitlines():
        header, name = line.split("\t", 1)
        mode, expected = header.split()
        path = root / name
        if path.is_symlink() or not path.is_file() or not path.resolve().is_relative_to(root):
            raise ValueError("missing upstream Perl file: " + name)
        size = path.stat().st_size
        digest = hashlib.sha1(f"blob {size}\0".encode())
        with path.open("rb") as source:
            while block := source.read(1 << 20):
                digest.update(block)
        change = changes.pop(name, None)
        if change is not None:
            if change["upstream_git_blob"] != expected:
                raise ValueError("unexpected upstream base for local change: " + name)
            expected = change["git_blob"]
        if name in seen or digest.hexdigest() != expected or bool(path.stat().st_mode & 0o111) != (mode == "100755"):
            raise ValueError("upstream Perl input differs: " + name)
        seen.add(name)
    if changes or len(seen) != release["retained_files"] or seen != {p.relative_to(root).as_posix() for p in root.rglob("*") if p.is_file()}:
        raise ValueError("Perl source inventory is incomplete")
    return release


def build_host(output, jobs):
    """Produce miniperl and its table generator for use on the build host."""
    release = verify_source()
    output = output.resolve()
    if output.exists() or jobs < 1:
        raise ValueError("provide a new output directory and a positive job count")
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix=".perl-host-", dir=output.parent) as directory:
        work = Path(directory)
        source = work / "source"
        shutil.copytree(HERE / "upstream", source)
        env = dict(os.environ, TMPDIR=str(work), TMP=str(work), TEMP=str(work), LC_ALL="C")
        subprocess.run(["sh", "Configure", "-des", "-Dprefix=" + str(work / "prefix"),
                        "-Dman1dir=none", "-Dman3dir=none", "-Uusethreads", "-Uuseshrplib",
                        "-Doptimize=-O2"], cwd=source, env=env, check=True)
        subprocess.run(["make", "-j" + str(jobs), "miniperl", "generate_uudmap"], cwd=source, env=env, check=True)
        stage = work / "host"
        stage.mkdir()
        hashes = {}
        for name in ("miniperl", "generate_uudmap"):
            path = stage / name
            shutil.copy2(source / name, path)
            with path.open("rb") as file:
                hashes[name] = hashlib.file_digest(file, "sha256").hexdigest()
        (stage / "source.json").write_text(json.dumps({"commit": release["commit"], "files": hashes}, indent=2) + "\n")
        stage.rename(output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--jobs", type=int, default=1)
    args = parser.parse_args()
    build_host(args.output, args.jobs)
