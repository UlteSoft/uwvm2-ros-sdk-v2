import uwrosv2.deep_robotics.observation;
bool check(scope const(ubyte)[] data) {
    { float v; if (!read_roll(data, v) || v != 0.25f) return false;
      if (read_roll(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_yaw(data, v) || v != -0.75f) return false;
      if (read_yaw(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_omega_z(data, v) || v != 1.5f) return false;
      if (read_omega_z(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_acc_z(data, v) || v != 9.5f) return false;
      if (read_acc_z(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[40] be = [
    0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x18, 0x00, 0x00
    ];
    if (!check(be[])) return 2;
    return 0;
}
