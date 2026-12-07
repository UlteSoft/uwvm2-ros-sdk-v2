"""Package a GNU R project and its data as one passive Core Wasm data segment."""
import os
from pathlib import Path
import struct

from artifacts import MAGIC, MAX_BYTES, sections, uleb

HEADER = struct.Struct("<8sII")
RECORD = struct.Struct("<II")
SIGNATURE = b"WROSR1\0\0"
EMPTY = HEADER.pack(SIGNATURE, HEADER.size, 0)
MAX_NAME = 4000  # Leave space for the private directory in WASI's 4096-byte path limit.


def section(kind, body):
    return bytes([kind]) + uleb(len(body)) + body


def passive(payload):
    return b"\1" + uleb(len(payload)) + payload


def data_count(wasm):
    for start, _, _, body in sections(wasm):
        if wasm[start] == 11:
            return body.uint()
    raise ValueError("GNU R link has no Wasm data section")


def reserve(wasm, index):
    """Append the slot at the exact data index compiled into memory.init."""
    output = [MAGIC]
    seen_count = seen_data = False
    for start, end, _, body in sections(wasm):
        kind = wasm[start]
        if kind == 12:
            if seen_count or body.uint() != index or body.position != len(body.data):
                raise ValueError("R link changed the Wasm data count")
            output.append(section(12, uleb(index + 1)))
            seen_count = True
        elif kind == 11:
            if seen_data or body.uint() != index:
                raise ValueError("R link changed the Wasm data indices")
            output.append(section(11, uleb(index + 1) + bytes(body.data[body.position:]) + passive(EMPTY)))
            seen_data = True
        else:
            if kind == 10 and not seen_count:
                output.append(section(12, uleb(index + 1)))
                seen_count = True
            output.append(wasm[start:end])
    if not seen_count or not seen_data:
        raise ValueError("R link has no code or data")
    return b"".join(output)


def embed(wasm, payload):
    """Replace the last passive slot of a digest-verified interpreter."""
    marker = passive(EMPTY)
    output = [MAGIC]
    seen = False
    for start, end, _, body in sections(wasm):
        if wasm[start] == 11:
            if seen or not body.uint() or bytes(body.data[-len(marker):]) != marker:
                raise ValueError("R interpreter lacks an empty project slot")
            output.append(section(11, bytes(body.data[:-len(marker)]) + passive(payload)))
            seen = True
        else:
            output.append(wasm[start:end])
    if not seen or sum(map(len, output)) > MAX_BYTES:
        raise ValueError("missing R project slot or command exceeds 128 MiB")
    return b"".join(output)


def project_files(sources, entry=None, root=None, output=None):
    """Package one project directory or an explicitly selected list of regular files."""
    sources = [Path(p).absolute() for p in sources]
    directory = sources[0] if len(sources) == 1 and sources[0].is_dir() else None
    if directory:
        paths = []
        for current, directories, files in os.walk(directory, onerror=raise_walk_error):
            parent = Path(current)
            directories[:] = sorted(set(directories) - {".git", ".tmp", ".xmake", "build"})
            if any((parent / name).is_symlink() for name in directories):
                raise ValueError("embedded R directories cannot contain symlinks")
            paths.extend(parent / name for name in sorted(files) if parent / name != output)
        root = root or directory
    else:
        paths = sources
    if not paths:
        raise ValueError("the R project has no files")
    if root is None:
        root = Path(os.path.commonpath([p.parent for p in paths]))
    root = Path(root).resolve(strict=True)
    if not root.is_dir():
        raise ValueError("the R project root must be a directory")
    names = {}
    for original in paths:
        path = original.resolve(strict=True)
        if path != original or not path.is_file() or not path.is_relative_to(root):
            raise ValueError(f"expected a regular file within the R project root without symlinks: {original}")
        if path in names:
            raise ValueError(f"duplicate R project file: {path}")
        if path == output:
            raise ValueError("the R command output would overwrite a project input")
        relative = path.relative_to(root)
        name = relative.as_posix().encode("utf-8")
        if (not name or len(name) > MAX_NAME or b"\\" in name
                or any(len(part.encode("utf-8")) > 255 for part in relative.parts)):
            raise ValueError(f"invalid guest pathname: {relative}")
        names[path] = name
    if entry is not None:
        candidate = Path(entry)
        main = candidate.resolve()
        if main not in names and not candidate.is_absolute():
            main = (root / candidate).resolve()
    elif root / "main.R" in names:
        main = root / "main.R"
    else:
        scripts = [p for p in names if p.suffix.lower() == ".r"]
        if len(scripts) != 1:
            raise ValueError("select the R entry script with --entry")
        main = scripts[0]
    if main not in names or main.suffix.lower() != ".r":
        raise ValueError("the entry must be a declared .R file")
    payload = bytearray(HEADER.size)
    for path in [main, *sorted(set(names) - {main})]:
        name = names[path]
        with path.open("rb") as stream:
            size = os.fstat(stream.fileno()).st_size
            if len(payload) + RECORD.size + len(name) + size > MAX_BYTES:
                raise ValueError("R project exceeds the 128 MiB command limit")
            content = stream.read(size + 1)
        if len(content) != size:
            raise ValueError(f"R project file changed while packaging: {path}")
        payload.extend(RECORD.pack(len(name), size))
        payload.extend(name)
        payload.extend(content)
    HEADER.pack_into(payload, 0, SIGNATURE, len(payload), len(names))
    return payload


def raise_walk_error(error):
    raise error
