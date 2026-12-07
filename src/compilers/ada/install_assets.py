"""Install the pinned GNAT LLVM frontend and its Ada declaration files."""

import hashlib
import gzip
import json
import os
from pathlib import PurePosixPath
import runpy
import shutil
import tarfile


PROGRAMS = ("llvm-gcc", "llvm-gnat1", "llvm-gnatbind")


def selected(name):
    """Select the unmodified GNAT host compiler, binder and base target description."""
    return name in {"bin/" + program for program in PROGRAMS} or name == "bin/target.atp"


def members_digest(hashes):
    """Bind regular file names to their expanded SHA-256 values."""
    digest = hashlib.sha256()
    for name, value in sorted(hashes.items()):
        digest.update(name.encode("ascii") + b"\x00" + bytes.fromhex(value))
    return digest.hexdigest()


def install(stage, cache, host, require_host):
    provenance = json.loads((stage / "src/compilers/ada/upstream.json").read_bytes())
    lock = provenance["native"][host]
    fetch = runpy.run_path(str(stage / "src/compilers/official_dist.py"))["fetch_archive"]
    archive = fetch(lock["url"], lock["sha256"], cache, size=lock["size"])
    root = stage / "share/toolchains/ada/adawebpack"
    hashes = {}
    with gzip.open(archive, "rb") as decoded, tarfile.open(fileobj=decoded, mode="r|") as source:
        for member in source:
            path = PurePosixPath(member.name)
            if path.is_absolute() or ".." in path.parts or path.parts[:1] != ("adawebpack",):
                raise ValueError("invalid AdaWebPack archive path")
            name = path.relative_to("adawebpack").as_posix()
            if not selected(name):
                continue
            if not member.isfile() or name in hashes:
                raise ValueError("invalid AdaWebPack compiler member: " + name)
            dest = root / name
            dest.parent.mkdir(parents=True, exist_ok=True)
            with source.extractfile(member) as inp, dest.open("xb") as out:
                shutil.copyfileobj(inp, out, 1 << 20)
            with dest.open("rb") as inp:
                hashes[name] = hashlib.file_digest(inp, "sha256").hexdigest()
            dest.chmod(0o755 if name.removeprefix("bin/") in PROGRAMS else 0o644)
    if len(hashes) != lock["files"] or members_digest(hashes) != lock["expanded_sha256"]:
        raise ValueError("expanded AdaWebPack compiler does not match the release")
    for name in PROGRAMS:
        require_host(root / "bin" / name, host)
    # The upstream executables need libxml2's legacy SONAME. Select its ICU,
    # compression and compiler support libraries from the pinned Debian set.
    hostlib = root.parent / "hostlib"
    hostlib.mkdir()
    packages = json.loads((stage / "src/compilers/ada/host-libraries.json").read_bytes())["hosts"][host]
    required = {"libxml2", "libicu72", "liblzma5", "libzstd1", "zlib1g", "libtinfo6",
                "libstdc++6", "libgcc-s1"}
    unpack = runpy.run_path(str(stage / "src/host-tools/xmake/debian.py"))["unpack_package"]
    for package in packages:
        if package["package"] not in required:
            continue
        required.remove(package["package"])
        deb = fetch(package["url"], package["sha256"], cache, size=package["size"])
        entries = package["members"]
        unpack(deb, {name: item["installed"] for name, item in entries.items()}, hostlib)
        for item in entries.values():
            path = hostlib / item["installed"]
            require_host(path, host)
            with path.open("rb") as inp:
                if hashlib.file_digest(inp, "sha256").hexdigest() != item["sha256"]:
                    raise ValueError("expanded Ada host library differs: " + path.name)
    if required:
        raise ValueError("missing GNAT host dependencies: " + ", ".join(sorted(required)))
    # ALI files refer to these declarations by basename, timestamp and source
    # checksum. Preserve the same deterministic timestamp used by the producer.
    epoch = provenance["runtime_source_date_epoch"]
    for source in (stage / "include/sysroot/ada").iterdir():
        os.utime(source, (epoch, epoch))
    base = stage / "lib/ada"
    checked = {}
    for release in sorted(base.glob("wasm*/runtime.json")):
        info = json.loads(release.read_bytes())
        if info["source_date_epoch"] != epoch:
            raise ValueError("inconsistent GNAT source date in " + str(release))
        table = release.parent / "wasip1.atp"
        if hashlib.sha256(table.read_bytes()).hexdigest() != info["target_table_sha256"]:
            raise ValueError("inconsistent GNAT target table in " + str(release))
        os.utime(table, (epoch, epoch))
        directory = base / "binding" / ("wasm" + str(info["profile"]["address_bits"]))
        for name, expected in info["binding_files"].items():
            if not name.endswith(".ali") or PurePosixPath(name).name != name:
                raise ValueError("invalid GNAT binder input path")
            source = directory / name
            if source not in checked:
                checked[source] = hashlib.sha256(source.read_bytes()).hexdigest()
            if checked[source] != expected:
                raise ValueError("GNAT binding information differs for " + name)
