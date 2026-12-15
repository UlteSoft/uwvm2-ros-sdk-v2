package platform

Field :: struct { w: int, r: int, k: int }
LAYOUT := [?]Field{ { 8, 1, 0 }, { 4, 1, 2 }, { 8, -1, 0 }, { 8, -1, 0 }, { 8, 3, 0 }, { 8, 3, 0 }, { 8, 4, 0 }, { 8, 1, 0 }, { 8, 1, 0 }, { 8, 3, 0 }, { 8, 3, 0 } }

word :: proc(b: []u8, w: int, big_e: bool) -> u64 {
    switch w {
    case 1: return u64(b[0])
    case 2: return (u64(b[0]) << 8) | u64(b[1]) if big_e else u64(b[0]) | (u64(b[1]) << 8)
    case 4:
        return ((u64(b[0]) << 24) | (u64(b[1]) << 16) | (u64(b[2]) << 8) | u64(b[3])) if big_e else (u64(b[0]) | (u64(b[1]) << 8) | (u64(b[2]) << 16) | (u64(b[3]) << 24))
    case 8:
        if big_e {
            return (u64(b[0]) << 56) | (u64(b[1]) << 48) | (u64(b[2]) << 40) | (u64(b[3]) << 32) | (u64(b[4]) << 24) | (u64(b[5]) << 16) | (u64(b[6]) << 8) | u64(b[7])
        }
        return u64(b[0]) | (u64(b[1]) << 8) | (u64(b[2]) << 16) | (u64(b[3]) << 24) | (u64(b[4]) << 32) | (u64(b[5]) << 40) | (u64(b[6]) << 48) | (u64(b[7]) << 56)
    }
    return 0
}

valid_utf8 :: proc(s: []u8, forbid_nul: bool) -> bool {
    i := 0
    for i < len(s) {
        b := s[i]
        if b < 0x80 {
            if forbid_nul && b == 0 do return false
            i += 1
        } else if b >= 0xc2 && b <= 0xdf {
            if i + 2 > len(s) || (s[i + 1] & 0xc0) != 0x80 do return false
            i += 2
        } else if b >= 0xe0 && b <= 0xef {
            if i + 3 > len(s) do return false
            b1 := s[i + 1]
            if (b1 & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80 do return false
            if (b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0) do return false
            i += 3
        } else if b >= 0xf0 && b <= 0xf4 {
            if i + 4 > len(s) do return false
            b1 := s[i + 1]
            if (b1 & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80 || (s[i + 3] & 0xc0) != 0x80 do return false
            if (b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f) do return false
            i += 4
        } else do return false
    }
    return true
}

project :: proc(data: []u8, fmt: int, wanted: int, index: int, position: ^int = nil) -> (u64, bool) {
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
        if f.w != 0 && f.w != 1 && f.w != 2 && f.w != 4 && f.w != 8 do return 0, false
        if index < 0 do return 0, false
        count := 0
        if f.r > 0 { count = f.r } else if f.r == 0 {
            pad := ((4 - (off & 3)) & 3) if cdr else 0
            if pad > len(body) - off do return 0, false
            off += pad
            if 4 > len(body) - off do return 0, false
            cu := word(body[off:off+4], 4, big_e)
            if cu > 0x7fffffff do return 0, false
            count = int(cu)
            off += 4
        } else if f.r == -1 { count = saved } else {
            if f.w == 0 || f.r == -32768 do return 0, false
            stride := (-1 - f.r) * f.w
            if stride <= 0 || (len(body) - off) % stride != 0 do return 0, false
            count = (len(body) - off) / f.w
        }
        if f.w == 0 {
            for s := 0; s < count; s += 1 {
                pad := ((4 - (off & 3)) & 3) if cdr else 0
                if pad > len(body) - off do return 0, false
                off += pad
                if 4 > len(body) - off do return 0, false
                su := word(body[off:off+4], 4, big_e)
                off += 4
                if su > u64(len(body) - off) do return 0, false
                slen := int(su)
                if cdr {
                    if slen == 0 || body[off + slen - 1] != 0 do return 0, false
                    if !valid_utf8(body[off : off + slen - 1], true) do return 0, false
                } else if !valid_utf8(body[off : off + slen], false) do return 0, false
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
            if f.w != 4 do return 0, false
            sc := word(elems[0:4], 4, big_e)
            if sc > 0x7fffffff do return 0, false
            saved = int(sc)
        } else if f.k == 1 {
            for b in elems do if b > 1 do return 0, false
        }
        if j == wanted && index < count {
            val = word(elems[index * f.w : (index + 1) * f.w], f.w, big_e)
            if position != nil do position^ = prefix + off - len(elems) + index * f.w
            found = true
        }
    }
    left := len(body) - off
    exp_tail := (4 - (off & 3)) & 3
    if !found || left != tail || (tail != 0 && tail != exp_tail) do return 0, false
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
read_timestamp :: proc(data: []u8, position: ^int = nil) -> (i64, bool) {
    bits, ok := project(data, 2, 0, 0, position)
    if !ok do return {}, false
    return transmute(i64)bits, true
}
read_q :: proc(data: []u8, index: int, position: ^int = nil) -> (f64, bool) {
    if index < 0 || index > 0x0fffffff do return {}, false
    bits, ok := project(data, 2, 2, index, position)
    if !ok do return {}, false
    return transmute(f64)bits, true
}
read_q_dot :: proc(data: []u8, index: int, position: ^int = nil) -> (f64, bool) {
    if index < 0 || index > 0x0fffffff do return {}, false
    bits, ok := project(data, 2, 3, index, position)
    if !ok do return {}, false
    return transmute(f64)bits, true
}
read_lf_touch :: proc(data: []u8, position: ^int = nil) -> (f64, bool) {
    bits, ok := project(data, 2, 7, 0, position)
    if !ok do return {}, false
    return transmute(f64)bits, true
}
read_rf_touch :: proc(data: []u8, position: ^int = nil) -> (f64, bool) {
    bits, ok := project(data, 2, 8, 0, position)
    if !ok do return {}, false
    return transmute(f64)bits, true
}
