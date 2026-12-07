import uwrosv2.universal_robots.observation;
bool check(scope const(ubyte)[] data) {
    { byte v; if (!read_status(data, v) || v != 3) return false;
      if (read_status(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[5] be = [
    0x00, 0x00, 0x00, 0x00, 0x03
    ];
    if (!check(be[])) return 2;
    return 0;
}
