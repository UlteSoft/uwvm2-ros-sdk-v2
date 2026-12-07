import uwrosv2.fanuc.observation;
bool check(scope const(ubyte)[] data) {
    { float v; if (!read_force_x(data, v) || v != -2.5f) return false;
      if (read_force_x(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_force_z(data, v) || v != 8.25f) return false;
      if (read_force_z(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_moment_z(data, v) || v != -0.125f) return false;
      if (read_moment_z(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_fs_type(data, v) || v != 2) return false;
      if (read_fs_type(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[32] be = [
    0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02
    ];
    if (!check(be[])) return 2;
    return 0;
}
