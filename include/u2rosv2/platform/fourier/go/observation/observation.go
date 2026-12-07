package observation

import "math"

type field struct{ w, r, k int }
var layout = [...]field{{8, 1, 0}, {4, 1, 2}, {8, -1, 0}, {8, -1, 0}, {8, 3, 0}, {8, 3, 0}, {8, 4, 0}, {8, 1, 0}, {8, 1, 0}, {8, 3, 0}, {8, 3, 0}}
func word(b []byte, w int, big bool) uint64 {
    var res uint64
    for i := 0; i < w; i++ {
        idx := i
        if big { idx = w - 1 - i }
        res |= uint64(b[idx]) << uint(8*i)
    }
    return res
}
func project(data []byte, fmt, wanted, index int) (uint64, bool) {
    if index < 0 { return 0, false }
    cdr := fmt == 1 || (fmt == 3 && len(data) != 32)
    big := fmt == 2
    prefix, tail := 0, 0
    if cdr {
        if len(data) < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3 { return 0, false }
        big = data[1] == 0; prefix = 4; tail = int(data[3])
    } else if fmt == 2 {
        if len(data) < 8 || word(data[:8], 8, true) != 0x4abec52f17edd11f { return 0, false }
        prefix = 8
    }
    body := data[prefix:]
    off, saved := 0, 0
    var val uint64
    found := false
    for j, f := range layout {
        count := 0
        if f.r > 0 { count = f.r } else if f.r == 0 {
            pad := 0; if cdr { pad = (4 - (off & 3)) & 3 }
            if pad > len(body)-off { return 0, false }; off += pad
            if 4 > len(body)-off { return 0, false }
            count = int(word(body[off:off+4], 4, big)); off += 4
        } else if f.r == -1 { count = saved } else {
            stride := (-1 - f.r) * f.w
            if (len(body)-off)%stride != 0 { return 0, false }
            count = (len(body) - off) / f.w
        }
        if f.w == 0 {
            for s := 0; s < count; s++ {
                pad := 0; if cdr { pad = (4 - (off & 3)) & 3 }
                if pad > len(body)-off { return 0, false }; off += pad
                if 4 > len(body)-off { return 0, false }
                slen := int(word(body[off:off+4], 4, big)); off += 4
                if slen < 0 || slen > len(body)-off { return 0, false }
                if cdr && (slen == 0 || body[off+slen-1] != 0) { return 0, false }
                off += slen
            }
            continue
        }
        if count == 0 { continue }
        pad := 0; if cdr { pad = (f.w - (off & (f.w - 1))) & (f.w - 1) }
        if pad > len(body)-off { return 0, false }; off += pad
        if count > (len(body)-off)/f.w { return 0, false }
        elems := body[off : off+count*f.w]; off += count * f.w
        if f.k == 2 {
            saved = int(word(elems[:4], 4, big))
            if saved < 0 || saved > 0x7fffffff { return 0, false }
        } else if f.k == 1 {
            for _, b := range elems { if b > 1 { return 0, false } }
        }
        if j == wanted && index < count {
            val = word(elems[index*f.w:(index+1)*f.w], f.w, big); found = true
        }
    }
    left := len(body) - off
    expTail := (4 - (off & 3)) & 3
    if !found || (left != 0 && left != tail) || (tail != 0 && tail != expTail) { return 0, false }
    return val, true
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
