#!/usr/bin/env python3
"""Install one platform and language from the official WROS SDK repository."""
import argparse
import base64
import hashlib
import http.client
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time
import urllib.error
import urllib.parse
import urllib.request


REPO = "UlteSoft/uwvm2-ros-sdk-v2"
REPOSITORY = f"https://github.com/{REPO}.git"
ENTRY = "install/install.py"
COMMIT = re.compile(r"[0-9a-f]{40}")
MAX_ENTRY = 256 * 1024
MAX_METADATA_PACK = 128 * 1024 * 1024


def git_environment():
    env = {key: value for key, value in os.environ.items() if not key.startswith("GIT_")}
    env.update(GIT_CONFIG_GLOBAL=os.devnull, GIT_CONFIG_NOSYSTEM="1", GIT_TERMINAL_PROMPT="0",
               GIT_ALLOW_PROTOCOL="https", GIT_LFS_SKIP_SMUDGE="1", LC_ALL="C")
    return env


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


def bounded_response(response, limit):
    length = response.headers.get("Content-Length")
    if length is not None and not 0 <= int(length) <= limit:
        raise ValueError("oversized GitHub response")
    data = response.read(limit + 1)
    if len(data) > limit:
        raise ValueError("oversized GitHub response")
    if length is not None and len(data) != int(length):
        raise OSError("incomplete GitHub response")
    return data


def raw_entry(revision, oid):
    opener = urllib.request.build_opener(NoRedirect())

    def verified(data):
        return (0 < len(data) <= MAX_ENTRY
                and hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest() == oid)

    url = f"https://raw.githubusercontent.com/{REPO}/{revision}/{ENTRY}"
    try:
        data = read_github(opener, url, lambda response: bounded_response(response, MAX_ENTRY))
        if verified(data):
            return data
    except (OSError, http.client.HTTPException, ValueError):
        pass

    data = read_github_blob(opener, revision, ENTRY, oid,
                            lambda response: bounded_response(response, 2 * MAX_ENTRY + 4096))
    if verified(data):
        return data
    # Verify the object metadata and decoded bytes of the JSON representation.
    try:
        record = json.loads(data)
    except (ValueError, RecursionError):
        raise ValueError("GitHub returned an invalid installer blob") from None
    if (not isinstance(record, dict) or record.get("sha") != oid or record.get("encoding") != "base64"
            or type(record.get("size")) is not int or not 0 < record["size"] <= MAX_ENTRY
            or not isinstance(record.get("content"), str)):
        raise ValueError("invalid installer blob metadata")
    data = base64.b64decode(b"".join(record["content"].encode("ascii").split()), validate=True)
    if len(data) != record["size"] or not verified(data):
        raise ValueError("installer Git blob verification failed")
    return data


def restore_metadata(directory, pack, revision, env):
    """Import cached Git objects into the fresh repository before adding its remote."""
    if pack is None or not pack.is_file() or pack.is_symlink() or not 32 <= pack.stat().st_size <= MAX_METADATA_PACK:
        return False
    command = ["git", "-C", directory]
    with pack.open("rb") as source:
        result = subprocess.run([*command, "index-pack", "--stdin"], stdin=source,
                                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, env=env)
    if result.returncode:
        return False
    result = subprocess.run([*command, "cat-file", "-t", revision], capture_output=True, env=env)
    return result.returncode == 0 and result.stdout == b"commit\n"


def save_metadata(directory, pack, revision, entry_oid, env):
    """Cache only commit-and-tree metadata and the pinned installer for later actions."""
    command = ["git", "-C", directory]
    objects = subprocess.check_output([*command, "cat-file", "--batch-all-objects", "--unordered",
                                       "--batch-check=%(objecttype) %(objectname)"], env=env)
    required = {revision.encode(), entry_oid.encode()}
    selected = []
    for row in objects.splitlines():
        kind, oid = row.split()
        if kind == b"tree" or oid in required:
            selected.append(oid)
    if not required.issubset(selected):
        return
    pack.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=pack.parent, delete=False) as output:
        temporary = Path(output.name)
        try:
            subprocess.run([*command, "pack-objects", "--stdout", "--quiet"],
                           input=b"\n".join(selected) + b"\n", stdout=output, check=True, env=env)
            if 32 <= output.tell() <= MAX_METADATA_PACK:
                output.flush()
                os.replace(temporary, pack)
        finally:
            temporary.unlink(missing_ok=True)


def fetch_entry(directory, revision, env, metadata_cache=None):
    def git(*args):
        return subprocess.check_output(["git", "-C", directory, "-c", "protocol.version=2",
                                        "-c", "http.followRedirects=false", *args], env=env)

    def retry_git(*args):
        for attempt in range(3):
            try:
                return git(*args)
            except subprocess.CalledProcessError:
                if attempt == 2:
                    raise
                time.sleep(2 ** attempt)

    if revision is None:
        remote = retry_git("ls-remote", "--exit-code", REPOSITORY, "refs/heads/main").decode("ascii").split()
        if len(remote) != 2 or remote[1] != "refs/heads/main":
            raise ValueError("could not resolve the official main branch")
        revision = remote[0]
    if not COMMIT.fullmatch(revision):
        raise ValueError("--commit requires the complete lowercase 40-character commit ID")
    git("init", "--bare", "--quiet", "--template=")
    pack = metadata_cache / (revision + ".pack") if metadata_cache is not None else None
    try:
        cached = restore_metadata(directory, pack, revision, env)
    except OSError:
        cached = False
    git("config", "gc.auto", "0")
    git("config", "fetch.fsckObjects", "true")
    git("config", "http.followRedirects", "false")
    # A cached upload-pack advertisement can predate the pinned release object.
    git("config", "http.extraHeader", "Cache-Control: no-cache")
    git("remote", "add", "origin", REPOSITORY)
    git("config", "remote.origin.promisor", "true")
    git("config", "remote.origin.partialclonefilter", "blob:none")
    fetch = ("fetch", "--quiet", "--no-tags", "--no-recurse-submodules", "--depth=1")
    full_tree = False
    if not cached:
        try:
            retry_git(*fetch, "--filter=blob:none", "origin", revision)
            full_tree = True
        except subprocess.CalledProcessError:
            # A stale upload-pack can refuse the commit-and-trees request. Request just
            # the pinned commit, then let Git fetch its trees by their verified IDs.
            git(*fetch, "--filter=tree:0", "origin", revision)
            git("config", "remote.origin.partialclonefilter", "blob:none")
        if git("rev-parse", "--verify", "FETCH_HEAD^{commit}").decode("ascii").strip() != revision:
            raise ValueError("GitHub returned a different commit")
    entry = git("ls-tree", "-z", revision, "--", ENTRY).rstrip(b"\0").split(b"\t")
    if len(entry) != 2 or entry[1] != ENTRY.encode():
        raise ValueError(f"{revision} has no {ENTRY}. Use the root installer shipped with that revision.")
    mode, kind, oid = entry[0].decode("ascii").split()
    if mode not in ("100644", "100755") or kind != "blob" or not COMMIT.fullmatch(oid):
        raise ValueError("unexpected installer tree entry")
    size = None
    try:
        size = int(git("cat-file", "-s", oid))
        if not 0 < size <= MAX_ENTRY:
            raise ValueError("invalid installer size")
        data = git("cat-file", "blob", oid)
    except subprocess.CalledProcessError:
        data = raw_entry(revision, oid)
        if size is None:
            size = len(data)
        stored = subprocess.check_output(["git", "-C", directory, "hash-object", "-w", "--stdin"], input=data, env=env)
        if stored.strip() != oid.encode():
            raise ValueError("could not store the verified installer Git blob")
    if len(data) != size or hashlib.sha1(f"blob {size}\0".encode() + data).hexdigest() != oid:
        raise ValueError("installer Git object verification failed")
    if pack is not None and full_tree:
        try:
            save_metadata(directory, pack, revision, oid, env)
        except (OSError, subprocess.CalledProcessError) as error:
            print(f"Could not cache the Git metadata: {error}", file=sys.stderr)
    return revision, data


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", nargs="?", choices=("install", "plan", "list", "rebuild"), default="install",
                        help="install prebuilt packages (default), plan a selection, list it, or rebuild from source")
    parser.add_argument("--commit", help="pin a full Git commit (default: resolve main once)")
    parser.add_argument("--language", help="language ID from the selected revision (see list), for example c, cpp, rust, go, tinygo, py (python) or wat")
    parser.add_argument("--deployment-vm", type=Path,
                        help="use this reviewed target ELF in the deployment kit only, with --deployment-sha256")
    parser.add_argument("--deployment-sha256", help="expected digest of the reviewed target ELF")
    parser.add_argument("--deployment-host", metavar="LINUX-ABI",
                        help="install the local prebuilt compiler with a separate pinned deployment VM for this Linux ABI")
    parser.add_argument("--platform", default="generic", help="platform ID from the selected revision (see list)")
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--mode", choices=("binary", "source", "bindings"),
                       help="install defaults to binary; plan --mode source previews a rebuild")
    modes.add_argument("--source", dest="mode", action="store_const", const="source", help="alias for --mode source")
    parser.add_argument("--no-mte", action="store_true", help="select compatibility bindings built by an external Rust compiler")
    parser.add_argument("--prefix", type=Path, default=Path.home() / ".local/share/wros-sdk")
    parser.add_argument("--bootstrap", type=Path, help="host LLVM installation for a C-family source build")
    parser.add_argument("--rust-bin", type=Path, help="use the pinned official host toolchain bin directory for a Rust or WAT rebuild")
    parser.add_argument("--jobs", type=int, metavar="N", help="parallel jobs for source rebuilds")
    args = parser.parse_args()
    if (args.deployment_vm is not None or args.deployment_sha256 is not None) and not (
            args.deployment_host and args.deployment_vm and args.deployment_sha256):
        parser.error("--deployment-vm, --deployment-sha256 and --deployment-host must be supplied together")
    if args.deployment_host and (args.action not in ("plan", "install") or
                                 args.mode not in (None, "binary") or args.no_mte or
                                 args.bootstrap or args.rust_bin):
        parser.error("--deployment-host requires a precompiled binary plan or installation")
    if args.deployment_vm is not None:
        supplied = args.deployment_vm.expanduser()
        if supplied.is_symlink() or not supplied.is_file() or not re.fullmatch("[a-f0-9]{64}", args.deployment_sha256):
            parser.error("expected a regular VM ELF and a lowercase SHA-256")
    if args.action == "install" and args.mode == "source":
        parser.error("install only installs prebuilt inputs; use the rebuild action for a source build")
    if args.action == "rebuild" and args.mode not in (None, "source"):
        parser.error("rebuild requires source mode")
    if args.action != "list" and not args.language:
        parser.error("--language is required for install, plan and rebuild")
    if args.commit is not None and not COMMIT.fullmatch(args.commit):
        parser.error("--commit requires a complete lowercase 40-character commit ID")
    if args.jobs is not None and args.jobs < 1:
        parser.error("--jobs must be positive")
    if args.jobs is not None and args.action == "list":
        parser.error("--jobs applies to rebuild or a selection")

    prefix = args.prefix.expanduser().resolve()
    scratch = prefix / ".work"
    scratch.mkdir(parents=True, exist_ok=True)
    env = git_environment()
    with tempfile.TemporaryDirectory(prefix="fetch-", dir=scratch) as directory:
        workspace = Path(directory)
        repository = workspace / "objects.git"
        repository.mkdir()
        commit, entry = fetch_entry(repository, args.commit, env, prefix / ".cache" / "git-metadata")
        bootstrap = workspace / "install.py"
        bootstrap.write_bytes(entry)
        command = [sys.executable, "-I", "-B", str(bootstrap), str(repository), commit, str(prefix),
                   args.action, "--platform", args.platform]
        # Older second stages accepted --mode binary and still compiled host tools.
        # A stage that predates this protocol must reject the request before installation.
        if args.action in ("install", "plan") and args.mode != "source":
            command.append("--prebuilt-only")
        for key in ("language", "mode", "bootstrap", "rust_bin", "jobs", "deployment_host", "deployment_vm", "deployment_sha256"):
            value = getattr(args, key)
            if value is not None:
                if isinstance(value, Path):
                    value = value.expanduser().resolve()
                command.extend(("--" + key.replace("_", "-"), str(value)))
        if args.no_mte:
            command.append("--no-mte")
        env["TMPDIR"] = str(workspace)
        return subprocess.run(command, env=env).returncode


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, http.client.HTTPException, subprocess.CalledProcessError) as error:
        sys.exit(f"Installation failed: {error}")
