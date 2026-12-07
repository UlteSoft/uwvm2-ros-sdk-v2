#!/usr/bin/env python3
"""Stage the 16 WASIp1 Ada archives and their checked, width-specific binder inputs."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import tempfile


def checked_copy(source, destination, expected):
    with source.open("rb") as stream:
        checksum = hashlib.file_digest(stream, "sha256").hexdigest()
    if checksum != expected:
        raise ValueError("unexpected producer output: " + str(source))
    shutil.copyfile(source, destination)


def stage(products, destination):
    profiles = sorted(products.glob("*/runtime.json"))
    expected = {(width, adm, tagged, threads, eh)
                for width, adm, tagged in ((32, 0, False), (64, 0, False), (64, 16, False), (64, 16, True))
                for threads in (False, True) for eh in ("eh", "noeh")}
    binding = {}
    destination.parent.mkdir(parents=True, exist_ok=True)
    if destination.exists():
        raise ValueError("release destination already exists")
    with tempfile.TemporaryDirectory(dir=destination.parent, prefix=".ada-release-") as temporary:
        root = Path(temporary) / "ada"
        for record in profiles:
            info = json.loads(record.read_bytes())
            profile = info["profile"]
            key = tuple(profile[k] for k in ("address_bits", "adm_bits", "mte", "threads", "exceptions"))
            expected.remove(key)
            src = record.parent
            out = root / src.name
            (out / "adalib").mkdir(parents=True)
            checked_copy(src / "adalib/libgnat.a", out / "adalib/libgnat.a", info["sha256"])
            checked_copy(src / "wasip1.atp", out / "wasip1.atp", info["target_table_sha256"])
            shutil.copyfile(record, out / "runtime.json")
            width = profile["address_bits"]
            common = root / "binding" / f"wasm{width}"
            manifests = info["binding_files"]
            if width not in binding:
                common.mkdir(parents=True)
                for name, sha in manifests.items():
                    if Path(name).name != name or not name.endswith(".ali"):
                        raise ValueError("unexpected binder input: " + name)
                    checked_copy(src / "adalib" / name, common / name, sha)
                binding[width] = manifests
            elif binding[width] != manifests:
                raise ValueError("inconsistent GNAT binding inputs at the same pointer width")
        if expected:
            raise ValueError("missing GNAT runtime profiles: " + str(sorted(expected)))
        os.rename(root, destination)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("products", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    stage(args.products, args.destination)
