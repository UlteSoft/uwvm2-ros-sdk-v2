"""Fetch immutable upstream distribution inputs into a content-addressed cache."""
import hashlib
import http.client
import os
from pathlib import Path
import re
import ssl
import tempfile
import time
import urllib.error
import urllib.request


def fetch_archive(url, sha256, cache, *, size=None):
    """Return the verified archive, reusing an earlier download with the same digest."""
    origins = ("https://static.rust-lang.org/dist/", "https://github.com/xmake-io/xmake/releases/download/",
               "https://github.com/UlteSoft/uwvm2-ros/releases/download/",
               "https://go.dev/dl/", "https://github.com/tinygo-org/tinygo/releases/download/",
               "https://ziglang.org/download/", "https://nodejs.org/dist/", "https://repo.maven.apache.org/maven2/",
               "https://github.com/JetBrains/kotlin/releases/download/",
               "https://github.com/adoptium/temurin21-binaries/releases/download/", "https://snapshot.debian.org/archive/",
               "https://deb.debian.org/debian/pool/", "https://cli.moonbitlang.com/binaries/",
               "https://cli.moonbitlang.com/cores/", "https://github.com/ldc-developers/ldc/releases/download/",
               "https://github.com/godunko/adawebpack/releases/download/", "https://download.swift.org/swift-6.4.3-release/", "https://builds.dotnet.microsoft.com/dotnet/Sdk/",
               "https://api.nuget.org/v3-flatcontainer/", "https://codeload.github.com/dotnet/runtime/tar.gz/",
               "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/")
    if not url.startswith(origins):
        raise ValueError("unexpected distribution URL: " + url)
    if not re.fullmatch("[0-9a-f]{64}", sha256):
        raise ValueError("invalid upstream digest")
    cache = Path(cache)
    cache.mkdir(parents=True, exist_ok=True)
    dest = cache / sha256
    if dest.is_file() and not dest.is_symlink() and (size is None or dest.stat().st_size == size):
        with dest.open("rb") as stream:
            if hashlib.file_digest(stream, "sha256").hexdigest() == sha256:
                return dest
    limit = size if size is not None else 512 << 20
    with tempfile.NamedTemporaryFile(dir=cache, delete=False) as out:
        partial = Path(out.name)
    try:
        for attempt in range(3):
            try:
                _download_verified(url, partial, sha256, size, limit)
                break
            except urllib.error.HTTPError as error:
                error.close()
                if error.code not in (408, 500, 502, 503, 504) or attempt == 2:
                    raise
            except urllib.error.URLError as error:
                if isinstance(error.reason, ssl.SSLCertVerificationError) or attempt == 2:
                    raise
            except (TimeoutError, ConnectionError, ssl.SSLEOFError, http.client.IncompleteRead):
                if attempt == 2:
                    raise
            time.sleep(2 ** attempt)
        os.replace(partial, dest)
    finally:
        partial.unlink(missing_ok=True)
    return dest


def _download_verified(url, partial, expected, size, limit):
    """Stream a fresh copy of a pinned archive into the private staging file."""
    checksum = hashlib.sha256()
    with urllib.request.urlopen(url, timeout=120) as response, partial.open("wb") as out:
        announced = response.headers.get("Content-Length", "")
        while block := response.read(1 << 20):
            if out.tell() + len(block) > limit:
                raise ValueError("oversized upstream download: " + url)
            out.write(block)
            checksum.update(block)
        length = out.tell()
        if announced.isdecimal() and length < int(announced):
            raise http.client.IncompleteRead(b"", int(announced) - length)
        if checksum.hexdigest() != expected or (size is not None and length != size):
            raise ValueError("upstream download failed verification: " + url)
