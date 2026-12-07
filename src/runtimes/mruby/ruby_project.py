"""Place an application's Ruby sources in its interpreter's passive data segment."""
import os
from pathlib import Path
import struct

from artifacts import MAGIC, sections, uleb

EMPTY = bytes(4)


def section(kind, body):
    return bytes([kind]) + uleb(len(body)) + body


def passive(payload):
    return b"\x01" + uleb(len(payload)) + payload


def data_count(module):
    for start, _, _, body in sections(module):
        if module[start] == 11:
            return body.uint()
    raise ValueError("missing mruby data section")


def add_project_segment(module, index):
    if data_count(module) != index:
        raise ValueError("mruby link changed the data segment indices")
    result = [MAGIC]
    count_seen = False
    for start, end, _, body in sections(module):
        kind = module[start]
        if kind == 12:
            if body.uint() != index:
                raise ValueError("inconsistent mruby data count")
            result.append(section(12, uleb(index + 1)))
            count_seen = True
        elif kind == 11:
            body.uint()
            result.append(section(11, uleb(index + 1) + bytes(body.data[body.position:]) + passive(EMPTY)))
        else:
            if kind == 10 and not count_seen:
                result.append(section(12, uleb(index + 1)))
            result.append(module[start:end])
    return b"".join(result)


def embed(template, payload):
    marker = passive(EMPTY)
    result = [MAGIC]
    found = False
    for start, end, _, body in sections(template):
        if template[start] == 11:
            if found or bytes(body.data[-len(marker):]) != marker:
                raise ValueError("mruby interpreter lacks its reserved project segment")
            result.append(section(11, bytes(body.data[:-len(marker)]) + passive(payload)))
            found = True
        else:
            result.append(template[start:end])
    if not found:
        raise ValueError("missing mruby project data section")
    return b"".join(result)


def project_files(sources, entry=None, root=None):
    paths = [path.resolve(strict=True) for path in sources]
    if len(paths) == 1 and paths[0].is_dir():
        directory = paths[0]
        root = root or directory
        paths = sorted(file.resolve() for file in directory.rglob("*.rb") if file.is_file())
        entry = entry or (directory / "main.rb")
    if not paths or any(not p.is_file() or p.suffix != ".rb" for p in paths):
        raise ValueError("declare regular .rb files or a project directory")
    if len(paths) != len(set(paths)):
        raise ValueError("duplicate Ruby source")
    root = root.resolve(strict=True) if root else Path(os.path.commonpath([p.parent for p in paths]))
    if not root.is_dir() or any(not p.is_relative_to(root) for p in paths):
        raise ValueError("Ruby sources must be inside the project root")
    if entry:
        main = entry.resolve() if entry.resolve() in paths else (root / entry).resolve(strict=True)
    elif len(paths) == 1:
        main = paths[0]
    else:
        raise ValueError("declare the entry with --entry for multi-file Ruby projects")
    if main not in paths:
        raise ValueError("the Ruby entry must be a declared source")
    records = [struct.pack("<I", len(paths))]
    for p in [main, *sorted(set(paths) - {main})]:
        name, data = p.relative_to(root).as_posix().encode("utf-8"), p.read_bytes()
        if len(data) > 0xffffffff or len(name) > 0xffffffff:
            raise ValueError("Ruby project file exceeds the Wasm data segment length")
        records.extend((struct.pack("<II", len(name), len(data)), name, data))
    if sum(map(len, records)) > 0xffffffff:
        raise ValueError("Ruby project exceeds the Wasm data segment length")
    return b"".join(records)
