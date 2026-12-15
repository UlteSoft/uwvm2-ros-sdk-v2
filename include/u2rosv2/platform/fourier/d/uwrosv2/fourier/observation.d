module uwrosv2.fourier.observation;
struct Field { ubyte w; short r; ubyte k; }
private immutable Field[11] LAYOUT = [Field(8, 1, 0), Field(4, 1, 2), Field(8, -1, 0), Field(8, -1, 0), Field(8, 3, 0), Field(8, 3, 0), Field(8, 4, 0), Field(8, 1, 0), Field(8, 1, 0), Field(8, 3, 0), Field(8, 3, 0)];
@nogc nothrow pure ulong word(scope const(ubyte)[] b, size_t w, bool big) {
    switch (w) {
        case 1: return b[0];
        case 2: return big ? ((cast(ulong)b[0] << 8) | b[1]) : (cast(ulong)b[0] | (cast(ulong)b[1] << 8));
        case 4: return big
            ? ((cast(ulong)b[0] << 24) | (cast(ulong)b[1] << 16) | (cast(ulong)b[2] << 8) | b[3])
            : (cast(ulong)b[0] | (cast(ulong)b[1] << 8) | (cast(ulong)b[2] << 16) | (cast(ulong)b[3] << 24));
        case 8: return big
            ? ((cast(ulong)b[0] << 56) | (cast(ulong)b[1] << 48) | (cast(ulong)b[2] << 40) | (cast(ulong)b[3] << 32) |
               (cast(ulong)b[4] << 24) | (cast(ulong)b[5] << 16) | (cast(ulong)b[6] << 8) | b[7])
            : (cast(ulong)b[0] | (cast(ulong)b[1] << 8) | (cast(ulong)b[2] << 16) | (cast(ulong)b[3] << 24) |
               (cast(ulong)b[4] << 32) | (cast(ulong)b[5] << 40) | (cast(ulong)b[6] << 48) | (cast(ulong)b[7] << 56));
        default: return 0;
    }
}
@nogc nothrow pure bool validUtf8(scope const(ubyte)[] s, bool forbidNul) {
    size_t i = 0;
    while (i < s.length) {
        ubyte b = s[i];
        if (b < 0x80) {
            if (forbidNul && b == 0) return false;
            ++i;
        } else if (b >= 0xc2 && b <= 0xdf) {
            if (i + 2 > s.length || (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2;
        } else if (b >= 0xe0 && b <= 0xef) {
            if (i + 3 > s.length) return false;
            ubyte b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80) return false;
            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
            i += 3;
        } else if (b >= 0xf0 && b <= 0xf4) {
            if (i + 4 > s.length) return false;
            ubyte b1 = s[i + 1];
            if ((b1 & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80 || (s[i + 3] & 0xc0) != 0x80) return false;
            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
            i += 4;
        } else return false;
    }
    return true;
}
@nogc nothrow pure bool project(scope const(ubyte)[] data, uint fmt, size_t wanted, size_t index, ref ulong res_out, scope size_t* position = null) {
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
        if (f.w != 0 && f.w != 1 && f.w != 2 && f.w != 4 && f.w != 8) return false;
        size_t count = 0;
        if (f.r > 0) count = cast(size_t)f.r;
        else if (f.r == 0) {
            size_t pad = cdr ? ((0 - off) & 3) : 0;
            if (pad > body.length - off) return false; off += pad;
            if (4 > body.length - off) return false;
            ulong cu = word(body[off .. off + 4], 4, big); off += 4;
            if (cu > 0x7fffffffUL) return false;
            count = cast(size_t)cu;
        } else if (f.r == -1) count = saved;
        else {
            if (f.w == 0 || f.r == short.min) return false;
            size_t stride = cast(size_t)(-1 - cast(int)f.r) * f.w;
            if (stride == 0 || (body.length - off) % stride != 0) return false;
            count = (body.length - off) / f.w;
        }
        if (f.w == 0) {
            foreach (_; 0 .. count) {
                size_t pad = cdr ? ((0 - off) & 3) : 0;
                if (pad > body.length - off) return false; off += pad;
                if (4 > body.length - off) return false;
                ulong su = word(body[off .. off + 4], 4, big); off += 4;
                if (su > cast(ulong)(body.length - off)) return false;
                size_t slen = cast(size_t)su;
                if (cdr) {
                    if (slen == 0 || body[off + slen - 1] != 0) return false;
                    if (!validUtf8(body[off .. off + slen - 1], true)) return false;
                } else if (!validUtf8(body[off .. off + slen], false)) return false;
                off += slen;
            }
            continue;
        }
        if (count == 0) continue;
        size_t pad = cdr ? ((0 - off) & (f.w - 1)) : 0;
        if (pad > body.length - off) return false; off += pad;
        if (count > (body.length - off) / f.w) return false;
        auto elems = body[off .. off + count * f.w]; off += count * f.w;
        if (f.k == 2) { if (f.w != 4) return false; ulong sc = word(elems[0 .. 4], 4, big); if (sc > 0x7fffffffUL) return false; saved = cast(size_t)sc; }
        else if (f.k == 1) { foreach (b; elems) if (b > 1) return false; }
        if (j == wanted && index < count) { val = word(elems[index * f.w .. (index + 1) * f.w], f.w, big); found = true; if (position !is null) *position = prefix + off - elems.length + index * f.w; }
    }
    size_t left = body.length - off;
    if (!found || left != tail || (tail != 0 && tail != ((0 - off) & 3))) return false;
    res_out = val; return true;
}
immutable ubyte[196] SAMPLE_FRAME = [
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
];
@nogc nothrow pure bool read_timestamp(scope const(ubyte)[] data, ref long out_val, scope size_t* position = null) {
    ulong bits = 0;
    if (!project(data, 2, 0, 0, bits, position)) return false;
    out_val = cast(long)bits;
    return true;
}
@nogc nothrow pure bool read_q(scope const(ubyte)[] data, size_t index, ref double out_val, scope size_t* position = null) {
    ulong bits = 0;
    if (!project(data, 2, 2, index, bits, position)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
@nogc nothrow pure bool read_q_dot(scope const(ubyte)[] data, size_t index, ref double out_val, scope size_t* position = null) {
    ulong bits = 0;
    if (!project(data, 2, 3, index, bits, position)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
@nogc nothrow pure bool read_lf_touch(scope const(ubyte)[] data, ref double out_val, scope size_t* position = null) {
    ulong bits = 0;
    if (!project(data, 2, 7, 0, bits, position)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
@nogc nothrow pure bool read_rf_touch(scope const(ubyte)[] data, ref double out_val, scope size_t* position = null) {
    ulong bits = 0;
    if (!project(data, 2, 8, 0, bits, position)) return false;
    out_val = *cast(double*)&bits;
    return true;
}
