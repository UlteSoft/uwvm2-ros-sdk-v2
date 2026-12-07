"""Embed named project files in the passive data segment read by the ECL command."""
import os
from pathlib import Path
import struct

from artifacts import MAGIC, MAX_BYTES, sections, uleb


HEADER = struct.Struct("<8sII")
RECORD = struct.Struct("<II")
SIGNATURE = b"WROSECL1"
EMPTY = HEADER.pack(SIGNATURE, HEADER.size, 0)
EXTENSIONS = {".lisp", ".lsp", ".cl"}


def data_count(wasm):
    for start, _, _, body in sections(wasm):
        if wasm[start] == 11:
            return body.uint()
    raise ValueError("ECL interpreter has no Wasm data section")


def section(kind, payload):
    return bytes([kind]) + uleb(len(payload)) + payload


def passive(blob):
    return b"\x01" + uleb(len(blob)) + blob


def reserve(wasm, index):
    """Append one empty project at the data index used by memory.init."""
    result = [MAGIC]
    seen_count = seen_data = False
    for start, end, _, body in sections(wasm):
        kind = wasm[start]
        if kind == 12:
            if seen_count or body.uint() != index or body.position != len(body.data):
                raise ValueError("inconsistent ECL data count")
            result.append(section(12, uleb(index + 1)))
            seen_count = True
        elif kind == 11:
            if seen_data or body.uint() != index:
                raise ValueError("ECL data indices changed when linking the project reader")
            result.append(section(11, uleb(index + 1) + bytes(body.data[body.position:]) + passive(EMPTY)))
            seen_data = True
        else:
            if kind == 10 and not seen_count:
                result.append(section(12, uleb(index + 1)))
                seen_count = True
            result.append(wasm[start:end])
    if not (seen_data and seen_count):
        raise ValueError("missing ECL code or data")
    return b"".join(result)


def embed(template, files):
    """Replace the final empty segment of a digest-verified interpreter."""
    result = [MAGIC]
    marker = passive(EMPTY)
    found = False
    for start, end, _, body in sections(template):
        if template[start] != 11:
            result.append(template[start:end])
            continue
        if found or not body.uint() or bytes(body.data[-len(marker):]) != marker:
            raise ValueError("ECL interpreter lacks its empty project segment")
        result.append(section(11, bytes(body.data[:-len(marker)]) + passive(files)))
        found = True
    if not found or sum(map(len, result)) > MAX_BYTES:
        raise ValueError("missing ECL project segment or command exceeds 128 MiB")
    return b"".join(result)


def project_files(sources, entry=None, root=None):
    """Keep the entry first and retain the original bytes and paths of other files."""
    paths = [Path(p).resolve(strict=True) for p in sources]
    if not paths or len(paths) != len(set(paths)) or any(not p.is_file() for p in paths):
        raise ValueError("select distinct regular Common Lisp project files")
    root = Path(root).resolve(strict=True) if root else Path(os.path.commonpath([p.parent for p in paths]))
    if not root.is_dir() or any(not p.is_relative_to(root) for p in paths):
        raise ValueError("every source must be inside the project root")
    if entry is not None:
        main = Path(entry).resolve()
        if not Path(entry).is_absolute() and main not in paths:
            main = (root / entry).resolve(strict=True)
    elif root / "main.lisp" in paths:
        main = root / "main.lisp"
    else:
        choices = [p for p in paths if p.suffix.lower() in EXTENSIONS]
        if len(choices) != 1:
            raise ValueError("select the Common Lisp entry file with --entry")
        main = choices[0]
    if main not in paths or main.suffix.lower() not in EXTENSIONS:
        raise ValueError("the entry must be a declared .lisp, .lsp or .cl file")
    result = bytearray(EMPTY)
    for path in [main, *sorted(set(paths) - {main})]:
        relative = path.relative_to(root)
        name = relative.as_posix().encode("utf-8")
        if len(name) > 4000 or b"\\" in name or any(len(part.encode("utf-8")) > 255 for part in relative.parts):
            raise ValueError(f"unrepresentable WASIp1 pathname: {relative}")
        with path.open("rb") as stream:
            size = os.fstat(stream.fileno()).st_size
            if len(result) + RECORD.size + len(name) + size > MAX_BYTES:
                raise ValueError("the Common Lisp project exceeds the Wasm size limit")
            data = stream.read(size + 1)
        if len(data) != size:
            raise ValueError(f"project file changed during packaging: {path}")
        result.extend(RECORD.pack(len(name), size))
        result.extend(name)
        result.extend(data)
    HEADER.pack_into(result, 0, SIGNATURE, len(result), len(paths))
    return result
