import uwrosv2.realman.observation;
bool check(scope const(ubyte)[] data) {
    { ushort v; if (!read_joint_error(data, 1, v) || v != 258) return false;
      if (read_joint_error(data[0 .. $ - 1], 1, v)) return false; }
    { ubyte v; if (!read_dof(data, v) || v != 2) return false;
      if (read_dof(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[13] be = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x01, 0x02,
    0x02
    ];
    if (!check(be[])) return 2;
    return 0;
}
