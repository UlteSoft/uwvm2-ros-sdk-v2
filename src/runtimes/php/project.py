"""Store an external PHP project's entry point and files in a passive Wasm segment."""
import os
from pathlib import Path
import struct

from artifacts import MAGIC, sections, uleb

SIGNATURE = b"WRPHP1\0\0"
HEADER = struct.Struct("<8sII")
RECORD = struct.Struct("<II")
EMPTY = HEADER.pack(SIGNATURE, HEADER.size, 0)


def section(kind, body):
    return bytes([kind]) + uleb(len(body)) + body


def passive(payload):
    return b"\1" + uleb(len(payload)) + payload


def data_count(wasm):
    for start, _, _, body in sections(wasm):
        if wasm[start] == 11:
            return body.uint()
    raise ValueError("PHP interpreter has no Wasm data section")


def reserve_project(wasm, index):
    """Append one passive segment at the data index compiled into memory.init."""
    result = [MAGIC]
    seen_count = False
    seen_data = False
    for start, end, _, body in sections(wasm):
        kind = wasm[start]
        if kind == 12:
            if seen_count or body.uint() != index or body.position != len(body.data):
                raise ValueError("PHP interpreter data count changed at link time")
            result.append(section(12, uleb(index + 1)))
            seen_count = True
        elif kind == 11:
            if seen_data or body.uint() != index:
                raise ValueError("PHP interpreter data indices changed at link time")
            seen_data = True
            result.append(section(11, uleb(index + 1) + bytes(body.data[body.position:]) + passive(EMPTY)))
        else:
            if kind == 10 and not seen_count:
                result.append(section(12, uleb(index + 1)))
                seen_count = True
            result.append(wasm[start:end])
    if not seen_data or not seen_count:
        raise ValueError("PHP interpreter lacks a code or data section")
    return b"".join(result)


def embed(wasm, payload):
    """Replace the placeholder in a digest-verified precompiled interpreter."""
    result = [MAGIC]
    marker = passive(EMPTY)
    found = False
    for start, end, _, body in sections(wasm):
        if wasm[start] == 11:
            if found or not body.uint() or bytes(body.data[-len(marker):]) != marker:
                raise ValueError("PHP interpreter has no project placeholder")
            result.append(section(11, bytes(body.data[:-len(marker)]) + passive(payload)))
            found = True
        else:
            result.append(wasm[start:end])
    if not found:
        raise ValueError("PHP interpreter has no data section")
    return b"".join(result)


def project_files(sources, entry=None, root=None):
    """Pack regular, explicitly selected files rooted in one project directory."""
    paths = [p.resolve(strict=True) for p in sources]
    if len(paths) == 1 and paths[0].is_dir():
        directory = paths[0]
        root = root or directory
        paths = sorted(p.resolve(strict=True) for p in directory.rglob("*.php") if p.is_file())
        entry = entry or (directory / "main.php")
    if not paths or any(not p.is_file() for p in paths) or len(set(paths)) != len(paths):
        raise ValueError("declare distinct project files or a directory containing PHP sources")
    root = root.resolve(strict=True) if root else Path(os.path.commonpath([p.parent for p in paths]))
    if not root.is_dir() or any(not p.is_relative_to(root) for p in paths):
        raise ValueError("all PHP project files must be inside the project root")
    if entry is None:
        if len(paths) != 1:
            raise ValueError("select the PHP entry with --entry")
        main = paths[0]
    else:
        main = entry.resolve()
        if main not in paths:
            main = (root / entry).resolve(strict=True)
    if main not in paths or main.suffix.lower() != ".php":
        raise ValueError("the PHP entry must be a declared .php file")
    pieces = []
    length = HEADER.size
    for path in [main, *sorted(set(paths) - {main})]:
        name = path.relative_to(root).as_posix().encode("utf-8")
        size = path.stat().st_size
        length += RECORD.size + len(name) + size
        if length > 0xffffffff:
            raise ValueError("PHP project exceeds the Core Wasm data segment size")
        data = path.read_bytes()
        if len(data) != size:
            raise ValueError("PHP project file changed while it was packaged")
        pieces.extend((RECORD.pack(len(name), size), name, data))
    return HEADER.pack(SIGNATURE, length, len(paths)) + b"".join(pieces)
