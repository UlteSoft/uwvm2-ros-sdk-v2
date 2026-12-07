"""Materialize verified official distribution inputs for the Go toolchains."""
import hashlib
import json
import sys
from pathlib import Path, PurePosixPath
import shutil
import tarfile
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from official_dist import fetch_archive

UPSTREAM = {
    "go": ("go1.24.2.linux-amd64.tar.gz", "68097bd680839cbc9d464a0edce4f7c333975e27a90246890e9f1078c7e702ad"),
    "tinygo": ("tinygo0.38.0.linux-amd64.tar.gz", "edc3476ec69e309f0fd4afc1ec79c34e00a14bc3848a7133ac53f814e72faebd"),
}

GO_RELEASES = {
    "linux-x86_64": (UPSTREAM["go"][0], UPSTREAM["go"][1]),
    "linux-i686": ("go1.24.2.linux-386.tar.gz",
                   "4c382776d52313266f3026236297a224a6688751256a2dffa3f524d8d6f6c0ba"),
    "linux-aarch64": ("go1.24.2.linux-arm64.tar.gz",
                     "756274ea4b68fa5535eb9fe2559889287d725a8da63c6aae4d5f23778c229f4b"),
    "linux-arm": ("go1.24.2.linux-armv6l.tar.gz",
                  "438d5d3d7dcb239b58d893a715672eabe670b9730b1fd1c8fc858a46722a598a"),
    "linux-armhf": ("go1.24.2.linux-armv6l.tar.gz",
                    "438d5d3d7dcb239b58d893a715672eabe670b9730b1fd1c8fc858a46722a598a"),
}


def official_release(role, host):
    if role == "go":
        name, sha256 = GO_RELEASES[host]
        return "https://go.dev/dl/" + name, sha256
    name, sha256 = UPSTREAM["tinygo"]
    # TinyGo's release provides host-independent resources, so all hosts can
    # use the same archive when the executable is excluded.
    return "https://github.com/tinygo-org/tinygo/releases/download/v0.38.0/" + name, sha256


def sha(path):
    with path.open("rb") as stream:
        digest = hashlib.sha256()
        for chunk in iter(lambda: stream.read(1 << 20), b""):
            digest.update(chunk)
        return digest.hexdigest()


def safe_name(name):
    path = PurePosixPath(name)
    if path.is_absolute() or str(path) != name or not path.parts or ".." in path.parts or "\\" in name:
        raise ValueError(f"unexpected archive member {name!r}")
    return name


def selected(role, name):
    # Release archives include Git submodule metadata outside the toolchain.
    if ".git" in PurePosixPath(name).parts:
        return False
    if role == "go":
        return name.startswith(("bin/", "src/", "lib/", "pkg/")) or name in ("go.env", "VERSION", "LICENSE", "PATENTS")
    return (name in ("bin/tinygo", "targets/wasip1.json", "LICENSE", "LICENSE-LLVM", "LICENSE.txt")
            or name.startswith(("lib/clang/", "lib/compiler-rt-builtins/", "lib/wasi-libc/", "src/device/arm/"))
            or (name.startswith("src/") and not name.startswith(("src/examples/", "src/machine/", "src/device/"))))


def unpack(role, dest, scratch, *, cache, host="linux-x86_64", without_tinygo_binary=False):
    """Install the selected members directly from the publisher's verified gzip archive."""
    from test_fixtures import sanitize

    url, checksum = official_release(role, host)
    metadata = json.loads((Path(__file__).resolve().parent.parent / role / "upstream.json").read_bytes())
    if (role != "go" or host == "linux-x86_64") and metadata["bootstrap"] != url:
        raise ValueError("Go bootstrap URL differs from the pinned input")
    archive = fetch_archive(url, checksum, cache)
    omissions = json.loads(Path(__file__).with_name("test-fixtures.json").read_bytes()) if role == "go" else {}
    with tempfile.TemporaryDirectory(dir=scratch, prefix="host-unpack-") as tmp:
        root = Path(tmp) / "root"
        with tarfile.open(archive, "r|gz") as source:
            for item in source:
                if item.isdir():
                    continue
                top, sep, name = safe_name(item.name).partition("/")
                if not sep or top != role:
                    raise ValueError("unexpected Go distribution member: " + item.name)
                if not selected(role, name) or (without_tinygo_binary and role == "tinygo" and name == "bin/tinygo"):
                    continue
                if not item.isfile():
                    raise ValueError("unexpected host file type: " + name)
                path = root / name
                path.parent.mkdir(parents=True, exist_ok=True)
                with source.extractfile(item) as stream:
                    if name in omissions:
                        original = stream.read()
                        rule = omissions[name]
                        if hashlib.sha256(original).hexdigest() != rule["upstream_sha256"]:
                            raise ValueError("upstream fixture changed: " + name)
                        if rule["action"] == "omit":
                            continue
                        with path.open("xb") as output:
                            output.write(sanitize(original))
                    else:
                        with path.open("xb") as output:
                            shutil.copyfileobj(stream, output, 1 << 20)
                path.chmod(0o755 if item.mode & 0o111 else 0o644)
        dest.parent.mkdir(parents=True, exist_ok=True)
        root.rename(dest)
