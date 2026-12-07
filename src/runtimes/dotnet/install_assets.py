"""Install the authenticated Mono and .NET distributions into a new SDK selection."""

import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import runpy
import shutil
import tarfile
from zipfile import ZipFile


HOST = "linux-x86_64"
HOST_RIDS = {"linux-x86_64": "linux-x64", "linux-aarch64": "linux-arm64", "linux-armhf": "linux-arm"}
SDK_VERSION = "10.0.404"
VERSION = "10.0.15"
RUNTIME = "Microsoft.NETCore.App.Runtime.Mono.wasi-wasm"
WASI = "Microsoft.NET.Runtime.WebAssembly.Wasi.Sdk"
ILLINK = "Microsoft.NET.ILLink.Tasks"
PROFILES = ("core3.0-eh-nomte", "core3.0-eh-nomte-adm16", "core3.0-eh-mte-adm16")
GUEST_ABIS = {"wasm64-wasip1": PROFILES[:1], "wasm64_adm16-wasip1": PROFILES[1:]}
NATIVE = "lib/dotnet/wasm64-wasip1"
MANAGED = "lib/dotnet/managed64"
NATIVE_LIBS = {
    "libmonosgen-2.0.a", "libmono-ee-interp.a", "libmono-wasm-nosimd.a", "libmono-wasm-eh-wasm.a",
    "libmono-icall-table.a", "libmono-component-debugger-stub-static.a",
    "libmono-component-diagnostics_tracing-stub-static.a", "libmono-component-hot_reload-stub-static.a",
    "libmono-component-marshal-ilgen-stub-static.a", "libSystem.Native.a",
    "libSystem.IO.Compression.Native.a", "libz.a", "libbrotlicommon.a", "libbrotlidec.a", "libbrotlienc.a",
}


def cross_pack(host):
    return f"Microsoft.NETCore.App.Runtime.AOT.{HOST_RIDS[host]}.Cross.wasi-wasm"


def official_name(host):
    return {"linux-x86_64": "official.json", "linux-aarch64": "official-aarch64.json",
            "linux-armhf": "official-armhf.json"}[host]


def host_tools(sdk, host):
    """Locate the host ELF dependencies and wasm32 compiler for the selected distribution."""
    if host == "linux-armhf":
        directory = sdk.parent / "bin"
        return directory, directory / "mono-aot-cross-wasm32"
    directory = sdk / "packs" / cross_pack(host) / VERSION / "tools"
    return directory, directory / "mono-aot-cross"


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def guest_members(abi):
    """Select native libraries for this ABI and ship the shared 64-bit CoreLib once."""
    names = {f"{NATIVE}/{flavor}/{name}" for flavor in GUEST_ABIS[abi] for name in NATIVE_LIBS | {"runtime.json"}}
    if abi == "wasm64-wasip1":
        names.update((f"{MANAGED}/System.Private.CoreLib.dll", f"{MANAGED}/corelib.json"))
    return names


def member_path(name):
    path = PurePosixPath(name)
    if path.is_absolute() or ".." in path.parts or "\\" in name or "\0" in name:
        raise ValueError("invalid distribution path: " + name)
    return path


def write_file(source, target, mode):
    target.parent.mkdir(parents=True, exist_ok=True)
    with target.open("xb") as out:
        shutil.copyfileobj(source, out, 1 << 20)
    target.chmod(mode)


def install_sdk(archive, root):
    with tarfile.open(archive, "r|gz") as tar:
        for item in tar:
            path = member_path(item.name)
            if item.isdir():
                continue
            if not item.isfile():
                raise ValueError("unexpected .NET SDK member: " + item.name)
            with tar.extractfile(item) as stream:
                write_file(stream, root / path, 0o755 if item.mode & 0o111 else 0o644)


def install_nuget(archive, name, destination, cross):
    selected = {WASI: "tasks/net10.0/", cross: "tools/", RUNTIME: "runtimes/wasi-wasm/", ILLINK: "tools/net/"}
    with ZipFile(archive) as package:
        for item in package.infolist():
            path = member_path(item.filename)
            if item.is_dir() or not (item.filename.startswith(selected[name])
                                     or path.name in ("LICENSE.TXT", "THIRD-PARTY-NOTICES.TXT")):
                continue
            if (item.external_attr >> 28) not in (0, 8):
                raise ValueError("unexpected NuGet member: " + item.filename)
            with package.open(item) as stream:
                mode = 0o755 if name == cross and path.as_posix() == "tools/mono-aot-cross" else 0o644
                write_file(stream, destination / path, mode)


def install_guest(stage, abi, guest):
    archive = stage / member_path(guest["path"])
    prefix = f"bin/packages/{abi}/wrdotnet/"
    if (guest["format"] != "tar.xz" or guest["path"] != prefix + "mono-" + guest["sha256"][:20] + ".tar.xz"
            or set(guest["members"]) != guest_members(abi) or archive.stat().st_size != guest["bytes"]
            or digest(archive) != guest["sha256"]):
        raise ValueError("the Mono guest package does not match its release")
    seen = set()
    with tarfile.open(archive, "r|xz") as tar:
        for item in tar:
            if not item.isfile() or item.name in seen or item.name not in guest["members"]:
                raise ValueError("unexpected Mono guest member: " + item.name)
            entry = guest["members"][item.name]
            if item.size != entry["bytes"]:
                raise ValueError("unexpected Mono guest member size: " + item.name)
            destination = stage / item.name
            with tar.extractfile(item) as stream:
                write_file(stream, destination, 0o644)
            if digest(destination) != entry["sha256"]:
                raise ValueError("Mono guest member failed verification: " + item.name)
            seen.add(item.name)
    if seen != guest_members(abi):
        raise ValueError("the Mono guest package is incomplete")
    archive.unlink()


def install_host_icu(stage, home, record, host, cache, fetch, require_host):
    """Install the native globalization libraries used by the managed compilers."""
    members = record["members"]
    names = {"libicudata.so.72", "libicuuc.so.72", "libicui18n.so.72", "COPYRIGHT"}
    if record["package"] != "libicu72" or len(members) != len(names) or {
            value["destination"] for value in members.values()} != names:
        raise ValueError("incomplete Debian ICU runtime for the managed compiler host")
    archive = fetch(record["url"], record["sha256"], cache, size=record["bytes"])
    directory = home / "host-libs"
    unpack = runpy.run_path(str(stage / "src/host-tools/xmake/debian.py"))["unpack_package"]
    unpack(archive, {name: entry["destination"] for name, entry in members.items()}, directory)
    for record in members.values():
        file = directory / record["destination"]
        if digest(file) != record["sha256"]:
            raise ValueError("the installed ICU file differs from its Debian package: " + file.name)
        if file.name != "COPYRIGHT":
            require_host(file, host)


def install_llvm_runtime(record, tools, cache, fetch):
    """Extract the two ARM hard-float library sonames and their Microsoft distribution license."""
    archive = fetch(record["url"], record["sha256"], cache, size=record["bytes"])
    names = ("libc++.so.1", "libc++abi.so.1", "LICENSE.TXT")
    if set(record["members"]) != set(names):
        raise ValueError("incomplete Mono LLVM runtime distribution")
    with ZipFile(archive) as package:
        for name in names:
            member = name if name == "LICENSE.TXT" else "tools/linux-arm/lib/" + name
            entry = record["members"][name]
            item = package.getinfo(member)
            if entry["member"] != member or item.file_size != entry["bytes"]:
                raise ValueError("unexpected Mono LLVM runtime library: " + name)
            destination = tools / ("MONO-LLVM-LICENSE.TXT" if name == "LICENSE.TXT" else name)
            with package.open(item) as stream:
                write_file(stream, destination, 0o644)
            if digest(destination) != entry["sha256"]:
                raise ValueError("incorrect Mono LLVM runtime member digest: " + name)


def install(stage, work, cache, host, require_host):
    """Expand prebuilt code into the installer's private staging directory."""
    stage = Path(stage)
    origin = stage / "src/runtimes/dotnet"
    if host not in HOST_RIDS:
        raise ValueError("unsupported Mono compiler host: " + host)
    release = json.loads((stage / f"bin/packages/{host}/wrdotnet/release.json").read_bytes())
    lock_file = origin / official_name(host)
    lock = json.loads(lock_file.read_bytes())
    cross = cross_pack(host)
    archives = {"dotnet-sdk", WASI, RUNTIME, ILLINK}
    if host != "linux-armhf":
        archives.add(cross)
    if (release.get("schema") != 2 or set(release["guests"]) != GUEST_ABIS.keys()
            or release["host"] != host or lock["host"] != host
            or (lock["sdk_version"], lock["runtime_version"]) != (SDK_VERSION, VERSION)
            or set(lock["archives"]) != archives
            or digest(lock_file) != release["official_sha256"]
            or digest(origin / "upstream.json") != release["upstream_sha256"]):
        raise ValueError("the selected .NET distribution does not match this release")
    fetch = runpy.run_path(str(stage / "src/compilers/official_dist.py"))["fetch_archive"]
    home = stage / "share/toolchains/dotnet"
    sdk = home / "sdk"
    install_host_icu(stage, home, lock["host_icu"], host, cache, fetch, require_host)
    for name, record in lock["archives"].items():
        archive = fetch(record["url"], record["sha256"], cache, size=record["bytes"])
        if name == "dotnet-sdk":
            install_sdk(archive, sdk)
        else:
            destination = home / "illink" if name == ILLINK else sdk / "packs" / name / VERSION
            install_nuget(archive, name, destination, cross)

    tools, wasm32 = host_tools(sdk, host)
    if host == "linux-armhf":
        install_llvm_runtime(lock["host_llvm_runtime"], tools, cache, fetch)
        if digest(wasm32) != release["cross_wasm32"]["compiler_sha256"]:
            raise ValueError("unexpected wasm32 Mono cross compiler")
    for program in (home / "bin/mono-aot-cross", sdk / "dotnet", wasm32,
                    tools / "libc++.so.1", tools / "libc++abi.so.1"):
        require_host(program, host)
    if digest(home / "bin/mono-aot-cross") != release["cross"]["compiler_sha256"]:
        raise ValueError("unexpected wasm64 Mono cross compiler")
    if set(release["cross_libraries"]) != {"libc++.so.1", "libc++abi.so.1"}:
        raise ValueError("incomplete Mono cross compiler library list")
    for name, sha in release["cross_libraries"].items():
        if digest(tools / name) != sha:
            raise ValueError("unexpected Mono cross compiler library: " + name)
    for abi in GUEST_ABIS:
        install_guest(stage, abi, release["guests"][abi])
    libraries = sdk / "packs" / RUNTIME / VERSION / "runtimes/wasi-wasm/lib/net10.0"
    for dll in sorted(libraries.glob("*.dll")):
        if dll.name != "System.Private.CoreLib.dll":
            os.link(dll, stage / MANAGED / dll.name)
