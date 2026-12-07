"""Package named Perl sources into the command's final passive Wasm data segment."""

import os
from pathlib import Path
import struct

from artifacts import MAGIC, MAX_BYTES, sections, uleb


HEADER = struct.Struct("<8sII")
FILE = struct.Struct("<II")
SIGNATURE = b"WROSPRL1"
EMPTY = HEADER.pack(SIGNATURE, HEADER.size, 0)


def segment(payload):
    return b"\1" + uleb(len(payload)) + payload


def section(kind, contents):
    return bytes([kind]) + uleb(len(contents)) + contents


def data_count(wasm):
    for start, _, _, body in sections(wasm):
        if wasm[start] == 11:
            return body.uint()
    raise ValueError("Perl interpreter has no Wasm data section")


def reserve(wasm, index):
    """Reserve the exact segment index used by the command's memory.init."""
    parts = [MAGIC]
    counted = populated = False
    for start, end, _, body in sections(wasm):
        kind = wasm[start]
        if kind == 12:
            if counted or body.uint() != index or body.position != len(body.data):
                raise ValueError("Perl link changed the data count")
            counted = True
            parts.append(section(kind, uleb(index + 1)))
        elif kind == 11:
            if populated or body.uint() != index:
                raise ValueError("Perl link changed the data indices")
            parts.append(section(kind, uleb(index + 1) + bytes(body.data[body.position:]) + segment(EMPTY)))
            populated = True
        else:
            if kind == 10 and not counted:
                parts.append(section(12, uleb(index + 1)))
                counted = True
            parts.append(wasm[start:end])
    if not counted or not populated:
        raise ValueError("incomplete Perl command")
    return b"".join(parts)


def embed(template, payload):
    """Fill a digest-verified release template. Its executable code stays identical."""
    parts = [MAGIC]
    marker = segment(EMPTY)
    replaced = False
    for start, end, _, body in sections(template):
        if template[start] == 11:
            if replaced or not body.uint() or bytes(body.data[-len(marker):]) != marker:
                raise ValueError("Perl command lacks its empty project segment")
            parts.append(section(11, bytes(body.data[:-len(marker)]) + segment(payload)))
            replaced = True
        else:
            parts.append(template[start:end])
    if not replaced or sum(map(len, parts)) > MAX_BYTES:
        raise ValueError("missing Perl project slot or command exceeds 128 MiB")
    return b"".join(parts)


def project_files(sources, entry=None, root=None):
    """Store the entry first, then project modules with their original bytes and relative names."""
    paths = [Path(p).resolve(strict=True) for p in sources]
    if not paths or len(paths) != len(set(paths)) or any(not p.is_file() for p in paths):
        raise ValueError("select distinct regular Perl project files")
    root = Path(root).resolve(strict=True) if root else Path(os.path.commonpath([p.parent for p in paths]))
    if not root.is_dir() or any(not p.is_relative_to(root) for p in paths):
        raise ValueError("Perl project files must be inside the project root")
    if entry is None:
        scripts = [p for p in paths if p.suffix == ".pl"]
        if len(scripts) != 1:
            raise ValueError("select one .pl entry or pass --entry")
        main = scripts[0]
    else:
        main = Path(entry)
        if not main.is_absolute() and main.resolve() not in paths:
            main = root / main
        main = main.resolve(strict=True)
        if main not in paths:
            raise ValueError("the Perl entry must be one of the declared sources")
    data = bytearray(EMPTY)
    for path in [main, *sorted(set(paths) - {main})]:
        name = path.relative_to(root).as_posix().encode("utf-8")
        limit = MAX_BYTES - len(data) - FILE.size - len(name) - 1
        if limit < 0 or path.stat().st_size > limit:
            raise ValueError("Perl project exceeds the Wasm image limit")
        with path.open("rb") as stream:
            content = stream.read(limit + 1)
        if len(content) > limit:
            raise ValueError("Perl project exceeds the Wasm image limit")
        data.extend(FILE.pack(len(name), len(content)))
        data.extend(name + b"\0")
        data.extend(content)
    HEADER.pack_into(data, 0, SIGNATURE, len(data), len(paths))
    return bytes(data)
