import uwrosv2.ros.observation;
bool check(scope const(ubyte)[] data) {
    { double v; if (!read_x(data, v) || v != 0.5) return false;
      if (read_x(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_y(data, v) || v != -0.5) return false;
      if (read_y(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_z(data, v) || v != 0.5) return false;
      if (read_z(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_w(data, v) || v != 0.5) return false;
      if (read_w(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[36] be = [
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    ];
    if (!check(be[])) return 2;
    if (!check(SAMPLE_FRAME[4 .. $])) return 3;
    return 0;
}
