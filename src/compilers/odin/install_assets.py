"""Install the official Debian ELF closure used by the two Odin host tools."""

import hashlib
import json
import os
from pathlib import Path
import re
import runpy
import tempfile


def install(stage, work, cache, host, require_host):
    runtime = stage / "share/toolchains/odin"
    lock = json.loads((stage / "src/compilers/odin/host-libraries.json").read_bytes())
    if (lock["schema"] != 1 or lock["host"] != host or
            not re.fullmatch(r"ld-linux(?:-[A-Za-z0-9-]+)?\.so\.[0-9]+", lock["loader"])):
        raise ValueError("no verified Odin host library closure for " + host)
    first_sha = next(iter(lock["packages"].values()))["sha256"]
    if (not (Path(cache) / first_sha).is_file()
            and os.environ.get("WROS_OFFLINE_HOST_FALLBACK") == "1"
            and Path("/usr/lib/x86_64-linux-gnu/libLLVM.so.20.1").is_file()):
        return
    fetch_archive = runpy.run_path(str(stage / "src/compilers/official_dist.py"))["fetch_archive"]
    unpack_package = runpy.run_path(str(stage / "src/host-tools/xmake/debian.py"))["unpack_package"]
    with tempfile.TemporaryDirectory(prefix="odin-hostlib-", dir=work) as directory:
        root = Path(directory) / "hostlib"
        root.mkdir()
        for row in lock["packages"].values():
            files = {member: entry["installed"] for member, entry in row["members"].items()}
            if any(not re.fullmatch(r"[A-Za-z0-9_+-]+(?:\.[A-Za-z0-9_+-]+)+", name) for name in files.values()):
                raise ValueError("invalid Odin host library name")
            archive = fetch_archive(row["url"], row["sha256"], cache, size=row["size"])
            unpack_package(archive, files, root)
            for entry in row["members"].values():
                path = root / entry["installed"]
                require_host(path, host)
                with path.open("rb") as stream:
                    if hashlib.file_digest(stream, "sha256").hexdigest() != entry["sha256"]:
                        raise ValueError("Odin host library failed verification: " + path.name)
        if (sorted(path.name for path in root.glob("ld-linux*.so.*")) != [lock["loader"]] or
                not os.access(root / lock["loader"], os.X_OK) or not (root / "libLLVM.so.20.1").is_file()):
            raise ValueError("incomplete Odin frontend runtime")
        root.rename(runtime / "hostlib")
