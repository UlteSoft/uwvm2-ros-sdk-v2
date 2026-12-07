"""Embed UTF-8 JavaScript modules in a precompiled QuickJS command."""
import struct
from artifacts import MAGIC, sections, uleb

HEADER = struct.Struct("<8sII")
SIZES = struct.Struct("<II")
SIGNATURE = b"WRJS1\0\0\0"
EMPTY = HEADER.pack(SIGNATURE, HEADER.size, 0)


def encode(sources):
    """Serialize ordered virtual modules with their entry point first."""
    if not 1 <= len(sources) <= 512:
        raise ValueError("expected an entry and up to 511 bundled JavaScript modules")
    payload = bytearray()
    for name, source in sources.items():
        filename = name.encode("utf-8")
        if not filename or b"\0" in filename or b"\0" in source:
            raise ValueError("invalid name or NUL in a JavaScript module")
        payload += SIZES.pack(len(filename), len(source)) + filename + b"\0" + source + b"\0"
        if HEADER.size + len(payload) > 5 * 1024 * 1024:
            raise ValueError("encoded JavaScript project exceeds the guest project limit")
    return HEADER.pack(SIGNATURE, HEADER.size + len(payload), len(sources)) + payload


def data_count(wasm):
    for start, _, _, body in sections(wasm):
        if wasm[start] == 11:
            return body.uint()
    raise ValueError("QuickJS guest lacks a Wasm data section")


def passive(contents):
    return b"\x01" + uleb(len(contents)) + contents


def envelope(kind, contents):
    return bytes([kind]) + uleb(len(contents)) + contents


def reserve(wasm, index):
    """Add the passive segment addressed by the compiled memory.init."""
    count_seen = data_seen = False
    chunks = [MAGIC]
    for start, end, _, body in sections(wasm):
        kind = wasm[start]
        if kind == 12:
            if count_seen or body.uint() != index or body.position != len(body.data):
                raise ValueError("unexpected linked QuickJS data count")
            chunks.append(envelope(12, uleb(index + 1)))
            count_seen = True
        elif kind == 11:
            if data_seen or body.uint() != index:
                raise ValueError("QuickJS data segment indices changed at link time")
            chunks.append(envelope(11, uleb(index + 1) + bytes(body.data[body.position:]) + passive(EMPTY)))
            data_seen = True
        else:
            if kind == 10 and not count_seen:
                chunks.append(envelope(12, uleb(index + 1)))
                count_seen = True
            chunks.append(wasm[start:end])
    if not data_seen or not count_seen:
        raise ValueError("QuickJS guest lacks code or initialized data")
    return b"".join(chunks)


def embed(template, payload):
    """Replace the reserved empty segment without changing the guest code."""
    chunks = [MAGIC]
    marker = passive(EMPTY)
    found = False
    for start, end, _, body in sections(template):
        if template[start] == 11:
            if found or not body.uint() or bytes(body.data[-len(marker):]) != marker:
                raise ValueError("QuickJS guest lacks its project placeholder")
            chunks.append(envelope(11, bytes(body.data[:-len(marker)]) + passive(payload)))
            found = True
        else:
            chunks.append(template[start:end])
    if not found:
        raise ValueError("QuickJS guest lacks its project segment")
    return b"".join(chunks)
