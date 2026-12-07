"""Install the verified official Embedded Swift host and module files."""

import json
import os
from collections import defaultdict
from pathlib import Path, PurePosixPath
import posixpath
import runpy
import shutil
import tarfile


def unpack_toolchain(archive, installed):
    """Copy the official compiler and its selected resource trees from a Swift distribution."""
    members = {}
    children = defaultdict(list)
    with tarfile.open(archive, "r|gz") as source:
        for member in source:
            name = PurePosixPath(member.name)
            if not name.parts:
                continue
            if name.is_absolute() or ".." in name.parts or name in members:
                raise ValueError(f"invalid Swift archive member: {member.name}")
            members[name] = member
            children[name.parent].append(name)
    distribution, = {path.parts[0] for path in members}

    def resolve(path):
        seen = set()
        while path not in seen:
            if path.is_absolute() or path.parts[:1] != (distribution,):
                raise ValueError(f"Swift link leaves the distribution: {path}")
            seen.add(path)
            for index in range(1, len(path.parts) + 1):
                prefix = PurePosixPath(*path.parts[:index])
                item = members.get(prefix)
                if item is None or not (item.issym() or item.islnk()):
                    continue
                base = prefix.parent if item.issym() else PurePosixPath()
                reference = base / item.linkname
                path = PurePosixPath(posixpath.normpath(reference.joinpath(*path.parts[index:])))
                break
            else:
                if path not in members:
                    raise ValueError(f"missing Swift resource: {path}")
                return path
        raise ValueError(f"cyclic Swift archive link: {path}")

    outputs = defaultdict(list)

    def select(path, target, parents):
        actual = resolve(path)
        member = members[actual]
        if member.isfile():
            outputs[actual].append(target)
        elif member.isdir() and actual not in parents:
            target.mkdir(parents=True, exist_ok=True)
            for child in children[actual]:
                select(child, target / child.name, parents | {actual})
        else:
            raise ValueError(f"unsupported Swift resource: {path}")

    for name in ("bin/swift-driver", "bin/swift-frontend", "lib/swift/embedded",
                 "lib/swift/linux", "lib/swift/host", "lib/swift/clang", "lib/swift/shims"):
        select(PurePosixPath(distribution, "usr", name), installed / name, set())
    with tarfile.open(archive, "r|gz") as source:
        for member in source:
            targets = outputs.pop(PurePosixPath(member.name), None)
            if targets is None:
                continue
            primary, *aliases = targets
            primary.parent.mkdir(parents=True, exist_ok=True)
            with source.extractfile(member) as content, primary.open("xb") as output:
                shutil.copyfileobj(content, output, 1024 * 1024)
            primary.chmod(member.mode & 0o777)
            for alias in aliases:
                alias.parent.mkdir(parents=True, exist_ok=True)
                os.link(primary, alias)
    if outputs:
        raise ValueError("Swift distribution changed while extracting its resources")


def install(stage, work, cache, host, require_host):
    provenance = json.loads((stage / "src/compilers/swift/upstream.json").read_bytes())
    native = provenance["native"][host]
    fetch = runpy.run_path(str(stage / "src/compilers/official_dist.py"))["fetch_archive"]
    archive = fetch(native["url"], native["sha256"], cache, size=native["size"])
    installed = stage / "share/toolchains/swift/usr"
    unpack_toolchain(archive, installed)
    for name in ("swift-driver", "swift-frontend"):
        require_host(installed / "bin" / name, host)
    # The Swift driver selects its mode using argv[0]. Preserve the official
    # swiftc name with a hard link in the installed file inventory.
    os.link(installed / "bin/swift-driver", installed / "bin/swiftc")
