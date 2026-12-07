package platform

Field :: struct { w: int, r: int, k: int }
LAYOUT := [?]Field{ { 8, 1, 0 }, { 4, 1, 2 }, { 8, -1, 0 }, { 8, -1, 0 }, { 8, 3, 0 }, { 8, 3, 0 }, { 8, 4, 0 }, { 8, 1, 0 }, { 8, 1, 0 }, { 8, 3, 0 }, { 8, 3, 0 } }

word :: proc(b: []u8, w: int, big_e: bool) -> u64 {
    res: u64 = 0
    for i := 0; i < w; i += 1 {
        idx := (w - 1 - i) if big_e else i
        res |= u64(b[idx]) << uint(8 * i)
    }
    return res
}

project :: proc(data: []u8, fmt: int, wanted: int, index: int) -> (u64, bool) {
    if index < 0 do return 0, false
    cdr := (fmt == 1) || (fmt == 3 && len(data) != 32)
    big_e := (fmt == 2)
    prefix := 0
    tail := 0
    if cdr {
        if len(data) < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3 do return 0, false
        big_e = (data[1] == 0)
        prefix = 4
        tail = int(data[3])
    } else if fmt == 2 {
        if len(data) < 8 || word(data[0:8], 8, true) != 0x4abec52f17edd11f do return 0, false
        prefix = 8
    }
    body := data[prefix:]
    off := 0
    saved := 0
    val: u64 = 0
    found := false
    for j := 0; j < len(LAYOUT); j += 1 {
        f := LAYOUT[j]
        count := 0
        if f.r > 0 { count = f.r } else if f.r == 0 {
            pad := ((4 - (off & 3)) & 3) if cdr else 0
            if pad > len(body) - off do return 0, false
            off += pad
            if 4 > len(body) - off do return 0, false
            count = int(word(body[off:off+4], 4, big_e))
            off += 4
        } else if f.r == -1 { count = saved } else {
            stride := (-1 - f.r) * f.w
            if (len(body) - off) % stride != 0 do return 0, false
            count = (len(body) - off) / f.w
        }
        if f.w == 0 {
            for s := 0; s < count; s += 1 {
                pad := ((4 - (off & 3)) & 3) if cdr else 0
                if pad > len(body) - off do return 0, false
                off += pad
                if 4 > len(body) - off do return 0, false
                slen := int(word(body[off:off+4], 4, big_e))
                off += 4
                if slen < 0 || slen > len(body) - off do return 0, false
                if cdr && (slen == 0 || body[off + slen - 1] != 0) do return 0, false
                off += slen
            }
            continue
        }
        if count == 0 do continue
        pad := ((f.w - (off & (f.w - 1))) & (f.w - 1)) if cdr else 0
        if pad > len(body) - off do return 0, false
        off += pad
        if count > (len(body) - off) / f.w do return 0, false
        elems := body[off : off + count * f.w]
        off += count * f.w
        if f.k == 2 {
            saved = int(word(elems[0:4], 4, big_e))
            if saved < 0 || saved > 0x7fffffff do return 0, false
        } else if f.k == 1 {
            for b in elems do if b > 1 do return 0, false
        }
        if j == wanted && index < count {
            val = word(elems[index * f.w : (index + 1) * f.w], f.w, big_e)
            found = true
        }
    }
    left := len(body) - off
    exp_tail := (4 - (off & 3)) & 3
    if !found || (left != 0 && left != tail) || (tail != 0 && tail != exp_tail) do return 0, false
    return val, true
}

SAMPLE_FRAME := [?]u8{
    0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01,
    0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
}
read_timestamp :: proc(data: []u8) -> (i64, bool) {
    bits, ok := project(data, 2, 0, 0)
    if !ok do return {}, false
    return transmute(i64)bits, true
}
read_q :: proc(data: []u8, index: int) -> (f64, bool) {
    if index < 0 || index > 0x0fffffff do return {}, false
    bits, ok := project(data, 2, 2, index)
    if !ok do return {}, false
    return transmute(f64)bits, true
}
read_q_dot :: proc(data: []u8, index: int) -> (f64, bool) {
    if index < 0 || index > 0x0fffffff do return {}, false
    bits, ok := project(data, 2, 3, index)
    if !ok do return {}, false
    return transmute(f64)bits, true
}
read_lf_touch :: proc(data: []u8) -> (f64, bool) {
    bits, ok := project(data, 2, 7, 0)
    if !ok do return {}, false
    return transmute(f64)bits, true
}
read_rf_touch :: proc(data: []u8) -> (f64, bool) {
    bits, ok := project(data, 2, 8, 0)
    if !ok do return {}, false
    return transmute(f64)bits, true
}
