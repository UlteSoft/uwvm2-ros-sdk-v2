"""Check verified LFS transfers from GitHub's path and object endpoints."""

import argparse
import hashlib
import http.client
import io
import json
import runpy
import subprocess
import tempfile
import urllib.error
from pathlib import Path


DATA = b"SDK archive contents\n"
OID = hashlib.sha256(DATA).hexdigest()
ACTION = "https://objects.githubusercontent.com/fixture"
NAME = "lib/wasm64-wasip1/libc++.a"


class Interrupted(io.BytesIO):
    """Read one block, then report an interrupted HTTP response."""

    def read(self, amount):
        if self.tell():
            raise http.client.IncompleteRead(b"", len(DATA) - self.tell())
        return super().read(5)


class Endpoints:
    """Record requests and verify the content-addressed batch request."""

    def __init__(self, direct, fallback, batch_oid=OID):
        self.direct = direct
        self.fallback = fallback
        self.batch_oid = batch_oid
        self.calls = []

    def open(self, request, timeout):
        if isinstance(request, str):
            self.calls.append("media")
            assert request.endswith("/libc%2B%2B.a")
            if self.direct is None:
                raise urllib.error.HTTPError(request, 404, "Not Found", {}, io.BytesIO())
            return self.direct
        if request.get_method() == "POST":
            self.calls.append("batch")
            assert request.full_url.endswith(".git/info/lfs/objects/batch")
            assert json.loads(request.data)["objects"] == [{"oid": OID, "size": len(DATA)}]
            row = {"oid": self.batch_oid, "size": len(DATA), "actions": {"download": {"href": ACTION}}}
            return io.BytesIO(json.dumps({"objects": [row]}).encode())
        self.calls.append("object")
        assert request.full_url == ACTION
        return io.BytesIO(self.fallback)


def verify(sdk, scratch):
    installer = runpy.run_path(str(sdk / "install/install.py"))
    with tempfile.TemporaryDirectory(dir=scratch) as tmp:
        base = Path(tmp)
        repo = base / "empty.git"
        subprocess.run(["git", "init", "--bare", "--quiet", repo], check=True)
        tree = installer["GitTree"](repo, "1" * 40)
        for label, direct in (("valid", io.BytesIO(DATA)), ("missing", None),
                              ("short", io.BytesIO(DATA[:8])), ("partial", Interrupted(DATA)),
                              ("oversize", io.BytesIO(DATA * 2)), ("different", io.BytesIO(DATA.upper()))):
            cache = base / label
            cache.mkdir()
            endpoint = Endpoints(direct, DATA)
            tree.media = endpoint
            result = tree.fetch_lfs(NAME, OID, len(DATA), cache)
            assert result.read_bytes() == DATA and list(cache.iterdir()) == [cache / OID]
            assert tree.fetch_lfs(NAME, OID, len(DATA), cache) == result
            assert endpoint.calls == (["media"] if label == "valid" else ["media", "batch", "object"])

        for label, fallback, batch_oid in (("short-object", b"", OID), ("long-object", DATA * 2, OID),
                                           ("different-object", DATA.upper(), OID), ("wrong-oid", DATA, "0" * 64)):
            cache = base / label
            cache.mkdir()
            tree.media = Endpoints(io.BytesIO(b""), fallback, batch_oid)
            try:
                tree.fetch_lfs(NAME, OID, len(DATA), cache)
            except ValueError as error:
                assert "verification" in str(error) or "selected object" in str(error), error
            else:
                raise AssertionError(label)
            assert not list(cache.iterdir())
            assert tree.media.calls == (["media", "batch"] if label == "wrong-oid" else ["media", "batch", "object"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sdk", type=Path)
    parser.add_argument("scratch", type=Path, help="Existing writable project disk directory")
    args = parser.parse_args()
    verify(args.sdk, args.scratch)
    print("10 LFS transfer cases passed.")
