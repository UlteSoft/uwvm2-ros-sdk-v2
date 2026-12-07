module uwrosv2.ubtech.observation;
struct Field { ubyte w; short r; ubyte k; }
private immutable Field[16] LAYOUT = [Field(4, 1, 0), Field(4, 1, 0), Field(0, 1, 0), Field(4, 1, 0), Field(4, 1, 0), Field(0, 1, 0), Field(8, 1, 0), Field(8, 1, 0), Field(8, 1, 0), Field(8, 1, 0), Field(8, 1, 0), Field(8, 1, 0), Field(8, 1, 0), Field(0, 1, 0), Field(4, 1, 0), Field(0, 1, 0)];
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
immutable ubyte[126] SAMPLE_FRAME = [
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x3f, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00
];
@nogc nothrow pure bool read_confidence(scope const(ubyte)[] data, ref float out_val) {
    ulong bits = 0;
    if (!project(data, 1, 14, 0, bits)) return false;
    uint u = cast(uint)bits; out_val = *cast(float*)&u;
    return true;
}
@nogc nothrow pure bool read_pose_pose_position_z(scope const(ubyte)[] data, ref double out_val) {
    ulong bits = 0;
    if (!project(data, 1, 8, 0, bits)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
