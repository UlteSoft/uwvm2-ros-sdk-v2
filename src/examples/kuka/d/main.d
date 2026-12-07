import uwrosv2.kuka.observation;
bool check(scope const(ubyte)[] data) {
    { ubyte v; if (!read_cycle_time(data, v) || v != 2) return false;
      if (read_cycle_time(data[0 .. $ - 1], v)) return false; }
    { bool v; if (!read_drives_powered(data, v) || v != true) return false;
      if (read_drives_powered(data[0 .. $ - 1], v)) return false; }
    { bool v; if (!read_guard_stop(data, v) || v != false) return false;
      if (read_guard_stop(data[0 .. $ - 1], v)) return false; }
    { ubyte v; if (!read_operation_mode(data, v) || v != 3) return false;
      if (read_operation_mode(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[13] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
    ];
    if (!check(be[])) return 2;
    return 0;
}
