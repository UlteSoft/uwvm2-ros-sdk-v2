import uwrosv2.ros2.observation;
bool check(scope const(ubyte)[] data) {
    { int v; if (!read_sec(data, v) || v != -2) return false;
      if (read_sec(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_nanosec(data, v) || v != 300000000) return false;
      if (read_nanosec(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[12] be = [
    0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0x11, 0xe1, 0xa3, 0x00
    ];
    if (!check(be[])) return 2;
    return 0;
}
