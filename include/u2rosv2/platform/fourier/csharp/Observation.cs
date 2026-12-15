using System;
namespace UwRosV2.Platform {
    public static class Observation {
        private static readonly int[][] Layout = new int[][]{new int[]{8, 1, 0}, new int[]{4, 1, 2}, new int[]{8, -1, 0}, new int[]{8, -1, 0}, new int[]{8, 3, 0}, new int[]{8, 3, 0}, new int[]{8, 4, 0}, new int[]{8, 1, 0}, new int[]{8, 1, 0}, new int[]{8, 3, 0}, new int[]{8, 3, 0}};
        private static ulong Word(byte[] b, int off, int w, bool big) {
            switch (w) {
                case 1: return b[off];
                case 2: return big ? (((ulong)b[off] << 8) | b[off + 1]) : ((ulong)b[off] | ((ulong)b[off + 1] << 8));
                case 4: return big
                    ? (((ulong)b[off] << 24) | ((ulong)b[off + 1] << 16) | ((ulong)b[off + 2] << 8) | b[off + 3])
                    : ((ulong)b[off] | ((ulong)b[off + 1] << 8) | ((ulong)b[off + 2] << 16) | ((ulong)b[off + 3] << 24));
                case 8: return big
                    ? (((ulong)b[off] << 56) | ((ulong)b[off + 1] << 48) | ((ulong)b[off + 2] << 40) | ((ulong)b[off + 3] << 32) |
                       ((ulong)b[off + 4] << 24) | ((ulong)b[off + 5] << 16) | ((ulong)b[off + 6] << 8) | b[off + 7])
                    : ((ulong)b[off] | ((ulong)b[off + 1] << 8) | ((ulong)b[off + 2] << 16) | ((ulong)b[off + 3] << 24) |
                       ((ulong)b[off + 4] << 32) | ((ulong)b[off + 5] << 40) | ((ulong)b[off + 6] << 48) | ((ulong)b[off + 7] << 56));
                default: return 0UL;
            }
        }
        private static bool ValidUtf8(byte[] d, int off, int slen, bool forbidNul) {
            int i = 0;
            while (i < slen) {
                byte b = d[off + i];
                if (b < 0x80) {
                    if (forbidNul && b == 0) return false;
                    ++i;
                } else if (b >= 0xc2 && b <= 0xdf) {
                    if (i + 2 > slen || (d[off + i + 1] & 0xc0) != 0x80) return false;
                    i += 2;
                } else if (b >= 0xe0 && b <= 0xef) {
                    if (i + 3 > slen) return false;
                    byte b1 = d[off + i + 1];
                    if ((b1 & 0xc0) != 0x80 || (d[off + i + 2] & 0xc0) != 0x80) return false;
                    if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;
                    i += 3;
                } else if (b >= 0xf0 && b <= 0xf4) {
                    if (i + 4 > slen) return false;
                    byte b1 = d[off + i + 1];
                    if ((b1 & 0xc0) != 0x80 || (d[off + i + 2] & 0xc0) != 0x80 || (d[off + i + 3] & 0xc0) != 0x80) return false;
                    if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;
                    i += 4;
                } else return false;
            }
            return true;
        }
        public static bool Project(byte[] data, int len, int fmt, int wanted, int index, out ulong resOut) {
            return ProjectAt(data, len, fmt, wanted, index, out resOut, out _);
        }
        internal static bool ProjectAt(byte[] data, int len, int fmt, int wanted, int index, out ulong resOut, out int at) {
            at = 0;
            resOut = 0UL;
            if (data == null || len < 0 || len > data.Length || index < 0) return false;
            bool cdr = (fmt == 1) || (fmt == 3 && len != 32);
            bool big = (fmt == 2); int prefix = 0, tail = 0;
            if (cdr) {
                if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;
                big = (data[1] == 0); prefix = 4; tail = data[3];
            } else if (fmt == 2) {
                if (len < 8 || Word(data, 0, 8, true) != 0x4abec52f17edd11fUL) return false;
                prefix = 8;
            }
            int bodyLen = len - prefix, off = 0, saved = 0; ulong val = 0UL; bool found = false;
            for (int j = 0; j < Layout.Length; ++j) {
                int fw = Layout[j][0], fr = Layout[j][1], fk = Layout[j][2], count;
                if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;
                if (fr > 0) count = fr;
                else if (fr == 0) {
                    int pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                    if (pad > bodyLen - off) return false; off += pad;
                    if (4 > bodyLen - off) return false;
                    ulong c = Word(data, prefix + off, 4, big); off += 4;
                    if (c > 0x7fffffffUL) return false; count = (int)c;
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
                        ulong sl = Word(data, prefix + off, 4, big); off += 4;
                        if (sl > (ulong)(bodyLen - off)) return false;
                        int slen = (int)sl;
                        if (cdr) {
                            if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;
                            if (!ValidUtf8(data, prefix + off, slen - 1, true)) return false;
                        } else if (!ValidUtf8(data, prefix + off, slen, false)) return false;
                        off += slen;
                    }
                    continue;
                }
                if (count == 0) continue;
                int pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;
                if (pad2 > bodyLen - off) return false; off += pad2;
                if (count > (bodyLen - off) / fw) return false;
                int baseOff = prefix + off; off += count * fw;
                if (fk == 2) {
                    if (fw != 4) return false;
                    ulong sc = Word(data, baseOff, 4, big);
                    if (sc > 0x7fffffffUL) return false; saved = (int)sc;
                } else if (fk == 1) {
                    for (int k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
                }
                if (j == wanted && index < count) { at = baseOff + index * fw; val = Word(data, baseOff + index * fw, fw, big); found = true; }
            }
            int left = bodyLen - off, expTail = (4 - (off & 3)) & 3;
            if (!found || left != tail || (tail != 0 && tail != expTail)) return false;
            resOut = val; return true;
        }
        public static byte[] SampleFrame() => new byte[]{0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};
        public static bool ReadBits_timestamp(byte[] data, int len, out ulong bits) {
            return Project(data, len, 2, 0, 0, out bits);
        }
        public static bool ReadBits_q(byte[] data, int len, int index, out ulong bits) {
            bits = 0UL; if (index < 0 || index > 0x0fffffff) return false;
            return Project(data, len, 2, 2, index, out bits);
        }
        public static bool ReadBits_q_dot(byte[] data, int len, int index, out ulong bits) {
            bits = 0UL; if (index < 0 || index > 0x0fffffff) return false;
            return Project(data, len, 2, 3, index, out bits);
        }
        public static bool ReadBits_lf_touch(byte[] data, int len, out ulong bits) {
            return Project(data, len, 2, 7, 0, out bits);
        }
        public static bool ReadBits_rf_touch(byte[] data, int len, out ulong bits) {
            return Project(data, len, 2, 8, 0, out bits);
        }
    }
}
