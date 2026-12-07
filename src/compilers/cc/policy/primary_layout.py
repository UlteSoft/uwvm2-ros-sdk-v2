"""Checked placement of a C-family module's linked static storage and initial stack."""
from bisect import bisect_right
import hashlib
import json
from pathlib import Path
import re

import artifacts
from imports import inspect
from qualification import HEX, MAX_RECEIPT_BYTES, canonical, read_json

MODULE = re.compile(r"app\.[a-z][a-z0-9_-]{0,62}\Z", re.ASCII)
STACK = "__stack_pointer"
ALIGN = 16  # LLD's Wasm stack alignment and the MTE granule.


def primary_import(memories):
    for row in memories:
        if row["index"] == 0:
            return row
    raise ValueError("--primary-layout requires a checked --memory-import at index 0")


def validate(regions, module, memory):
    if not isinstance(regions, dict) or not 1 <= len(regions) <= 256:
        raise ValueError("expected 1..256 modules in the primary layout")
    if not isinstance(module, str) or module not in regions:
        raise ValueError("selected module is absent from the primary layout")
    # The public C ABI uses 64 KiB pages. The imported limits have already
    # passed checked_memory_bindings. LLD parses its byte arguments as int64_t.
    if memory["page_shift"] != 16:
        raise ValueError("the C-family primary layout requires 65536-byte pages")
    initial = memory["minimum"] << 16
    largest_pages = ((1 << 63) - 1) >> 16
    if memory["minimum"] > largest_pages or memory["maximum"] is not None and memory["maximum"] > largest_pages:
        raise ValueError("primary memory byte limits exceed the linker's signed 64-bit arguments")
    intervals = []
    for name, region in regions.items():
        if not isinstance(name, str) or not MODULE.fullmatch(name):
            raise ValueError("invalid module name in primary layout")
        if not isinstance(region, dict) or set(region) != {"begin", "end", "stack_bytes"}:
            raise ValueError(f"{name}: expected begin, end and stack_bytes in primary layout")
        begin, end, stack = region["begin"], region["end"], region["stack_bytes"]
        if any(type(n) is not int or n % ALIGN for n in (begin, end, stack)):
            raise ValueError(f"{name}: primary layout fields must be 16-byte-aligned integers")
        # With data first, LLD treats a zero global base as its default 1024.
        if not 0 < begin < end <= initial or not 0 < stack <= end - begin:
            raise ValueError(f"{name}: primary region or stack exceeds its bounds in the owner's initial memory")
        intervals.append((begin, end, name))
    intervals.sort()
    for (_, end, left), (begin, _, right) in zip(intervals, intervals[1:]):
        if end > begin:
            raise ValueError(f"overlapping primary regions for {left} and {right}")


def select(options, memories):
    if options.primary_layout is None:
        return None
    if options.compile_only:
        raise ValueError("--primary-layout is a final-link option")
    filename, module = options.primary_layout
    inputs = [filename, *(path for _, _, _, path in options.memory_import)]
    inputs.extend(path for _, path, _ in getattr(options, "guest_import", []))
    allocator_import = getattr(options, "import_allocator", None)
    if allocator_import:
        inputs.extend((allocator_import[1], allocator_import[1] + ".wros-build.json"))
    for _, path, _ in options.primary_layout_peer:
        inputs.extend((path, path + ".wros-build.json"))
    outputs = {options.output.resolve()}
    if options.build_receipt:
        outputs.add(Path(str(options.output) + ".wros-build.json").resolve())
    if any(Path(path).resolve() in outputs for path in inputs):
        raise ValueError("output aliases a primary layout input")
    regions = read_json(Path(filename), 64 * 1024)
    owner = primary_import(memories)
    validate(regions, module, owner["memory"])
    if owner["module"] in regions:
        raise ValueError("the primary owner must have a distinct module name")
    owner_path = next(path for index, _, _, path in options.memory_import if int(index) == 0)
    shared_heap = getattr(options, "provide_allocator", False) or allocator_import
    check_owner(Path(owner_path), owner, regions, shared_heap=bool(shared_heap))
    return {"regions": regions, "module": module}


def link_flags(layout):
    if layout is None:
        return []
    region = layout["regions"][layout["module"]]
    # The real synthetic stack pointer is present even when ordinary section GC
    # would remove it from a leaf-only module. The staging export is consumed
    # before publication. Optional data symbols such as __stack_high can be
    # provided by an object and are unsuitable as the sole placement witness.
    return ["-Wl,--no-stack-first", f"-Wl,--global-base={region['begin']}",
            f"-Wl,-z,stack-size={region['stack_bytes']}", "-Wl,--export=" + STACK]


def finish_probe(data, keep_export):
    """Remove the staging export without changing global indices or executable bytes."""
    for start, end, _, body in artifacts.sections(data):
        if data[start] != 7:
            continue
        count = body.count()
        entries_begin = body.position
        probe = None
        for _ in range(count):
            entry = body.position
            name, kind, index = body.name(), body.byte(), body.uint()
            if name == STACK:
                # LLD emits its synthetic stack pointer first. The SDK import
                # audit permits no global imports. Fail closed on another ABI.
                if probe is not None or kind != 3 or index != 0:
                    raise ValueError("expected the linker's local stack pointer at global zero")
                probe = (entry, body.position)
        body.end()
        if probe is None:
            break
        if keep_export:
            return data
        before, after = probe
        payload = b"".join((artifacts.uleb(count - 1), body.data[entries_begin:before], body.data[after:]))
        return b"".join((data[:start], bytes([7]), artifacts.uleb(len(payload)), payload, data[end:]))
    raise ValueError("missing linker stack pointer export for primary layout")


def address(body, width=None):
    opcode = body.byte()
    bits = {0x41: 32, 0x42: 64}.get(opcode)
    if bits is None or width is not None and width != bits:
        raise ValueError("expected a constant Wasm address of the selected pointer type")
    offset = body.sint(bits) % (1 << bits)
    if body.byte() != 0x0b:
        raise ValueError("expected the end of a constant Wasm address")
    return offset


def active_segments(body, selected_index, width):
    """Yield constant initializers in one memory, preserving other memory indices."""
    for _ in range(body.count()):
        flags = body.uint()
        if flags not in (0, 1, 2):
            raise ValueError("unsupported linked data segment flags")
        index = body.uint() if flags == 2 else 0
        offset = None if flags == 1 else address(body, width if index == selected_index else None)
        size = body.uint()
        body.take(size)
        if index == selected_index and offset is not None:
            yield offset, size
    body.end()


def check_owner(path, owner, regions, *, shared_heap=False):
    """Keep owner initializers out of reservations and exclude an unmeasured C primary stack."""
    data = artifacts.read_bounded(path)
    if hashlib.sha256(data).hexdigest() != owner["sha256"]:
        raise ValueError("primary layout memory provider changed during admission")
    index = None
    sections = set()
    for start, _, _, body in artifacts.sections(data):
        section = data[start]
        sections.add(section)
        if section == 7:
            for _ in range(body.count()):
                name, kind, number = body.name(), body.byte(), body.uint()
                if name == owner["name"] and kind == 2:
                    index = number
            body.end()
    # A code-bearing C module has an implicit stack and static/TLS storage in
    # its own memory zero. Its export type alone cannot attest those bounds.
    if index is None or index == 0 and sections - {0, 1, 5, 7, 11, 12}:
        raise ValueError("primary layout needs a storage-only owner for its memory zero or a separate secondary export")
    spans = sorted((r["begin"], r["end"], name) for name, r in regions.items())
    ends = [end for _, end, _ in spans]
    memory = owner["memory"]
    initial = memory["minimum"] << memory["page_shift"]
    for start, _, _, body in artifacts.sections(data):
        if data[start] == 11:
            for offset, size in active_segments(body, index, memory["width"]):
                if offset > initial - size:
                    raise ValueError("primary owner initializer exceeds its initial memory")
                if shared_heap and size and offset + size > ends[-1]:
                    raise ValueError("primary owner initializer overlaps the shared allocator heap")
                slot = bisect_right(ends, offset)
                if size and slot < len(spans) and spans[slot][0] < offset + size:
                    raise ValueError(f"{spans[slot][2]}: primary layout overlaps the owner's active data")


def measure(data, layout, memory):
    """Read the initial private stack pointer and validate active data in final module bytes."""
    region = layout["regions"][layout["module"]]
    base = region["begin"]
    width = memory["width"]
    limit = 1 << (width - memory["adm_bits"])
    if memory["tagged"] and width == 64:
        limit = min(limit, 1 << 48)
    high = low = None
    seen_data = False
    for start, _, _, body in artifacts.sections(data):
        section = data[start]
        if section == 6:
            if high is not None or not body.count() or (body.byte(), body.byte()) != (
                    0x7f if width == 32 else 0x7e, 1):
                raise ValueError("expected the linker's mutable pointer-width global zero")
            high = address(body, width)
            low = high - region["stack_bytes"]
            # The initial SP itself must be an untagged, representable pointer.
            if high % ALIGN or high >= limit or not base <= low < high <= region["end"]:
                raise ValueError(f"{layout['module']}: linked static storage and stack exceed the primary region "
                                 f"[{base}, {region['end']}) (stack [{low}, {high}))")
        elif section == 11:
            if seen_data or low is None:
                raise ValueError("unexpected primary layout data section")
            seen_data = True
            for offset, size in active_segments(body, 0, width):
                if not base <= offset <= low - size:
                    raise ValueError("active data segment exceeds the linked primary static area")
    if high is None:
        raise ValueError("missing linked primary stack pointer")
    return {**layout, "plan_sha256": canonical(layout["regions"]), "stack_low": low, "stack_high": high}


def finish(data, layout, exports, memories, peers):
    """Bind the measured output and any checked group to the normal build receipt."""
    if layout is None:
        return data, {}
    data = finish_probe(data, STACK in exports)
    fields = {"primary_layout": measure(data, layout, primary_import(memories)["memory"])}
    if peers:
        fields["primary_layout_peers"] = peers
    return data, fields


def verify(data, record, memories, peers=None):
    if not isinstance(record, dict):
        raise ValueError("invalid primary layout receipt")
    layout = {"module": record.get("module"), "regions": record.get("regions")}
    memory = primary_import(memories)["memory"]
    validate(layout["regions"], layout["module"], memory)
    if (type(record.get("stack_low")) is not int or type(record.get("stack_high")) is not int
            or measure(data, layout, memory) != record):
        raise ValueError("primary layout receipt differs from linked storage")
    if peers is not None:
        expected = layout["regions"].keys() - {layout["module"]}
        if not isinstance(peers, dict) or not peers or peers.keys() != expected:
            raise ValueError("invalid primary layout peer set in receipt")
        for pins in peers.values():
            if (not isinstance(pins, dict) or set(pins) != {"artifact_sha256", "receipt_sha256"}
                    or any(not isinstance(pin, str) or not HEX.fullmatch(pin) for pin in pins.values())):
                raise ValueError("invalid primary layout peer digests in receipt")


def checked_peer(name, filename, approved, layout, owner):
    """Verify one immutable receipt, its linked bytes, layout and primary memory owner."""
    from frontend import checked_memory_bindings
    if not HEX.fullmatch(approved):
        raise ValueError(f"{name}: expected the approved SHA-256 of the peer build receipt")
    with Path(filename + ".wros-build.json").open("rb") as stream:
        raw = stream.read(MAX_RECEIPT_BYTES + 1)
    if len(raw) > MAX_RECEIPT_BYTES or hashlib.sha256(raw).hexdigest() != approved:
        raise ValueError(f"{name}: primary layout peer receipt differs from the approved digest")
    record = json.loads(raw, object_pairs_hook=artifacts.unique_object)
    data = artifacts.read_bounded(Path(filename))
    digest = hashlib.sha256(data).hexdigest()
    if (not isinstance(record, dict) or record.get("format") != "wros-build-receipt"
            or record.get("language") not in ("c", "cpp", "objc", "objcpp")
            or record.get("artifact_sha256") != digest
            or any(custom in ("linking", artifacts.NOTE) for _, _, custom, _ in artifacts.sections(data))):
        raise ValueError(f"{name}: expected a receipt for this linked C-family peer")
    peer = record.get("primary_layout")
    if not isinstance(peer, dict) or peer.get("module") != name or peer.get("regions") != layout["regions"]:
        raise ValueError(f"{name}: peer selected a different primary layout or module")
    if checked_memory_bindings(record.get("memory_imports")).get(0) != owner:
        raise ValueError(f"{name}: peer selected a different primary memory provider")
    imports = inspect(data, memory_details=True)
    zero = [row for row in imports if row["kind"] == 2 and row["index"] == 0]
    if (any(row["kind"] == 3 for row in imports)
            or zero != [dict(kind=2, index=0, module=owner["module"], name=owner["name"], memory=owner["memory"])]):
        raise ValueError(f"{name}: peer import differs from the bound primary memory")
    verify(data, peer, [owner], record.get("primary_layout_peers"))
    return data, record


def check_peers(specs, layout, memories, guest_imports=None, allocator=None):
    """Close one plan against the approved receipts and exact bytes of its other modules."""
    if not specs:
        return {}
    if layout is None:
        raise ValueError("--primary-layout-peer requires --primary-layout")
    expected = layout["regions"].keys() - {layout["module"]}
    if len(specs) != len(expected) or {name for name, _, _ in specs} != expected:
        raise ValueError("primary layout peers must name each other module in the plan exactly once")
    if allocator and allocator["provider"] == layout["module"]:
        raise ValueError("close a shared allocator group on a consumer after building its provider")
    owner = primary_import(memories)
    bindings = [(m["module"], m["sha256"]) for m in memories]
    if guest_imports:
        bindings.extend((alias, guest["sha256"]) for alias, guest in guest_imports.items())
    digests = {}
    for name, filename, approved in specs:
        data, record = checked_peer(name, filename, approved, layout, owner)
        if allocator or "shared_allocator" in record:
            import shared_allocator
            shared_allocator.check_group_member(data, record, owner, allocator, approved)
        digests[name] = {"artifact_sha256": record["artifact_sha256"], "receipt_sha256": approved}
    for alias, digest in bindings:
        if alias in digests and digests[alias]["artifact_sha256"] != digest:
            raise ValueError(f"{alias}: layout peer differs from the selected import provider")
    return digests
