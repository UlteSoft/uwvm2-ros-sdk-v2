"""Exercise both installer stages when only one GitHub blob representation is available."""

import argparse
import base64
import hashlib
import io
import json
import runpy
import subprocess
import tempfile
import urllib.error
import urllib.request
from pathlib import Path
from unittest import mock


RAW = "application/vnd.github.raw+json"
JSON = "application/vnd.github+json"
DATA = b"print('SDK blob media regression')\n"
OID = hashlib.sha1(f"blob {len(DATA)}\0".encode() + DATA).hexdigest()
REVISION = "1" * 40


class BlobEndpoint:
    """Serve one representation and record each actual blob request."""

    def __init__(self, media, content):
        self.media = media
        self.content = content
        self.requests = []

    def open(self, request, timeout):
        url = request if isinstance(request, str) else request.full_url
        media = None if isinstance(request, str) else request.get_header("Accept")
        if url.endswith("/git/blobs/" + OID):
            self.requests.append(media)
            if media == self.media:
                data = self.content
                if media == JSON:
                    data = json.dumps({
                        "sha": OID, "encoding": "base64", "size": len(data),
                        "content": base64.b64encode(data).decode("ascii"),
                    }).encode()
                response = io.BytesIO(data)
                response.headers = {"Content-Length": str(len(data))}
                return response
        raise urllib.error.HTTPError(url, 404, "Missing representation", {}, io.BytesIO())


def check_stage(installer, scratch, media, data, expected_requests):
    with tempfile.TemporaryDirectory(dir=scratch) as repo:
        subprocess.run(["git", "init", "--bare", "--quiet", repo], check=True)
        tree = installer["GitTree"](repo, REVISION)
        endpoint = BlobEndpoint(media, data)
        tree.raw = endpoint
        name = "src/xmake/ros.lua"
        with mock.patch.object(tree, "fetch_git_blobs"), mock.patch.object(tree, "missing", return_value={OID: name}):
            if data == DATA:
                tree.raw_blob(name, OID, len(DATA))
                assert tree.git("cat-file", "blob", OID) == DATA
            else:
                try:
                    tree.raw_blob(name, OID, len(DATA))
                except OSError as error:
                    assert "failed Git blob verification" in str(error), error
                else:
                    raise AssertionError("second stage accepted an incorrect blob")
                result = subprocess.run([*tree.command, "cat-file", "-e", OID], capture_output=True)
                assert result.returncode != 0
        assert endpoint.requests == expected_requests


def verify(root, scratch):
    bootstrap = runpy.run_path(str(root / "install.py"))
    installer = runpy.run_path(str(root / "install" / "install.py"))
    for media in (RAW, JSON):
        endpoint = BlobEndpoint(media, DATA)
        with mock.patch.object(urllib.request, "build_opener", return_value=endpoint):
            assert bootstrap["raw_entry"](REVISION, OID) == DATA
        expected = [RAW] if media == RAW else [RAW, JSON]
        assert endpoint.requests == expected
        check_stage(installer, scratch, media, DATA, expected)

    # The API can describe a real blob while returning different bytes.
    # Both stages verify the Git hash after decoding the JSON.
    endpoint = BlobEndpoint(JSON, DATA.upper())
    with mock.patch.object(urllib.request, "build_opener", return_value=endpoint):
        try:
            bootstrap["raw_entry"](REVISION, OID)
        except ValueError as error:
            assert "verification failed" in str(error), error
        else:
            raise AssertionError("bootstrap accepted an incorrect blob")
    check_stage(installer, scratch, JSON, DATA.upper(), [RAW, JSON])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sdk", type=Path, help="Directory containing both frozen installer stages")
    parser.add_argument("scratch", type=Path, help="Existing writable project scratch directory")
    args = parser.parse_args()
    verify(args.sdk, args.scratch)
    print("Both stages verified raw and JSON blobs and rejected incorrect bytes.")
