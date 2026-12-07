package observation

import "math"

type field struct{ w, r, k int }
var layout = [...]field{{4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}, {4, 1, 0}}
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
    0xd2, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x96, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x42, 0x00, 0x00, 0x29, 0x42,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
}
func ReadFeedbackIdIdentifier(data []byte) (uint32, bool) {
    bits, ok := project(data, 0, 0, 0)
    if !ok { var z uint32; return z, false }
    return uint32(bits), true
}
func ReadJitterComm(data []byte) (uint32, bool) {
    bits, ok := project(data, 0, 2, 0)
    if !ok { var z uint32; return z, false }
    return uint32(bits), true
}
func ReadVoltage(data []byte) (float32, bool) {
    bits, ok := project(data, 0, 7, 0)
    if !ok { var z float32; return z, false }
    return math.Float32frombits(uint32(bits)), true
}
func ReadTemperatureMotor(data []byte) (float32, bool) {
    bits, ok := project(data, 0, 8, 0)
    if !ok { var z float32; return z, false }
    return math.Float32frombits(uint32(bits)), true
}
