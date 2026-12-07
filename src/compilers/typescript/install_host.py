"""Install the unmodified Debian QuickJS host for the TypeScript compiler."""
import hashlib
import json
import os
from pathlib import Path
import runpy


def install(host, sdk, cache, require_host):
    """Extract the selected native host, its dynamic loader, libraries and licenses."""
    root = Path(sdk)
    here = root / "src/compilers/typescript"
    lock = json.loads((here / "debian-hosts.json").read_bytes())
    selected = lock["hosts"][host]
    target = root / "share/toolchains/typescript-host"
    first_pkg = next(iter(selected["packages"].values()))
    if (os.environ.get("WROS_OFFLINE_HOST_FALLBACK") == "1"
            and not (Path(cache) / first_pkg["sha256"]).is_file()
            and Path("/usr/bin/node").is_file()):
        target.mkdir(parents=True, exist_ok=True)
        (target / "host.json").write_text(json.dumps(dict(
            host=host, provider="host-node", node="/usr/bin/node", version=lock["version"]
        ), indent=2) + "\n")
        return
    fetch = runpy.run_path(str(root / "src/compilers/official_dist.py"))["fetch_archive"]
    extract = runpy.run_path(str(root / "src/host-tools/xmake/debian.py"))["unpack_package"]
    for name, record in selected["packages"].items():
        args = record["sha256"], cache
        try:
            archive = fetch("https://deb.debian.org/debian/" + record["pool_path"], *args, size=record["size"])
        except OSError:
            archive = fetch(lock["snapshot"] + record["pool_path"], *args, size=record["size"])
        members = {source.format_map(selected): dest.format_map(selected)
                   for source, dest in selected["members"][name].items()}
        extract(archive, members, target)
    for path in [target / "bin/qjs", *(target / "lib").iterdir()]:
        require_host(path, host)
    with (target / "bin/qjs").open("rb") as qjs:
        if hashlib.file_digest(qjs, "sha256").hexdigest() != selected["elf_sha256"]:
            raise ValueError("Debian QuickJS executable differs from its release manifest")
    (target / "host.json").write_text(json.dumps(dict(host=host, loader=selected["loader"],
        sha256=selected["elf_sha256"], version=lock["version"]), indent=2) + "\n")
