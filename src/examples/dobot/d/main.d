import uwrosv2.dobot.observation;
bool check(scope const(ubyte)[] data) {
    { bool v; if (!read_is_enable(data, v) || v != false) return false;
      if (read_is_enable(data[0 .. $ - 1], v)) return false; }
    { bool v; if (!read_is_connected(data, v) || v != true) return false;
      if (read_is_connected(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[6] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x01
    ];
    if (!check(be[])) return 2;
    return 0;
}
