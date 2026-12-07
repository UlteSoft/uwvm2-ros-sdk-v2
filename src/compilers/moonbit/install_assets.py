"""Download and unpack the pinned upstream MoonBit tools without running them."""

import json
from pathlib import PurePosixPath
import runpy
import shutil
import tarfile


def extract(archive, directory, wanted):
    directory.mkdir(parents=True, exist_ok=True)
    with tarfile.open(archive, "r:*") as tape:
        for entry in tape:
            name = PurePosixPath(entry.name)
            if entry.isdir() or not wanted(name):
                continue
            if name.name == "README.md" and entry.issym() and entry.linkname == "README.mbt.md":
                # Core includes these documentation aliases alongside the real files.
                continue
            if name.is_absolute() or ".." in name.parts or not entry.isfile():
                raise ValueError(f"invalid MoonBit archive member: {entry.name}")
            target = directory / name
            target.parent.mkdir(parents=True, exist_ok=True)
            with tape.extractfile(entry) as source, target.open("xb") as dest:
                shutil.copyfileobj(source, dest)


def install(stage, cache, host, check_file, check_host):
    origin = runpy.run_path(str(stage / "src/compilers/official_dist.py"))
    fetch = origin["fetch_archive"]
    tool = stage / "share/toolchains/moonbit"
    release = json.loads((tool / "release.json").read_bytes())
    native = release["hosts"][host]
    if set(native["programs"]) != {"moon", "moonc"}:
        raise ValueError("incomplete MoonBit executable list")
    for item in (release["core"], native):
        if not item["url"].startswith("https://cli.moonbitlang.com/"):
            raise ValueError("invalid MoonBit upstream distribution URL")
    upstream = fetch(native["url"], native["sha256"], cache, size=native["bytes"])
    extract(upstream, tool, lambda path: path.parts[:1] == ("include",)
            or path.parts[:2] == ("lib", "runtime") or path.as_posix() in ("bin/moon", "bin/moonc"))
    for name, program in native["programs"].items():
        path = tool / "bin" / name
        if not check_file(path, program["bytes"], program["sha256"]):
            raise ValueError("the MoonBit executable does not match its release digest")
        check_host(path, host)
        path.chmod(0o755)
    item = release["core"]
    core = fetch(item["url"], item["sha256"], cache, size=item["bytes"])
    extract(core, tool / "lib", lambda path: path.parts[:1] == ("core",) and "_build" not in path.parts)
    bundle = tool / "core-native.tar.xz"
    item = release["bundle"]
    if not check_file(bundle, item["bytes"], item["sha256"]):
        raise ValueError("the MoonBit native core bundle does not match its release digest")
    extract(bundle, tool / "lib/core/_build/native/release/bundle", lambda path: path.suffix in (".core", ".mi"))
    bundle.unlink()
