import uwrosv2.flexiv.observation;
bool check(scope const(ubyte)[] data) {
    { ubyte v; if (!read_pin(data, v) || v != 6) return false;
      if (read_pin(data[0 .. $ - 1], v)) return false; }
    { bool v; if (!read_state(data, v) || v != true) return false;
      if (read_state(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[6] be = [
    0x00, 0x00, 0x00, 0x00, 0x06, 0x01
    ];
    if (!check(be[])) return 2;
    return 0;
}
