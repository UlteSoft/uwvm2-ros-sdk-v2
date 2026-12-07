using System;
namespace UwRosV2.Platform {
    public static class Observation {
        private static readonly int[][] Layout = new int[][]{new int[]{8, 2, 0}, new int[]{8, 2, 0}, new int[]{8, 2, 0}, new int[]{8, 2, 0}, new int[]{8, 2, 0}};
        private static ulong Word(byte[] b, int off, int w, bool big) {
            ulong res = 0UL;
            for (int i = 0; i < w; ++i) res |= ((ulong)b[big ? (off + w - 1 - i) : (off + i)]) << (8 * i);
            return res;
        }
        public static bool Project(byte[] data, int len, int fmt, int wanted, int index, out ulong resOut) {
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
                if (fr > 0) count = fr;
                else if (fr == 0) {
                    int pad = cdr ? ((4 - (off & 3)) & 3) : 0;
                    if (pad > bodyLen - off) return false; off += pad;
                    if (4 > bodyLen - off) return false;
                    ulong c = Word(data, prefix + off, 4, big); off += 4;
                    if (c > 0x7fffffffUL) return false; count = (int)c;
                } else if (fr == -1) count = saved;
                else {
                    int stride = (-1 - fr) * fw;
                    if ((bodyLen - off) % stride != 0) return false;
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
                        if (cdr && (slen == 0 || data[prefix + off + slen - 1] != 0)) return false;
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
                    ulong sc = Word(data, baseOff, 4, big);
                    if (sc > 0x7fffffffUL) return false; saved = (int)sc;
                } else if (fk == 1) {
                    for (int k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;
                }
                if (j == wanted && index < count) { val = Word(data, baseOff + index * fw, fw, big); found = true; }
            }
            int left = bodyLen - off, expTail = (4 - (off & 3)) & 3;
            if (!found || (left != 0 && left != tail) || (tail != 0 && tail != expTail)) return false;
            resOut = val; return true;
        }
        public static byte[] SampleFrame() => new byte[]{0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf};
        public static bool ReadBits_position(byte[] data, int len, int index, out ulong bits) {
            bits = 0UL; if (index < 0 || index > 0x0fffffff) return false;
            return Project(data, len, 1, 0, index, out bits);
        }
        public static bool ReadBits_desired_position(byte[] data, int len, int index, out ulong bits) {
            bits = 0UL; if (index < 0 || index > 0x0fffffff) return false;
            return Project(data, len, 1, 1, index, out bits);
        }
        public static bool ReadBits_commanded_position(byte[] data, int len, int index, out ulong bits) {
            bits = 0UL; if (index < 0 || index > 0x0fffffff) return false;
            return Project(data, len, 1, 2, index, out bits);
        }
        public static bool ReadBits_commanded_velocity(byte[] data, int len, int index, out ulong bits) {
            bits = 0UL; if (index < 0 || index > 0x0fffffff) return false;
            return Project(data, len, 1, 3, index, out bits);
        }
        public static bool ReadBits_commanded_acceleration(byte[] data, int len, int index, out ulong bits) {
            bits = 0UL; if (index < 0 || index > 0x0fffffff) return false;
            return Project(data, len, 1, 4, index, out bits);
        }
    }
}
