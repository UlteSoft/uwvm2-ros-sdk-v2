import uwrosv2.booster.observation;
bool check(scope const(ubyte)[] data) {
    { float v; if (!read_rpy(data, 1, v) || v != 0.25f) return false;
      if (read_rpy(data[0 .. $ - 1], 1, v)) return false; }
    { float v; if (!read_gyro(data, 1, v) || v != -1.5f) return false;
      if (read_gyro(data[0 .. $ - 1], 1, v)) return false; }
    { float v; if (!read_acc(data, 1, v) || v != 9.75f) return false;
      if (read_acc(data[0 .. $ - 1], 1, v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[40] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x1c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
    ];
    if (!check(be[])) return 2;
    return 0;
}
