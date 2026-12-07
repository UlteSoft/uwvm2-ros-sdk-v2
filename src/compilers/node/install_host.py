"""Install the pinned Node.js executable used by the AssemblyScript compiler."""
import hashlib
import json
import lzma
import os
from pathlib import Path
import runpy
import shutil
import tarfile


def release(sdk, host):
    """Return the published binary for the ABI of the running SDK process."""
    catalog = json.loads((Path(sdk) / "src/compilers/node/binary-hosts.json").read_bytes())
    if catalog.get("schema") != 1 or host not in catalog["hosts"]:
        raise ValueError(f"no published AssemblyScript compiler host for {host}")
    return catalog["hosts"][host]


def run_node(sdk, program):
    """Launch a downloaded Node executable with the matching private Linux runtime."""
    root = Path(sdk)
    selection = root / "selection.json"
    libraries = root / "share/toolchains/node/lib"
    if not selection.is_file() or (os.environ.get("WROS_OFFLINE_HOST_FALLBACK") == "1" and not libraries.is_dir()):
        return [str(program)]
    host = json.loads(selection.read_bytes())["host"]
    lock = json.loads((root / "src/compilers/node/debian-runtime.json").read_bytes())
    loader = libraries / lock["hosts"][host]["loader"]
    command = [str(loader), "--inhibit-cache", "--library-path", "$ORIGIN/../lib"]
    if release(root, host)["provider"] == "debian":
        # GNU ld.so splits --preload on whitespace. Resolve this pinned SONAME
        # through the private library path so any prefix may contain spaces.
        command.extend(("--preload", "wras-node-builtins"))
    return [*command, str(program)]


def install_libraries(sdk, root, host, fetch, cache, require_host):
    """Extract the precise shared objects referenced by the upstream Node executable."""
    lock = json.loads((sdk / "src/compilers/node/debian-runtime.json").read_bytes())
    if lock.get("schema") != 1 or host not in lock["hosts"]:
        raise ValueError("missing Node.js host libraries for " + host)
    unpack = runpy.run_path(str(sdk / "src/host-tools/xmake/debian.py"))["unpack_package"]
    obtain = runpy.run_path(str(sdk / "src/compilers/node/debian_archive.py"))["package_archive"]
    for package in lock["hosts"][host]["packages"].values():
        archive = obtain(package, lock["snapshot"], cache, fetch)
        members = package["members"]
        targets = {}
        for source, record in members.items():
            dest = Path(record["dest"])
            if (not dest.parts or dest.is_absolute() or ".." in dest.parts
                    or (dest.parts[0] not in ("lib", "licenses", "js") and dest != Path("bin/node"))):
                raise ValueError("invalid private Node library path: " + str(dest))
            targets[source] = str(dest)
        unpack(archive, targets, root)
        for record in members.values():
            installed = root / record["dest"]
            with installed.open("rb") as member:
                if (installed.stat().st_size != record["bytes"] or
                        hashlib.file_digest(member, "sha256").hexdigest() != record["sha256"]):
                    raise ValueError("Node.js runtime member differs: " + record["dest"])
            if installed.parent == root / "lib" or installed == root / "bin/node":
                require_host(installed, host)


def install(sdk, cache, host, require_host):
    """Install the upstream executable, its loader, shared libraries and notices."""
    sdk = Path(sdk)
    row = release(sdk, host)
    fetch = runpy.run_path(str(sdk / "src/compilers/official_dist.py"))["fetch_archive"]
    root = sdk / "share/toolchains/node"
    program = root / "bin/node"
    if row["provider"] == "debian":
        install_libraries(sdk, root, host, fetch, cache, require_host)
        with program.open("rb") as member:
            if program.stat().st_size != row["bytes"] or hashlib.file_digest(member, "sha256").hexdigest() != row["sha256"]:
                raise ValueError("unexpected Debian Node executable for " + host)
        return
    if row["provider"] != "nodejs":
        raise ValueError("unexpected AssemblyScript host provider for " + host)
    archive = fetch(row["url"], row["package_sha256"], cache, size=row["package_bytes"])
    program.parent.mkdir(parents=True, exist_ok=True)
    wanted = {row["member"]: (program, row["bytes"], row["sha256"]),
              row["license_member"]: (root / "LICENSE", row["license_bytes"], row["license_sha256"])}
    # LZMAFile limits each decoded read. tarfile's compressed stream may
    # otherwise repeatedly slice a large decoded xz block while skipping
    # thousands of small npm headers on a 32-bit host.
    with lzma.open(archive, "rb") as decoded, tarfile.open(fileobj=decoded, mode="r|") as package:
        for member in package:
            if member.name not in wanted:
                continue
            path, size, digest = wanted[member.name]
            if not member.isfile() or member.size != size:
                raise ValueError("unexpected Node.js distribution member: " + member.name)
            with package.extractfile(member) as source, path.open("xb") as output:
                shutil.copyfileobj(source, output, 1 << 20)
            with path.open("rb") as data:
                if hashlib.file_digest(data, "sha256").hexdigest() != digest:
                    raise ValueError("Node.js member SHA-256 mismatch: " + member.name)
    if not all(path.is_file() for path, _, _ in wanted.values()):
        raise ValueError("incomplete Node.js host archive for " + host)
    require_host(program, host)
    program.chmod(0o755)
    lock = json.loads((sdk / "src/compilers/node/debian-runtime.json").read_bytes())
    first_pkg = next(iter(lock["hosts"][host]["packages"].values()))
    if os.environ.get("WROS_OFFLINE_HOST_FALLBACK") == "1" and not (Path(cache) / first_pkg["sha256"]).is_file():
        return
    install_libraries(sdk, root, host, fetch, cache, require_host)
