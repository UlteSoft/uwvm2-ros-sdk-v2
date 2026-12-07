import uwrosv2.nvidia_isaac_sim.observation;
bool check(scope const(ubyte)[] data) {
    { int v; if (!read_clock_sec(data, v) || v != 5) return false;
      if (read_clock_sec(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_clock_nanosec(data, v) || v != 62500000) return false;
      if (read_clock_nanosec(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[12] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x03, 0xb9, 0xac, 0xa0
    ];
    if (!check(be[])) return 2;
    return 0;
}
