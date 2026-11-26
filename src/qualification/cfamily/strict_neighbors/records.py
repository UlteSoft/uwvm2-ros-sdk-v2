"""Decode the bounded observations produced by the qualification guests."""
import struct


def require(condition, message):
    if not condition:
        raise ValueError(message)


def aligned(address):
    return 0 < address < 1 << 48 and address % 16 == 0


def live(tag):
    return 1 <= tag <= 15


def observations(program, data):
    if program == "herbceptions":
        require(not data, "unexpected typed-error output")
        return {"typed-error": {"exit": 42}}
    frame = struct.Struct("<6Q")
    expected = [6] * 8 + [7] if program == "unwind" else [1] * 32 + [2] * 6 + [3, 4, 4, 5]
    if program == "cpp":
        expected.append(7)
    require(len(data) == len(expected) * frame.size, "incomplete guest observation stream")
    rows = list(frame.iter_unpack(data))
    require([r[0] for r in rows] == expected, "unexpected guest observation order")
    groups = {}
    for event, *values in rows:
        groups.setdefault(event, []).append(values)
    if program == "unwind":
        for i, (round_, address, tag, first, last) in enumerate(groups[6]):
            require(round_ == i and aligned(address) and live(tag) and first == last == 0,
                    "native EH frame did not retire")
    if program in ("cpp", "unwind"):
        count, address, tag, first, last = groups[7][0]
        require(count == (8 if program == "unwind" else 0) and aligned(address) and live(tag) and first == last == 0,
                "destructor count or C++ delete[] retirement differs")
    if program == "unwind":
        return {"exception-unwind": groups[6], "new-delete": groups[7]}

    for i, (round_, address, tag, first, last) in enumerate(groups[1]):
        require(round_ == i and aligned(address) and live(tag) and first == last == 0, "stack lifetime differs")
    require(len({r[1] for r in groups[1]}) == 1 and len({r[2] for r in groups[1]}) >= 2,
            "distinct live tags on the same retired and reused stack extent were not observed")
    for i, (index, address, tag, shadow, value) in enumerate(groups[2]):
        require(index == i and aligned(address) and live(tag) and tag == shadow and value == 20 + i,
                "global pointer, shadow or value differs")
    gaps = []
    for i, (_, address, tag, _, _) in enumerate(groups[2]):
        for _, other, other_tag, _, _ in groups[2][:i]:
            gap = abs(address - other) - 16
            require(gap >= 0, "independent global extents overlap")
            if gap <= 64:
                require(tag != other_tag, "neighbor global tags coincide")
                gaps.append(gap)
    require({0, 64} <= set(gaps), "linked globals did not exercise adjacency and the inclusive 64-byte gap")
    left, left_tag, right, right_tag, total = groups[3][0]
    require(aligned(left - 3) and aligned(right - 11) and live(left_tag) and live(right_tag) and total == 115,
            "aggregate interior pointers or payload differ")
    for expected_mode, (mode, address, tag, first, last) in zip((4, 5), groups[4]):
        require(mode == expected_mode and aligned(address) and live(tag) and first == last == (tag if mode == 4 else 0),
                "allocator live or retired shadow differs")
    require(groups[5] == [[8, 3, 7, ord("/"), ord("0")]], "libc sort, format or parse differs")
    return {"compiler-stack": groups[1], "global-layout": groups[2], "aggregate-pointers": groups[3],
            "heap": {"malloc-free": groups[4], "new-delete": groups[7]} if program == "cpp" else groups[4],
            "libc": groups[5]}
