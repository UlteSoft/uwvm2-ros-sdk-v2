"""Install verified prebuilt Go and TinyGo assets into an SDK staging prefix."""
import argparse
import json
import os
from pathlib import Path, PurePosixPath
import re
import runpy
import shutil
import sys
import tarfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from host_package import sha, unpack
from rebuild import apply_runtime
from build_host import HOSTS


def install_stdlib(catalog):
    directory = catalog.parent
    variants = {"go-sysroot": (False, True), "go-sysroot-simd": (True, True),
                "go-sysroot-no-bulk": (False, False), "go-sysroot-simd-no-bulk": (True, False)}
    if catalog.stem not in variants:
        raise ValueError("unknown Go standard library variant: " + catalog.name)
    simd128, bulk_memory = variants[catalog.stem]
    variant = catalog.stem.replace("go-sysroot", "go", 1)
    manifest = json.loads(catalog.read_bytes())
    archive = catalog.with_suffix(".tar.xz")
    if archive.stat().st_size != manifest["compressed_bytes"] or sha(archive) != manifest["compressed_sha256"]:
        raise ValueError("invalid compressed Go standard library: " + str(archive))
    expected = {variant + "/" + name: digest for name, digest in manifest["archives"].items()}
    if (len(expected) > 1000 or variant + "/runtime.a" not in expected or
            any(not re.fullmatch(r"[0-9a-f]{64}", checksum) for checksum in expected.values())):
        raise ValueError("invalid Go standard library catalog")
    profile = {key: manifest[key] for key in ("guest_profile", "archives")}
    if "codegen" in manifest:
        profile["codegen"] = manifest["codegen"]
    if profile.get("codegen", {"simd128": False, "bulk_memory": True}) != {
            "simd128": simd128, "bulk_memory": bulk_memory}:
        raise ValueError("Go standard library code generation settings differ from the catalog name")
    profile_seen = False
    expanded = 0
    with tarfile.open(archive, "r|xz") as stream:
        for member in stream:
            path = PurePosixPath(member.name)
            if (not member.isfile() or member.name != path.as_posix() or ".." in path.parts or
                    path.parts[:1] != (variant,) or member.size < 0):
                raise ValueError("invalid Go archive member: " + member.name)
            expanded += member.size
            if expanded > 512 * (1 << 20):
                raise ValueError("Go standard library exceeds its extraction budget")
            if member.name == variant + "/profile.json":
                if profile_seen or member.size > 1024 * 1024:
                    raise ValueError("invalid embedded Go standard library profile")
                with stream.extractfile(member) as source:
                    if json.load(source) != profile:
                        raise ValueError("Go standard library profile differs from the release catalog")
                profile_seen = True
                continue
            if member.name not in expected or path.suffix != ".a":
                raise ValueError("unexpected Go archive member: " + member.name)
            output = directory / path
            output.parent.mkdir(parents=True, exist_ok=True)
            with stream.extractfile(member) as source, output.open("xb") as target:
                shutil.copyfileobj(source, target, 1 << 20)
            if sha(output) != expected.pop(member.name):
                raise ValueError("Go archive member failed verification: " + member.name)
            output.chmod(0o644)
    if expected or not profile_seen:
        raise ValueError("incomplete Go standard library: " + str(archive))
    (directory / variant / "profile.json").write_text(json.dumps(profile, indent=2) + "\n")
    archive.unlink()


def install_llvm_libraries(sdk, host, cache):
    lock = json.loads((HERE.parent / "tinygo/host-libraries.json").read_bytes())
    if lock["schema"] != 1:
        raise ValueError("unsupported LLVM host library manifest")
    packages = lock["hosts"][host]
    unpack_package = runpy.run_path(str(sdk / "src/host-tools/xmake/debian.py"))["unpack_package"]
    fetch_archive = runpy.run_path(str(sdk / "src/compilers/official_dist.py"))["fetch_archive"]
    root = sdk / "libexec/tinygo/hostlib"
    root.mkdir()
    for row in packages:
        members = {src: item["installed"] for src, item in row["members"].items()}
        if any(not re.fullmatch(r"[A-Za-z0-9_+-]+(?:\.[A-Za-z0-9_+-]+)+", name) for name in members.values()):
            raise ValueError("invalid TinyGo library destination")
        archive = fetch_archive(row["url"], row["sha256"], cache, size=row["size"])
        unpack_package(archive, members, root)
        for entry in row["members"].values():
            name = entry["installed"]
            if sha(root / name) != entry["sha256"]:
                raise ValueError("verified TinyGo library differs after extraction: " + name)


def install(sdk, host, work, cache):
    goroot = sdk / "libexec/go"
    tinyroot = sdk / "libexec/tinygo"
    unpack("go", goroot, work, cache=cache, host=host)
    unpack("tinygo", tinyroot, work, cache=cache, host=host, without_tinygo_binary=True)
    apply_runtime(sdk, "go", goroot)
    apply_runtime(sdk, "tinygo", tinyroot)
    staged = sdk / "share/toolchains/go"
    os.replace(staged / "go", goroot / "bin/go")
    tooldir = goroot / "pkg/tool" / ("linux_" + HOSTS[host]["GOARCH"])
    for tool in ("asm", "compile", "link"):
        os.replace(staged / tool, tooldir / tool)
    (tinyroot / "bin").mkdir(exist_ok=True)
    os.replace(sdk / "share/toolchains/tinygo-llvm/frontend", tinyroot / "bin/tinygo")
    install_llvm_libraries(sdk, host, cache)
    manifests = sorted((sdk / "lib").glob("*/*/go-sysroot*.json"))
    if len(manifests) != 32:
        raise ValueError("expected eight single-threaded Go profiles with four standard library variants each")
    for manifest in manifests:
        install_stdlib(manifest)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("sdk", "work", "cache"):
        parser.add_argument("--" + option, type=Path, required=True)
    parser.add_argument("--host", choices=HOSTS, required=True)
    args = parser.parse_args()
    try:
        install(args.sdk.resolve(), args.host, args.work.resolve(), args.cache.resolve())
    except (OSError, ValueError) as error:
        parser.exit(1, f"{parser.prog}: {error}\n")
