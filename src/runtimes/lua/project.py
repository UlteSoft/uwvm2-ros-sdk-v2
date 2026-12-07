"""Store a Lua project's original files in the interpreter's last passive data segment."""
from pathlib import Path
import os
import struct

from artifacts import MAGIC, sections, uleb


EMPTY = struct.pack("<I", 0)


def envelope(kind, payload):
    return bytes([kind]) + uleb(len(payload)) + payload


def passive(data):
    return b"\x01" + uleb(len(data)) + data


def data_count(module):
    for start, _, _, body in sections(module):
        if module[start] == 11:
            return body.uint()
    raise ValueError("Lua interpreter has no data section")


def add_project_segment(linked, index):
    """Reserve an additional passive segment for the linked memory.init instruction."""
    if data_count(linked) != index:
        raise ValueError("linker data segment indices changed during the Lua link")
    result = [MAGIC]
    count_seen = False
    for start, end, _, body in sections(linked):
        kind = linked[start]
        if kind == 12:
            if body.uint() != index:
                raise ValueError("inconsistent linked Wasm data count")
            result.append(envelope(12, uleb(index + 1)))
            count_seen = True
        elif kind == 11:
            body.uint()
            result.append(envelope(11, uleb(index + 1) + bytes(body.data[body.position:]) + passive(EMPTY)))
        else:
            if kind == 10 and not count_seen:
                result.append(envelope(12, uleb(index + 1)))
            result.append(linked[start:end])
    return b"".join(result)


def embed(template, payload):
    """Only the data section changes. Existing code, indices and memory limits stay intact."""
    empty_segment = passive(EMPTY)
    result = [MAGIC]
    found = False
    for start, end, _, body in sections(template):
        if template[start] == 11:
            if found or not bytes(body.data[-len(empty_segment):]) == empty_segment:
                raise ValueError("Lua interpreter lacks the empty project segment")
            result.append(envelope(11, bytes(body.data[:-len(empty_segment)]) + passive(payload)))
            found = True
        else:
            result.append(template[start:end])
    if not found:
        raise ValueError("Lua interpreter has no project data section")
    return b"".join(result)


def project_files(sources, entry=None, root=None):
    """The first record is the script. All other records retain project-relative Lua paths."""
    paths = [path.resolve(strict=True) for path in sources]
    if not paths or any(not path.is_file() or path.suffix != ".lua" for path in paths):
        raise ValueError("declare one or more regular .lua source files")
    if len(paths) != len(set(paths)):
        raise ValueError("duplicate Lua project source")
    if len(paths) > 1 and entry is None:
        raise ValueError("--entry must identify the main script in a multi-file Lua project")
    main = entry.resolve(strict=True) if entry else paths[0]
    if main not in paths:
        raise ValueError("the Lua entry must be one of the declared sources")
    root = root.resolve(strict=True) if root else Path(os.path.commonpath([file.parent for file in paths]))
    if not root.is_dir() or any(not path.is_relative_to(root) for path in paths):
        raise ValueError("Lua sources must be inside the project root")
    records = [struct.pack("<I", len(paths))]
    for path in [main, *sorted(set(paths) - {main})]:
        name = path.relative_to(root).as_posix().encode("utf-8")
        data = path.read_bytes()
        if len(name) > 0xffffffff or len(data) > 0xffffffff:
            raise ValueError("Lua project file exceeds the Wasm data segment length")
        records.extend((struct.pack("<II", len(name), len(data)), name, data))
    if sum(map(len, records)) > 0xffffffff:
        raise ValueError("Lua project exceeds the Wasm data segment length")
    return b"".join(records)
