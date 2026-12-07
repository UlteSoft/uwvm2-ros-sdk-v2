import uwrosv2.yaskawa.observation;
bool check(scope const(ubyte)[] data) {
    { uint v; if (!read_number(data, v) || v != 1027) return false;
      if (read_number(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_sub_code(data, v) || v != -2) return false;
      if (read_sub_code(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_datetime_sec(data, v) || v != -1) return false;
      if (read_datetime_sec(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_datetime_nanosec(data, v) || v != 1000) return false;
      if (read_datetime_nanosec(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[32] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe,
    0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8
    ];
    if (!check(be[])) return 2;
    return 0;
}
