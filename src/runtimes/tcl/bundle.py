"""Create the Tcl read-only library and project volumes in a passive Core Wasm segment."""
from pathlib import Path, PurePosixPath
import os
import struct

from artifacts import MAGIC, sections, uleb

HEADER = struct.Struct("<8sIII")
TABLE = struct.Struct("<II")
RECORD = struct.Struct("<III")
SIGNATURE = b"WRTCL1\0\0"
DIRECTORY = 0xffffffff
MAX_BYTES = 0x7fffffff  # Tcl 8.6 channel and string lengths are signed int.


def internal_name(path):
    # Tcl 8.6 represents supplementary characters as two UTF-16 code units in
    # its internal UTF-8 representation. File data stays in its original encoding.
    units = path.encode("utf-16-le")
    return "".join(chr(n) for n, in struct.iter_unpack("<H", units)).encode("utf-8", "surrogatepass")


def file_table(files, entry=None):
    nodes = {"": None}
    for name, contents in files.items():
        path = PurePosixPath(name)
        if not name or path.is_absolute() or path.as_posix() != name or ".." in path.parts or "\0" in name:
            raise ValueError(f"invalid Tcl volume path {name!r}")
        if name in nodes or not isinstance(contents, bytes):
            raise ValueError(f"invalid or duplicate Tcl file {name!r}")
        nodes[name] = contents
        for parent in path.parents:
            if parent == PurePosixPath("."):
                break
            key = parent.as_posix()
            if nodes.setdefault(key, None) is not None:
                raise ValueError(f"Tcl file also used as a directory: {key}")
    if entry is not None and entry not in files:
        raise ValueError("the entry must be a declared Tcl project file")
    ordered = sorted(nodes, key=internal_name)
    records = bytearray()
    data = bytearray()
    base = TABLE.size + len(ordered) * RECORD.size
    if base > MAX_BYTES:
        raise ValueError("too many Tcl volume records")
    for name in ordered:
        start = base + len(data)
        data += internal_name(name) + b"\0"
        offset = base + len(data)
        contents = nodes[name]
        if contents is not None:
            if offset + len(contents) > MAX_BYTES:
                raise ValueError("Tcl volume exceeds the Tcl 8.6 size limit")
            data += contents
        records += RECORD.pack(start, offset, DIRECTORY if contents is None else len(contents))
    index = DIRECTORY if entry is None else ordered.index(entry)
    return TABLE.pack(len(ordered), index) + records + data


def library_files(directory):
    return file_table({p.relative_to(directory).as_posix(): p.read_bytes()
                       for p in sorted(directory.rglob("*")) if p.is_file()})


def project_files(sources, entry=None, root=None):
    paths = [path.resolve(strict=True) for path in sources]
    if len(paths) == 1 and paths[0].is_dir():
        root = root or paths[0]
        entry = entry or paths[0] / "main.tcl"
        paths = [p.resolve(strict=True) for p in sorted(paths[0].rglob("*"))
                 if p.is_file() and p.suffix in (".tcl", ".tm")]
    if not paths or len(set(paths)) != len(paths) or any(not p.is_file() for p in paths):
        raise ValueError("declare distinct Tcl project files")
    root = root.resolve(strict=True) if root else Path(os.path.commonpath([p.parent for p in paths]))
    if not root.is_dir() or any(not p.is_relative_to(root) for p in paths):
        raise ValueError("every Tcl project file must be inside the project root")
    if entry is None and len(paths) != 1:
        raise ValueError("select the entry script with --entry")
    main = entry.resolve(strict=True) if entry else paths[0]
    if main not in paths or main.suffix != ".tcl":
        raise ValueError("the entry must be a declared .tcl file")
    return file_table({p.relative_to(root).as_posix(): p.read_bytes() for p in paths},
                      main.relative_to(root).as_posix())


def archive(library, project):
    total = HEADER.size + len(library) + len(project)
    if total > MAX_BYTES:
        raise ValueError("Tcl library and project exceed the Tcl 8.6 size limit")
    return HEADER.pack(SIGNATURE, total, len(library), len(project)) + library + project


def data_count(wasm):
    for start, _, _, body in sections(wasm):
        if wasm[start] == 11:
            return body.uint()
    raise ValueError("missing Wasm data section")


def section(kind, body):
    return bytes([kind]) + uleb(len(body)) + body


def passive(payload):
    return b"\x01" + uleb(len(payload)) + payload


def reserve(wasm, index, library):
    """Append one passive segment at the index used by the memory.init instruction."""
    payload = archive(library, file_table({}))
    result = [MAGIC]
    count_seen = data_seen = False
    for start, end, _, body in sections(wasm):
        kind = wasm[start]
        if kind == 12:
            if count_seen or body.uint() != index or body.position != len(body.data):
                raise ValueError("Tcl link changed the Wasm data count")
            result.append(section(12, uleb(index + 1)))
            count_seen = True
        elif kind == 11:
            if data_seen or body.uint() != index:
                raise ValueError("Tcl link changed the Wasm data indices")
            result.append(section(11, uleb(index + 1) + bytes(body.data[body.position:]) + passive(payload)))
            data_seen = True
        else:
            if kind == 10 and not count_seen:
                result.append(section(12, uleb(index + 1)))
                count_seen = True
            result.append(wasm[start:end])
    if not (count_seen and data_seen):
        raise ValueError("Tcl interpreter lacks executable code or data")
    return b"".join(result), len(payload)


def embed(wasm, template_bytes, project):
    """Keep all existing code and library bytes, replacing the empty project table."""
    result = [MAGIC]
    found = False
    for start, end, _, body in sections(wasm):
        if wasm[start] != 11:
            result.append(wasm[start:end])
            continue
        tag = b"\x01" + uleb(template_bytes)
        if found or template_bytes < HEADER.size or len(body.data) < template_bytes + len(tag):
            raise ValueError("invalid Tcl template length")
        split = len(body.data) - template_bytes
        if bytes(body.data[split - len(tag):split]) != tag:
            raise ValueError("the Tcl project segment must be passive")
        payload = body.data[split:]
        signature, total, liblen, appsize = HEADER.unpack_from(payload)
        if (signature != SIGNATURE or total != len(payload) or total != HEADER.size + liblen + appsize
                or bytes(payload[HEADER.size + liblen:]) != file_table({})):
            raise ValueError("unrecognized or already populated Tcl project segment")
        modified = archive(bytes(payload[HEADER.size:HEADER.size + liblen]), project)
        result.append(section(11, bytes(body.data[:split - len(tag)]) + passive(modified)))
        found = True
    if not found:
        raise ValueError("missing Tcl project segment")
    return b"".join(result)
