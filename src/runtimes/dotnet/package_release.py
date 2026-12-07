#!/usr/bin/env python3
"""Publish the modified Mono cross compiler, native wasm64 archives and 64-bit CoreLib."""

import argparse
import hashlib
import json
import lzma
import os
from pathlib import Path
import sys
import tarfile
import tempfile
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parent
SOURCE = ROOT.parents[1]
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(SOURCE / "compilers"))
sys.path.insert(0, str(SOURCE / "compilers/cc/policy"))
from guest_profile import Profile
from build_cross_compiler import required_armhf_glibc
from install_assets import GUEST_ABIS, HOST, HOST_RIDS, MANAGED, NATIVE, NATIVE_LIBS, PROFILES, cross_pack, digest, guest_members, official_name
from package_native import package


def read(path):
    return json.loads(path.read_bytes())


def verify_native(directory, flavor, pin, changed):
    receipt = read(directory / "runtime.json")
    profile = Profile.from_receipt(receipt["profile"])
    if (profile.triple != "wasm64-wasip1" or profile.flavor != flavor
            or receipt["upstream_commit"] != pin["commit"] or receipt["modified_sources"] != changed
            or receipt["gc_suspend"] != "preemptive" or receipt["globalization"] != "invariant"
            or set(receipt["archives"]) != NATIVE_LIBS):
        raise ValueError("unexpected Mono guest receipt in " + str(directory))
    for name, sha in receipt["archives"].items():
        if digest(directory / name) != sha:
            raise ValueError("Mono guest archive differs from receipt: " + name)
    return receipt


def write_guest(work, abi, members):
    archive = work / (abi + ".tar.xz")
    records = {}
    with lzma.open(archive, "wb", preset=4) as encoded:
        with tarfile.open(fileobj=encoded, mode="w|", format=tarfile.USTAR_FORMAT) as tar:
            for name in sorted(guest_members(abi)):
                path = members[name]
                info = tarfile.TarInfo(name)
                info.mode, info.size = 0o644, path.stat().st_size
                with path.open("rb") as source:
                    tar.addfile(info, source)
                records[name] = {"bytes": info.size, "sha256": digest(path)}
    return archive, {"format": "tar.xz", "bytes": archive.stat().st_size, "sha256": digest(archive), "members": records}


def publish(source, root, name):
    target = root / name
    target.parent.mkdir(parents=True, exist_ok=True)
    os.replace(source, target)
    return "bin/packages/" + name


def verify_cross(directory, width, pin, changed, llvm, sysroot):
    """Match the native compiler, measured guest layouts and C sysroot to one build."""
    cross = read(directory / "compiler.json")
    triple = f"wasm{width}-unknown-wasip1"
    layout = directory / (triple + ".h")
    if (cross["triple"] != triple or cross["mono_commit"] != pin["commit"]
            or cross["modified_sources"] != changed or cross["host"] != llvm["host"]
            or cross["llvm_pack_sha256"] != llvm["sha256"] or cross["sysroot_sha256"] != sysroot
            or digest(layout) != cross["layout_sha256"]
            or digest(directory / "mono-aot-cross") != cross["compiler_sha256"]):
        raise ValueError("unexpected Mono cross compiler identity for " + triple)
    offsets = layout.read_text()
    if (f"DECL_SIZE2(gpointer,{width // 8})" not in offsets
            or f"DECL_SIZE2(MonoObject,{width // 4})" not in offsets):
        raise ValueError("unexpected Mono pointer or object width for " + triple)
    return cross


def build(args, work):
    runtime_source = args.runtime_source.resolve(strict=True)
    pin = read(runtime_source / "upstream.json")
    host = args.host
    official_file = official_name(host)
    official = read(ROOT / official_file)
    changed = {item["path"]: item["modified_sha256"] for item in pin["local_source_modifications"]}
    for path, expected in changed.items():
        if digest(runtime_source / "upstream" / path) != expected:
            raise ValueError("source overlay differs from upstream.json: " + path)
    for item in pin["managed_source_modifications"]:
        if digest(runtime_source / "upstream" / item["path"]) != item["modified_sha256"]:
            raise ValueError("managed source overlay differs from upstream.json: " + item["path"])
    members, runtimes = {}, {}
    for directory, flavor in zip((args.plain64, args.adm16, args.mte), PROFILES):
        receipt = verify_native(directory, flavor, pin, changed)
        runtimes[flavor] = receipt
        for name in NATIVE_LIBS | {"runtime.json"}:
            members[f"{NATIVE}/{flavor}/{name}"] = directory / name
    corelib = "System.Private.CoreLib.dll"
    core = read(args.managed / "corelib.json")
    if (core["target"] != "wasm64" or core["source"] != pin["commit"]
            or digest(args.managed / corelib) != core["corelib_sha256"]):
        raise ValueError("unexpected 64-bit CoreLib identity")
    for name in (corelib, "corelib.json"):
        members[f"{MANAGED}/{name}"] = args.managed / name

    llvm = official.get("mono_llvm_sdk") or pin["host_toolchain"][host]["mono_llvm_sdk"]
    cross = verify_cross(args.cross, 64, pin, changed, llvm, runtimes[PROFILES[0]]["sysroot"])
    compilers = {"mono-aot-cross": args.cross}
    if host == "linux-armhf":
        target, = read(args.wasm32_sysroot)["targets"]
        if Profile.from_receipt(target["guest_profile"]) != Profile.for_target("wasm32", "3.0", False, False, "eh"):
            raise ValueError("expected the plain single-threaded wasm32 EH sysroot")
        closure = hashlib.sha256(json.dumps(target, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
        cross32 = verify_cross(args.cross_wasm32, 32, pin, changed, llvm, closure)
        for directory, record in ((args.cross, cross), (args.cross_wasm32, cross32)):
            if required_armhf_glibc(directory / "mono-aot-cross") != record.get("required_glibc"):
                raise ValueError("ARM hard-float host libc requirement differs from the build receipt")
        compilers["mono-aot-cross-wasm32"] = args.cross_wasm32
        official_cross = official["host_llvm_runtime"]
    else:
        official_cross = official["archives"][cross_pack(host)]
    if args.cross_pack.stat().st_size != official_cross["bytes"] or digest(args.cross_pack) != official_cross["sha256"]:
        raise ValueError("unexpected official Mono host package")
    host_libs = {}
    with ZipFile(args.cross_pack) as pack:
        for name in ("libc++.so.1", "libc++abi.so.1"):
            member = official_cross["members"][name]["member"] if host == "linux-armhf" else "tools/" + name
            with pack.open(member) as stream:
                host_libs[name] = hashlib.file_digest(stream, "sha256").hexdigest()

    root = args.output.resolve()
    native_dir = host + "/wrdotnet/"
    packages = {}
    for name, directory in compilers.items():
        native = work / (name + ".tar.xz")
        entry = package(directory / "mono-aot-cross", name, native, host=host)
        native_file = native_dir + name + "-" + entry["compressed_sha256"][:20] + ".tar.xz"
        entry.update(host=host, path=publish(native, root, native_file))
        packages[name] = entry
    guests = {}
    for abi in GUEST_ABIS:
        archive, guest = write_guest(work, abi, members)
        guest_file = f"{abi}/wrdotnet/mono-" + guest["sha256"][:20] + ".tar.xz"
        guest["path"] = publish(archive, root, guest_file)
        guests[abi] = guest
    sources = ("upstream.json", official_file, "install_assets.py", "build_wasip1.py", "ManagedAbi.cs", "command.c",
               "README.md", "README.zh.md", "upstream/src/mono/wasi/runtime/stubs.c")
    release = {
        "schema": 2, "host": host, "platform": "generic",
        "frontends": {"csharp": "wrcs.py", "fsharp": "wrfs.py", "visual-basic": "wrvb.py"},
        "packages": packages, "cross": cross, "cross_libraries": host_libs, "guests": guests,
        "official_sha256": digest(ROOT / official_file), "upstream_sha256": digest(runtime_source / "upstream.json"),
        "install_roots": [*(entry["path"] for entry in guests.values()), "src/compilers/official_dist.py", "src/host-tools/xmake/debian.py",
                          *("src/runtimes/dotnet/" + s for s in sources)],
        "install_map": {"src/xmake": "tools/xmake"},
    }
    if host == "linux-armhf":
        release["cross_wasm32"] = cross32
    manifest = work / "release.json"
    manifest.write_text(json.dumps(release, sort_keys=True, indent=2) + "\n", encoding="utf-8")
    print(publish(manifest, root, native_dir + "release.json"))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for flag in ("plain64", "adm16", "mte", "managed", "cross", "cross-pack"):
        parser.add_argument("--" + flag, type=Path, required=True)
    parser.add_argument("--host", choices=tuple(HOST_RIDS), default=HOST)
    parser.add_argument("--cross-wasm32", type=Path, help="ARM hard-float Mono wasm32 producer directory")
    parser.add_argument("--wasm32-sysroot", type=Path, help="C sysroots.json used by the wasm32 Mono producer")
    parser.add_argument("--runtime-source", type=Path, default=ROOT, help="source checkout used to build the inputs")
    parser.add_argument("--output", type=Path, default=SOURCE.parent / "bin/packages")
    parser.add_argument("--work", type=Path, default=SOURCE.parent / ".tmp")
    args = parser.parse_args()
    if args.host == "linux-armhf" and not (args.cross_wasm32 and args.wasm32_sysroot):
        parser.error("linux-armhf requires --cross-wasm32 and --wasm32-sysroot")
    if args.host != "linux-armhf" and (args.cross_wasm32 or args.wasm32_sysroot):
        parser.error("--cross-wasm32 and --wasm32-sysroot apply to the ARM hard-float host")
    args.work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="dotnet-package-", dir=args.work) as temp:
        build(args, Path(temp))


if __name__ == "__main__":
    main()
