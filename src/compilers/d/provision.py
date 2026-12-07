"""Stage the verified upstream LDC inputs into an SDK's D toolchain prefix."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import shutil
import subprocess
import tarfile
import tempfile


ROOT = Path(__file__).resolve().parent
RELEASE = json.loads((ROOT / "release.json").read_bytes())
RUNTIME_FILES = ("runtime/druntime/src/", "runtime/phobos/etc/", "runtime/phobos/std/")
LICENSES = ("LICENSE", "runtime/phobos/LICENSE_1_0.txt")


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def verify(archive, pinned):
    if archive.stat().st_size != pinned["bytes"] or digest(archive) != pinned["sha256"]:
        raise ValueError("archive differs from the pin for " + pinned["url"])


def extract_file(archive, member, destination):
    if not member.isfile():
        raise ValueError("expected a regular release archive member: " + member.name)
    destination.parent.mkdir(parents=True, exist_ok=True)
    with archive.extractfile(member) as src, destination.open("xb") as dst:
        shutil.copyfileobj(src, dst)


def stage_source(archive, prefix):
    pinned = RELEASE["source"]
    verify(archive, pinned)
    overlays = pinned["overlays"]
    provenance = {"release": RELEASE["version"], "upstream_source": pinned["sha256"],
                  "overlays": {path: entry["sdk_sha256"] for path, entry in overlays.items()}}
    installed = prefix / "source"
    if installed.exists():
        if json.loads((installed / "source.json").read_bytes()) != provenance:
            raise ValueError("existing D source closure differs from the pinned input")
        return
    with tempfile.TemporaryDirectory(dir=prefix, prefix="d-source-") as temporary:
        source = Path(temporary) / "source"
        source.mkdir()
        with tarfile.open(archive, "r|gz") as stream:
            for member in stream:
                root, _, relative = member.name.partition("/")
                if (root != pinned["top_level"] or member.isdir() or not relative or
                        not (relative in LICENSES or relative.startswith(RUNTIME_FILES))):
                    continue
                name = PurePosixPath(relative)
                if name.is_absolute() or ".." in name.parts or name.as_posix() != relative:
                    raise ValueError("invalid source archive member: " + relative)
                extract_file(stream, member, source / name)
        for name in (*LICENSES, "runtime/druntime/src/object.d", "runtime/phobos/std/stdio.d"):
            if not (source / name).is_file():
                raise ValueError("incomplete LDC source archive: " + name)
        for path, entry in overlays.items():
            overlay = ROOT / entry.get("source_path", "overlays/" + path)
            upstream = source / path
            if digest(upstream) != entry["upstream_sha256"] or digest(overlay) != entry["sdk_sha256"]:
                raise ValueError("LDC source overlay differs from its pin: " + path)
            shutil.copyfile(overlay, upstream)
        (source / "source.json").write_text(json.dumps(provenance, sort_keys=True, indent=2) + "\n")
        source.rename(installed)


def stage_native(archive, prefix, host, *, unpack_debian=None):
    pinned = RELEASE["native"][host]
    verify(archive, pinned)
    with tempfile.TemporaryDirectory(dir=prefix, prefix="ldc-native-") as temporary:
        ldc = Path(temporary) / "ldc2"
        if pinned.get("format") == "deb" and unpack_debian is not None:
            unpack_debian(archive, {pinned["member"].removeprefix("./"): "ldc2"}, ldc.parent)
        elif pinned.get("format") == "deb":
            command = ["dpkg-deb", "--fsys-tarfile", archive]
            with subprocess.Popen(command, stdout=subprocess.PIPE) as package:
                try:
                    with tarfile.open(fileobj=package.stdout, mode="r|") as stream:
                        stage_member(stream, pinned["member"], ldc)
                    while package.stdout.read(1 << 20):
                        pass
                finally:
                    package.stdout.close()
                if package.wait() != 0:
                    raise subprocess.CalledProcessError(package.returncode, command)
        else:
            with tarfile.open(archive, "r|xz") as stream:
                stage_member(stream, pinned["member"], ldc)
        if not ldc.is_file() or ("member_sha256" in pinned and digest(ldc) != pinned["member_sha256"]):
            raise ValueError("LDC executable differs from the pinned archive member")
        ldc.chmod(0o755)
        destination = prefix / "bin/ldc2"
        destination.parent.mkdir(parents=True, exist_ok=True)
        ldc.replace(destination)


def stage_member(stream, name, destination):
    for member in stream:
        if member.name == name:
            extract_file(stream, member, destination)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--prefix", type=Path, required=True)
    parser.add_argument("--source-archive", type=Path, required=True)
    parser.add_argument("--host", choices=RELEASE["native"])
    parser.add_argument("--host-archive", type=Path)
    args = parser.parse_args()
    if bool(args.host) != bool(args.host_archive):
        parser.error("--host and --host-archive must be provided together")
    try:
        args.prefix.mkdir(parents=True, exist_ok=True)
        stage_source(args.source_archive, args.prefix)
        if args.host:
            stage_native(args.host_archive, args.prefix, args.host)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"D toolchain setup: {error}\n")


if __name__ == "__main__":
    main()
