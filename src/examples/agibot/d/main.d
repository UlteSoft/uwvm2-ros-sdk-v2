import uwrosv2.agibot.observation;
bool check(scope const(ubyte)[] data) {
    { double v; if (!read_position(data, v) || v != 0.5) return false;
      if (read_position(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_velocity(data, v) || v != -0.25) return false;
      if (read_velocity(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_effort(data, v) || v != 1.75) return false;
      if (read_effort(data[0 .. $ - 1], v)) return false; }
    { ushort v; if (!read_error_code(data, v) || v != 257) return false;
      if (read_error_code(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[46] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01
    ];
    if (!check(be[])) return 2;
    return 0;
}
