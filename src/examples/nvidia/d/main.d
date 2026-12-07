import uwrosv2.nvidia.observation;
bool check(scope const(ubyte)[] data) {
    { uint v; if (!read_left_ticks(data, v) || v != 305419896) return false;
      if (read_left_ticks(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_right_ticks(data, v) || v != 7654321) return false;
      if (read_right_ticks(data[0 .. $ - 1], v)) return false; }
    { ulong v; if (!read_encoder_timestamp(data, v) || v != 4294967301UL) return false;
      if (read_encoder_timestamp(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[44] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x12, 0x34, 0x56, 0x78, 0x00, 0x74, 0xcb, 0xb1, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x05
    ];
    if (!check(be[])) return 2;
    return 0;
}
