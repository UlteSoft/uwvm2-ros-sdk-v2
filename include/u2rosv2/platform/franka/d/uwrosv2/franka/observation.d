module uwrosv2.franka.observation;
struct Field { ubyte w; short r; ubyte k; }
private immutable Field[5] LAYOUT = [Field(8, 2, 0), Field(8, 2, 0), Field(8, 2, 0), Field(8, 2, 0), Field(8, 2, 0)];
@nogc nothrow pure ulong word(scope const(ubyte)[] b, size_t w, bool big) {
    ulong res = 0;
    foreach (i; 0 .. w) res |= cast(ulong)(b[big ? (w - 1 - i) : i]) << (8 * i);
    return res;
}
@nogc nothrow pure bool project(scope const(ubyte)[] data, uint fmt, size_t wanted, size_t index, ref ulong res_out) {
    immutable bool cdr = (fmt == 1) || (fmt == 3 && data.length != 32);
    bool big = (fmt == 2);
    size_t prefix = 0, tail = 0;
    if (cdr) {
        if (data.length < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
        big = (data[1] == 0); prefix = 4; tail = data[3];
    } else if (fmt == 2) {
        if (data.length < 8 || word(data[0 .. 8], 8, true) != 0x4abec52f17edd11fUL) return false;
        prefix = 8;
    }
    auto body = data[prefix .. $];
    size_t off = 0, saved = 0; ulong val = 0; bool found = false;
    foreach (j, f; LAYOUT) {
        size_t count = 0;
        if (f.r > 0) count = cast(size_t)f.r;
        else if (f.r == 0) {
            size_t pad = cdr ? ((0 - off) & 3) : 0;
            if (pad > body.length - off) return false; off += pad;
            if (4 > body.length - off) return false;
            count = cast(size_t)word(body[off .. off + 4], 4, big); off += 4;
        } else if (f.r == -1) count = saved;
        else {
            size_t stride = cast(size_t)(-1 - f.r) * f.w;
            if ((body.length - off) % stride != 0) return false;
            count = (body.length - off) / f.w;
        }
        if (f.w == 0) {
            foreach (_; 0 .. count) {
                size_t pad = cdr ? ((0 - off) & 3) : 0;
                if (pad > body.length - off) return false; off += pad;
                if (4 > body.length - off) return false;
                size_t slen = cast(size_t)word(body[off .. off + 4], 4, big); off += 4;
                if (slen > body.length - off) return false;
                if (cdr && (slen == 0 || body[off + slen - 1] != 0)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        size_t pad = cdr ? ((0 - off) & (f.w - 1)) : 0;
        if (pad > body.length - off) return false; off += pad;
        if (count > (body.length - off) / f.w) return false;
        auto elems = body[off .. off + count * f.w]; off += count * f.w;
        if (f.k == 2) { saved = cast(size_t)word(elems[0 .. 4], 4, big); if (saved > 0x7fffffff) return false; }
        else if (f.k == 1) { foreach (b; elems) if (b > 1) return false; }
        if (j == wanted && index < count) { val = word(elems[index * f.w .. (index + 1) * f.w], f.w, big); found = true; }
    }
    size_t left = body.length - off;
    if (!found || (left != 0 && left != tail) || (tail != 0 && tail != ((0 - off) & 3))) return false;
    res_out = val; return true;
}
immutable ubyte[84] SAMPLE_FRAME = [
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf
];
@nogc nothrow pure bool read_position(scope const(ubyte)[] data, size_t index, ref double out_val) {
    ulong bits = 0;
    if (!project(data, 1, 0, index, bits)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
@nogc nothrow pure bool read_desired_position(scope const(ubyte)[] data, size_t index, ref double out_val) {
    ulong bits = 0;
    if (!project(data, 1, 1, index, bits)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
@nogc nothrow pure bool read_commanded_position(scope const(ubyte)[] data, size_t index, ref double out_val) {
    ulong bits = 0;
    if (!project(data, 1, 2, index, bits)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
@nogc nothrow pure bool read_commanded_velocity(scope const(ubyte)[] data, size_t index, ref double out_val) {
    ulong bits = 0;
    if (!project(data, 1, 3, index, bits)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
@nogc nothrow pure bool read_commanded_acceleration(scope const(ubyte)[] data, size_t index, ref double out_val) {
    ulong bits = 0;
    if (!project(data, 1, 4, index, bits)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
