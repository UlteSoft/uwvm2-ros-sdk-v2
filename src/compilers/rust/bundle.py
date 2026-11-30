"""Package and expand the commit-pinned Rust sysroot archives."""
import argparse
from dataclasses import asdict
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tarfile

sys.path.insert(0, str(Path(__file__).resolve().parent))

from profiles import BASELINE_ISA, INDEX, c_library_dir, matrix, profile_dir, rust_target, select

FORMAT = "wros-rust-stdlib-v1"
BUNDLE = "sysroot.tar.xz"
CLOSURE = "sysroot.json"
MAX_LIBRARY = 128 * 1024 * 1024
MAX_TOTAL = 256 * 1024 * 1024
CRATES = {"core", "alloc", "std", "compiler_builtins", "panic_abort", "proc_macro", "test"}


def identity(path):
    with path.open("rb") as stream:
        return {"bytes": path.stat().st_size, "sha256": hashlib.file_digest(stream, "sha256").hexdigest()}


def write_json(path, value):
    staged = path.with_suffix(".pending")
    staged.write_text(json.dumps(value, indent=2, sort_keys=True) + "\n")
    staged.replace(path)


def check_libraries(names, profile):
    crates = set()
    for name in names:
        match = re.fullmatch(r"lib([a-zA-Z0-9_]+)(?:-[a-f0-9]{16})?\.rlib", name)
        if match is None or match[1] in crates:
            raise ValueError("invalid or repeated Rust crate in sysroot: " + name)
        crates.add(match[1])
    expected = CRATES | ({"panic_unwind"} if profile.exceptions == "eh" else set())
    if not expected <= crates or (profile.exceptions == "noeh" and "panic_unwind" in crates):
        raise ValueError("Rust sysroot has incorrect standard or panic libraries")


def index_read(root):
    index = root / INDEX
    if index.is_file():
        value = json.loads(index.read_bytes())
        if value["format"] != FORMAT:
            raise ValueError("unknown Rust sysroot package format")
        return value
    return {"format": FORMAT, "profiles": {}}


def verify_index(root):
    value = index_read(root)
    if set(value["profiles"]) != {p.identity for _, p, _ in matrix() if p is not None}:
        raise ValueError("expected sixteen selectable Rust std profiles")
    return value


def publish(destination, sdk, profile, libraries, work):
    members = sorted(libraries.iterdir())
    check_libraries((item.name for item in members), profile)
    directory = destination / profile_dir(profile)
    directory.mkdir(parents=True, exist_ok=True)
    archive = work / BUNDLE
    with tarfile.open(archive, "w:xz", format=tarfile.USTAR_FORMAT, preset=3) as tar:
        for member in members:
            info = tarfile.TarInfo(member.name)
            info.size = member.stat().st_size
            info.mode = 0o644
            with member.open("rb") as stream:
                tar.addfile(info, stream)
    c = c_library_dir(sdk, profile)
    names = ["libc.a", "crt1-command.o", "libclang_rt.builtins.a"]
    if profile.exceptions == "eh":
        names.extend(("libunwind.a", "libc++abi.a"))
    rustc = subprocess.check_output([sdk / "bin/rustc", "-vV"], text=True)
    closure = {"format": FORMAT, "profile": profile.to_dict(), "rust_target": rust_target(profile),
               "runtime_isa": asdict(BASELINE_ISA),
               "rust_release": next(line[9:] for line in rustc.splitlines() if line.startswith("release: ")),
               "rust_commit": next(line[13:] for line in rustc.splitlines() if line.startswith("commit-hash: ")),
               "archive": identity(archive), "libraries": {p.name: identity(p) for p in members},
               "c_runtime": {name: identity(c / name) for name in names}}
    archive.replace(directory / BUNDLE)
    write_json(directory / CLOSURE, closure)
    index = index_read(destination)
    index["profiles"][profile.identity] = (profile_dir(profile) / CLOSURE).as_posix()
    write_json(destination / INDEX, index)
    print(profile.identity, closure["archive"]["sha256"], flush=True)


def closure(path, profile):
    record = json.loads(path.read_bytes())
    if (record["format"], record["profile"], record["rust_target"]) != (
            FORMAT, profile.to_dict(), rust_target(profile)):
        raise ValueError("Rust sysroot receipt differs from the selected guest profile")
    check_libraries(record["libraries"], profile)
    sizes = [entry["bytes"] for entry in record["libraries"].values()]
    if any(type(size) is not int or not 8 <= size <= MAX_LIBRARY for size in sizes) or sum(sizes) > MAX_TOTAL:
        raise ValueError("Rust sysroot exceeds the declared package limit")
    return record


def install(root, profile):
    folder = root / profile_dir(profile)
    record = closure(folder / CLOSURE, profile)
    archive = folder / BUNDLE
    if identity(archive) != record["archive"]:
        raise ValueError("Rust sysroot archive failed SHA-256 verification")
    for name, expected in record["c_runtime"].items():
        if Path(name).name != name or identity(c_library_dir(root, profile) / name) != expected:
            raise ValueError("Rust sysroot was built against a different WASIp1 C runtime: " + name)
    output = folder / "lib/rustlib" / rust_target(profile) / "lib"
    output.mkdir(parents=True)
    remaining = dict(record["libraries"])
    with tarfile.open(archive, "r:xz") as tar:
        for member in tar:
            expected = remaining.pop(member.name, None)
            if expected is None or not member.isreg() or member.size != expected["bytes"]:
                raise ValueError("unexpected Rust sysroot archive member: " + member.name)
            destination = output / member.name
            with tar.extractfile(member) as stream, destination.open("xb") as target:
                shutil.copyfileobj(stream, target, length=256 * 1024)
            if identity(destination) != expected:
                raise ValueError("Rust library failed SHA-256 verification: " + member.name)
    if remaining:
        raise ValueError("incomplete Rust sysroot archive")
    archive.unlink()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True)
    parser.add_argument("--target", help="expand one locally built sysroot instead of the release matrix")
    for name, default in (("eh", True), ("threads", False), ("mte", None)):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=default)
    args = parser.parse_args()
    if args.target:
        install(args.sdk, select(args.target, eh=args.eh, threads=args.threads, mte=args.mte))
    else:
        verify_index(args.sdk)
        for _, profile, _ in matrix():
            if profile is not None:
                install(args.sdk, profile)


if __name__ == "__main__":
    try:
        main()
    except (KeyError, OSError, ValueError, tarfile.TarError) as error:
        sys.exit(f"Rust sysroot: {error}")
