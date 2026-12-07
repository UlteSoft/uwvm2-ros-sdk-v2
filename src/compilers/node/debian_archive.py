"""Fetch a Debian host package and verify it against its signed archive entry."""
import hashlib
from http.client import IncompleteRead
import os
from pathlib import Path
import re
import tempfile
from urllib.parse import quote
from urllib.request import Request, urlopen


def package_archive(package, snapshot, cache, fetch):
    """Use the immutable snapshot if the live mirror has retired a binary."""
    path, digest, size = package["pool_path"], package["sha256"], package["size"]
    if (not path.startswith("pool/") or ".." in Path(path).parts or not re.fullmatch(r"[0-9a-f]{64}", digest)
            or not re.fullmatch(r"https://snapshot\.debian\.org/archive/debian/[0-9]{8}T[0-9]{6}Z/", snapshot)
            or not 0 < size <= 512 << 20):
        raise ValueError("invalid Debian archive entry")
    pinned = snapshot + quote(path, safe="/")
    for url in ("https://deb.debian.org/debian/" + quote(path, safe="/"), pinned):
        try:
            return fetch(url, digest, cache, size=size)
        except (OSError, ValueError, IncompleteRead):
            continue

    # Some snapshot responses advertise the complete length but terminate
    # early. Keep one private partial and verify the whole file before caching.
    with tempfile.NamedTemporaryFile(dir=cache, delete=False) as output:
        partial = Path(output.name)
    try:
        checksum = hashlib.sha256()
        with partial.open("wb") as output:
            while output.tell() < size:
                offset = output.tell()
                end = min(offset + 65536, size) - 1
                for attempt in range(3):
                    request = Request(f"{pinned}?bytes={offset}-{end}&attempt={attempt}",
                                      headers={"Range": f"bytes={offset}-{end}", "Accept-Encoding": "identity"})
                    try:
                        with urlopen(request, timeout=30) as reply:
                            if reply.status != 206 or reply.headers.get("Content-Range") != f"bytes {offset}-{end}/{size}":
                                raise ValueError("wrong range for " + path)
                            block = reply.read(end - offset + 1)
                        if not block:
                            raise OSError("empty range for " + path)
                    except (OSError, ValueError, IncompleteRead):
                        if attempt == 2:
                            raise
                        continue
                    checksum.update(block)
                    output.write(block)
                    break
        if checksum.hexdigest() != digest:
            raise ValueError("Debian package SHA-256 mismatch: " + path)
        result = Path(cache) / digest
        os.replace(partial, result)
        return result
    finally:
        partial.unlink(missing_ok=True)
