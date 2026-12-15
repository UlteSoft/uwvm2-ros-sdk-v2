package u2rosv2.platform.fourier;
public final class Observation {
    private Observation() {}
    private static final int[] LAYOUT_FLAT = new int[]{8, 1, 0, 4, 1, 2, 8, -1, 0, 8, -1, 0, 8, 3, 0, 8, 3, 0, 8, 4, 0, 8, 1, 0, 8, 1, 0, 8, 3, 0, 8, 3, 0};
    private static final int FIELD_COUNT = 11;
    private static long word(byte[] b, int off, int w, boolean big) {
        switch (w) {
            case 1: return b[off] & 0xffL;
            case 2: return big ? (((long)(b[off] & 0xff) << 8) | (b[off + 1] & 0xffL)) : ((b[off] & 0xffL) | ((long)(b[off + 1] & 0xff) << 8));
            case 4: return big
                ? (((long)(b[off] & 0xff) << 24) | ((long)(b[off + 1] & 0xff) << 16) | ((long)(b[off + 2] & 0xff) << 8) | (b[off + 3] & 0xffL))
                : ((b[off] & 0xffL) | ((long)(b[off + 1] & 0xff) << 8) | ((long)(b[off + 2] & 0xff) << 16) | ((long)(b[off + 3] & 0xff) << 24));
            case 8: return big
                ? (((long)(b[off] & 0xff) << 56) | ((long)(b[off + 1] & 0xff) << 48) | ((long)(b[off + 2] & 0xff) << 40) | ((long)(b[off + 3] & 0xff) << 32) |
                   ((long)(b[off + 4] & 0xff) << 24) | ((long)(b[off + 5] & 0xff) << 16) | ((long)(b[off + 6] & 0xff) << 8) | (b[off + 7] & 0xffL))
                : ((b[off] & 0xffL) | ((long)(b[off + 1] & 0xff) << 8) | ((long)(b[off + 2] & 0xff) << 16) | ((long)(b[off + 3] & 0xff) << 24) |
                   ((long)(b[off + 4] & 0xff) << 32) | ((long)(b[off + 5] & 0xff) << 40) | ((long)(b[off + 6] & 0xff) << 48) | ((long)(b[off + 7] & 0xff) << 56));
            default: return 0L;
        }
    }
    private static boolean validUtf8(byte[] d, int off, int slen, boolean forbidNul) {
        int i = 0;
        while (i < slen) {
            int b = d[off + i] & 0xff;
            if (b < 0x80) {
                if (forbidNul && b == 0) return false;
                ++i;
            } else if (b >= 0xc2 && b <= 0xdf) {
                if (i + 2 > slen || (d[off + i + 1] & 0xc0) != 0x80) return false;
                i += 2;
            } else if (b >= 0xe0 && b <= 0xef) {
                if (i + 3 > slen) return false;
                int b1 = d[off + i + 1] & 0xff;
                if ((b1 & 0xc0) != 0x80 || (d[off + i + 2] & 0xc0) != 0x80) return false;
                if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
                i += 3;
            } else if (b >= 0xf0 && b <= 0xf4) {
                if (i + 4 > slen) return false;
                int b1 = d[off + i + 1] & 0xff;
                if ((b1 & 0xc0) != 0x80 || (d[off + i + 2] & 0xc0) != 0x80 || (d[off + i + 3] & 0xc0) != 0x80) return false;
                if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
                i += 4;
            } else return false;
        }
        return true;
    }
    public static boolean projectBatch(byte[] data, int len, int fmt, int[] reqsFlat, long[] results) {
        return projectBatch(data, len, fmt, reqsFlat, results, null);
    }

    static boolean projectBatch(byte[] data, int len, int fmt, int[] reqsFlat, long[] results, int[] positions) {
        if (positions != null && (reqsFlat == null || positions.length < reqsFlat.length / 2)) return false;
        if (data == null || reqsFlat == null || results == null || len < 0 || len > data.length) return false;
        if ((reqsFlat.length & 1) != 0 || reqsFlat.length == 0) return false;
        int nReqs = reqsFlat.length >>> 1;
        if (results.length < nReqs) return false;
        for (int q = 0; q < nReqs; ++q) {
            if (reqsFlat[(q << 1) + 1] < 0) return false;
        }
        boolean cdr = (fmt == 1) || (fmt == 3 && len != 32);
        boolean big = (fmt == 2);
        int prefix = 0, tail = 0;
        if (cdr) {
            if (len < 4 || data[0] != 0 || (data[1] & 0xff) > 1 || data[2] != 0 || (data[3] & 0xff) > 3) return false;
            big = (data[1] == 0); prefix = 4; tail = data[3] & 0xff;
        } else if (fmt == 2) {
            if (len < 8 || word(data, 0, 8, true) != 0x4abec52f17edd11fL) return false;
            prefix = 8;
        }
        int bodyLen = len - prefix, off = 0, saved = 0;
        long seenMask = 0L;
        boolean[] seenArr = nReqs > 64 ? new boolean[nReqs] : null;
        int matched = 0;
        for (int j = 0; j < FIELD_COUNT; ++j) {
            int lo = j * 3;
            int fw = LAYOUT_FLAT[lo], fr = LAYOUT_FLAT[lo + 1], fk = LAYOUT_FLAT[lo + 2], count;
            if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
            if (fr > 0) count = fr;
            else if (fr == 0) {
                int pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return false; off += pad;
                if (4 > bodyLen - off) return false;
                long c = word(data, prefix + off, 4, big); off += 4;
                if (c < 0 || c > 0x7fffffffL) return false; count = (int)c;
            } else if (fr == -1) count = saved;
            else {
                if (fw == 0 || fr == -32768) return false;
                int stride = (-1 - fr) * fw;
                if (stride <= 0 || (bodyLen - off) % stride != 0) return false;
                count = (bodyLen - off) / fw;
            }
            if (fw == 0) {
                for (int s = 0; s < count; ++s) {
                    int pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                    if (pad > bodyLen - off) return false; off += pad;
                    if (4 > bodyLen - off) return false;
                    long sl = word(data, prefix + off, 4, big); off += 4;
                    if (sl < 0 || sl > bodyLen - off) return false;
                    int slen = (int)sl;
                    if (cdr) {
                        if (slen == 0 || data[prefix + off + slen - 1] != 0 || !validUtf8(data, prefix + off, slen - 1, true)) return false;
                    } else if (!validUtf8(data, prefix + off, slen, false)) return false;
                    off += slen;
                }
                continue;
            }
            if (count == 0) continue;
            int pad = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
            if (pad > bodyLen - off) return false; off += pad;
            if (count > (bodyLen - off) / fw) return false;
            int baseOff = prefix + off; off += count * fw;
            if (fk == 2) {
                if (fw != 4) return false;
                long sc = word(data, baseOff, 4, big);
                if (sc < 0 || sc > 0x7fffffffL) return false; saved = (int)sc;
            } else if (fk == 1) {
                for (int k = 0; k < count * fw; ++k) if ((data[baseOff + k] & 0xff) > 1) return false;
            }
            for (int q = 0; q < nReqs; ++q) {
                if (reqsFlat[q << 1] == j) {
                    int idx = reqsFlat[(q << 1) + 1];
                    if (idx < count) {
                        results[q] = word(data, baseOff + idx * fw, fw, big);
                        if (positions != null) positions[q] = baseOff + idx * fw;
                        if (seenArr == null) {
                            long bit = 1L << q;
                            if ((seenMask & bit) == 0L) { seenMask |= bit; ++matched; }
                        } else if (!seenArr[q]) { seenArr[q] = true; ++matched; }
                    }
                }
            }
        }
        int left = bodyLen - off, expTail = (4 - (off & 3)) & 3;
        if (matched != nReqs || left != tail || (tail != 0 && tail != expTail)) return false;
        return true;
    }
    public static Long project(byte[] data, int len, int fmt, int wanted, int index) {
        int[] rq = new int[]{wanted, index};
        long[] out = new long[1];
        return projectBatch(data, len, fmt, rq, out) ? Long.valueOf(out[0]) : null;
    }
    private static final byte[] SAMPLE_BYTES = new byte[]{(byte)0x4a, (byte)0xbe, (byte)0xc5, (byte)0x2f, (byte)0x17, (byte)0xed, (byte)0xd1, (byte)0x1f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xc0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xd0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe8, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00};
    public static byte[] sampleFrame() {
        return SAMPLE_BYTES.clone();
    }
    public static Long readBits_timestamp(byte[] data, int len) {
        return project(data, len, 2, 0, 0);
    }
    public static Long readBits_q(byte[] data, int len, int index) {
        if (index < 0 || index > 268435455) return null;
        return project(data, len, 2, 2, index);
    }
    public static Long readBits_q_dot(byte[] data, int len, int index) {
        if (index < 0 || index > 268435455) return null;
        return project(data, len, 2, 3, index);
    }
    public static Long readBits_lf_touch(byte[] data, int len) {
        return project(data, len, 2, 7, 0);
    }
    public static Long readBits_rf_touch(byte[] data, int len) {
        return project(data, len, 2, 8, 0);
    }
}
