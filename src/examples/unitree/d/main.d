import uwrosv2.unitree.observation;
bool check(scope const(ubyte)[] data) {
    { ubyte v; if (!read_soc(data, v) || v != 85) return false;
      if (read_soc(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_current(data, v) || v != -1250) return false;
      if (read_current(data[0 .. $ - 1], v)) return false; }
    { ushort v; if (!read_cycle(data, v) || v != 42) return false;
      if (read_cycle(data[0 .. $ - 1], v)) return false; }
    { ushort v; if (!read_cell_vol(data, 1, v) || v != 3980) return false;
      if (read_cell_vol(data[0 .. $ - 1], 1, v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[48] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0xff, 0xff, 0xfb, 0x1e,
    0x00, 0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0f, 0x8c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    ];
    if (!check(be[])) return 2;
    return 0;
}
