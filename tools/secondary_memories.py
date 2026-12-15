#!/usr/bin/env python3
"""Declare private secondary memories in a linked core Wasm guest before packaging.

Use the same six integers as wrrs --secondary-memory. The primary WASIp1
memory and existing import/export indices never change. No memory is exported.
This tool edits section envelopes, not instructions. Use a valid linked guest
and run normal module validation, deployment checks and signing afterwards.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
# Some compiler packages relocate the policy readers into install/.
sys.path[:0] = [str(ROOT / "src/compilers/cc/policy"), str(ROOT / "install")]
from artifacts import MAX_BYTES, NOTE, read_bounded, sections, uleb
from imports import CORE_HEADER, inspect, secondary_memory

# The tag and data-count sections are out of numeric order.
ORDER = (1, 2, 3, 4, 5, 13, 6, 7, 8, 9, 12, 10, 11)


def limits(mem):
    flags = (1 | (2 if mem["shared"] else 0) | (4 if mem["width"] == 64 else 0)
             | (8 if mem["page_shift"] == 0 else 0) | (16 if mem["adm_bits"] else 0)
             | (32 if mem["tagged"] else 0))
    return (bytes([flags]) + (bytes([mem["adm_bits"]]) if mem["adm_bits"] else b"")
            + uleb(mem["minimum"]) + uleb(mem["maximum"]) + (b"\0" if flags & 8 else b""))


def offset_expr(width, value):
    # Constant instructions take signed LEB, including for unsigned offsets.
    if value >= (1 << (width - 1)):
        value -= 1 << width
    out = bytearray([0x41 if width == 32 else 0x42])
    while True:
        part = value & 127
        value >>= 7
        if (value == 0 and part < 64) or (value == -1 and part >= 64):
            return bytes(out) + bytes([part, 0x0b])
        out.append(part | 128)


def section(kind, payload):
    return bytes([kind]) + uleb(len(payload)) + payload


def extend(data, specs, initializers=(), expected=1):
    before, exports = [], {}
    imports = inspect(data, memory_details=True, all_memories=before, memory_export_indices=exports)
    if expected < 1 or len(before) != expected:
        raise ValueError(f"expected {expected} existing memories, found {len(before)}")
    if not specs:
        raise ValueError("at least one secondary memory is required")
    extra = [secondary_memory(*spec) for spec in specs]
    if expected + len(extra) > 100000:
        raise ValueError("SDK memory count limit exceeded")

    segments = bytearray()
    added = 0
    for index, offset, content in initializers:
        if not expected <= index < expected + len(extra):
            raise ValueError("initializers may target only newly declared local memories")
        mem = extra[index - expected]
        extent = mem["minimum"] << mem["page_shift"]
        if not 0 <= offset < (1 << mem["width"]) or offset + len(content) > extent:
            raise ValueError("initializer outside the initial memory extent")
        if len(segments) + len(content) + len(data) > MAX_BYTES:
            raise ValueError("initialized module exceeds the SDK size limit")
        segments += b"\x02" + uleb(index) + offset_expr(mem["width"], offset) + uleb(len(content))
        segments += content
        added += 1

    existing = list(sections(data))
    bodies = {}
    last = -1
    for start, end, name, body in existing:
        kind = data[start]
        if not kind:
            if name in (NOTE, "linking", "dylink", "dylink.0", "signature") or name.startswith("reloc."):
                raise ValueError("use an unsigned, fully linked core module")
            continue
        rank = ORDER.index(kind)
        if rank <= last:
            raise ValueError("out-of-order or duplicate Wasm section")
        last = rank
        bodies[kind] = body

    def vector(kind):
        if kind not in bodies:
            return 0, b""
        reader = bodies[kind]
        count = reader.uint()
        return count, bytes(reader.data[reader.position:])

    count, decls = vector(5)
    edits = {5: uleb(count + len(extra)) + decls + b"".join(map(limits, extra))}
    if added:
        n, previous = vector(11)
        if n + added >= 1 << 32:
            raise ValueError("data segment count overflow")
        if 12 in bodies:
            if bodies[12].uint() != n:
                raise ValueError("inconsistent Wasm data count")
            bodies[12].end()
            edits[12] = uleb(n + added)
        edits[11] = uleb(n + added) + previous + segments

    out = bytearray(CORE_HEADER)
    for start, end, name, _ in existing:
        kind = data[start]
        if kind and ORDER.index(kind) > ORDER.index(5) and 5 in edits:
            out += section(5, edits.pop(5))
        out += section(kind, edits.pop(kind)) if kind in edits else data[start:end]
    for kind in sorted(edits, key=ORDER.index):
        out += section(kind, edits[kind])
    if len(out) > MAX_BYTES:
        raise ValueError("output exceeds the SDK size limit")
    after, new_exports = [], {}
    new_imports = inspect(out, memory_details=True, all_memories=after, memory_export_indices=new_exports)
    if new_imports != imports or exports != new_exports or after != before + extra:
        raise ValueError("memory declaration or external interface changed unexpectedly")
    return bytes(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("guest", type=Path)
    parser.add_argument("-o", "--output", type=Path, required=True, help="new unsigned output file")
    parser.add_argument("--expect-memories", type=int, default=1)
    parser.add_argument("--secondary-memory", type=int, nargs=6, action="append", required=True,
                        metavar=("WIDTH", "ADM", "FLAGS", "SHIFT", "MIN", "MAX"))
    parser.add_argument("--init", nargs=3, action="append", default=[], metavar=("INDEX", "OFFSET", "FILE"))
    args = parser.parse_args()
    try:
        chunks = ((int(index), int(offset, 0), read_bounded(Path(path))) for index, offset, path in args.init)
        result = extend(read_bounded(args.guest), args.secondary_memory, chunks, args.expect_memories)
        with args.output.open("xb") as stream:
            stream.write(result)
    except (OSError, ValueError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
