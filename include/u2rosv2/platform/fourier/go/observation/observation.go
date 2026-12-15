package observation

import "math"

type field struct{ w, r, k int }
var layout = [...]field{{8, 1, 0}, {4, 1, 2}, {8, -1, 0}, {8, -1, 0}, {8, 3, 0}, {8, 3, 0}, {8, 4, 0}, {8, 1, 0}, {8, 1, 0}, {8, 3, 0}, {8, 3, 0}}
func word(b []byte, w int, big bool) uint64 {
    switch w {
    case 1:
        return uint64(b[0])
    case 2:
        if big {
            return (uint64(b[0]) << 8) | uint64(b[1])
        }
        return uint64(b[0]) | (uint64(b[1]) << 8)
    case 4:
        if big {
            return (uint64(b[0]) << 24) | (uint64(b[1]) << 16) | (uint64(b[2]) << 8) | uint64(b[3])
        }
        return uint64(b[0]) | (uint64(b[1]) << 8) | (uint64(b[2]) << 16) | (uint64(b[3]) << 24)
    case 8:
        if big {
            return (uint64(b[0]) << 56) | (uint64(b[1]) << 48) | (uint64(b[2]) << 40) | (uint64(b[3]) << 32) |
                (uint64(b[4]) << 24) | (uint64(b[5]) << 16) | (uint64(b[6]) << 8) | uint64(b[7])
        }
        return uint64(b[0]) | (uint64(b[1]) << 8) | (uint64(b[2]) << 16) | (uint64(b[3]) << 24) |
            (uint64(b[4]) << 32) | (uint64(b[5]) << 40) | (uint64(b[6]) << 48) | (uint64(b[7]) << 56)
    }
    return 0
}
func validUtf8(s []byte, forbidNul bool) bool {
    i := 0
    for i < len(s) {
        b := s[i]
        if b < 0x80 {
            if forbidNul && b == 0 { return false }
            i++
        } else if b >= 0xc2 && b <= 0xdf {
            if i+2 > len(s) || (s[i+1]&0xc0) != 0x80 { return false }
            i += 2
        } else if b >= 0xe0 && b <= 0xef {
            if i+3 > len(s) { return false }
            b1 := s[i+1]
            if (b1&0xc0) != 0x80 || (s[i+2]&0xc0) != 0x80 { return false }
            if (b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0) { return false }
            i += 3
        } else if b >= 0xf0 && b <= 0xf4 {
            if i+4 > len(s) { return false }
            b1 := s[i+1]
            if (b1&0xc0) != 0x80 || (s[i+2]&0xc0) != 0x80 || (s[i+3]&0xc0) != 0x80 { return false }
            if (b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f) { return false }
            i += 4
        } else { return false }
    }
    return true
}
func ProjectBatch(data []byte, fmt int, reqs [][2]int, results []uint64) bool {
    return ProjectBatchAt(data, fmt, reqs, results, nil)
}

func ProjectBatchAt(data []byte, fmt int, reqs [][2]int, results []uint64, positions []int) bool {
    if positions != nil && len(positions) < len(reqs) { return false }
    nReqs := len(reqs)
    if nReqs == 0 || len(results) < nReqs { return false }
    for q := 0; q < nReqs; q++ {
        if reqs[q][1] < 0 { return false }
    }
    cdr := fmt == 1 || (fmt == 3 && len(data) != 32)
    big := fmt == 2
    prefix, tail := 0, 0
    if cdr {
        if len(data) < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3 { return false }
        big = data[1] == 0; prefix = 4; tail = int(data[3])
    } else if fmt == 2 {
        if len(data) < 8 || word(data[:8], 8, true) != 0x4abec52f17edd11f { return false }
        prefix = 8
    }
    body := data[prefix:]
    off, saved := 0, 0
    var seenStack [64]bool
    seen := seenStack[:nReqs]
    if nReqs > 64 { seen = make([]bool, nReqs) }
    matched := 0
    for j, f := range layout {
        if f.w != 0 && f.w != 1 && f.w != 2 && f.w != 4 && f.w != 8 { return false }
        count := 0
        if f.r > 0 { count = f.r } else if f.r == 0 {
            pad := 0; if cdr { pad = (4 - (off & 3)) & 3 }
            if pad > len(body)-off { return false }; off += pad
            if 4 > len(body)-off { return false }
            cu := word(body[off:off+4], 4, big); off += 4
            if cu > 0x7fffffff { return false }
            count = int(cu)
        } else if f.r == -1 { count = saved } else {
            if f.w == 0 || f.r == -32768 { return false }
            stride := (-1 - f.r) * f.w
            if stride <= 0 || (len(body)-off)%stride != 0 { return false }
            count = (len(body) - off) / f.w
        }
        if f.w == 0 {
            for s := 0; s < count; s++ {
                pad := 0; if cdr { pad = (4 - (off & 3)) & 3 }
                if pad > len(body)-off { return false }; off += pad
                if 4 > len(body)-off { return false }
                su := word(body[off:off+4], 4, big); off += 4
                if su > uint64(len(body)-off) { return false }
                slen := int(su)
                if cdr {
                    if slen == 0 || body[off+slen-1] != 0 || !validUtf8(body[off:off+slen-1], true) { return false }
                } else if !validUtf8(body[off:off+slen], false) { return false }
                off += slen
            }
            continue
        }
        if count == 0 { continue }
        pad := 0; if cdr { pad = (f.w - (off & (f.w - 1))) & (f.w - 1) }
        if pad > len(body)-off { return false }; off += pad
        if count > (len(body)-off)/f.w { return false }
        elems := body[off : off+count*f.w]; off += count * f.w
        if f.k == 2 {
            if f.w != 4 { return false }
            sc := word(elems[:4], 4, big)
            if sc > 0x7fffffff { return false }
            saved = int(sc)
        } else if f.k == 1 {
            for _, b := range elems { if b > 1 { return false } }
        }
        for q, req := range reqs {
            if req[0] == j && req[1] < count {
                results[q] = word(elems[req[1]*f.w:(req[1]+1)*f.w], f.w, big)
                if positions != nil { positions[q] = prefix + off - len(elems) + req[1]*f.w }
                if !seen[q] { seen[q] = true; matched++ }
            }
        }
    }
    left := len(body) - off
    expTail := (4 - (off & 3)) & 3
    if matched != nReqs || left != tail || (tail != 0 && tail != expTail) { return false }
    return true
}
func project(data []byte, fmt, wanted, index int) (uint64, bool) {
    req := [1][2]int{{wanted, index}}
    var res [1]uint64
    ok := ProjectBatch(data, fmt, req[:], res[:])
    return res[0], ok
}
var SampleFrame = []byte{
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
    0x00, 0x00, 0x00, 0x00,
}
func ReadTimestamp(data []byte) (int64, bool) {
    bits, ok := project(data, 2, 0, 0)
    if !ok { var z int64; return z, false }
    return int64(bits), true
}
func ReadQ(data []byte, index int) (float64, bool) {
    if index < 0 || index > 0x0fffffff { var z float64; return z, false }
    bits, ok := project(data, 2, 2, index)
    if !ok { var z float64; return z, false }
    return math.Float64frombits(bits), true
}
func ReadQDot(data []byte, index int) (float64, bool) {
    if index < 0 || index > 0x0fffffff { var z float64; return z, false }
    bits, ok := project(data, 2, 3, index)
    if !ok { var z float64; return z, false }
    return math.Float64frombits(bits), true
}
func ReadLfTouch(data []byte) (float64, bool) {
    bits, ok := project(data, 2, 7, 0)
    if !ok { var z float64; return z, false }
    return math.Float64frombits(bits), true
}
func ReadRfTouch(data []byte) (float64, bool) {
    bits, ok := project(data, 2, 8, 0)
    if !ok { var z float64; return z, false }
    return math.Float64frombits(bits), true
}
