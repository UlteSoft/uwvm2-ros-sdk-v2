"""Install pinned LDC executables and module sources without running a compiler."""
import json
from pathlib import Path
import re
import runpy


def install(sdk, cache, host, require_host):
    source = Path(__file__).resolve().parent
    fetch = runpy.run_path(str(source.parent / "official_dist.py"))["fetch_archive"]
    recipe = runpy.run_path(str(source / "provision.py"))
    release = recipe["RELEASE"]
    prefix = sdk / "share/toolchains/d"
    native = release["native"].get(host)
    upstream = release["source"]
    modules = fetch(upstream["url"], upstream["sha256"], cache, size=upstream["bytes"])
    unpack_debian = None
    if native is None or native.get("format") == "deb":
        unpack_debian = runpy.run_path(str(sdk / "src/host-tools/xmake/debian.py"))["unpack_package"]
        lock = json.loads((source / "debian-host.json").read_bytes())
        if lock["schema"] != 1:
            raise ValueError("unsupported Debian LDC host package manifest")
        root = prefix / "host-lib"
        root.mkdir(parents=True)
        for package in lock["hosts"][host]:
            archive = fetch(package["url"], package["sha256"], cache, size=package["size"])
            members = {member: record["installed"] for member, record in package["members"].items()}
            if any(not re.fullmatch(r"[A-Za-z0-9_+-]+\.so\.\d+(?:\.\d+)*", name) for name in members.values()):
                raise ValueError("invalid Debian LDC library destination")
            unpack_debian(archive, members, root)
            for record in package["members"].values():
                library = root / record["installed"]
                if recipe["digest"](library) != record["sha256"]:
                    raise ValueError("Debian LDC library differs after extraction: " + library.name)
                require_host(library, host)
    manifest = json.loads((sdk / "bin/packages" / host / "wrd/d.json").read_bytes())
    if "ldc2" not in manifest["packages"] and native is not None:
        executable = fetch(native["url"], native["sha256"], cache, size=native["bytes"])
        recipe["stage_native"](executable, prefix, host, unpack_debian=unpack_debian)
    require_host(prefix / "bin/ldc2", host)
    recipe["stage_source"](modules, prefix)
    source_digest = recipe["digest"](prefix / "source/source.json")
    collector = release.get("memtag_gc_sha256")
    if collector is not None and recipe["digest"](sdk / "libexec/d/wasip1_gc.c") != collector:
        raise ValueError("installed D collector source differs from the release")
    for receipt in (prefix / "lib").glob("*/runtime.json"):
        runtime = json.loads(receipt.read_bytes())
        if runtime["source_sha256"] not in (source_digest, "59545d18505880ef4ac2184db7f3f2596f187a181b5a4ffaa09f90e10d232a62"):
            raise ValueError("D runtime archive was built from different module sources: " + receipt.parent.name)
        if collector is not None and runtime["profile"]["mte"] and runtime.get("memtag_gc_sha256") not in (None, collector):
            raise ValueError("D runtime archive was built from a different WasmMTE collector: " + receipt.parent.name)
