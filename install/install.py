"""Select and install Git objects. The public bootstrap supplies the verified repository."""
import argparse
import base64
import hashlib
from functools import lru_cache
import http.client
import json
import lzma
import mmap
import os
from pathlib import Path, PurePosixPath
import re
import runpy
import shutil
import subprocess
import sys
import tarfile
import tempfile
import time
import urllib.error
import urllib.parse
import urllib.request


REPO = "UlteSoft/uwvm2-ros-sdk-v2"
INCLUDE = "include/u2rosv2"
LANGUAGES = {"c": "c", "cpp": "c++", "objc": "objc", "objcpp": "objc", "rust": "rust", "wat": "wat", "as": "as", "js": "js", "typescript": "typescript",
             "go": "go", "py": "py", "java": "java"}
CFAMILY = ("c", "cpp", "objc", "objcpp")
DEFERRED = ("as", "js", "py", "typescript", "zig")
ALIASES = {"objective-c": "objc", "objective-c++": "objcpp", "wroc": "objc", "wrocxx": "objcpp", "python": "py", "c++": "cpp", "rs": "rust", "tinygo": "go", "wrgo": "go", "wrwat": "wat", "wrzig": "zig", "assemblyscript": "as", "javascript": "js", "ts": "typescript"}
PLATFORMS = tuple("""generic abb agibot agilex booster boston_dynamics clearpath deep_robotics dobot
doosan elephant fanuc flexiv fourier franka hello_robot kinova kuka leju limx nvidia nvidia-groot
nvidia-isaac-ros nvidia-isaac-sim pal realman robot_state robotis ros ros1 ros2 trossen ubtech ufactory
unitree universal_robots wasi yaskawa""".split())
COMMANDS = {"c": "wrc", "cpp": "wrcc", "objc": "wroc", "objcpp": "wrocxx", "rust": "wrrs", "go": "wrgo", "wat": "wrwat",
            "java": "wrjava"}
DOTNET_COMMANDS = {"csharp": "wrcs.py", "fsharp": "wrfs.py", "visual-basic": "wrvb.py"}
DOTNET_HOSTS = ("linux-x86_64", "linux-aarch64", "linux-armhf")
# The distribution catalog selects a guest pointer ABI. Installed library triples
# still encode the address width and thread ABI, with ADM and MTE in the flavor.
GUEST_PACKAGE_ABIS = {"wasm32-wasip1": (32, 0), "wasm64-wasip1": (64, 0),
                      "wasm64_adm16-wasip1": (64, 16)}
INTERPRETERS = {
    "cl": ("src/runtimes/ecl", "ecl.wasm", "project.py", "upstream/LICENSE"),
    "js": ("src/compilers/js", "quickjs.wasm", "project_image.py", "quickjs/quickjs.h"),
    "php": ("src/runtimes/php", "php.wasm", "project.py", "upstream/main/php_version.h"),
    "tcl": ("src/runtimes/tcl", "tclsh.wasm", "bundle.py", "upstream/generic/tcl.h"),
    "lua": ("src/runtimes/lua", "lua.wasm", "project.py", "upstream/src/lua.h"),
    "r": ("src/runtimes/r", "R.wasm", "project.py", "upstream/VERSION"),
    "perl": ("src/runtimes/perl", "perl.wasm", "project.py", "upstream/patchlevel.h"),
    "ruby": ("src/runtimes/mruby", "mruby.wasm", "ruby_project.py", "upstream/include/mruby.h"),
}
# Language sources that can be installed without a host compiler or guest
# runtime. The selected language and platform paths must exist in this tree.
BINDING_LANGUAGES = frozenset((*LANGUAGES, *INTERPRETERS, *DOTNET_COMMANDS,
                              "ada", "d", "fortran", "kotlin", "moonbit", "nim",
                              "odin", "pascal", "swift", "zig"))
STATE_BINDINGS = tuple(sorted(BINDING_LANGUAGES))
STATE_PROJECTIONS = BINDING_LANGUAGES.difference(CFAMILY, {"py", "rust"})
# Only clients implemented directly against VM imports belong to this set.
# The remaining languages link the scalar session ABI, or use its exports.
STATE_DIRECT = (*CFAMILY, "rust")
STATE_BRIDGES = BINDING_LANGUAGES.difference(STATE_DIRECT)
STATE_LINKED = frozenset((*CFAMILY, "pascal", "java", "kotlin", "rust", "ada", "moonbit", "swift", *DOTNET_COMMANDS))
STATE_GUEST_FILES = {
    "ada": ("wros_guest.ads",), "as": ("guest.ts",), "cl": ("guest.lisp", "embedded.c"),
    "csharp": ("Guest.cs",), "d": ("wros_guest.d",), "fortran": ("wros_guest.f90",),
    "fsharp": ("Guest.fs",), "go": ("guest/session.go", "guest/session_wasm.go", "go.mod"),
    "java": ("Guest.java",), "js": ("guest.mjs", "guest.d.mts", "quickjs.h"), "kotlin": ("Guest.kt",),
    "lua": ("guest.c",), "moonbit": ("guest.mbt",), "nim": ("wros_guest.nim",),
    "odin": ("session.odin",), "pascal": ("wros_guest.pas", "wros_platform_c.c", "wros_platform.inc"), "perl": ("guest.c", "WrosGuest.pm"),
    "php": ("guest.c",), "py": ("guest.c",), "r": ("guest.c", "guest.R", "startup.c"), "ruby": ("guest.c",),
    "swift": ("Guest.swift", "module.modulemap"), "tcl": ("guest.c",),
    "typescript": ("guest.mts",), "visual-basic": ("Guest.vb",),
    "wat": ("render.py",), "zig": ("session.zig",),
}
VM_TARGET = "document/qualification/runtime-qualification.json"
HOST_TOOLS = {"xmake": "https://github.com/xmake-io/xmake", "uwvm2-ros": "https://github.com/UlteSoft/uwvm2-ros"}
HOST_RELEASES = "src/host-tools/releases.json"
VM_LAUNCHER = "src/host-tools/uwvm2-ros/wrvm"
VM_LIBDIR = Path("libexec/uwvm2-ros/lib")
DEBIAN_XMAKE = "src/host-tools/xmake/debian-packages.json"
DEBIAN_INSTALLER = "src/host-tools/xmake/debian.py"
ABI = "src/abi/contract.json"
ABI_INSTALLED = "share/abi/ros.json"
CHUNK = 1024 * 1024
MAX_BLOB = 512 * CHUNK
MAX_LFS = 16 * 1024 * CHUNK
HEX = re.compile(r"[0-9a-f]{64}")
LFS = re.compile(rb"version https://git-lfs.github.com/spec/v1\noid sha256:([a-f0-9]{64})\nsize ([0-9]+)\n")


def safe_path(name):
    if not isinstance(name, str):
        raise ValueError("expected a relative repository path")
    path = PurePosixPath(name)
    if (not path.parts or path.is_absolute() or str(path) != name or "\\" in name or ":" in name
            or any(ord(c) < 32 for c in name) or any(p in ("..", ".git", ".tmp") for p in path.parts)):
        raise ValueError(f"invalid repository path: {name!r}")
    return name


def digest(path):
    with path.open("rb") as src:
        if hasattr(hashlib, "file_digest"):
            return hashlib.file_digest(src, "sha256").hexdigest()
        checksum = hashlib.sha256()
        for block in iter(lambda: src.read(CHUNK), b""):
            checksum.update(block)
        return checksum.hexdigest()


def manifest_file(path, size, expected):
    return (path.is_file() and not path.is_symlink() and path.stat().st_size == size
            and digest(path) == expected)


def github_media_url(url):
    if not isinstance(url, str) or any(ord(char) <= 32 or ord(char) == 127 for char in url):
        raise ValueError("invalid GitHub media URL")
    try:
        target = urllib.parse.urlsplit(url)
        valid = (target.scheme == "https" and target.port in (None, 443) and target.username is None
                 and target.password is None and (target.hostname or "").endswith(".githubusercontent.com"))
    except ValueError:
        valid = False
    if not valid:
        raise ValueError("unexpected GitHub media host")
    return url


class GitHubRedirects(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, url):
        github_media_url(url)
        return super().redirect_request(req, fp, code, msg, headers, url)


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, url):
        return None


def read_github(opener, request, read):
    for attempt in range(3):
        delay = 2 ** attempt
        try:
            with opener.open(request, timeout=60) as response:
                return read(response)
        except urllib.error.HTTPError as error:
            with error:
                if error.code in (403, 429):
                    after = error.headers.get("Retry-After", "")
                    reset = error.headers.get("X-RateLimit-Reset", "")
                    exhausted = error.headers.get("X-RateLimit-Remaining") == "0"
                    waits = []
                    if after.isdecimal():
                        waits.append(int(after))
                    if exhausted and reset.isdecimal():
                        waits.append(int(reset) - int(time.time()) + 1)
                    if waits:
                        delay = max(delay, *waits)
                    elif error.code == 429 or exhausted or b"rate limit" in error.read(1024).lower():
                        delay = 60 * 2 ** attempt
                    else:
                        raise
                    if attempt == 2:
                        raise OSError(f"GitHub rate limit (HTTP {error.code}), retry in {delay} seconds") from None
                    print(f"GitHub rate limit (HTTP {error.code}). Retrying in {delay} seconds.",
                          file=sys.stderr, flush=True)
                elif error.code not in (408, 500, 502, 503, 504) or attempt == 2:
                    raise
        except (OSError, http.client.HTTPException):
            if attempt == 2:
                raise
        time.sleep(delay)


def read_github_blob(opener, revision, name, oid, read):
    api = f"https://api.github.com/repos/{REPO}"

    path = urllib.parse.quote(name)
    raw_media = "application/vnd.github.raw+json"
    blob_url = f"{api}/git/blobs/{oid}"
    # GitHub caches raw bytes and the base64 JSON envelope independently.
    # The caller verifies either representation against the commit tree's blob ID.
    sources = (
        (f"https://raw.githubusercontent.com/{REPO}/{revision}/{path}?blob={oid}", raw_media),
        (blob_url, raw_media),
        (blob_url, "application/vnd.github+json"),
        (f"{api}/contents/{path}?ref={revision}", raw_media),
    )
    for attempt in range(3):
        for index, (url, media) in enumerate(sources):
            headers = {"Accept": media}
            if index == 0 or attempt:
                headers["Cache-Control"] = "no-cache"
            try:
                return read_github(opener, urllib.request.Request(url, headers=headers), read)
            except urllib.error.HTTPError as error:
                if error.code != 404 or (attempt == 2 and index == len(sources) - 1):
                    raise
        time.sleep(2 ** (attempt + 1))


def copy_response(response, output, limit):
    length = response.headers.get("Content-Length")
    if length is not None and not 0 <= int(length) <= limit:
        raise ValueError("oversized GitHub blob response")
    while block := response.read(min(CHUNK, limit + 1 - output.tell())):
        output.write(block)
        if output.tell() > limit:
            raise ValueError("oversized GitHub blob response")
    if length is not None and output.tell() != int(length):
        raise OSError("incomplete GitHub blob response")


def matches_blob(blob, oid, limit):
    size = blob.seek(0, os.SEEK_END)
    if size > limit:
        return False
    blob.seek(0)
    check = hashlib.sha1(f"blob {size}\0".encode())
    while block := blob.read(CHUNK):
        check.update(block)
    return check.hexdigest() == oid


def decode_blob_envelope(wire, output, oid, limit):
    # GitHub's JSON envelope can contain a large, line-wrapped base64 string.
    # Read only its small surrounding metadata into the JSON parser.
    size = wire.seek(0, os.SEEK_END)
    wire.seek(0)
    prefix = wire.read(8192)
    marker = re.search(rb'"content"\s*:\s*"', prefix)
    if not marker:
        raise ValueError("missing GitHub blob content")
    start = marker.end()
    footer_start = wire.seek(max(start, size - 8192))
    footer = wire.read(8192)
    quote = footer.find(b'"')
    if quote < 0:
        raise ValueError("invalid GitHub blob envelope")
    try:
        record = json.loads(prefix[:start] + footer[quote:])
    except (ValueError, RecursionError):
        raise ValueError("invalid GitHub blob envelope") from None
    if (not isinstance(record, dict) or record.get("sha") != oid or record.get("encoding") != "base64"
            or record.get("content") != "" or type(record.get("size")) is not int or not 0 <= record["size"] <= limit):
        raise ValueError("invalid GitHub blob metadata")

    wire.seek(start)
    remaining = footer_start + quote - start
    encoded_size = 4 * ((record["size"] + 2) // 3)
    consumed = 0
    escape = remainder = b""
    while remaining:
        block = wire.read(min(CHUNK, remaining))
        if not block:
            raise ValueError("incomplete GitHub blob content")
        remaining -= len(block)
        block = escape + block
        escape = b"\\" if block.endswith(b"\\") else b""
        if escape:
            block = block[:-1]
        encoded = remainder + block.replace(b"\\n", b"").replace(b"\\r", b"").replace(b"\\/", b"/")
        end = len(encoded) - len(encoded) % 4
        complete = encoded[:end]
        consumed += end
        if consumed > encoded_size or (consumed < encoded_size and b"=" in complete):
            raise ValueError("invalid GitHub base64 content length or padding")
        output.write(base64.b64decode(complete, validate=True))
        remainder = encoded[end:]
        if output.tell() > record["size"]:
            raise ValueError("oversized decoded GitHub blob")
    if escape or remainder or consumed != encoded_size or output.tell() != record["size"]:
        raise ValueError("incomplete decoded GitHub blob")


class GitTree:
    def __init__(self, repository, commit, manifest_cache=None):
        self.repository = Path(repository)
        self.command = ["git", "-C", str(repository)]
        self.commit = commit
        self.manifest_cache = manifest_cache
        self.release_pointers = {}
        self.media = urllib.request.build_opener(GitHubRedirects())
        self.raw = urllib.request.build_opener(NoRedirect())
        promisor = subprocess.run([*self.command, "config", "--get", "remote.origin.promisor"], capture_output=True)
        self.promisor = promisor.stdout.strip() == b"true"
        if self.promisor:
            if self.git("remote", "get-url", "origin").decode().strip() != f"https://github.com/{REPO}.git":
                raise ValueError("unexpected promisor repository")
            self.no_lazy_fetch = subprocess.run([*self.command, "--no-lazy-fetch", "--version"], capture_output=True).returncode == 0

    def git(self, *args, data=None):
        return subprocess.check_output([*self.command, *args], input=data)

    def files(self, roots, *, required=True):
        roots = sorted(set(map(safe_path, roots)))
        if not roots:
            return {}
        rows = self.git("--literal-pathspecs", "ls-tree", "-rz", self.commit, "--", *roots)
        result = {}
        for row in filter(None, rows.split(b"\0")):
            metadata, filename = row.split(b"\t", 1)
            mode, kind, oid = metadata.decode("ascii").split()
            name = safe_path(filename.decode("utf-8"))
            if kind != "blob" or mode not in ("100644", "100755") or not re.fullmatch(r"[0-9a-f]{40}", oid):
                raise ValueError("selection contains a non-regular Git entry: " + name)
            result[name] = (oid, int(mode, 8) & 0o777)
        if required:
            for root in roots:
                if root not in result and not any(name.startswith(root + "/") for name in result):
                    raise ValueError("release is missing " + root)
        return result

    def contains(self, name):
        return bool(self.git("--literal-pathspecs", "ls-tree", "-z", self.commit, "--", safe_path(name)))

    def json(self, name):
        files = self.files([name])
        oid, _ = files[name]
        cached = self.manifest_cache / oid if self.manifest_cache is not None else None
        if cached is not None:
            try:
                if cached.is_file() and not cached.is_symlink():
                    with cached.open("rb") as source:
                        if matches_blob(source, oid, 4 * CHUNK):
                            source.seek(0)
                            data = source.read()
                            if self.git("hash-object", "-w", "--stdin", data=data).strip() != oid.encode():
                                raise ValueError("could not import the verified manifest: " + name)
                            return json.loads(data)
            except OSError:
                pass
        self.prefetch(files, limit=4 * CHUNK)
        size = int(self.git("cat-file", "-s", oid))
        if not 0 < size <= 4 * CHUNK:
            raise ValueError("unexpected size for " + name)
        data = self.git("cat-file", "blob", oid)
        if len(data) != size or hashlib.sha1(f"blob {size}\0".encode() + data).hexdigest() != oid:
            raise ValueError("invalid manifest Git object: " + name)
        value = json.loads(data)
        if cached is not None:
            try:
                cached.parent.mkdir(parents=True, exist_ok=True)
                with tempfile.NamedTemporaryFile(dir=cached.parent, delete=False) as output:
                    temporary = Path(output.name)
                    try:
                        output.write(data)
                        output.flush()
                        os.replace(temporary, cached)
                    finally:
                        temporary.unlink(missing_ok=True)
            except OSError as error:
                print(f"Could not cache {name}: {error}", file=sys.stderr)
        return value

    def missing(self, selected):
        if self.no_lazy_fetch:
            query = "".join(oid + "\n" for oid in selected).encode("ascii")
            rows = self.git("--no-lazy-fetch", "cat-file", "--batch-check=%(objectname) %(objecttype)", data=query).splitlines()
            if len(rows) != len(selected):
                raise ValueError("incomplete local Git object inventory")
            absent = {}
            for (oid, name), row in zip(selected.items(), rows):
                if row == oid.encode() + b" missing":
                    absent[oid] = name
                elif row != oid.encode() + b" blob":
                    raise ValueError("unexpected local Git object metadata")
            return absent
        # Older Git versions support local-only enumeration but have no --no-lazy-fetch.
        present = set(self.git("cat-file", "--batch-all-objects", "--unordered", "--batch-check=%(objectname)").splitlines())
        return {oid: name for oid, name in selected.items() if oid.encode() not in present}

    def fetch_git_blobs(self, oids):
        """Request just the selected object IDs from the pinned GitHub remote."""
        wanted = "".join(oid + "\n" for oid in oids).encode("ascii")
        return subprocess.run([*self.command, "-c", "fetch.negotiationAlgorithm=noop", "fetch", "--quiet",
                               "--no-tags", "--no-write-fetch-head", "--no-recurse-submodules", "--filter=blob:none",
                               "--stdin", "origin"], input=wanted, stderr=subprocess.PIPE)

    def raw_blob(self, name, oid, limit):
        def store(blob):
            blob.seek(0)
            stored = subprocess.check_output([*self.command, "hash-object", "-w", "--stdin"], stdin=blob)
            if stored.strip() != oid.encode():
                raise ValueError("could not store the verified Git blob: " + name)

        def read(response, api=False):
            # GitHub's Git Data API serves blobs up to 100 MiB. Allow room for
            # base64 and JSON line wrapping when a cache returns its default view.
            blob_limit = min(100 * CHUNK, limit) if api else limit
            wire_limit = 2 * blob_limit + 16384 if api else blob_limit
            with tempfile.TemporaryFile(dir=self.repository) as wire:
                copy_response(response, wire, wire_limit)
                if matches_blob(wire, oid, blob_limit):
                    store(wire)
                    return
                if not api:
                    raise ValueError("raw file failed Git blob verification: " + name)
                with tempfile.TemporaryFile(dir=self.repository) as decoded:
                    decode_blob_envelope(wire, decoded, oid, blob_limit)
                    if not matches_blob(decoded, oid, blob_limit):
                        raise ValueError("API response failed Git blob verification: " + name)
                    store(decoded)

        url = f"https://raw.githubusercontent.com/{REPO}/{self.commit}/" + urllib.parse.quote(name)
        try:
            return read_github(self.raw, url, read)
        except (OSError, http.client.HTTPException, ValueError) as error:
            raw_error = str(error)

        # A pack request can fail because of a different object. GitHub may
        # still serve this exact blob while the raw path is unavailable.
        self.fetch_git_blobs((oid,))
        if not self.missing({oid: name}):
            return

        try:
            read_github_blob(self.raw, self.commit, name, oid, lambda response: read(response, api=True))
        except (OSError, http.client.HTTPException, ValueError) as error:
            raise OSError(f"could not retrieve Git blob {oid} for {name}: raw request: {raw_error}, fallback: {error}") from None

    def remember_archive(self, sha256, size):
        """Index the canonical LFS pointer described by a verified release manifest."""
        if (not isinstance(sha256, str) or not HEX.fullmatch(sha256)
                or type(size) is not int or not 0 < size <= MAX_LFS):
            raise ValueError("invalid release archive checksum or size")
        pointer = f"version https://git-lfs.github.com/spec/v1\noid sha256:{sha256}\nsize {size}\n".encode("ascii")
        oid = hashlib.sha1(f"blob {len(pointer)}\0".encode("ascii") + pointer).hexdigest()
        self.release_pointers[oid] = pointer

    def fetch_batch(self, selected, limit):
        pending = self.missing(selected)
        # A manifest can supply a pointer only when its complete Git object ID
        # matches the selected tree entry. Payload verification stays in fetch_lfs.
        for oid in pending.keys() & self.release_pointers.keys():
            stored = self.git("hash-object", "-w", "--stdin", data=self.release_pointers[oid])
            if stored.strip() != oid.encode("ascii"):
                raise ValueError("failed to store release pointer for " + pending[oid])
            del pending[oid]
        for attempt in range(3):
            if not pending:
                return
            result = self.fetch_git_blobs(pending)
            pending = self.missing(pending)
            if not pending:
                return
            if result.returncode == 0:
                break
            refused = re.search(rb"not our ref ([0-9a-f]{40})\b", result.stderr)
            if refused and (oid := refused[1].decode()) in pending:
                self.raw_blob(pending.pop(oid), oid, limit)
            elif pending and attempt < 2:
                time.sleep(2 ** attempt)
        # An opaque pack failure can cover thousands of healthy blobs. Give smaller
        # groups one bounded series of Git attempts before using per-path HTTP.
        items = list(pending.items())
        if len(items) > 128:
            for start in range(0, len(items), 128):
                self.fetch_batch(dict(items[start:start + 128]), limit)
        else:
            for oid, name in items:
                self.raw_blob(name, oid, limit)

    def prefetch(self, files, limit=MAX_BLOB):
        # A frozen local repository uses only the normal Git materializer.
        if not self.promisor:
            return
        unique = {}
        for name, (oid, _) in files.items():
            unique.setdefault(oid, name)
        objects = sorted(unique.items())
        for start in range(0, len(objects), 8192):
            self.fetch_batch(dict(objects[start:start + 8192]), limit)

    def lfs_download_request(self, expected, size):
        """Ask the same GitHub repository for the basic transfer action for this exact pointer."""
        mime = "application/vnd.git-lfs+json"
        payload = {"operation": "download", "transfers": ["basic"], "objects": [{"oid": expected, "size": size}]}
        batch = urllib.request.Request(f"https://github.com/{REPO}.git/info/lfs/objects/batch",
                                       data=json.dumps(payload).encode(), headers={"Accept": mime, "Content-Type": mime})
        with self.media.open(batch, timeout=60) as response:
            data = response.read(CHUNK + 1)
        if len(data) > CHUNK:
            raise ValueError("oversized GitHub LFS batch response")
        result = json.loads(data)
        objects = result.get("objects") if isinstance(result, dict) else None
        if (not isinstance(objects, list) or len(objects) != 1 or not isinstance(objects[0], dict)
                or objects[0].get("oid") != expected or type(objects[0].get("size")) is not int
                or objects[0]["size"] != size or "error" in objects[0] or result.get("transfer", "basic") != "basic"):
            raise ValueError("GitHub LFS batch did not return the selected object")
        actions = objects[0].get("actions")
        action = actions.get("download") if isinstance(actions, dict) else None
        if not isinstance(action, dict):
            raise ValueError("missing GitHub LFS download action")
        request = urllib.request.Request(github_media_url(action.get("href")))
        headers = action.get("header", {})
        if not isinstance(headers, dict):
            raise ValueError("invalid GitHub LFS action headers")
        for key, value in headers.items():
            if (key.lower() not in ("authorization", "accept") or not isinstance(value, str)
                    or not value.isascii() or any(ord(char) < 32 or ord(char) == 127 for char in value)):
                raise ValueError("unexpected GitHub LFS action header")
            request.add_unredirected_header(key, value)
        return request

    def fetch_lfs(self, name, expected, size, cache):
        if not 0 <= size <= MAX_LFS:
            raise ValueError("LFS object exceeds size limit: " + name)
        cached = cache / expected
        if manifest_file(cached, size, expected):
            return cached
        url = f"https://media.githubusercontent.com/media/{REPO}/{self.commit}/" + urllib.parse.quote(name)

        def copy_verified(response, output):
            check = hashlib.sha256()
            received = 0
            while block := response.read(CHUNK):
                received += len(block)
                if received > size:
                    return False
                check.update(block)
                output.write(block)
            return received == size and check.hexdigest() == expected

        use_batch = False
        for attempt in range(3):
            try:
                with tempfile.NamedTemporaryFile(dir=cache, delete=False) as output:
                    pending = Path(output.name)
                    try:
                        if not use_batch:
                            try:
                                with self.media.open(url, timeout=60) as response:
                                    use_batch = not copy_verified(response, output)
                            except http.client.IncompleteRead:
                                use_batch = True
                            except urllib.error.HTTPError as error:
                                if error.code != 404:
                                    raise
                                error.close()
                                use_batch = True
                        if use_batch:
                            # The path endpoint can send a partial response. The batch action
                            # identifies the same object by its content digest.
                            output.seek(0)
                            output.truncate()
                            request = self.lfs_download_request(expected, size)
                            with self.media.open(request, timeout=60) as response:
                                if not copy_verified(response, output):
                                    raise ValueError("Git LFS object failed verification: " + name)
                        output.close()
                        os.replace(pending, cached)
                        return cached
                    finally:
                        pending.unlink(missing_ok=True)
            except (OSError, http.client.HTTPException) as error:
                if isinstance(error, urllib.error.HTTPError):
                    retry = error.code in (408, 429, 500, 502, 503, 504)
                    error.close()
                    if not retry:
                        raise OSError(f"GitHub LFS download failed for {name} (HTTP {error.code})") from None
                if attempt == 2:
                    raise OSError(f"GitHub LFS download failed for {name} after 3 attempts") from None
                time.sleep(2 ** attempt)

    def materialize(self, files, destinations, cache):
        self.prefetch(files)
        with subprocess.Popen([*self.command, "cat-file", "--batch"], stdin=subprocess.PIPE,
                              stdout=subprocess.PIPE) as reader:
            try:
                for name, (oid, mode) in sorted(files.items()):
                    output = destinations[name]
                    output.parent.mkdir(parents=True, exist_ok=True)
                    reader.stdin.write(oid.encode() + b"\n")
                    reader.stdin.flush()
                    info = reader.stdout.readline().split()
                    if len(info) != 3 or info[:2] != [oid.encode(), b"blob"]:
                        raise ValueError("Git did not return the selected object for " + name)
                    size = int(info[2])
                    if not 0 <= size <= MAX_BLOB:
                        raise ValueError("oversized Git blob: " + name)
                    check = hashlib.sha1(f"blob {size}\0".encode())
                    remaining = size
                    with output.open("xb") as stream:
                        while remaining:
                            block = reader.stdout.read(min(CHUNK, remaining))
                            if not block:
                                raise ValueError("incomplete Git blob: " + name)
                            check.update(block)
                            stream.write(block)
                            remaining -= len(block)
                    if reader.stdout.read(1) != b"\n" or check.hexdigest() != oid:
                        raise ValueError("Git blob failed verification: " + name)
                    if size < 1024:
                        data = output.read_bytes()
                        if data.startswith(b"version https://git-lfs.github.com/spec/"):
                            match = LFS.fullmatch(data)
                            if not match:
                                raise ValueError("invalid Git LFS pointer: " + name)
                            obj = self.fetch_lfs(name, match[1].decode(), int(match[2]), cache)
                            shutil.copyfile(obj, output)
                    output.chmod(mode)
                reader.stdin.close()
                if reader.stdout.read(1) or reader.wait():
                    raise ValueError("Git failed to complete the selected objects")
            finally:
                if reader.poll() is None:
                    reader.kill()


HOSTS = ("linux-x86_64", "linux-i686", "linux-aarch64", "linux-arm", "linux-armhf")


def elf_host(path):
    """Classify a Linux executable or shared library from its ELF identity."""
    with Path(path).open("rb") as stream:
        header = stream.read(64)
    if (len(header) < 52 or header[:4] != b"\x7fELF" or header[4] not in (1, 2)
            or header[5:7] != b"\x01\x01" or header[7] not in (0, 3)
            or header[16:18] not in (b"\x02\x00", b"\x03\x00") or header[20:24] != b"\x01\x00\x00\x00"):
        raise ValueError(f"expected a little-endian Linux ELF executable or shared library: {path}")
    bits = header[4]
    size, flags_at, ehsize_at = (52, 36, 40) if bits == 1 else (64, 48, 52)
    if len(header) < size or int.from_bytes(header[ehsize_at:ehsize_at + 2], "little") != size:
        raise ValueError(f"invalid ELF header size: {path}")
    machine = int.from_bytes(header[18:20], "little")
    host = {(2, 62): "linux-x86_64", (1, 3): "linux-i686", (2, 183): "linux-aarch64"}.get((bits, machine))
    if host:
        return host
    if (bits, machine) == (1, 40):
        flags = int.from_bytes(header[flags_at:flags_at + 4], "little")
        abi = flags & 0x600
        if flags >> 24 != 5 or abi == 0x600:
            raise ValueError(f"invalid ARM EABI version or contradictory float flags: {path}")
        # AAELF32: when neither float flag is present, base PCS is implied.
        host = "linux-armhf" if abi == 0x400 else "linux-arm"
        arm_interpreter(path, header, host)
        return host
    raise ValueError(f"unsupported ELF class {bits} and machine {machine}: {path}")


def arm_interpreter(path, header, host):
    offset = int.from_bytes(header[28:32], "little")
    stride = int.from_bytes(header[42:44], "little")
    count = int.from_bytes(header[44:46], "little")
    if not count:
        return
    if stride != 32 or offset < 52 or offset + count * stride > Path(path).stat().st_size:
        raise ValueError(f"invalid ARM ELF program header table: {path}")
    interpreters = {"ld-linux-armhf.so.3": "linux-armhf", "ld-musl-armhf.so.1": "linux-armhf",
                    "ld-linux.so.3": "linux-arm", "ld-musl-arm.so.1": "linux-arm"}
    with Path(path).open("rb") as stream:
        stream.seek(offset)
        table = stream.read(count * stride)
        for index in range(0, len(table), stride):
            item = table[index:index + stride]
            if int.from_bytes(item[:4], "little") != 3:  # PT_INTERP
                continue
            size = int.from_bytes(item[16:20], "little")
            if not 1 < size <= 4096:
                raise ValueError(f"invalid ARM ELF interpreter size: {path}")
            stream.seek(int.from_bytes(item[4:8], "little"))
            value = stream.read(size)
            if len(value) != size or value[-1:] != b"\0" or b"\0" in value[:-1]:
                raise ValueError(f"invalid ARM ELF interpreter path: {path}")
            loader = os.fsdecode(value[:-1]).rsplit("/", 1)[-1]
            if loader in interpreters and interpreters[loader] != host:
                raise ValueError(f"ARM ELF float flags conflict with {loader}: {path}")


ARM_HWCAP_BITS = {"vfp": 6, "neon": 12, "vfpv3": 13, "vfpv3d16": 14, "vfpv4": 16, "vfpd32": 19}


def arm_hwcap():
    """Read AT_HWCAP of this process from its runtime. QEMU supplies the guest aux vector."""
    if hasattr(os, "getauxval"):
        try:
            return os.getauxval(16)
        except (KeyError, OSError):
            pass
    import ctypes
    try:
        getauxval = ctypes.CDLL(None, use_errno=True).getauxval
    except (OSError, AttributeError) as error:
        raise ValueError("the ARM process runtime does not expose AT_HWCAP") from error
    getauxval.argtypes = [ctypes.c_ulong]
    getauxval.restype = ctypes.c_ulong
    ctypes.set_errno(0)
    value = getauxval(16)
    if not value and ctypes.get_errno():
        raise ValueError("the ARM process has no readable AT_HWCAP")
    return value


@lru_cache(maxsize=1)
def host_info():
    if sys.platform != "linux":
        return {"abi": None}
    # A 32-bit userspace on a 64-bit kernel and QEMU user-mode both need the
    # ABI of the running interpreter. The kernel machine name cannot select it.
    host = elf_host(sys.executable)
    result = {"abi": host}
    if host in ("linux-arm", "linux-armhf"):
        value = arm_hwcap()
        features = [name for name, bit in ARM_HWCAP_BITS.items() if value & (1 << bit)]
        if host == "linux-armhf" and "vfp" not in features:
            raise ValueError("ARM hard-float userspace requires VFP in the process AT_HWCAP")
        result.update(at_hwcap=value, features=features)
    return result


def current_host():
    return host_info()["abi"]


def require_cpu(metadata, host):
    required = metadata.get("required_hwcap", [])
    if (not isinstance(required, list) or any(not isinstance(name, str) or name not in ARM_HWCAP_BITS for name in required)
            or required and host not in ("linux-arm", "linux-armhf")):
        raise ValueError("invalid hardware capability requirement for " + str(host))
    missing = set(required) - set(host_info().get("features", []))
    if missing:
        raise ValueError(f"{metadata.get('member', 'package')} requires ARM AT_HWCAP {', '.join(sorted(missing))}")


def require_host(path, expected):
    actual = elf_host(path)
    if actual != expected:
        raise ValueError(f"{path} is {actual}; the selected host is {expected}")


def github_tool_release(tool, host, repository, asset):
    """Resolve a pinned release asset without consulting a mutable release index."""
    for key in ("tag", "asset"):
        if not re.fullmatch(r"[a-zA-Z0-9_+-][a-zA-Z0-9_.+-]*", asset[key]):
            raise ValueError(f"invalid GitHub release {key} for {tool}/{host}")
    url = f"{repository}/releases/download/{asset['tag']}/{asset['asset']}"
    if asset["tag"].lower() == "latest" or asset["format"] not in ("elf", "tar.xz"):
        raise ValueError("expected a pinned ELF or tar.xz release asset: " + url)
    checks = [("bytes", "sha256")]
    fields = {"tag", "asset", "format", "bytes", "sha256", "required_hwcap"}
    if tool == "uwvm2-ros" and "libatomic" in asset:
        library = asset["libatomic"]
        keys = {"url", "member", "package_bytes", "package_sha256", "bytes", "sha256"}
        if not isinstance(library, dict) or set(library) != keys:
            raise ValueError("incomplete Debian libatomic record for " + host)
        if (not library["url"].startswith("https://deb.debian.org/debian/pool/main/g/")
                or not library["url"].endswith(".deb")
                or not re.fullmatch(r"usr/lib/[\w-]+/libatomic\.so\.1\.\d+\.\d+", safe_path(library["member"]))):
            raise ValueError("invalid Debian libatomic archive or member for " + host)
        for size, sha in (("package_bytes", "package_sha256"), ("bytes", "sha256")):
            if type(library[size]) is not int or not 0 < library[size] <= MAX_BLOB or not HEX.fullmatch(library[sha]):
                raise ValueError("invalid Debian libatomic size or digest for " + host)
        fields.add("libatomic")
    if asset["format"] == "tar.xz":
        if asset.get("member") != tool:
            raise ValueError("unexpected host tool archive member: " + url)
        checks.append(("compressed_bytes", "compressed_sha256"))
        fields.update(("member", "compressed_bytes", "compressed_sha256"))
    if set(asset) - fields:
        raise ValueError("unexpected host release metadata: " + url)
    for size, sha in checks:
        if type(asset[size]) is not int or not 0 < asset[size] <= MAX_LFS or not HEX.fullmatch(asset[sha]):
            raise ValueError("invalid host tool release size or digest: " + url)
    require_cpu(asset, host)
    return dict(asset, provider="github-release", url=url, path="bin/" + tool)


def official_host_plan(tree, host, mode):
    releases = {}
    if mode != "source":
        if not tree.contains(HOST_RELEASES):
            raise ValueError(f"no official host binary release manifest for {host} at SDK commit {tree.commit}")
        lock = tree.json(HOST_RELEASES)
        if lock["schema"] != 1:
            raise ValueError("unsupported official host tool release manifest")
        releases = lock["tools"]
    result, missing = {}, []
    for tool, repository in HOST_TOOLS.items():
        if tool == "uwvm2-ros" and os.environ.get("WROS_SKIP_PREBUILT_VM") == "1":
            continue
        origin = tree.json(f"src/host-tools/{tool}/UPSTREAM.json")
        commit = origin["commit"]
        if origin["repository"] != repository or not re.fullmatch("[0-9a-f]{40}", commit):
            raise ValueError("invalid upstream host tool origin: " + tool)
        record = dict(host=host, repository=repository, commit=commit, installed_as="bin/" + tool)
        if tool == "uwvm2-ros":
            if not re.fullmatch("[0-9a-f]{40}", origin["tree"]):
                raise ValueError("invalid upstream VM tree")
            record["tree"] = origin["tree"]
            target = tree.json(VM_TARGET)
            if (commit, origin["tree"]) != (target["vm_commit"], target["vm_tree"]):
                raise ValueError("the VM origin does not match the ADM release target at SDK commit " + tree.commit)
        release = releases.get(tool, {})
        asset = release.get("hosts", {}).get(host) if release.get("commit") == commit else None
        if mode == "source":
            record["provider"] = "source"
        elif asset is not None:
            record.update(github_tool_release(tool, host, repository, asset))
        elif tool == "xmake" and host != "linux-x86_64":
            debian = tree.json(DEBIAN_XMAKE) if tree.contains(DEBIAN_XMAKE) else {}
            if debian and debian.get("schema") != 1:
                raise ValueError("unsupported Debian Xmake package manifest")
            package = debian.get("hosts", {}).get(host)
            if not package:
                missing.append(f"Xmake (Debian) for {host}")
                continue
            if not package.get("version") or not HEX.fullmatch(package["elf_sha256"]):
                raise ValueError("incomplete Debian Xmake release for " + host)
            # Debian's package version and signed archive identify this build.
            record = dict(provider="debian", host=host, package=package, sha256=package["elf_sha256"],
                          installed_as="bin/xmake", path="libexec/xmake/bin/xmake")
        else:
            missing.append(f"{tool} for {host} at upstream commit {commit}")
            continue
        result[tool] = record
    if missing:
        raise ValueError("no pinned official prebuilt release in this SDK revision: " + ", ".join(missing))
    return result


def host_manifest(tree, host=None):
    host = host or current_host()
    if host is None:
        raise ValueError("native SDK packages require Linux")
    manifest = tree.json(f"bin/packages/{host}/manifest.json")
    if manifest.get("schema") != 1 or manifest["host"] != host:
        raise ValueError("unsupported host package manifest")
    return manifest


def selection(args):
    language = ALIASES.get(args.language, args.language)
    if language in ("common-lisp", "ecl"):
        language = "cl"
    dotnet_aliases = {"cs": "csharp", "c#": "csharp", "fs": "fsharp", "f#": "fsharp", "vb": "visual-basic"}
    for name, command in DOTNET_COMMANDS.items():
        dotnet_aliases.update({command: name, command.removesuffix(".py"): name})
    language = dotnet_aliases.get(language, language)
    if args.platform == "robot_state" and args.mode == "binary" and language != "rust":
        canonical, mode = selection(argparse.Namespace(**(vars(args) | {"platform": "generic"})))
        if canonical not in STATE_LINKED or mode != "binary":
            raise ValueError("this robot_state client requires a separate bridge build with --mode bindings")
        return canonical, mode
    state_sources = args.platform == "robot_state" and language not in ("rust", "wrrs", "wrrs.py")
    if state_sources or (args.mode == "bindings" and args.platform != "robot_state"):
        if args.mode not in (None, "bindings"):
            raise ValueError("robot_state sources require --mode bindings or a separate --deployment-host compiler")
        aliases = {"kt": "kotlin", "pascaliso": "pascal", "wrkt": "kotlin",
                   "wrts": "typescript", "wrpascaliso": "pascal", "wrf": "fortran"}
        aliases.update({f"wr{name}": name for name in BINDING_LANGUAGES})
        language = aliases.get(language.removesuffix(".py"), language)
        if (language not in BINDING_LANGUAGES or args.platform not in PLATFORMS
                or (args.no_mte and language != "rust") or args.bootstrap or args.rust_bin
                or args.action == "rebuild"):
            raise ValueError("select an existing language and platform for a bindings-only install")
        return language, "bindings"
    if language in ("as", "wras", "wras.py"):
        language = "as"
        if args.mode != "bindings":
            if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                    or args.no_mte or args.bootstrap or args.rust_bin):
                raise ValueError("AssemblyScript installs a prebuilt compiler; select the guest profile when building")
            return "as", "binary"
    if language in DOTNET_COMMANDS:
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("the managed WASIp1 commands install a prebuilt toolchain for a supported platform")
        return language, "binary"
    if language in ("py", "wrpy", "wrpy.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Python installs precompiled WASIp1 profiles selected at project build time")
        return "py", "binary"
    if language in ("mruby", "rb"):
        language = "ruby"
    if language in ("typescript", "wrts", "wrts.py"):
        if (args.platform in PLATFORMS and args.platform != "generic" and args.mode == "bindings"
                and args.action != "rebuild" and not (args.no_mte or args.bootstrap or args.rust_bin)):
            return "typescript", "bindings"
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("TypeScript installs the native type checker and prebuilt JavaScript guest runtime")
        return "typescript", "binary"
    for name in INTERPRETERS:
        if language in (name, "wr" + name, "wr" + name + ".py"):
            if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                    or args.no_mte or args.bootstrap or args.rust_bin):
                raise ValueError(f"{name} requires a supported platform and a precompiled WASIp1 interpreter selection")
            return name, "binary"
    if language in ("kotlin", "kt", "wrkt", "wrkt.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Kotlin uses the official compiler and the prebuilt Java backend")
        return "kotlin", "binary"
    if language in ("nim", "wrnim", "wrnim.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Nim uses the prebuilt selection; its source build is documented in src/compilers/nim")
        return "nim", "binary"
    if language in ("fortran", "wrf", "wrf.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Fortran uses the prebuilt selection; its source build is documented in src/compilers/fortran")
        return "fortran", "binary"
    if language in ("pascal", "pascaliso", "wrpascaliso", "wrpascaliso.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Pascal uses the prebuilt selection; see src/compilers/pascal/iso for source builds")
        return "pascal", "binary"
    if language in ("moonbit", "wrmoonbit", "wrmoonbit.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary", "bindings")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("MoonBit uses the binary selection; see src/compilers/moonbit for source builds")
        return "moonbit", args.mode or "binary"
    if language in ("d", "wrd", "wrd.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("D uses the binary selection; see src/compilers/d for source builds")
        return "d", "binary"
    if language in ("ada", "wrada", "wrada.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary", "bindings")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Ada package units use the prebuilt GNAT LLVM frontend")
        return "ada", args.mode or "binary"
    if language in ("swift", "wrswift", "wrswift.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary", "bindings")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Embedded Swift uses the binary selection")
        return "swift", args.mode or "binary"
    if language in ("odin", "wrodin", "wrodin.py"):
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Odin installs a prebuilt compiler for the selected WASIp1 platform")
        return "odin", "binary"
    if language == "zig":
        if (args.platform not in PLATFORMS or args.action == "rebuild" or args.mode not in (None, "binary")
                or args.no_mte or args.bootstrap or args.rust_bin):
            raise ValueError("Zig installs prebuilt Linux executables; its source recipes are in src/compilers/zig")
        return "zig", "binary"
    if (language not in LANGUAGES and language not in DEFERRED) or args.platform not in PLATFORMS:
        raise ValueError("unknown language or platform; use 'list' for available selections")
    if args.action == "install" and args.mode == "source":
        raise ValueError("install only installs prebuilt inputs; use the rebuild action for a source build")
    if args.action == "rebuild" and args.mode not in (None, "source"):
        raise ValueError("rebuild requires source mode")
    mode = args.mode or ("source" if args.action == "rebuild" else "binary")
    if language == "go" and mode == "source":
        raise ValueError("use the Go and TinyGo source recipes in src/compilers/go and src/compilers/tinygo")
    if language == "rust":
        if args.platform == "robot_state" and mode == "bindings":
            if args.no_mte or args.bootstrap or args.rust_bin or args.action == "rebuild":
                raise ValueError("robot_state Rust bindings require an external wrrs toolchain")
            return language, mode
        if args.platform == "robot_state" and args.no_mte:
            raise ValueError("robot_state uses the wrrs toolchain for its indexed guest memory")
        if args.no_mte:
            if args.mode not in (None, "bindings") or args.action == "rebuild":
                raise ValueError("--no-mte at install time selects the upstream Rust bindings mode")
            mode = "bindings"
        elif mode == "bindings":
            raise ValueError("select --mode bindings --no-mte for the upstream Rust bindings")
    elif (
        ((args.platform != "generic" and language in ("as", "typescript")) or language in ("ada", "moonbit", "swift"))
        and mode == "bindings" and not args.no_mte and args.action != "rebuild"
    ):
        return language, mode
    elif mode == "bindings" or args.no_mte:
        raise ValueError("the --mode bindings and --no-mte install options are specific to upstream Rust")
    if language in DEFERRED and mode != "bindings":
        raise ValueError(f"{language} toolchain is not published for the per-memory ADM ABI at this revision.")
    if args.bootstrap and (mode != "source" or language not in CFAMILY):
        raise ValueError("--bootstrap applies to C-family source builds")
    if args.jobs and current_host() not in HOSTS and not (mode == "source" and language in COMMANDS):
        raise ValueError("--jobs requires a native host-tool or language build")
    if args.rust_bin and (mode != "source" or language not in ("rust", "wat")):
        raise ValueError("--rust-bin applies to a Rust or wrwat source build")
    if mode == "source" and args.prebuilt_only:
        raise ValueError("the bootstrap requires prebuilt inputs")
    return language, mode


def binding_roots(platform_name, language):
    if language not in BINDING_LANGUAGES or platform_name not in PLATFORMS:
        raise ValueError("unknown binding language or platform")
    directory = LANGUAGES.get(language, language)
    roots = [f"{INCLUDE}/universal/{directory}"]
    if language in ("objc", "objcpp"):
        roots.append(f"{INCLUDE}/universal/c")
        if language == "objcpp":
            roots.extend((f"{INCLUDE}/universal/c++", f"{INCLUDE}/universal/objcpp"))
    if platform_name == "generic":
        return roots
    if platform_name == "robot_state" and language == "rust":
        return [*roots, "platform/robot_state", "document/en/ros-memory.md", "document/zh/ros-memory.md"]
    roots.append(f"{INCLUDE}/platform/{platform_name}/{directory}")
    if language == "cpp":
        roots.append(f"{INCLUDE}/platform/{platform_name}/c")
    elif language == "objc":
        roots.append(f"{INCLUDE}/platform/{platform_name}/c")
    elif language == "objcpp":
        roots.extend((f"{INCLUDE}/platform/{platform_name}/objcpp",
                      f"{INCLUDE}/platform/{platform_name}/c++",
                      f"{INCLUDE}/platform/{platform_name}/c"))
    reader = {"c": "reader.h", "cpp": "reader.h", "objc": "reader.h", "objcpp": "reader.h",
              "rust": "reader.rs", "as": "reader.ts", "js": "reader.mjs"}.get(language)
    if reader:
        roots.append(f"{INCLUDE}/platform/shared/{reader}")
    return roots


def native_packages(manifest, artifacts, command=None):
    packages, installed = {}, set()
    for key, targets in artifacts.items():
        package = manifest["packages"][key]
        source = safe_path(package["path"])
        require_cpu(package, manifest["host"])
        if (not source.startswith("bin/packages/" + manifest["host"] + "/")
                or package.get("host", manifest["host"]) != manifest["host"]
                or source in packages or not targets or package.get("format") != "tar.xz"
                or not re.fullmatch(r"[A-Za-z0-9_+-]+", package["member"])):
            raise ValueError("duplicate or empty binary package")
        for size_key, hash_key in (("compressed_bytes", "compressed_sha256"), ("bytes", "sha256")):
            size = package[size_key]
            if type(size) is not int or not 0 < size <= MAX_BLOB or not HEX.fullmatch(package[hash_key]):
                raise ValueError("invalid package size or digest: " + source)
        for target in targets:
            rust_driver = command == "wrrs" and key.startswith("wrrs-") and re.fullmatch(
                r"lib/librustc_driver-[a-f0-9]+\.so", target)
            as_backend = key == "wras-memory" and target == "libexec/as/wras-memory"
            if safe_path(target) in installed or not (rust_driver or as_backend or target.startswith(("bin/", "share/toolchains/"))):
                raise ValueError("invalid native package destination: " + target)
            installed.add(target)
        packages[source] = (package, targets)
    if command and "bin/" + command not in installed:
        raise ValueError("release does not contain the selected native compiler")
    return packages


def cc_release_inputs(tree, entry):
    """Select the published resource archive, receipt, CRT and libraries for each C sysroot."""
    catalog_path, = (src for src, dest in entry["support_map"].items()
                     if dest == "share/toolchains/portable/distribution.json")
    catalog = tree.json(catalog_path)
    inputs = []
    required = {f"wasm{width}-wasip1{threads}/core3.0-{eh}-{mte}{adm}"
                for width, adm, mte in ((32, "", "nomte"), (64, "", "nomte"),
                                        (64, "-adm16", "nomte"), (64, "-adm16", "mte"))
                for threads in ("", "-threads") for eh in ("eh", "noeh")}
    if catalog["format"] != "wros-native-cc-v4" or set(catalog["libraries"]) != required:
        raise ValueError("expected the sixteen per-memory ADM C-family sysroot entries")
    for profile, library in catalog["libraries"].items():
        triple, flavor = profile.split("/")
        directory = "share/toolchains/portable/sysroots/" + profile
        receipt = directory + "/sysroots.json"
        inputs.extend((receipt, directory + "/" + safe_path(library["archive"])))
        target, = tree.json(receipt)["targets"]
        spec = target["guest_profile"]
        if (target["triple"] != triple or spec["triple"] != triple or spec["wasm_version"] != "3.0"
                or spec["address_bits"] != (64 if triple.startswith("wasm64") else 32)
                or spec["adm_bits"] != (16 if flavor.endswith("-adm16") else 0)
                or spec["mte"] != ("-mte-" in flavor) or spec["threads"] != triple.endswith("-threads")
                or spec["exceptions"] != flavor.split("-")[1]):
            raise ValueError("unexpected guest ABI in " + receipt)
        guest_lib = PurePosixPath(target["sysroot"]) / "lib" / triple
        for name in target["files"]:
            member = PurePosixPath(name)
            if member.parent == guest_lib / "sjlj" and member.suffix in (".o", ".a"):
                inputs.append(f"lib/{profile}/sjlj/{member.name}")
            elif (member.parent == guest_lib and member.suffix in (".o", ".a")
                    or member.name == "libclang_rt.builtins.a"):
                inputs.append(f"lib/{profile}/{member.name}")
    return inputs


def rust_release_inputs(tree, mode):
    """Select the host-independent Rust sysroot bundles and their exact WASIp1 runtime."""
    index_path = "lib/rust/sysroots.json"
    catalog = tree.json(index_path) if mode == "binary" else None
    inputs = [index_path] if catalog is not None else []
    expected = {}
    for width, adm, tag in ((32, "", "nomte"), (64, "", "nomte"),
                            (64, "-adm16", "nomte"), (64, "-adm16", "mte")):
        for threads in ("", "-threads"):
            for eh in ("eh", "noeh"):
                triple = f"wasm{width}-wasip1{threads}"
                flavor = f"core3.0-{eh}-{tag}{adm}"
                folder = f"lib/rust/{triple}/{flavor}"
                receipt = f"{folder}/sysroot.json"
                expected[f"{triple}-{flavor}"] = receipt
                libraries = {"libc.a", "crt1-command.o", "libclang_rt.builtins.a"}
                if eh == "eh":
                    libraries |= {"libunwind.a", "libc++abi.a"}
                if catalog is not None:
                    if set(tree.json(receipt)["c_runtime"]) != libraries:
                        raise ValueError("unexpected WASIp1 libraries in the Rust profile " + flavor)
                    inputs.extend((receipt, f"{folder}/sysroot.tar.xz"))
                inputs.extend(f"lib/{triple}/{flavor}/{name}" for name in sorted(libraries))
    if catalog is not None and (catalog["format"] != "wros-rust-stdlib-v1" or catalog["profiles"] != expected):
        raise ValueError("expected the sixteen WROS Rust sysroot packages")
    return inputs


def go_package_plan(tree, manifest):
    """Select one native wrgo driver, both backends and the Go guest archives."""
    host = manifest["host"]
    base = f"bin/packages/{host}/wrgo"
    compiler = "src/compilers"
    driver = f"{compiler}/go"
    tiny = f"{compiler}/tinygo"
    roots = [f"{driver}/{file}" for file in ("install_assets.py", "host_package.py", "rebuild.py",
                                            "build_host.py", "test_fixtures.py", "test-fixtures.json")]
    artifact_sets = {
        "go": {"go-wrgo": ["bin/wrgo"], **{f"go-{tool}": [f"share/toolchains/go/{tool}"]
                                          for tool in ("go", "asm", "compile", "link")}},
        "tinygo": {f"tinygo-{tool}": [f"share/toolchains/tinygo-llvm/{tool}"]
                   for tool in ("prepare-ir", "frontend")},
    }
    packages = native_packages(manifest, {tool: [f"share/toolchains/tinygo-llvm/{tool}"]
                                         for tool in ("clang", "wasm-ld")})
    for backend, artifacts in artifact_sets.items():
        index = f"{base}/{backend}/native.json"
        records = tree.json(index)
        if set(records) != set(artifacts):
            raise ValueError("incomplete Go native release: " + index)
        entries = native_packages(dict(host=host, packages=records), artifacts, "wrgo" if backend == "go" else None)
        if any(not name.startswith(f"{base}/{backend}/") for name in entries):
            raise ValueError("unexpected Go compiler package location")
        packages.update(entries)
        roots.append(index)
    for project in (driver, tiny):
        lock = f"{project}/upstream.json"
        roots.extend((lock, f"{project}/upstream/LICENSE"))
        roots.extend(f"{project}/upstream/{safe_path(name)}" for name in tree.json(lock)["local_files"])
    roots.extend((f"{tiny}/host-libraries.json", DEBIAN_INSTALLER, f"{driver}/upstream/PATENTS",
                  "include/sysroot/c"))
    for width, adm, tag in ((32, 0, False), (64, 0, False), (64, 16, False), (64, 16, True)):
        triple = f"wasm{width}-wasip1"
        for eh in ("eh", "noeh"):
            flavor = f"core3.0-{eh}-{'mte' if tag else 'nomte'}" + (f"-adm{adm}" if adm else "")
            folder = f"lib/{triple}/{flavor}"
            expected = dict(address_bits=width, adm_bits=adm, mte=tag, exceptions=eh, threads=False,
                            wasm_version="3.0", triple=triple)
            for suffix, simd128, bulk_memory in (("", False, True), ("-simd", True, True),
                                                 ("-no-bulk", False, False), ("-simd-no-bulk", True, False)):
                stem = f"{folder}/go-sysroot{suffix}"
                catalog = tree.json(stem + ".json")
                if any(catalog["guest_profile"].get(key) != value for key, value in expected.items()):
                    raise ValueError("unexpected Go guest ABI in " + stem)
                if catalog.get("codegen") != dict(simd128=simd128, bulk_memory=bulk_memory):
                    raise ValueError("unexpected Go code generation profile in " + stem)
                roots.extend((stem + ".json", stem + ".tar.xz"))
            roots.extend((f"{folder}/libtinygo_runtime.a", f"{folder}/libc.a", f"{folder}/libclang_rt.builtins.a"))
    return roots, packages


def host_distribution_inputs(dependencies):
    """Select the recipes needed for the host binaries in this release."""
    roots = [HOST_RELEASES]
    debian_xmake = dependencies["xmake"]["provider"] == "debian"
    vm_library = "libatomic" in dependencies.get("uwvm2-ros", ())
    if debian_xmake:
        roots.append(DEBIAN_XMAKE)
    if vm_library:
        roots.append(VM_LAUNCHER)
    if debian_xmake or vm_library:
        roots.append(DEBIAN_INSTALLER)
    return roots


def binary_host_inputs(tree, host):
    dependencies = official_host_plan(tree, host, "binary")
    roots = [*host_distribution_inputs(dependencies), "src/host-tools/xmake/UPSTREAM.json",
             "src/host-tools/uwvm2-ros/UPSTREAM.json", "src/compilers/official_dist.py", "install/install.py"]
    return roots, dependencies


def assemblyscript_package_plan(tree, host, platform_name):
    """Select the executable compiler, its native memory backend and public interfaces."""
    source = "src/compilers/as"
    node = "src/compilers/node"
    hosts = node + "/binary-hosts.json"
    directory = f"bin/packages/{host}/wras"
    release_name = directory + "/release.json"
    if not tree.contains(hosts) or host not in tree.json(hosts)["hosts"] or not tree.contains(release_name):
        raise ValueError(f"this revision has no precompiled AssemblyScript toolchain for {host}")
    release = tree.json(release_name)
    artifacts = {"wras-memory": ["libexec/as/wras-memory"]}
    if tree.json(hosts)["hosts"][host]["provider"] == "debian":
        artifacts["wras-node-builtins"] = ["share/toolchains/node/lib/wras-node-builtins"]
    if (release.get("schema") != 1 or release["host"] != host
            or set(release["packages"]) != set(artifacts)):
        raise ValueError("invalid AssemblyScript native backend release for " + host)
    # native_packages validates the package, ABI and all legal installation paths.
    packages = native_packages(release, artifacts)
    if any(not name.startswith(directory + "/") for name in packages):
        raise ValueError("unexpected AssemblyScript backend archive location")
    mappings = {ABI: ABI_INSTALLED, "src/xmake": "tools/xmake",
                "src/examples/as": "examples/as", "src/compilers/script_command.py": "bin/wras.py"}
    if platform_name != "generic":
        example = f"src/examples/{platform_name}/as"
        mappings[example] = f"examples/{platform_name}/as"
    roots, dependencies = binary_host_inputs(tree, host)
    roots.extend(aimdk_assets(platform_name))
    roots.extend(("LICENSE", release_name, hosts, node + "/UPSTREAM.json", node + "/install_host.py", node + "/debian_archive.py",
                  node + "/debian-runtime.json", node + "/licenses", DEBIAN_INSTALLER,
                  "src/compilers/sdk_layout.py", *binding_roots(platform_name, "as"),
                  f"platform/{platform_name}/platform.json", "document/en/languages/as.md",
                  "document/zh/languages/as.md"))
    roots.extend(f"{source}/{name}" for name in ("driver.py", "compiler.json", "compile.mjs",
                 "driver_lowering.mjs", "staging.ts", "UPSTREAM.json", "licenses"))
    roots.extend(f"{source}/compiler/{safe_path(name)}" for name in tree.json(source + "/compiler.json")["files"])
    roots.extend("src/compilers/cc/policy/" + name for name in ("artifacts.py", "guest_profile.py", "imports.py"))
    return tree.files([*roots, *mappings, *packages]), packages, mappings, [], dependencies


def kotlin_package_plan(tree, host, platform_name):
    if host not in HOSTS:
        raise ValueError("Kotlin requires one of the five Linux hosts")
    source = "src/compilers/jvm/kotlin"
    mappings = {ABI: ABI_INSTALLED, "src/xmake": "tools/xmake",
                "src/examples/kotlin": "examples/kotlin", source + "/wrkt.py": "bin/wrkt.py"}
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/kotlin"] = f"examples/{platform_name}/kotlin"
    roots, dependencies = binary_host_inputs(tree, host)
    roots.extend(("LICENSE", *mappings, source + "/upstream.json", source + "/install_assets.py",
                  f"{INCLUDE}/universal/kotlin",
                  *([] if platform_name == "generic" else [f"{INCLUDE}/platform/{platform_name}/kotlin"]),
                  f"platform/{platform_name}/platform.json",
                  "document/en/languages/kotlin.md", "document/zh/languages/kotlin.md"))
    return tree.files(roots), {}, mappings, [], dependencies


def wasip1_release_profiles():
    for width, adm, mte in ((32, 0, False), (64, 0, False), (64, 16, False), (64, 16, True)):
        for threads in (False, True):
            triple = f"wasm{width}-wasip1" + ("-threads" if threads else "")
            for exceptions in ("eh", "noeh"):
                flavor = f"core3.0-{exceptions}-{'mte' if mte else 'nomte'}" + (f"-adm{adm}" if adm else "")
                yield f"lib/{triple}/{flavor}", dict(address_bits=width, adm_bits=adm, mte=mte, exceptions=exceptions,
                                                     threads=threads, wasm_version="3.0", triple=triple)


def interpreter_version(tag, language):
    if language == "r":
        return tag.removeprefix("R-").replace("-", ".")
    if language == "tcl":
        return tag.removeprefix("core-").replace("-", ".")
    return tag.removeprefix("php-") if language == "php" else tag.removeprefix("v")


def interpreter_source_index(language):
    """Return the upstream source inventory shipped with the selected interpreter."""
    return {"cl": "upstream.json", "js": "quickjs/official-source.json",
            "perl": "upstream.git-blobs"}.get(language, "upstream.sha256")


def interpreter_release_members(lock, width, adm_bits, version, language):
    """Validate each interpreter against the published ABI and feature combinations."""
    sha = lock["sha256"]
    if (lock.get("schema") != 2 or lock.get("adm_bits") != adm_bits
            or lock.get("language") != language or lock.get("version") != version
            or lock.get("width") != width or not HEX.fullmatch(sha)
            or not HEX.fullmatch(lock["source_index_sha256"])
            or type(lock["bytes"]) is not int or not 0 < lock["bytes"] <= MAX_BLOB
            or lock["archive"] != f"wr{language}-{version}-{sha[:20]}.tar.xz"):
        raise ValueError(f"invalid {language} release manifest for wasm{width}")
    image = INTERPRETERS[language][1]
    expected = {path.replace("lib/", "shared/", 1) + "/" + image: profile
                for path, profile in wasip1_release_profiles() if (profile["address_bits"], profile["adm_bits"]) == (width, adm_bits)}
    if language == "r":
        expected = {name: profile for name, profile in expected.items() if profile["exceptions"] == "eh"}
    if language == "cl":
        expected = {name: profile for name, profile in expected.items()
                    if profile["exceptions"] == "eh" and not profile["threads"]}
    if language == "perl":
        ithreads = lock.get("ithreads", False)
        serial_noeh = lock.get("serial_noeh")
        if type(ithreads) is not bool or ("serial_noeh" in lock and serial_noeh not in ("nomte", "all")):
            raise ValueError("invalid Perl release profiles")
        expected = {name: profile for name, profile in expected.items()
                    if (profile["exceptions"] == "eh" and (ithreads or not profile["threads"]))
                    or (profile["exceptions"] == "noeh" and not profile["threads"] and
                        (serial_noeh == "all" or (serial_noeh == "nomte" and not profile["mte"])))}
    if language == "js":
        for path, profile in wasip1_release_profiles():
            if (profile["address_bits"], profile["adm_bits"]) == (width, adm_bits):
                expected[path + "/libquickjs.a"] = profile
                expected[path + "/quickjs.json"] = profile
    members = lock["members"]
    if not isinstance(members, dict) or members.keys() != expected.keys():
        raise ValueError(f"incomplete {language} profile set for wasm{width}")
    for name, profile in expected.items():
        member = members[name]
        if (any(member["profile"].get(key) != value for key, value in profile.items())
                or any(not HEX.fullmatch(member[key]) for key in ("sha256", "compiler_sha256", "closure_sha256"))
                or type(member["bytes"]) is not int or not 8 < member["bytes"] <= 128 * CHUNK):
            raise ValueError(f"invalid {language} interpreter metadata for {name}")
        if language == "tcl" and (not HEX.fullmatch(member["stdlib_sha256"])
                                  or type(member["template_bytes"]) is not int
                                  or not 20 < member["template_bytes"] < member["bytes"]):
            raise ValueError(f"invalid Tcl library and project segment for {name}")
    return members


def interpreter_package_plan(tree, host, language, platform_name="generic"):
    """Select an interpreter, its project packager and all supported guest profiles."""
    if host not in HOSTS:
        raise ValueError(f"{language} host tools require a supported Linux host")
    runtime, _, packager, header = INTERPRETERS[language]
    version = interpreter_version(tree.json(runtime + "/upstream.json")["tag"], language)
    version_pattern = r"[0-9]{4}-[0-9]{2}-[0-9]{2}" if language == "js" else r"[0-9]+\.[0-9]+\.[0-9]+"
    if not re.fullmatch(version_pattern, version):
        raise ValueError(f"invalid {language} upstream version")
    mappings = {"src/xmake": "tools/xmake", f"src/examples/{language}": f"examples/{language}",
                f"src/compilers/{language}/wr{language}.py": f"bin/wr{language}.py"}
    for module in ("guest_profile.py", "artifacts.py", "imports.py"):
        mappings["src/compilers/cc/policy/" + module] = "install/" + module
    roots, dependencies = binary_host_inputs(tree, host)
    source_index = interpreter_source_index(language)
    roots.extend(("LICENSE", *mappings, f"{runtime}/{packager}", runtime + "/upstream.json",
                  f"{runtime}/{source_index}", f"{runtime}/{header}", f"platform/{platform_name}/platform.json",
                  f"document/en/languages/{language}.md", f"document/zh/languages/{language}.md"))
    if language != "js":
        roots.extend(("src/compilers/stage_interpreter_sdk.py", f"{INCLUDE}/universal/{language}"))
        if platform_name != "generic":
            example = f"src/examples/{platform_name}/{language}"
            mappings[example] = f"examples/{platform_name}/{language}"
            roots.extend((example, f"{INCLUDE}/platform/{platform_name}/{language}"))
            roots.extend(aimdk_assets(platform_name))
    if language == "js":
        roots.extend((ABI, "src/compilers/sdk_layout.py", f"{INCLUDE}/universal/js",
                      *(f"{runtime}/{name}" for name in ("driver.py", "build_runtime.py", "link_image.py",
                        "entry.c", "embedded.c", "embedded.h", "project_read.S", "quickjs/LICENSE"))))
        if platform_name != "generic":
            example = f"src/examples/{platform_name}/js"
            mappings[example] = f"examples/{platform_name}/js"
            roots.extend((example, f"{INCLUDE}/platform/{platform_name}/js",
                          f"{INCLUDE}/platform/shared/reader.mjs"))
            roots.extend(aimdk_assets(platform_name))
    if language == "r":
        roots.extend(f"{runtime}/{name}" for name in tree.json(f"{runtime}/upstream.json")["license_files"])
        roots.extend((f"{runtime}/dependencies/sources.json", f"{runtime}/README.md", f"{runtime}/README.zh.md"))
        for dependency, record in tree.json(f"{runtime}/dependencies/sources.json").items():
            roots.extend(f"{runtime}/dependencies/{dependency}/{name}" for name in record["license_files"])
        roots.extend(("src/runtimes/tcl/upstream/compat/zlib/LICENSE", "src/compilers/fortran/llvm-project/flang-rt/LICENSE.TXT",
                      "src/compilers/cc/llvm-project/libunwind/LICENSE.TXT", "src/compilers/cc/llvm-project/compiler-rt/LICENSE.TXT"))
    if language == "perl":
        roots.extend(f"{runtime}/{name}" for name in tree.json(f"{runtime}/upstream.json")["license_paths"])
        roots.extend((f"{runtime}/cross.json", f"{runtime}/cross/LICENSE"))
    if language == "cl":
        roots.extend(f"{runtime}/upstream/{name}" for name in
                     ("COPYING", "src/gmp/COPYING", "src/gmp/COPYING.LIB", "src/bdwgc/README.md",
                      "src/bdwgc/libatomic_ops/LICENSE", "src/bdwgc/libatomic_ops/COPYING"))
    if language in ("php", "r", "perl", "cl"):
        libc = "src/compilers/cc/wasi-libc"
        roots.extend(f"{libc}/{path}" for path in ("LICENSE", "LICENSE-MIT", "LICENSE-APACHE", "LICENSE-APACHE-LLVM",
                     "libc-bottom-half/cloudlibc/LICENSE", "libc-top-half/musl/COPYRIGHT", "fts/musl-fts/COPYING"))
    if language == "php":
        for record in ("upstream.json", "port-sources.json"):
            roots.extend(f"{runtime}/{path}" for path in tree.json(f"{runtime}/{record}")["license_files"])
        roots.extend(f"{runtime}/{path}" for path in ("port-sources.json", "licenses", "upstream/Zend/asm/LICENSE",
                     "upstream/ext/date/lib/LICENSE.rst", "upstream/ext/standard/libavifinfo/LICENSE"))
    if language == "tcl":
        roots.extend(runtime + "/upstream/" + name for name in ("license.terms", "libtommath/LICENSE", "compat/zlib/LICENSE"))
        roots.extend((runtime + "/thread.sha256", runtime + "/thread/license.terms", "src/runtimes/php/wasi/LICENSE",
                      "src/runtimes/php/wasi/network/COPYRIGHT"))
    if language == "ruby":
        roots.extend((runtime + "/upstream/LICENSE", runtime + "/upstream/LEGAL"))
    perl_profiles = set()
    for base, (width, adm_bits) in GUEST_PACKAGE_ABIS.items():
        folder = f"bin/packages/{base}/wr{language}"
        release = folder + "/release.json"
        lock = tree.json(release)
        interpreter_release_members(lock, width, adm_bits, version, language)
        if language == "perl":
            perl_profiles.add((lock.get("ithreads", False), lock.get("serial_noeh")))
        tree.remember_archive(lock["sha256"], lock["bytes"])
        for filename in ("release.json", lock["archive"]):
            origin = f"{folder}/{filename}"
            mappings[origin] = f"share/uwros/{language}/{base}/{filename}"
            roots.append(origin)
    if language == "perl":
        if len(perl_profiles) != 1:
            raise ValueError("Perl release manifests disagree on available profiles")
        if perl_profiles.pop()[1] is not None:
            roots.extend(("src/runtimes/php/wasi/asyncify/BSDL", "src/runtimes/php/wasi/asyncify/COPYING",
                          "src/runtimes/php/port-sources.json"))
    return tree.files(roots), {}, mappings, [], dependencies


def typescript_package_plan(tree, host, platform_name):
    """Select the strict TypeScript compiler and its guest and host interfaces."""
    source = "src/compilers/typescript"
    lock = tree.json(source + "/debian-hosts.json")
    if lock.get("schema") != 1 or host not in lock["hosts"]:
        raise ValueError("no precompiled TypeScript host for " + str(host))
    mappings = {source + "/driver.py": "bin/wrts.py", "src/xmake": "tools/xmake",
                "src/examples/typescript": "examples/typescript"}
    roots, dependencies = binary_host_inputs(tree, host)
    roots.extend(("LICENSE", ABI, "src/compilers/sdk_layout.py", "src/compilers/official_dist.py", DEBIAN_INSTALLER,
                  f"{INCLUDE}/universal/typescript", f"platform/{platform_name}/platform.json",
                  "document/en/languages/typescript.md", "document/zh/languages/typescript.md"))
    roots.extend(f"{source}/{name}" for name in ("compiler", "compile.cjs", "compile.mjs", "project.mjs", "release.json",
                  "debian-hosts.json", "install_host.py", "UPSTREAM.json", "LICENSE.txt", "ThirdPartyNoticeText.txt"))
    if platform_name != "generic":
        example = f"src/examples/{platform_name}/typescript"
        mappings[example] = f"examples/{platform_name}/typescript"
        roots.append(f"{INCLUDE}/platform/{platform_name}/typescript")
        roots.extend(aimdk_assets(platform_name))
    return tree.files([*mappings, *roots]), {}, mappings, [], dependencies


def python_package_plan(tree, host, platform_name):
    if host not in HOSTS:
        raise ValueError("CPython tools require a supported Linux host")
    runtime = "src/runtimes/cpython"
    mappings = {"src/xmake": "tools/xmake", "src/examples/py": "examples/py", "src/compilers/py/wrpy.py": "bin/wrpy.py",
                "src/compilers/cc/policy/guest_profile.py": "install/guest_profile.py"}
    roots, dependencies = binary_host_inputs(tree, host)
    roots.extend(("LICENSE", *mappings, "src/abi/contract.json", INCLUDE + "/universal/py",
                  f"platform/{platform_name}/platform.json", "document/en/languages/py.md", "document/zh/languages/py.md",
                  runtime + "/upstream/Include", runtime + "/upstream/Lib", runtime + "/upstream/LICENSE"))
    roots.extend(runtime + "/" + name for name in ("bootstrap.py", "bundle.py", "entry.c", "link.py", "wasip1.py",
                                                    "release.py", "upstream.json", "upstream.sha256"))
    if platform_name != "generic":
        roots.append(f"{INCLUDE}/platform/{platform_name}/py")
        if tree.contains(f"src/examples/{platform_name}/py"):
            mappings[f"src/examples/{platform_name}/py"] = f"examples/{platform_name}/py"
            roots.append(f"src/examples/{platform_name}/py")
    roots.extend(aimdk_assets(platform_name))
    for base, (width, adm_bits) in GUEST_PACKAGE_ABIS.items():
        folder = f"bin/packages/{base}/wrpy"
        name = folder + "/release.json"
        if not tree.contains(name):
            raise ValueError(f"this commit has no CPython release for {base}")
        catalog = tree.json(name)
        expected = {path.removeprefix("lib/") for path, profile in wasip1_release_profiles()
                    if (profile["address_bits"], profile["adm_bits"]) == (width, adm_bits)}
        if (catalog.get("schema") != 2 or catalog.get("width") != width or catalog.get("adm_bits") != adm_bits
                or set(catalog["profiles"]) != expected):
            raise ValueError("invalid CPython release catalog for " + base)
        archives = {entry["archive"] for entry in catalog["profiles"].values()}
        if any(not re.fullmatch(r"python-[0-9a-f]{20}\.tar\.xz", archive) for archive in archives):
            raise ValueError("invalid CPython archive name")
        for entry in catalog["profiles"].values():
            tree.remember_archive(entry["sha256"], entry["bytes"])
        for filename in ("release.json", *sorted(archives)):
            origin = f"{folder}/{filename}"
            mappings[origin] = f"share/uwros/cpython/packages/{base}/{filename}"
            roots.append(origin)
    return tree.files(roots), {}, mappings, [], dependencies


def dotnet_package_plan(tree, host, language, platform_name="generic"):
    release_path = f"bin/packages/{host}/wrdotnet/release.json"
    if host not in DOTNET_HOSTS or not tree.contains(release_path):
        raise ValueError(f"this revision has no prebuilt {language} toolchain for {host}")
    release = tree.json(release_path)
    if (release.get("schema") != 2 or release["host"] != host or release["install_map"] != {"src/xmake": "tools/xmake"}
            or set(release["guests"]) != {"wasm64-wasip1", "wasm64_adm16-wasip1"}):
        raise ValueError("invalid Mono host release metadata")
    for abi, guest in release["guests"].items():
        if (not HEX.fullmatch(guest["sha256"])
                or guest["path"] != f"bin/packages/{abi}/wrdotnet/mono-{guest['sha256'][:20]}.tar.xz"
                or release["install_roots"].count(guest["path"]) != 1):
            raise ValueError("invalid Mono guest archive for " + abi)
        tree.remember_archive(guest["sha256"], guest["bytes"])
    managed = "src/runtimes/dotnet"
    mappings = {**release["install_map"], managed + "/driver.py": "bin/" + DOTNET_COMMANDS[language],
                "src/examples/" + language: "examples/" + language}
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/{language}"] = f"examples/{platform_name}/{language}"
    tools = {"mono-aot-cross": ["share/toolchains/dotnet/bin/mono-aot-cross"]}
    if host == "linux-armhf":
        tools["mono-aot-cross-wasm32"] = ["share/toolchains/dotnet/bin/mono-aot-cross-wasm32"]
    if set(release["packages"]) != tools.keys():
        raise ValueError("the Mono release does not contain the required host compilers")
    packages = native_packages(release, tools)
    roots, dependencies = binary_host_inputs(tree, host)
    roots.extend(("LICENSE", release_path, *mappings, *packages, *release["install_roots"],
                  f"{INCLUDE}/universal/{language}",
                  *([] if platform_name == "generic" else [f"{INCLUDE}/platform/{platform_name}/{language}"]),
                  f"platform/{platform_name}/platform.json", f"document/en/languages/{language}.md",
                  f"document/zh/languages/{language}.md"))
    return tree.files(roots), packages, mappings, [], dependencies


def install_interpreters(stage, language):
    """Extract the pinned guest images and check the uncompressed content of each profile."""
    runtime = stage / INTERPRETERS[language][0]
    version = interpreter_version(json.loads((runtime / "upstream.json").read_bytes())["tag"], language)
    source_index = digest(runtime / interpreter_source_index(language))
    for base, (width, adm_bits) in GUEST_PACKAGE_ABIS.items():
        folder = stage / "share/uwros" / language / base
        lock = json.loads((folder / "release.json").read_bytes())
        members = interpreter_release_members(lock, width, adm_bits, version, language)
        archive = folder / lock["archive"]
        if language in ("cl", "r") and (lock.get("source_manifest_sha256") != digest(runtime / "upstream.json")
                                       or lock.get("producer_sources", {}).get("project.py") != digest(runtime / "project.py")):
            raise ValueError(f"{language} source modifications or project format differ from the release")
        if language == "tcl" and lock["thread_source_index_sha256"] != digest(runtime / "thread.sha256"):
            raise ValueError("Tcl Thread source index differs from its release manifest")
        if lock["source_index_sha256"] != source_index or not manifest_file(archive, lock["bytes"], lock["sha256"]):
            raise ValueError(f"{language} interpreter archive or source index differs from its release manifest")
        seen = set()
        with tarfile.open(archive, "r|xz") as bundle:
            for item in bundle:
                if item.name not in members or item.name in seen or not item.isreg():
                    raise ValueError(f"unexpected {language} interpreter archive member")
                member = members[item.name]
                if item.size != member["bytes"]:
                    raise ValueError(f"incorrect {language} interpreter size for " + item.name)
                target = stage / item.name
                target.parent.mkdir(parents=True, exist_ok=True)
                with bundle.extractfile(item) as content, target.open("xb") as output:
                    shutil.copyfileobj(content, output, CHUNK)
                signature = b"!<arch>\n" if item.name.endswith(".a") else b"\0asm\x01\0\0\0"
                with target.open("rb") as content:
                    if language == "js" and item.name.endswith("/quickjs.json"):
                        receipt = json.load(content)
                        valid = receipt["profile"] == member["profile"] and receipt["compiler_sha256"] == member["compiler_sha256"]
                    else:
                        valid = content.read(8) == signature
                if not valid or not manifest_file(target, item.size, member["sha256"]):
                    raise ValueError(f"invalid {language} interpreter package member " + item.name)
                seen.add(item.name)
        if seen != members.keys():
            raise ValueError(f"{language} interpreter archive is missing a guest profile")
        archive.unlink()


def nim_package_plan(tree, platform_name="generic"):
    """Install the modified frontend alongside the C selection it uses."""
    host = current_host()
    if host not in HOSTS:
        raise ValueError("the Nim frontend requires one of the five Linux hosts")
    release = f"bin/packages/{host}/wrnim/release.json"
    manifest = tree.json(release)
    if (manifest.get("schema") != 1 or manifest.get("host") != host or
            not re.fullmatch(r"[0-9a-f]{40}", manifest.get("source", ""))):
        raise ValueError("invalid Nim compiler package manifest")
    tools = "share/toolchains/nim"
    source = "src/compilers/nim"
    packages = native_packages(manifest, {"wrnim-lower": [tools + "/bin/wrnim-lower"]})
    if any(not name.startswith(f"bin/packages/{host}/wrnim/") for name in packages):
        raise ValueError("unexpected Nim compiler package location")
    mappings = {
        ABI: ABI_INSTALLED,
        "src/xmake": "tools/xmake",
        "src/examples/nim": "examples/nim",
        source + "/wrnim.py": "bin/wrnim.py",
        source + "/upstream/lib": tools + "/lib",
        source + "/runtime": tools + "/runtime",
        source + "/upstream/copying.txt": tools + "/LICENSE",
        source + "/upstream.json": tools + "/upstream.json",
        source + "/README.md": "document/en/languages/nim.md",
        source + "/README.zh.md": "document/zh/languages/nim.md",
    }
    tool_inputs, dependencies = binary_host_inputs(tree, host)
    if manifest.get("startup_archives") is not True:
        raise ValueError("the Nim binary selection requires all 16 prebuilt startup archives")
    archive_root = f"lib/nim/{host}"
    for path, expected in wasip1_release_profiles():
        library = f"{archive_root}/{path.removeprefix('lib/')}"
        receipt = f"{library}/nim-runtime.json"
        profile = tree.json(receipt)["profile"]
        if any(profile.get(key) != value for key, value in expected.items()):
            raise ValueError("unexpected Nim runtime ABI in " + receipt)
        archive = f"{library}/libnim_runtime.a"
        mappings[receipt] = f"{path}/nim-runtime.json"
        mappings[archive] = f"{path}/libnim_runtime.a"
    extra_roots = [f"{INCLUDE}/universal/nim", f"platform/{platform_name}/platform.json"]
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/nim"] = f"examples/{platform_name}/nim"
        extra_roots.append(f"{INCLUDE}/platform/{platform_name}/nim")
    files = tree.files(["LICENSE", release, *mappings, *packages, *tool_inputs, *extra_roots])
    return files, packages, mappings, [], dependencies


def fortran_package_plan(tree, platform_name="generic"):
    """Select the native Flang executables and the complete WASIp1 runtime matrix."""
    host = current_host()
    if host not in HOSTS:
        raise ValueError("Fortran requires a supported Linux host")
    package_root = f"bin/packages/{host}/wrf/"
    release = package_root + "fortran.json"
    manifest = tree.json(release)
    if (manifest.get("schema") != 1 or manifest.get("host") != host or
            not re.fullmatch(r"[0-9a-f]{40}", manifest.get("upstream_llvm", ""))):
        raise ValueError("invalid Fortran compiler package manifest")
    source = "src/compilers/fortran"
    executables = {name: [f"share/toolchains/fortran/bin/{name}"] for name in ("flang", "wros-flang-mte")}
    packages = native_packages(manifest, executables)
    if any(not name.startswith(package_root) for name in packages):
        raise ValueError("unexpected Fortran compiler package location")

    mappings = {ABI: ABI_INSTALLED, "src/xmake": "tools/xmake", "src/examples/fortran": "examples/fortran",
                "src/compilers/cc/policy": "install", source + "/launch.py": "bin/wrf.py",
                source + "/README.md": "document/en/languages/fortran.md",
                source + "/README.zh.md": "document/zh/languages/fortran.md"}
    if host == "linux-arm":
        for name in ("COPYING3", "COPYING.RUNTIME", "upstream.json"):
            mappings[f"{source}/host-compat/gcc14/{name}"] = f"share/toolchains/fortran/licenses/armel-futex/{name}"
    roots = ["LICENSE", release, *mappings, *packages,
             *(f"{source}/{name}" for name in ("wrf.py", "build_runtime.py", "target.py", "upstream.json", "runtime"))]
    intrinsics = f"{source}/intrinsic-modules.json"
    roots.extend((intrinsics, f"{source}/llvm-project/flang/include/flang/Runtime/magic-numbers.h"))
    for name in tree.json(intrinsics):
        if not re.fullmatch(r"[a-z0-9_]+", name):
            raise ValueError("invalid Fortran intrinsic module path")
        roots.append(f"{source}/llvm-project/flang-rt/lib/runtime/{name}.f90")
    for path, expected in wasip1_release_profiles():
        receipt = f"{path}/fortran-runtime.json"
        record = tree.json(receipt)
        libraries = ("flang_main.o", "libflang_rt.a")
        if (record["format"] != "wros-flang-runtime-v1" or
                any(record["profile"].get(key) != value for key, value in expected.items()) or
                set(record["files"]) != set(libraries)):
            raise ValueError("unexpected Fortran runtime ABI in " + receipt)
        roots.extend((receipt, *(f"{path}/{name}" for name in libraries)))
    tool_inputs, dependencies = binary_host_inputs(tree, host)
    roots.extend((f"{INCLUDE}/universal/fortran", f"{INCLUDE}/universal/c", f"platform/{platform_name}/platform.json"))
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/fortran"] = f"examples/{platform_name}/fortran"
        roots.extend((f"src/examples/{platform_name}/fortran",
                      f"{INCLUDE}/platform/{platform_name}/fortran",
                      f"{INCLUDE}/platform/{platform_name}/c",
                      f"{INCLUDE}/platform/shared/reader.h"))
    return tree.files([*roots, *tool_inputs]), packages, mappings, [], dependencies


def pascal_package_plan(tree, platform_name="generic"):
    """Install the standard Pascal translator and its complete WASIp1 runtime matrix."""
    host = current_host()
    if host not in HOSTS:
        raise ValueError("standard Pascal requires a supported Linux host")
    package_root = f"bin/packages/{host}/wrpascal/"
    release = package_root + "release.json"
    manifest = tree.json(release)
    source = "src/compilers/pascal/iso"
    if (manifest.get("schema") != 1 or manifest.get("host") != host or
            manifest.get("source") != tree.json(source + "/upstream.json").get("commit") or
            not HEX.fullmatch(manifest.get("modified_source_sha256", ""))):
        raise ValueError("invalid Pascal translator package manifest")
    tool = "share/toolchains/pascal"
    packages = native_packages(manifest, {"p2c": [tool + "/bin/p2c"]})
    if any(not name.startswith(package_root) for name in packages):
        raise ValueError("unexpected Pascal compiler package location")
    producer = manifest.get("archive_producer", host)
    if producer not in HOSTS:
        raise ValueError("invalid Pascal WASIp1 archive producer")
    archive_root = f"lib/pascal/{producer}"
    mappings = {
        ABI: ABI_INSTALLED, "src/xmake": "tools/xmake", "src/examples/pascal": "examples/pascal",
        source + "/wrpascaliso.py": "bin/wrpascaliso.py", source + "/runtime": tool + "/runtime",
        source + "/upstream/COPYING": tool + "/LICENSE", source + "/upstream.json": tool + "/upstream.json",
        source + "/README.md": "document/en/languages/pascal.md",
        source + "/README.zh.md": "document/zh/languages/pascal.md",
        archive_root: "lib",
    }
    translator = source + "/upstream/src/"
    for name in ("loc.p2crc", "system.imp", "system.m2", "turbo.imp", "string.pas"):
        mappings[translator + name] = tool + "/home/" + name
    mappings[translator + "sys.p2crc"] = tool + "/home/p2crc"
    libraries = []
    for path, expected in wasip1_release_profiles():
        library = f"{archive_root}/{path.removeprefix('lib/')}"
        receipt = f"{library}/pascaliso-runtime.json"
        record = tree.json(receipt)
        if any(record["profile"].get(key) != value for key, value in expected.items()):
            raise ValueError("unexpected Pascal runtime ABI in " + receipt)
        libraries.extend((receipt, f"{library}/libpascaliso.a"))
    inputs, dependencies = binary_host_inputs(tree, host)
    extra_roots = [f"{INCLUDE}/universal/pascal", f"{INCLUDE}/universal/c", f"platform/{platform_name}/platform.json"]
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/pascal"] = f"examples/{platform_name}/pascal"
        extra_roots.extend((f"{INCLUDE}/platform/{platform_name}/pascal",
                            f"{INCLUDE}/platform/{platform_name}/c",
                            f"{INCLUDE}/platform/shared/reader.h"))
    return tree.files(["LICENSE", release, *mappings, *packages, *libraries, *inputs, *extra_roots]), packages, mappings, [], dependencies


def moonbit_package_plan(tree, platform_name="generic"):
    """Select the pinned upstream Moon compiler and prebuilt WASIp1 guest libraries."""
    host = current_host()
    source = "src/compilers/moonbit"
    release = source + "/release.json"
    manifest = tree.json(release)
    if manifest.get("schema") != 1 or host not in manifest["hosts"]:
        raise ValueError("no prebuilt MoonBit toolchain for this Linux host")
    origin = manifest["hosts"][host]
    producer = origin.get("archive_producer", host)
    if producer not in manifest["hosts"]:
        raise ValueError("invalid MoonBit WASIp1 archive producer")
    tool = "share/toolchains/moonbit"
    archive_root = f"lib/moonbit/{host}"
    payload_root = f"lib/moonbit/{producer}"
    bundle = "lib/moonbit/core-native.tar.xz"
    mappings = {
        ABI: ABI_INSTALLED, "src/xmake": "tools/xmake", "src/examples/moonbit": "examples/moonbit",
        "src/compilers/cc/policy": "install",
        source + "/wrmoonbit.py": "bin/wrmoonbit.py",
        release: tool + "/release.json", bundle: tool + "/core-native.tar.xz",
        source + "/README.md": "document/en/languages/moonbit.md",
        source + "/README.zh.md": "document/zh/languages/moonbit.md",
    }
    for path, expected in wasip1_release_profiles():
        library = f"{archive_root}/{path.removeprefix('lib/')}"
        receipt = f"{library}/moonbit-runtime.json"
        record = tree.json(receipt)
        if (any(record["profile"].get(key) != value for key, value in expected.items()) or
                record["moonc_sha256"] != origin["programs"]["moonc"]["sha256"]):
            raise ValueError("unexpected MoonBit runtime ABI in " + receipt)
        payload = f"{payload_root}/{path.removeprefix('lib/')}/libmoonbit.a"
        mappings[receipt] = f"{path}/moonbit-runtime.json"
        mappings[payload] = f"{path}/libmoonbit.a"
    inputs, dependencies = binary_host_inputs(tree, host)
    extra_roots = [f"{INCLUDE}/universal/moonbit", f"{INCLUDE}/universal/c", f"platform/{platform_name}/platform.json"]
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/moonbit"] = f"examples/{platform_name}/moonbit"
        extra_roots.extend((f"{INCLUDE}/platform/{platform_name}/moonbit",
                            f"{INCLUDE}/platform/{platform_name}/c",
                            f"{INCLUDE}/platform/shared/reader.h"))
    return (tree.files(["LICENSE", *mappings, source + "/install_assets.py", *inputs, *extra_roots]),
            {}, mappings, [], dependencies)


def d_package_plan(tree, platform_name="generic"):
    """Select the prebuilt D lowering adapter and hosted WASIp1 runtime profiles."""
    host = current_host()
    source = "src/compilers/d"
    upstream = tree.json(source + "/release.json")
    package_root = f"bin/packages/{host}/wrd/"
    release = package_root + "d.json"
    if not tree.contains(release):
        raise ValueError("no prebuilt D toolchain for this Linux host")
    manifest = tree.json(release)
    if (manifest.get("schema") != 1 or manifest.get("host") != host or
            manifest.get("ldc_commit") != upstream["commit"]):
        raise ValueError("invalid D toolchain release manifest")
    tool = "share/toolchains/d"
    helper = "wros-d-prepare-ir"
    upstream_native = upstream["native"].get(host)
    native_artifacts = {helper: [f"{tool}/bin/{helper}"]}
    if "ldc2" in manifest["packages"]:
        native_artifacts["ldc2"] = [f"{tool}/bin/ldc2"]
    elif upstream_native is None:
        raise ValueError("missing SDK-built LDC for this Linux host")
    packages = native_packages(manifest, native_artifacts)
    if any(not name.startswith(package_root) for name in packages):
        raise ValueError("unexpected D compiler package location")
    mappings = {
        ABI: ABI_INSTALLED, "src/xmake": "tools/xmake", "src/examples/d": "examples/d",
        source + "/launch.py": "bin/wrd.py",
        source + "/README.md": "document/en/languages/d.md", source + "/README.zh.md": "document/zh/languages/d.md",
    }
    for name in ("wrd.py", "build_runtime.py", "wasip1_gc.c", "betterc"):
        mappings[f"{source}/{name}"] = f"libexec/d/{name}"
    producer = manifest.get("runtime_archive_producer", host)
    if producer not in HOSTS:
        raise ValueError("invalid D WASIp1 archive producer")
    archive_root = f"lib/d/{producer}"
    for path, expected in wasip1_release_profiles():
        if expected["threads"]:
            continue
        relative = path.removeprefix("lib/")
        archive = f"{archive_root}/{relative}"
        record = tree.json(archive + "/runtime.json")
        names = ("libdruntime-ldc.a", "libphobos2-ldc.a")
        if (record.get("format") != "wros-d-runtime-v2" or record.get("ldc_release") != upstream["version"] or
                any(record["profile"].get(key) != value for key, value in expected.items()) or
                set(record["archives"]) != set(names)):
            raise ValueError("unexpected hosted D runtime ABI in " + archive)
        for name in (*names, "runtime.json"):
            mappings[f"{archive}/{name}"] = f"{tool}/lib/{relative.replace('/', '-')}/{name}"
    inputs, dependencies = binary_host_inputs(tree, host)
    support = [f"{source}/{name}" for name in ("release.json", "install_assets.py", "provision.py", "overlays", "qualification")]
    support.extend(f"{source}/{overlay['source_path']}" for overlay in upstream["source"]["overlays"].values()
                   if "source_path" in overlay)
    if upstream_native is None or upstream_native.get("format") == "deb":
        support.extend((f"{source}/debian-host.json", DEBIAN_INSTALLER))
    support.extend((f"{INCLUDE}/universal/d", f"{INCLUDE}/universal/c", f"platform/{platform_name}/platform.json"))
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/d"] = f"examples/{platform_name}/d"
        support.extend((f"{INCLUDE}/platform/{platform_name}/d",
                        f"{INCLUDE}/platform/{platform_name}/c",
                        f"{INCLUDE}/platform/shared/reader.h"))
    return (tree.files(["LICENSE", release, *mappings, *packages, *inputs, *support]),
            packages, mappings, [], dependencies)


def verify_native_guest_archives(stage, language, inventory):
    """Verify the installed library files against each release profile's receipt."""
    receipts = {
        "nim": ("nim-runtime.json", "libnim_runtime.a"),
        "pascal": ("pascaliso-runtime.json", "libpascaliso.a"),
        "moonbit": ("moonbit-runtime.json", "libmoonbit.a"),
        "fortran": ("fortran-runtime.json", None),
        "d": ("runtime.json", None),
    }
    receipt, archive = receipts[language]
    for directory, profile in wasip1_release_profiles():
        if language == "d":
            if profile["threads"]:
                continue
            name = directory.removeprefix("lib/").replace("/", "-")
            directory = f"share/toolchains/d/lib/{name}"
        record = json.loads((stage / directory / receipt).read_bytes())
        if archive:
            expected = {archive: record["archive_sha256"]}
        else:
            expected = record["archives" if language == "d" else "files"]
        for name, checksum in expected.items():
            path = f"{directory}/{name}"
            if inventory.get(path, {}).get("sha256") != checksum:
                raise ValueError("guest archive digest does not match its release receipt: " + path)


def odin_package_plan(tree, host, platform_name="generic"):
    """Select the modified Odin frontend and its upstream standard packages."""
    source = "src/compilers/odin"
    directory = f"bin/packages/{host}/wrodin"
    release = directory + "/release.json"
    if host not in HOSTS or not tree.contains(release):
        raise ValueError(f"this revision has no prebuilt Odin compiler for {host}")
    manifest = tree.json(release)
    if manifest.get("schema") != 1 or manifest.get("host") != host:
        raise ValueError("invalid Odin release manifest")
    tool = "share/toolchains/odin"
    packages = native_packages(manifest, {name: [f"{tool}/bin/{name}"] for name in ("odin", "wros-odin-prepare-ir")})
    if any(not name.startswith(directory + "/") for name in packages):
        raise ValueError("unexpected Odin compiler package location")
    mappings = {ABI: ABI_INSTALLED, "src/xmake": "tools/xmake", "src/examples/odin": "examples/odin",
                source + "/wrodin.py": "bin/wrodin.py"}
    lock = source + "/host-libraries.json"
    if host != "linux-x86_64":
        host_lock = f"{source}/hosts/{host}.json"
        if not tree.contains(host_lock):
            raise ValueError(f"this revision has no Odin host library manifest for {host}")
        mappings[host_lock] = lock
    else:
        mappings[lock] = lock
    for collection in ("base", "core", "shared", "LICENSE"):
        mappings[f"{source}/upstream/{collection}"] = f"{tool}/{collection}"
    roots, dependencies = binary_host_inputs(tree, host)
    extra_roots = [f"{INCLUDE}/universal/odin", f"platform/{platform_name}/platform.json"]
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/odin"] = f"examples/{platform_name}/odin"
        extra_roots.append(f"{INCLUDE}/platform/{platform_name}/odin")
    files = tree.files(["LICENSE", release, *mappings, *packages, *roots, *extra_roots, DEBIAN_INSTALLER, source + "/bindings.py",
                        source + "/upstream.json", source + "/install_assets.py",
                        "document/en/languages/odin.md", "document/zh/languages/odin.md"])
    return files, packages, mappings, [], dependencies


def llvm_frontend_package_plan(tree, host, language, platform_name="generic"):
    source = f"src/compilers/{language}"
    release = f"bin/packages/{host}/wrd/d.json"
    if host not in tree.json(source + "/upstream.json")["native"] or not tree.contains(release):
        raise ValueError(f"no prebuilt {language} toolchain for {host}")
    helper = "wros-d-prepare-ir"
    packages = native_packages(tree.json(release), {helper: [f"share/toolchains/{language}/bin/{helper}"]})
    mappings = {
        ABI: ABI_INSTALLED, "src/xmake": "tools/xmake", f"src/examples/{language}": f"examples/{language}",
        f"{source}/wr{language}.py": f"bin/wr{language}.py",
        source + "/README.md": f"document/en/languages/{language}.md",
        source + "/README.zh.md": f"document/zh/languages/{language}.md",
    }
    roots, dependencies = binary_host_inputs(tree, host)
    if language == "swift":
        mappings["src/qualification/swift/embedded"] = "examples/swift/src"
        mappings["src/qualification/swift/standalone"] = "examples/swift-standalone"
    else:
        roots.extend((source + "/host-libraries.json", DEBIAN_INSTALLER))
        native = f"bin/packages/{host}/wrada/release.json"
        helper = "wros-ada-scoped-storage"
        ada_tools = tree.json(native)
        if ada_tools["host"] != host or ada_tools["schema"] != 1:
            raise ValueError("invalid GNAT storage lowering package")
        packages.update(native_packages(ada_tools, {helper: [f"share/toolchains/ada/bin/{helper}"]}))
        mappings["src/runtimes/ada/adainclude"] = "include/sysroot/ada"
        mappings["src/runtimes/ada/COPYING3"] = "document/licenses/ada/GPL-3"
        mappings["src/runtimes/ada/COPYING.RUNTIME"] = "document/licenses/ada/GCC-exception-3.1"
        mappings["src/examples/ada-standalone"] = "examples/ada-standalone"
        roots.extend((native, "lib/ada/binding"))
        for _, expected in wasip1_release_profiles():
            triple = expected["triple"]
            mte = "mte" if expected["mte"] else "nomte"
            suffix = "-adm16" if expected["adm_bits"] else ""
            directory = f"lib/ada/{triple}-core3.0-{expected['exceptions']}-{mte}{suffix}"
            record = tree.json(directory + "/runtime.json")
            if (any(record["profile"].get(key) != val for key, val in expected.items())
                    or record["archive"] != "adalib/libgnat.a" or not HEX.fullmatch(record["sha256"])):
                raise ValueError("inconsistent GNAT ABI in " + directory)
            roots.extend(directory + "/" + file for file in ("runtime.json", "wasip1.atp", "adalib/libgnat.a"))
    roots.extend((f"{INCLUDE}/universal/{language}", f"{INCLUDE}/universal/c", f"platform/{platform_name}/platform.json"))
    if platform_name != "generic":
        mappings[f"src/examples/{platform_name}/{language}"] = f"examples/{platform_name}/{language}"
        roots.extend((f"{INCLUDE}/platform/{platform_name}/{language}",
                      f"{INCLUDE}/platform/{platform_name}/c",
                      f"{INCLUDE}/platform/shared/reader.h"))
    files = tree.files(["LICENSE", release, *mappings, *packages, *roots,
                        source + "/upstream.json", source + "/install_assets.py"])
    return files, packages, mappings, [], dependencies


def zig_package_plan(tree, host, platform_name):
    source = "src/compilers/zig"
    directory = f"bin/packages/{host}/wrzig"
    release = directory + "/release.json"
    if host not in HOSTS or not tree.contains(release):
        raise ValueError(f"this revision has no prebuilt Zig frontend for {host}")
    manifest = tree.json(release)
    if manifest.get("schema") != 1 or manifest.get("host") != host:
        raise ValueError("invalid Zig compiler release manifest")
    packages = native_packages(manifest, {"wrzig": ["bin/wrzig"], "wros-zig-mte": ["share/toolchains/zig/bin/wros-zig-mte"]})
    if any(not name.startswith(directory + "/") for name in packages):
        raise ValueError("unexpected Zig compiler package location")
    mappings = {ABI: ABI_INSTALLED, "src/xmake": "tools/xmake", "src/examples/zig": "examples/zig",
                source + "/README.md": "document/en/languages/zig.md", source + "/README.zh.md": "document/zh/languages/zig.md"}
    roots = [INCLUDE + "/universal/zig", "src/compilers/odin/bindings.py", f"platform/{platform_name}/platform.json"]
    if platform_name != "generic":
        binding = f"{INCLUDE}/platform/{platform_name}/zig"
        if not tree.contains(binding + "/root.zig"):
            raise ValueError(f"no Zig platform bindings have been published for {platform_name}")
        roots.append(binding)
        if tree.contains(f"src/examples/{platform_name}/zig"):
            mappings[f"src/examples/{platform_name}/zig"] = f"examples/{platform_name}/zig"
    pin = tree.json(source + "/upstream.json")
    roots.extend(source + "/upstream/" + safe_path(name) for name in pin["standard_library_overlays"])
    roots.extend(source + "/" + name for name in ("upstream.json", "driver.py", "prepare.py", "rebuild.py", "memory.c", "wasi_threads.c"))
    inputs, dependencies = binary_host_inputs(tree, host)
    return tree.files(["LICENSE", release, *roots, *mappings, *packages, *inputs]), packages, mappings, [], dependencies


def aimdk_assets(platform_name):
    if platform_name == "ros2":
        return ["platform/agilex/agilex.py", "platform/ros2/industrial.md", "platform/ros2/industrial.zh.md",
                *["platform/ros2/industrial/" + name for name in
                  ("catalog.json", "routes.json", "industrial.py", "ros_peer.py")]]
    if platform_name == "kuka":
        return ["platform/agilex/agilex.py", *["platform/kuka/" + name for name in ('kuka.py', 'catalog.json', 'routes.json', 'ros_peer.py', 'ros_backend.py', 'site_config.py', 'native.py', 'control.py', 'cyclic.py', 'rsi.py', 'transports.py', 'kss_handlers.hpp', 'kss_session.cpp', 'kss_session.py', 'native_api.json', 'README.md', 'README.zh.md')]]
    if platform_name == "kinova":
        return ["platform/agilex/agilex.py", *["platform/kinova/" + name for name in
                ("kinova.py", "catalog.json", "routes.json", "ros_peer.py", "ros_backend.py",
                 "site_config.py", "native.py", "native_api.json", "control.py", "classic.py", "classic_api.json", "classic_build.py", "classic_bridge.hpp", "cyclic.py", "cyclic.json", "README.md", "README.zh.md")]]
    if platform_name == "hello_robot":
        return ["platform/agilex/agilex.py", *["platform/hello_robot/" + name for name in
                ("hello_robot.py", "catalog.json", "routes.json", "ros_peer.py", "ros_backend.py",
                 "site_config.py", "native.py", "native_worker.py", "body_compat.py", "wacc.py", "native_api.json", "README.md", "README.zh.md")]]
    if platform_name == "franka":
        return ["platform/agilex/agilex.py", *["platform/franka/" + name for name in
                ("franka.py", "catalog.json", "routes.json", "ros_peer.py", "ros_backend.py",
                 "site_config.py", "native.py", "build_native.py", "native_bridge.hpp", "native_types.json", "plugins.json", "README.md", "README.zh.md", "cdr.md", "cdr.zh.md")]]
    if platform_name == "fourier":
        return ["platform/agilex/agilex.py", *["platform/fourier/" + name for name in
                ("fourier.py", "catalog.json", "routes.json", "ros_peer.py", "ros_backend.py", "site_config.py",
                 "native.py", "lcm_wire.py","aurora_native.cpp","build_aurora.py","fsav2_site.cpp","fsav3_site.cpp", "README.md", "README.zh.md")]]
    if platform_name == "flexiv":
        return ["platform/agilex/agilex.py", *["platform/flexiv/" + name for name in
                ("flexiv.py", "catalog.json", "routes.json", "ros_peer.py", "ros_backend.py", "site_config.py",
                 "rdk.py", "rdk_api.json", "rdk_values.py", "rdk_types.json","rdk_rt.hpp","rdk_rt_module.cpp","build_rdk_rt.py","rdk_header_digests.json", "README.md", "README.zh.md")]]
    if platform_name == "fanuc":
        return ["platform/agilex/agilex.py", *["platform/fanuc/" + name for name in
                ("fanuc.py", "catalog.json", "routes.json", "ros_peer.py", "ros_backend.py", "site_config.py", "stream_peer.py", "stream_layouts.json", "README.md", "README.zh.md")]]
    if platform_name == "elephant":
        return ["platform/agilex/agilex.py", *["platform/elephant/" + name for name in
                ("elephant.py", "catalog.json", "routes.json", "native_api.json", "native_backend.py", "native_cpp.py", "mycobot_bridge.cpp",
                 "ros_peer.py", "ros_backend.py", "site_config.py", "README.md", "README.zh.md")]]
    if platform_name == "doosan":
        return ["platform/agilex/agilex.py", *["platform/doosan/"+name for name in
                ("doosan.py","catalog.json","routes.json","ros_peer.py","ros_backend.py","site_config.py",
                 "drfl_backend.py","drfl_native.py","drfl_cycle.py","LICENSE-DRFL","drfl_worker.cpp","drfl_methods.inc","drfl_records.inc","drfl_api.json","README.md","README.zh.md")]]
    if platform_name == "dobot":
        return ["platform/agilex/agilex.py", *["platform/dobot/"+name for name in
                ("dobot.py","catalog.json","routes.json","ros_peer.py","ros_backend.py","site_config.py",
                 "native_backend.py","native_formats.py","atom_backend.py","atom_worker.cpp","LICENSE-tcp4","LICENSE-tcp6-v3","LICENSE-tcp6-v4","site_types.py","operator_backend.py","README.md","README.zh.md")]]
    if platform_name == "deep_robotics":
        return ["platform/agilex/agilex.py", *["platform/deep_robotics/"+name for name in
                ("deep_robotics.py","catalog.json","routes.json","ros_peer.py","ros_backend.py","site_config.py",
                 "native_backend.py","site_types.py","operator_backend.py","README.md","README.zh.md")]]
    if platform_name == "clearpath":
        return ["platform/agilex/agilex.py", *["platform/clearpath/"+name for name in
                ("clearpath.py","catalog.json","routes.json","ros_peer.py","ros_backend.py","site_config.py",
                 "site_types.py","operator_backend.py","README.md","README.zh.md")]]
    if platform_name == "boston_dynamics":
        return ["platform/agilex/agilex.py", *["platform/boston_dynamics/"+name for name in
                ("spot.py","spot.pb","spot-5.2.0.pb","orbit.pb","orbit.proto","orbit_backend.py",
                 "profiles.md","profiles.zh.md","catalog.json","routes.json","ros_peer.py","ros_backend.py",
                 "grpc_backend.py","operator_backend.py","README.md","README.zh.md")]]
    if platform_name == "booster":
        return ["platform/agilex/agilex.py", *["platform/booster/"+name for name in
                ("booster.py","catalog.json","routes.json","ros_peer.py","ros_backend.py","dds_backend.py",
                 "vendor_channel.cpp","vendor_topics.inc","policy.py","README.md","README.zh.md")]]
    if platform_name == "agilex":
        return ["platform/agilex/"+name for name in ("catalog.json","routes.json","agilex.py","ros_backend.py","ros_peer.py","README.md","README.zh.md")]
    if platform_name != "agibot":
        return []
    names = ("catalog.json", "routes.json", "aimdk.py", "ros_backend.py", "ros_peer.py", "README.md", "README.zh.md")
    return ["platform/agibot/" + name for name in names]


def package_plan(tree, platform_name, language, mode):
    """Include the same post-link memory tool in every SDK selection."""
    files, packages, mappings, sources, dependencies = _language_package_plan(tree, platform_name, language, mode)
    tool = "tools/secondary_memories.py"
    if tree.contains(tool):
        files.update(tree.files([tool, "src/compilers/cc/policy/imports.py",
                                 "src/compilers/cc/policy/artifacts.py",
                                 "document/en/ros-memory.md", "document/zh/ros-memory.md"]))
    if platform_name not in ("generic", "robot_state"):
        # The host-side generator needs both pinned catalogs even when the
        # selected platform has no .srv definitions. Include all four files
        # in the normal package manifest and digest checks.
        shared = f"{INCLUDE}/platform/shared"
        files.update(tree.files([f"{shared}/{name}" for name in
                                 ("service_bindings.py", "ros_services.py", "ros_services.json", "vendor_methods.json")]))
    return files, packages, mappings, sources, dependencies


def _language_package_plan(tree, platform_name, language, mode):
    if platform_name == "robot_state" and mode == "binary" and language in STATE_LINKED - {"rust"}:
        # Host toolchain is identical. The installed receipt, guest sources
        # and the C dependency all use the robot_state platform.
        files, packages, mappings, sources, dependencies = _language_package_plan(tree, "generic", language, mode)
        files.update(_language_package_plan(tree, platform_name, language, "bindings")[0])
        if language in ("java", "kotlin"):
            # The TeaVM and Kotlin launchers compile files from their src tree.
            root = f"{INCLUDE}/platform/robot_state/{language}"
            filename = "Guest.java" if language == "java" else "Guest.kt"
            mappings[f"{root}/{filename}"] = f"{root}/src/wros/robot_state/{filename}"
        return files, packages, mappings, sources, dependencies
    if platform_name == "robot_state" and (mode == "bindings" or language != "rust"):
        if mode != "bindings" or language not in STATE_BINDINGS:
            raise ValueError("invalid robot_state binding")
        roots = ["LICENSE", "platform/robot_state"]
        if language == "rust":
            roots.append(f"{INCLUDE}/universal/rust/uwrosv2")
        elif language in STATE_BRIDGES:
            # Require the exact reader, including the companion runtime for
            # declarations and Kotlin. Never package an unrelated fallback.
            readers = [language]
            if language in ("typescript", "kotlin"):
                readers.append({"typescript": "js", "kotlin": "java"}[language])
            roots.extend(f"{INCLUDE}/platform/robot_state/{reader}" for reader in readers)
        files = tree.files(roots)
        required = {"platform/robot_state/" + name for name in
                    ("guest.h", "memory.h", "session.c", "session.h", "projection.c", "projection.h")}
        if language == "rust":
            required.add("platform/robot_state/rust/lib.rs")
        elif language in STATE_BRIDGES:
            for reader in readers:
                required.update(f"{INCLUDE}/platform/robot_state/{reader}/{name}"
                                for name in STATE_GUEST_FILES[reader])
        if missing := sorted(required - files.keys()):
            raise ValueError("incomplete robot_state guest selection: " + ", ".join(missing))
        return files, {}, {}, [], {}
    if mode == "bindings":
        # This branch never resolves a host binary, invokes a compiler or
        # falls back from a requested binary installation.
        roots = ["LICENSE", ABI, f"platform/{platform_name}/platform.json",
                 f"platform/{platform_name}/README.md", f"platform/{platform_name}/README.zh.md",
                 *binding_roots(platform_name, language)]
        if language in ("typescript", "kotlin"):
            roots.extend(binding_roots(platform_name, {"typescript": "js", "kotlin": "java"}[language]))
        if language == "rust":
            roots.extend(["src/xmake", "src/examples/rust"])
        samples = f"src/examples/{platform_name}/{language}"
        if platform_name != "generic" and tree.contains(samples):
            roots.append(samples)
        for locale in ("en", "zh"):
            guide = f"document/{locale}/languages/{language}.md"
            if tree.contains(guide):
                roots.append(guide)
        return tree.files(sorted(set(roots))), {}, {}, [], {}
    if language == "as" and mode != "bindings":
        return assemblyscript_package_plan(tree, current_host(), platform_name)
    if language == "zig":
        return zig_package_plan(tree, current_host(), platform_name)
    if language == "odin":
        return odin_package_plan(tree, current_host(), platform_name)
    if language == "py":
        return python_package_plan(tree, current_host(), platform_name)
    if language in DOTNET_COMMANDS:
        return dotnet_package_plan(tree, current_host(), language, platform_name)
    if language == "typescript" and mode != "bindings":
        return typescript_package_plan(tree, current_host(), platform_name)
    if language in INTERPRETERS:
        return interpreter_package_plan(tree, current_host(), language, platform_name)
    if language == "kotlin":
        return kotlin_package_plan(tree, current_host(), platform_name)
    if language == "nim":
        return nim_package_plan(tree, platform_name)
    if language == "fortran":
        return fortran_package_plan(tree, platform_name)
    if language == "pascal":
        return pascal_package_plan(tree, platform_name)
    if language == "moonbit":
        return moonbit_package_plan(tree, platform_name)
    if language == "d":
        return d_package_plan(tree, platform_name)
    if language in ("ada", "swift"):
        return llvm_frontend_package_plan(tree, current_host(), language, platform_name)
    platform_manifest = f"platform/{platform_name}/platform.json"
    roots = ["LICENSE", "src/xmake", ABI, "src/examples/" + language, platform_manifest,
             f"platform/{platform_name}/README.md", f"platform/{platform_name}/README.zh.md",
             *binding_roots(platform_name, language)]
    for guide in tree.json(platform_manifest).get("guides", []):
        if not re.fullmatch(r"[a-z0-9_-]+(?:\.zh)?\.md", guide):
            raise ValueError("invalid platform guide filename: " + str(guide))
        roots.append(f"platform/{platform_name}/{guide}")
    if language in CFAMILY and language != "objc":
        roots.append("src/examples/objc/shared-allocator")
    for locale in ("en", "zh"):
        roots.extend((f"document/{locale}/install-xmake.md", f"document/{locale}/languages/{language}.md"))
        if language in CFAMILY:
            roots.extend((f"document/{locale}/cfamily-optional-instructions.md",
                          f"document/{locale}/cfamily-linear-memories.md", f"document/{locale}/cfamily-release.md",
                          f"document/{locale}/cfamily-profile-requests.md"))
    if language == "go":
        roots.extend(("src/examples/tinygo", "document/en/languages/tinygo.md", "document/zh/languages/tinygo.md"))
    mappings = {ABI: ABI_INSTALLED, "src/xmake": "tools/xmake", "src/examples": "examples"}
    if platform_name != "generic":
        roots.append(f"src/examples/{platform_name}/{language}")
        if language == "go" and tree.contains(f"src/examples/{platform_name}/tinygo"):
            roots.append(f"src/examples/{platform_name}/tinygo")
    if platform_name == "unitree":
        roots.append("platform/unitree/go2-low-state.contract")
    roots.extend(aimdk_assets(platform_name))
    packages, source_roots = {}, []
    cc_release = None
    if mode != "bindings":
        manifest = host_manifest(tree)
        if language == "go":
            inputs, packages = go_package_plan(tree, manifest)
            roots.extend(inputs)
            entry = {"support_roots": []}
        elif language == "java":
            record_path = f"bin/packages/{manifest['host']}/wrjava/java.json"
            record = tree.json(record_path)
            if record.get("schema") != 2 or record.get("host") != manifest["host"]:
                raise ValueError("invalid Java host release record")
            roots.extend([record_path, safe_path(record["jdk_lock"]), "src/compilers/jvm/package_inputs.py",
                          "src/compilers/jvm/prepare.py", "src/compilers/jvm/java-jars.json",
                          "src/compilers/jvm/driver/entry.c",
                          "src/compilers/jvm/upstream/core/src/main/resources/org/teavm/backend/c"])
            entry = {"support_roots": [], "source_roots": ["src/compilers/jvm"], "artifacts": {"wrjava": ["bin/wrjava"]}}
            manifest = dict(manifest, packages=dict(manifest["packages"], wrjava=record["launcher"]))
            if mode == "binary":
                release = "bin/packages/jar/wrjava"
                lock = tree.json(release + "/release.json")
                if not re.fullmatch(r"teavm-wros-[0-9a-f]{20}\.tar\.xz", lock["archive"]):
                    raise ValueError("invalid Java archive filename")
                roots.extend([release + "/release.json", release + "/" + lock["archive"]])
        elif language == "rust" and mode == "source" and language not in manifest["selections"]:
            # The Rust source recipe is shared. Resolve its Clang, LLVM ar and
            # LLD packages against the current host's manifest below.
            entry = host_manifest(tree, "linux-x86_64")["selections"]["rust"]
        elif language not in manifest["selections"]:
            raise ValueError(f"this SDK revision has no {language} {mode} selection for {manifest['host']}")
        else:
            entry = manifest["selections"][language]
        if mode == "binary" and language in COMMANDS and language != "go" and not entry.get("artifacts"):
            raise ValueError(f"no published {COMMANDS[language]} binary for {manifest['host']} at this SDK revision")
        binary_only = set(entry.get("binary_support_roots", [])) if mode == "source" else set()
        roots.extend(root for root in entry["support_roots"] if root not in binary_only)
        if mode == "binary" and language in CFAMILY:
            cc_release = entry
        for origin, target in entry.get("support_map", {}).items():
            safe_path(origin)
            safe_path(target)
            if origin not in entry["support_roots"] or origin in mappings and target != mappings[origin]:
                raise ValueError("invalid source mapping: " + origin)
            mappings[origin] = target
        packages.update(native_packages(manifest, entry.get("host_tools", {})))
        if mode == "source":
            source_roots = list(entry["source_roots"])
            roots.extend(source_roots)
        elif language in COMMANDS and language != "go":
            packages.update(native_packages(manifest, entry["artifacts"], COMMANDS[language]))
        roots.extend(packages)
    dependencies = {}
    if current_host() in HOSTS:
        dependencies = official_host_plan(tree, current_host(), mode)
        roots.extend(("src/host-tools/xmake/UPSTREAM.json",
                      "src/host-tools/uwvm2-ros/UPSTREAM.json", "src/compilers/official_dist.py", "install/install.py",
                      "document/en/host-tools.md", "document/zh/host-tools.md"))
        if mode == "source":
            roots.append("src/host-tools/install_official.py")
        else:
            roots.extend(host_distribution_inputs(dependencies))
    if cc_release is not None:
        resources = "share/toolchains/portable/sysroots"
        roots = [root for root in roots if root != resources and not root.startswith(resources + "/")]
        roots.extend(cc_release_inputs(tree, cc_release))
    if language == "rust" and mode != "bindings":
        roots.extend(rust_release_inputs(tree, mode))
    files = tree.files(roots)
    if mode == "binary" and language in ("objc", "objcpp"):
        # The archive receipts identify the source manifests from their build.
        for name, project in (("compiler", "compilers"), ("runtime", "runtimes")):
            snapshot = f"share/uwros/objc/sources/{name}.json"
            if snapshot in files:
                manifest = f"src/{project}/objc/upstream.json"
                del files[manifest]
                mappings[snapshot] = manifest
    if language in ("c", "cpp"):
        # GNUstep only contributes these two archives to the common flavor directory.
        files = {path: item for path, item in files.items()
                 if not (path.startswith("lib/") and path.rsplit("/", 1)[-1] in ("libobjc.a", "libuwrosobjc.a"))}
    return files, packages, mappings, source_roots, dependencies


def unpack_executable(archive, metadata, output, *, host=None):
    host = host or current_host()
    require_cpu(metadata, host)
    unpack_native_member(archive, metadata, output, host)


def unpack_native_member(archive, metadata, output, host):
    """Verify a single-member native archive for a specified Linux userspace ABI."""
    if not manifest_file(archive, metadata["compressed_bytes"], metadata["compressed_sha256"]):
        raise ValueError("compressed executable failed verification: " + metadata["path"])
    decoder = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=256 * CHUNK)
    size = metadata["bytes"]
    output.parent.mkdir(parents=True, exist_ok=True)
    with archive.open("rb") as src, tempfile.TemporaryFile(dir=output.parent) as tar:
        maximum = size + 16 * 1024
        while not decoder.eof:
            block = src.read(CHUNK) if decoder.needs_input else b""
            if not block and decoder.needs_input:
                raise ValueError("truncated XZ stream: " + metadata["path"])
            plain = decoder.decompress(block, max_length=min(CHUNK, maximum + 1 - tar.tell()))
            tar.write(plain)
            if tar.tell() > maximum:
                raise ValueError("tar exceeds declared member size and padding limit: " + metadata["path"])
        if src.read(1) or decoder.unused_data or tar.tell() % tarfile.BLOCKSIZE:
            raise ValueError("invalid XZ stream or tar length")
        tar.seek(0)
        header = tar.read(tarfile.BLOCKSIZE)
        member = tarfile.TarInfo.frombuf(header, "utf-8", "strict")
        if (header[257:263] != b"ustar\0" or member.type != tarfile.REGTYPE or member.linkname
                or member.name != metadata["member"] or member.mode != 0o755 or member.size != size):
            raise ValueError("expected one named, regular 0755 USTAR executable in " + metadata["path"])
        check = hashlib.sha256()
        remaining = size
        with output.open("xb") as target:
            while remaining:
                block = tar.read(min(CHUNK, remaining))
                if not block:
                    raise ValueError("incomplete tar member")
                target.write(block)
                check.update(block)
                remaining -= len(block)
        padding = tar.read()
        if (len(padding) < (-size % 512) + 1024 or any(padding) or check.hexdigest() != metadata["sha256"]):
            raise ValueError("invalid tar padding, extra member, or unverified executable")
    require_host(output, host)
    output.chmod(0o755)


def source_build(directory, scratch, language, args):
    if language == "wat":
        command = [sys.executable, "-I", "-B", directory / "src/compilers/wrwat/rebuild.py",
                   "--output", directory / "bin/wrwat"]
        if args.rust_bin:
            command += ["--rust-bin", args.rust_bin]
    elif language == "rust":
        command = [sys.executable, "-I", "-B", directory / "src/compilers/rust/rebuild.py",
                   "--work", scratch / "build", "--prefix", directory,
                   "--download-cache", args.prefix / ".cache/sha256",
                   "--jobs", str(args.jobs or 4), "--sysroots"]
        if args.rust_bin:
            command.extend(("--rust-bin", args.rust_bin))
    elif language in ("objc", "objcpp"):
        if not args.bootstrap:
            raise ValueError("a GNUstep source build requires --bootstrap /path/to/host-llvm")
        command = [sys.executable, "-I", "-B", directory / "src/compilers/objc/rebuild.py",
                   "--bootstrap", args.bootstrap, "--work", scratch / "build", "--prefix", directory,
                   "--language", language, "--jobs", str(args.jobs or 4)]
    elif language == "java":
        command = [sys.executable, "-I", "-B", directory / "src/compilers/jvm/prepare.py",
                   "--sdk", directory, "--host", current_host(), "--platform", args.platform,
                   "--work", scratch, "--mode", "source"]
    else:
        if not args.bootstrap:
            raise ValueError("a C/C++ source build requires --bootstrap /path/to/host-llvm")
        command = [sys.executable, "-I", "-B", directory / "src/compilers/cc/rebuild.py",
                   "--bootstrap", args.bootstrap, "--work", scratch / "build", "--prefix", directory,
                   "--language", language, "--matrix"]
        if args.jobs:
            command.extend(("--jobs", str(args.jobs)))
    if language == "wat":
        command.extend(["--download-cache", args.prefix / ".cache/sha256"])
        command.extend(["--work", scratch, "--jobs", str(args.jobs or 4)])
    env = dict(os.environ, TMPDIR=str(scratch), CARGO_NET_OFFLINE="true", WROS_DIST_CACHE=str(args.prefix / ".cache/sha256"))
    subprocess.run(command, env=env, check=True, stdout=sys.stderr)
    program = directory / "bin" / COMMANDS[language]
    if not program.is_file() or not os.access(program, os.X_OK):
        raise ValueError("source build did not produce the selected executable")
    if language == "wat":
        lock = directory / "third-parties/wat-mte/release.json"
        release = json.loads(lock.read_bytes())
        actual = digest(program)
        if actual != release["binary_sha256"]:
            release["source_build"] = {"commit": args.commit, "published_sha256": release["binary_sha256"]}
            release.update(binary_bytes=program.stat().st_size, binary_sha256=actual)
            # The canonical source lock may share its inode with the installed copy.
            replacement = scratch / "built-release.json"
            replacement.write_text(json.dumps(release, indent=2) + "\n")
            os.replace(replacement, lock)


def check_installed(directory, expected, host_tools):
    receipt = json.loads((directory / "selection.json").read_text())
    if any(receipt.get(key) != value for key, value in expected.items()):
        raise ValueError("selection directory belongs to a different installation: " + str(directory))
    for name, item in receipt["files"].items():
        target = directory / safe_path(name)
        if not manifest_file(target, item["bytes"], item["sha256"]) or target.stat().st_mode & 0o777 != item["mode"]:
            raise ValueError("installed file has changed: " + str(target))
    if expected["mode"] != "source":
        for tool in host_tools.values():
            check_prebuilt_tool(directory, tool)
    return receipt


def check_prebuilt_tool(directory, tool):
    program = directory / tool["path"]
    if (not program.is_file() or program.is_symlink() or not os.access(program, os.X_OK)
            or "bytes" in tool and program.stat().st_size != tool["bytes"]
            or digest(program) != tool["sha256"]):
        raise ValueError("installed host tool differs from its pinned prebuilt release: " + str(program))
    require_host(program, tool["host"])
    if "libatomic" in tool:
        library = tool["libatomic"]
        path = directory / VM_LIBDIR / "libatomic.so.1"
        if not manifest_file(path, library["bytes"], library["sha256"]):
            raise ValueError("installed Debian libatomic differs from the release: " + str(path))
        require_host(path, tool["host"])
        launcher = directory / "bin/wrvm"
        if (not launcher.is_file() or launcher.is_symlink() or not os.access(launcher, os.X_OK)
                or digest(launcher) != digest(directory / VM_LAUNCHER)):
            raise ValueError("installed VM launcher differs from the SDK: " + str(launcher))


def install_prebuilt_tools(stage, work, cache, dependencies, *, deployment_elf=None):
    fetch = runpy.run_path(str(stage / "src/compilers/official_dist.py"))["fetch_archive"]
    receipts = {}
    for name, tool in dependencies.items():
        if tool["provider"] == "debian":
            install_deb = runpy.run_path(str(stage / DEBIAN_INSTALLER))["install"]
            saved = install_deb(tool["host"], stage, work, cache)
            if saved["path"] != tool["path"] or saved["sha256"] != tool["sha256"]:
                raise ValueError("Debian Xmake differs from its locked ELF")
            receipts[name] = dict(saved, provider="debian", installed_as=tool["installed_as"])
        else:
            program = stage / tool["path"]
            program.parent.mkdir(parents=True, exist_ok=True)
            if name == "uwvm2-ros" and tool["provider"] == "local" and deployment_elf is not None:
                shutil.copyfile(deployment_elf, program)
                program.chmod(0o755)
            elif tool["format"] == "tar.xz":
                archive = fetch(tool["url"], tool["compressed_sha256"], cache, size=tool["compressed_bytes"])
                unpack_executable(archive, tool, program, host=tool["host"])
            else:
                downloaded = fetch(tool["url"], tool["sha256"], cache, size=tool["bytes"])
                shutil.copyfile(downloaded, program)
                program.chmod(0o755)
            receipts[name] = dict(tool)
            if "libatomic" in tool:
                library = tool["libatomic"]
                deb = fetch(library["url"], library["package_sha256"], cache, size=library["package_bytes"])
                unpack = runpy.run_path(str(stage / DEBIAN_INSTALLER))["unpack_package"]
                unpack(deb, {library["member"]: "libatomic.so.1"}, stage / VM_LIBDIR)
                launcher = stage / "bin/wrvm"
                shutil.copyfile(stage / VM_LAUNCHER, launcher)
                launcher.chmod(0o755)
                receipts[name].update(launcher="bin/wrvm", library_path=(VM_LIBDIR / "libatomic.so.1").as_posix())
        check_prebuilt_tool(stage, tool)
    dest = stage / "share/host-tools"
    dest.mkdir(parents=True, exist_ok=True)
    (dest / "origins.json").write_text(json.dumps(receipts, indent=2) + "\n")


def install(tree, args):
    language, mode = selection(args)
    selected, packages, mappings, source_roots, dependencies = package_plan(tree, args.platform, language, mode)
    host = current_host()
    identity = dict(schema=1, commit=tree.commit, host=host, platform=args.platform, language=language, mode=mode)
    prefix = args.prefix
    release_root = prefix / tree.commit
    if host and host != "linux-x86_64":
        release_root = release_root / host
    destination = release_root / args.platform / language / mode
    result = dict(**identity, host_cpu=host_info(), directory=str(destination))
    if mode != "bindings" and (language in ("nim", "fortran", "pascal", "moonbit", "d", "java", "ada", "swift", "odin", "zig", "py", "js") or language in DOTNET_COMMANDS):
        dependency = "cpp" if language == "fortran" else "c"
        dependency_options = {"language": dependency, "mode": "binary"}
        if language == "java" and args.action == "rebuild":
            dependency_options["action"] = "install"
        c_args = argparse.Namespace(**(vars(args) | dependency_options))
        result["c_toolchain"] = install(tree, c_args)["directory"]
    if language == "kotlin" and mode != "bindings":
        java_args = argparse.Namespace(**(vars(args) | {"language": "java", "mode": "binary"}))
        result["java_toolchain"] = install(tree, java_args)["directory"]
    if language == "typescript" and mode != "bindings":
        js_args = argparse.Namespace(**(vars(args) | {"language": "js", "mode": "binary"}))
        result["js_toolchain"] = install(tree, js_args)["directory"]
    if args.action == "plan":
        executables = {n: p[1] for n, p in packages.items()}
        return dict(**result, files=sorted(selected), executables=executables, official_host_tools=dependencies)
    if destination.exists():
        check_installed(destination, identity, dependencies)
        return result
    scratch = prefix / ".work"
    cache = prefix / ".cache/sha256"
    scratch.mkdir(parents=True, exist_ok=True)
    cache.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="install-", dir=scratch) as temporary:
        work = Path(temporary)
        stage = work / "sdk"
        stage.mkdir()
        targets = {}
        mapping_roots = sorted(mappings, key=len, reverse=True)
        for name in selected:
            mapped = name
            for origin in mapping_roots:
                if name == origin or name.startswith(origin + "/"):
                    mapped = mappings[origin] + name[len(origin):]
                    break
            targets[name] = (work / "archives" / name) if name in packages else stage / mapped
        if len(set(targets.values())) != len(targets) or stage / "selection.json" in targets.values():
            raise ValueError("duplicate installed path in selection")
        for metadata, _ in packages.values():
            tree.remember_archive(metadata["compressed_sha256"], metadata["compressed_bytes"])
        tree.materialize(selected, targets, cache)
        if language == "pascal" and mode == "binary":
            (stage / "bin/wrpascaliso.py").chmod(0o755)
        # Keep editable sources at their canonical paths when a private runtime copy is also needed.
        for name, installed in targets.items():
            if installed != stage / name and any(name == root or name.startswith(root + "/") for root in source_roots):
                canonical = stage / name
                canonical.parent.mkdir(parents=True, exist_ok=True)
                os.link(installed, canonical)
        for name, (metadata, outputs) in packages.items():
            first = stage / outputs[0]
            unpack_executable(targets[name], metadata, first, host=host)
            for alias in outputs[1:]:
                target = stage / alias
                target.parent.mkdir(parents=True, exist_ok=True)
                os.link(first, target)
        if args.action == "rebuild" and language in COMMANDS:
            source_build(stage, work, language, args)
        if language == "rust" and mode == "binary":
            subprocess.run([sys.executable, "-I", "-B", stage / "src/compilers/rust/bundle.py",
                            "--sdk", stage], check=True, stdout=sys.stderr)
        if language == "go" and mode != "bindings":
            subprocess.run([sys.executable, "-I", "-B", stage / "src/compilers/go/install_assets.py",
                            "--sdk", stage, "--host", host, "--work", work, "--cache", cache],
                           check=True, stdout=sys.stderr)
        if language == "moonbit" and mode != "bindings":
            install_moon = runpy.run_path(str(stage / "src/compilers/moonbit/install_assets.py"))["install"]
            install_moon(stage, cache, host, manifest_file, require_host)
        if language == "d" and mode != "bindings":
            install_d = runpy.run_path(str(stage / "src/compilers/d/install_assets.py"))["install"]
            install_d(stage, cache, host, require_host)
        if language == "ada" and mode != "bindings":
            install_ada = runpy.run_path(str(stage / "src/compilers/ada/install_assets.py"))["install"]
            install_ada(stage, cache, host, require_host)
        if language == "swift" and mode != "bindings":
            install_swift = runpy.run_path(str(stage / "src/compilers/swift/install_assets.py"))["install"]
            install_swift(stage, work, cache, host, require_host)
        if language == "odin" and mode != "bindings":
            install_odin = runpy.run_path(str(stage / "src/compilers/odin/install_assets.py"))["install"]
            install_odin(stage, work, cache, host, require_host)
        if language == "zig" and mode != "bindings":
            install_zig = runpy.run_path(str(stage / "src/compilers/zig/prepare.py"))["install_standard_library"]
            install_zig(stage, cache)
        if language == "typescript" and mode != "bindings":
            host_install = runpy.run_path(str(stage / "src/compilers/typescript/install_host.py"))["install"]
            host_install(host, stage, cache, require_host)
        if language == "as" and mode != "bindings":
            node_install = runpy.run_path(str(stage / "src/compilers/node/install_host.py"))["install"]
            node_install(stage, cache, host, require_host)
        if language in INTERPRETERS and mode != "bindings":
            install_interpreters(stage, language)
        if language == "py" and mode != "bindings":
            runpy.run_path(str(stage / "src/runtimes/cpython/release.py"))["install"](stage)
        if language in DOTNET_COMMANDS and mode != "bindings":
            install_dotnet = runpy.run_path(str(stage / "src/runtimes/dotnet/install_assets.py"))["install"]
            install_dotnet(stage, work, cache, host, require_host)
        if language == "java" and mode == "binary":
            install_java = runpy.run_path(str(stage / "src/compilers/jvm/prepare.py"))["prepare"]
            install_java(stage, host, args.platform, mode, work, cache)
            if args.platform == "robot_state":
                # TeaVM copies this entry to a private build directory. Resolve
                # sources via the matching C installation's public include root
                # so the installed trees can be moved without changing hashes.
                entry = stage / "src/compilers/jvm/driver/entry.c"
                prefix = "#include <uwrosv2/../../../../../platform/robot_state/"
                entry.write_text(prefix + "projection.c>\n" + prefix + "session.c>\n" +
                                 entry.read_text(encoding="utf-8"), encoding="utf-8")
        if language == "kotlin" and mode != "bindings":
            install_kotlin = runpy.run_path(str(stage / "src/compilers/jvm/kotlin/install_assets.py"))["install"]
            install_kotlin(stage, cache)
        if language in CFAMILY and mode != "bindings":
            # Fully validate and expand the guest sysroot before publishing a read-only installation.
            subprocess.run([sys.executable, "-I", "-B", stage / "install/portable_cc.py",
                            "--language", "c" if language == "c" else "cpp", "--sdk", stage], check=True, stdout=sys.stderr)
        if dependencies and args.action == "rebuild":
            subprocess.run([sys.executable, "-I", "-B", stage / "src/host-tools/install_official.py",
                            "--mode", "source", "--host", host, "--cache", cache.parent, "--work", work,
                            "--jobs", str(args.jobs or 2)],
                           check=True, stdout=sys.stderr)
        elif dependencies:
            install_prebuilt_tools(stage, work, cache, dependencies)
        inventory = {}
        hashes = {}
        for item in sorted(stage.rglob("*")):
            if item.is_symlink():
                raise ValueError("unexpected symlink in selection: " + str(item.relative_to(stage)))
            if item.is_file():
                info = item.stat()
                inode = (info.st_dev, info.st_ino)
                if inode not in hashes:
                    hashes[inode] = digest(item)
                inventory[item.relative_to(stage).as_posix()] = dict(bytes=info.st_size, mode=info.st_mode & 0o777,
                                                                    sha256=hashes[inode])
        if language in ("nim", "fortran", "pascal", "moonbit", "d") and mode != "bindings":
            verify_native_guest_archives(stage, language, inventory)
        receipt = dict(**identity, host_cpu=host_info(), files=inventory)
        (stage / "selection.json").write_text(json.dumps(receipt, indent=2) + "\n")
        destination.parent.mkdir(parents=True, exist_ok=True)
        try:
            stage.rename(destination)
        except OSError:
            if not destination.is_dir():
                raise
            check_installed(destination, identity, dependencies)
    return result


def check_platform_marker(tree, platform, program):
    """Reject known incompatible VM images before handoff.

    Published WROS ELF builds store the registered extension name literally.
    Presence alone cannot prove the ABI or the site policy. A signed deployment
    and an observation test are still required on the target.
    """
    if platform == "generic":
        return
    metadata = tree.json(f"platform/{safe_path(platform)}/platform.json")
    extension = metadata.get("extension", metadata)
    module = extension.get("module") if isinstance(extension, dict) else None
    if metadata.get("id") != platform or module != f"uwvm_ros_v2.platform_extension.{platform}.v1":
        raise ValueError("missing platform extension declaration")
    with program.open("rb") as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as image:
        if image.find(module.encode("ascii")) < 0:
            raise ValueError(f"target VM lacks {module}. Supply a reviewed matching --deployment-vm and --deployment-sha256")


def deployment_runtime(tree, args):
    """Stage a pinned deployment VM separately from the native build tools.

    No deployment executable is run by the installer. A build-host CPU check
    cannot establish target CPU compatibility. The deployer remains responsible
    for the site-specific runtime approval and verification.
    """
    target = args.deployment_host
    if target not in HOSTS:
        raise ValueError("unsupported deployment host")
    tool = official_host_plan(tree, target, "binary").get("uwvm2-ros")
    if not tool:
        raise ValueError("the deployment host requires a pinned VM")
    supplied = getattr(args, "deployment_vm", None)
    expected = getattr(args, "deployment_sha256", None)
    if (supplied is None) != (expected is None):
        raise ValueError("a reviewed VM and its expected digest must be provided together")
    if supplied is not None:
        if not re.fullmatch("[a-f0-9]{64}", expected) or not supplied.is_file() or supplied.is_symlink():
            raise ValueError("expected a regular VM ELF and a lowercase SHA-256")
        require_host(supplied, target)
        if digest(supplied) != expected:
            raise ValueError("deployment VM digest mismatch")
        check_platform_marker(tree, args.platform, supplied)
        # Retain the pinned loader dependencies, never the publisher attribution.
        tool = dict(host=target, path=tool["path"], installed_as=tool["installed_as"],
                    bytes=supplied.stat().st_size, sha256=expected, provider="local",
                    **({"libatomic": tool["libatomic"]} if "libatomic" in tool else {}))
    roots = ["src/compilers/official_dist.py", "src/host-tools/uwvm2-ros/UPSTREAM.json",
             VM_TARGET, HOST_RELEASES, "LICENSE"]
    if "libatomic" in tool:
        roots.extend([VM_LAUNCHER, DEBIAN_INSTALLER])
    files = tree.files(roots)
    dest = args.prefix / tree.commit / "deployment" / target
    if supplied is not None:
        dest = dest.with_name(target + "-" + expected)
    identity = dict(schema=1, commit=tree.commit, host=target, mode="binary", language="vm",
                    runtime_sha256=tool["sha256"])
    result = dict(directory=str(dest), **identity)
    if args.action == "plan":
        return dict(**result, official_host_tools={"uwvm2-ros": tool})
    if args.action != "install":
        raise ValueError("deployment runtime requires plan or install")
    dependencies = {"uwvm2-ros": tool}
    if not dest.exists():
        scratch = args.prefix / ".work"
        cache = args.prefix / ".cache/sha256"
        scratch.mkdir(exist_ok=True, parents=True)
        cache.mkdir(exist_ok=True, parents=True)
        with tempfile.TemporaryDirectory(dir=scratch, prefix="vm-") as tmp:
            stage = Path(tmp) / "runtime"
            stage.mkdir()
            tree.materialize(files, {k: stage / safe_path(k) for k in files}, cache)
            install_prebuilt_tools(stage, Path(tmp), cache, dependencies, deployment_elf=supplied)
            check_platform_marker(tree, args.platform, stage / tool["path"])
            inventory = {}
            for path in sorted(stage.rglob("*")):
                if path.is_symlink():
                    raise ValueError("unexpected symlink in deployment runtime")
                if path.is_file():
                    info = path.stat()
                    inventory[path.relative_to(stage).as_posix()] = dict(bytes=info.st_size,
                        mode=info.st_mode & 0o777, sha256=digest(path))
            (stage / "selection.json").write_text(json.dumps(dict(**identity, files=inventory), indent=2) + "\n")
            dest.parent.mkdir(parents=True, exist_ok=True)
            try:
                stage.rename(dest)
            except OSError:
                if not dest.is_dir():
                    raise
    check_installed(dest, identity, dependencies)
    check_platform_marker(tree, args.platform, dest / tool["path"])
    return result


def install_for_deployment(tree, args):
    """Use a compiler on the current host. Only the selected VM is for the deployment host."""
    if (args.action not in ("install", "plan") or args.mode not in (None, "binary")
            or args.deployment_host not in HOSTS or args.no_mte or args.bootstrap or args.rust_bin):
        raise ValueError("--deployment-host requires a binary plan or install and a supported Linux ABI")
    options = vars(args).copy()
    language, mode = selection(argparse.Namespace(**options))
    bindings = None
    options.pop("deployment_host")
    if args.platform == "robot_state" and mode == "bindings" and language in STATE_LINKED:
        options.update(language=language, mode="binary")
    elif args.platform == "robot_state" and mode == "bindings":
        bindings = install(tree, argparse.Namespace(**options))
        options.update(platform="generic", language=language, mode="binary")
    compiler = install(tree, argparse.Namespace(**options))
    if compiler["mode"] != "binary":
        raise ValueError("requested a precompiled producer but only bindings are available")
    vm = deployment_runtime(tree, args)
    result = dict(compiler=compiler, deployment_vm=vm, build_host=compiler["host"],
                  deployment_host=vm["host"], platform=args.platform, language=language)
    if bindings:
        result["bindings"] = bindings
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repository", type=Path)
    parser.add_argument("commit")
    parser.add_argument("prefix", type=Path)
    parser.add_argument("action", choices=("list", "plan", "install", "rebuild"))
    parser.add_argument("--language")
    parser.add_argument("--deployment-vm", type=Path,
                        help="use this reviewed target ELF in the deployment kit only, with --deployment-sha256")
    parser.add_argument("--deployment-sha256", help="expected digest of the reviewed target ELF")
    parser.add_argument("--deployment-host", metavar="LINUX-ABI",
                        help="install the local prebuilt compiler with a separate pinned deployment VM for this Linux ABI")
    parser.add_argument("--platform", required=True)
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--mode", choices=("binary", "source", "bindings"))
    modes.add_argument("--source", dest="mode", action="store_const", const="source", help="alias for --mode source")
    parser.add_argument("--prebuilt-only", action="store_true", help=argparse.SUPPRESS)
    parser.add_argument("--no-mte", action="store_true")
    parser.add_argument("--bootstrap", type=Path)
    parser.add_argument("--rust-bin", type=Path)
    parser.add_argument("--jobs", type=int, metavar="N", help="parallel jobs for source rebuilds")
    args = parser.parse_args()
    if (args.deployment_vm is not None or args.deployment_sha256 is not None) and not (
            args.deployment_host and args.deployment_vm and args.deployment_sha256):
        parser.error("--deployment-vm, --deployment-sha256 and --deployment-host must be supplied together")
    if args.deployment_host and args.action not in ("plan", "install"):
        parser.error("--deployment-host applies to plan and install")
    if args.jobs is not None and args.jobs < 1:
        parser.error("--jobs must be positive")
    if args.jobs is not None and args.action == "list":
        parser.error("--jobs applies to rebuild or a selection")
    if not re.fullmatch(r"[0-9a-f]{40}", args.commit):
        parser.error("expected an immutable Git commit")
    if args.action == "list":
        host = current_host()
        tree = GitTree(args.repository, args.commit, args.prefix / ".cache/git-manifests")
        selections = sorted(host_manifest(tree)["selections"]) if host in HOSTS else []
        if host in HOSTS and tree.contains(f"bin/packages/{host}/wrgo/go/native.json"):
            selections.append("go")
        extras = {}
        if host in HOSTS:
            node_hosts = "src/compilers/node/binary-hosts.json"
            if (tree.contains(f"bin/packages/{host}/wras/release.json") and tree.contains(node_hosts)
                    and host in tree.json(node_hosts)["hosts"]):
                extras["as"] = "wras.py"
            if tree.contains(f"bin/packages/{host}/wrzig/release.json"):
                extras["zig"] = "wrzig"
            if tree.contains(f"bin/packages/{host}/wrodin/release.json"):
                extras["odin"] = "wrodin.py"
            if all(tree.contains(f"bin/packages/{abi}/wrpy/release.json") for abi in GUEST_PACKAGE_ABIS):
                extras["py"] = "wrpy.py"
            if host in DOTNET_HOSTS and tree.contains(f"bin/packages/{host}/wrdotnet/release.json"):
                extras.update(DOTNET_COMMANDS)
            for name in INTERPRETERS:
                command = f"wr{name}.py"
                if (tree.contains(f"src/compilers/{name}/{command}") and
                        all(tree.contains(f"bin/packages/{abi}/wr{name}/release.json") for abi in GUEST_PACKAGE_ABIS)):
                    extras[name] = command
            ts_host = "src/compilers/typescript/debian-hosts.json"
            if "js" in extras and tree.contains(ts_host) and host in tree.json(ts_host)["hosts"]:
                extras["typescript"] = "wrts.py"
            for name, command, release in (("nim", "wrnim.py", "wrnim/release.json"),
                                           ("fortran", "wrf.py", "wrf/fortran.json"),
                                           ("pascal", "wrpascaliso.py", "wrpascal/release.json"),
                                           ("d", "wrd.py", "wrd/d.json")):
                if tree.contains(f"bin/packages/{host}/{release}"):
                    extras[name] = command
            moonbit = "src/compilers/moonbit/release.json"
            if tree.contains(moonbit) and host in tree.json(moonbit).get("hosts", {}):
                extras["moonbit"] = "wrmoonbit.py"
            ada = "src/compilers/ada/upstream.json"
            if (tree.contains(ada) and host in tree.json(ada)["native"] and
                    tree.contains(f"bin/packages/{host}/wrd/d.json")):
                extras["ada"] = "wrada.py"
            swift = "src/compilers/swift/upstream.json"
            if (tree.contains(swift) and host in tree.json(swift)["native"] and
                    tree.contains(f"bin/packages/{host}/wrd/d.json")):
                extras["swift"] = "wrswift.py"
            if (tree.contains(f"bin/packages/{host}/wrjava/java.json")
                    and tree.contains("bin/packages/jar/wrjava/release.json")):
                extras["java"] = COMMANDS["java"]
                if tree.contains("src/compilers/jvm/kotlin/upstream.json"):
                    extras["kotlin"] = "wrkt.py"
        result = dict(commit=args.commit, platforms=PLATFORMS, host=host, host_cpu=host_info(),
                      native=COMMANDS | extras,
                      host_selections=sorted(set(selections) | extras.keys()),
                      rust_modes=["binary", "source", "bindings"] if "rust" in selections else ["bindings"],
                      binding_languages=sorted(BINDING_LANGUAGES),
                      robot_state_bindings=list(STATE_BINDINGS),
                      robot_state_observation_readers=sorted(STATE_PROJECTIONS),
                      robot_state_guest_clients=list(STATE_BINDINGS),
                      robot_state_direct_clients=list(STATE_DIRECT),
                      robot_state_guest_bridges=sorted(STATE_BRIDGES),
                      robot_state_linked_toolchains=sorted(STATE_LINKED),
                      deployment_hosts=list(HOSTS),
                      robot_state_site=["py"],
                      bindings={"mode": "bindings supplies source interfaces only, no native toolchain",
                                "rust": "use --no-mte with upstream wasm32-unknown-unknown",
                                "robot_state": "bindings include guest session sources. Choose a linked toolchain or supply the bridge at link time"},
                      deferred_toolchains={lang: "awaiting per-memory ADM port" for lang in DEFERRED if lang not in extras})
    else:
        tree = GitTree(args.repository, args.commit, args.prefix / ".cache/git-manifests")
        result = install_for_deployment(tree, args) if args.deployment_host else install(tree, args)
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, KeyError, TypeError, lzma.LZMAError, tarfile.TarError, subprocess.CalledProcessError) as error:
        sys.exit(f"Installation failed: {error}")
