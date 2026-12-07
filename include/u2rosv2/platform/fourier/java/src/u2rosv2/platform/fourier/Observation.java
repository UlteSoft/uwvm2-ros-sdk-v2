package u2rosv2.platform.fourier;
public final class Observation {
    private Observation() {}
    private static final int[][] LAYOUT = new int[][]{{8, 1, 0}, {4, 1, 2}, {8, -1, 0}, {8, -1, 0}, {8, 3, 0}, {8, 3, 0}, {8, 4, 0}, {8, 1, 0}, {8, 1, 0}, {8, 3, 0}, {8, 3, 0}};
    private static long word(byte[] b, int off, int len, int w, boolean big) {
        long res = 0L;
        for (int i = 0; i < w; ++i) {
            int idx = big ? (off + w - 1 - i) : (off + i);
            res |= ((long)(b[idx] & 0xff)) << (8 * i);
        }
        return res;
    }
    public static Long project(byte[] data, int len, int fmt, int wanted, int index) {
        if (data == null || len < 0 || len > data.length || index < 0) return null;
        boolean cdr = (fmt == 1) || (fmt == 3 && len != 32);
        boolean big = (fmt == 2);
        int prefix = 0, tail = 0;
        if (cdr) {
            if (len < 4 || data[0] != 0 || (data[1] & 0xff) > 1 || data[2] != 0 || (data[3] & 0xff) > 3) return null;
            big = (data[1] == 0); prefix = 4; tail = data[3] & 0xff;
        } else if (fmt == 2) {
            if (len < 8 || word(data, 0, len, 8, true) != 0x4abec52f17edd11fL) return null;
            prefix = 8;
        }
        int bodyLen = len - prefix, off = 0, saved = 0;
        long val = 0L; boolean found = false;
        for (int j = 0; j < LAYOUT.length; ++j) {
            int fw = LAYOUT[j][0], fr = LAYOUT[j][1], fk = LAYOUT[j][2], count;
            if (fr > 0) count = fr;
            else if (fr == 0) {
                int pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                if (pad > bodyLen - off) return null; off += pad;
                if (4 > bodyLen - off) return null;
                long c = word(data, prefix + off, len, 4, big); off += 4;
                if (c < 0 || c > 0x7fffffffL) return null; count = (int)c;
            } else if (fr == -1) count = saved;
            else {
                int stride = (-1 - fr) * fw;
                if ((bodyLen - off) % stride != 0) return null;
                count = (bodyLen - off) / fw;
            }
            if (fw == 0) {
                for (int s = 0; s < count; ++s) {
                    int pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                    if (pad > bodyLen - off) return null; off += pad;
                    if (4 > bodyLen - off) return null;
                    long sl = word(data, prefix + off, len, 4, big); off += 4;
                    if (sl < 0 || sl > bodyLen - off) return null;
                    int slen = (int)sl;
                    if (cdr && (slen == 0 || data[prefix + off + slen - 1] != 0)) return null;
                    off += slen;
                }
                continue;
            }
            if (count == 0) continue;
            int pad = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
            if (pad > bodyLen - off) return null; off += pad;
            if (count > (bodyLen - off) / fw) return null;
            int baseOff = prefix + off; off += count * fw;
            if (fk == 2) {
                long sc = word(data, baseOff, len, 4, big);
                if (sc < 0 || sc > 0x7fffffffL) return null; saved = (int)sc;
            } else if (fk == 1) {
                for (int k = 0; k < count * fw; ++k) if ((data[baseOff + k] & 0xff) > 1) return null;
            }
            if (j == wanted && index < count) {
                val = word(data, baseOff + index * fw, len, fw, big); found = true;
            }
        }
        int left = bodyLen - off, expTail = (4 - (off & 3)) & 3;
        if (!found || (left != 0 && left != tail) || (tail != 0 && tail != expTail)) return null;
        return Long.valueOf(val);
    }
    public static byte[] sampleFrame() {
        return new byte[]{(byte)0x4a, (byte)0xbe, (byte)0xc5, (byte)0x2f, (byte)0x17, (byte)0xed, (byte)0xd1, (byte)0x1f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x06, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xbf, (byte)0xc0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xd0, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x3f, (byte)0xe8, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00};
    }
    public static Long readBits_timestamp(byte[] data, int len) {
        return project(data, len, 2, 0, 0);
    }
    public static Long readBits_q(byte[] data, int len, int index) {
        if (index < 0 || index > 0x0fffffff) return null;
        return project(data, len, 2, 2, index);
    }
    public static Long readBits_q_dot(byte[] data, int len, int index) {
        if (index < 0 || index > 0x0fffffff) return null;
        return project(data, len, 2, 3, index);
    }
    public static Long readBits_lf_touch(byte[] data, int len) {
        return project(data, len, 2, 7, 0);
    }
    public static Long readBits_rf_touch(byte[] data, int len) {
        return project(data, len, 2, 8, 0);
    }
}
