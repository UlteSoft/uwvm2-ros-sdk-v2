import uwrosv2.nvidia_groot.observation;
bool check(scope const(ubyte)[] data) {
    { float v; if (!read_eef_9d(data, 1, v) || v != 0.125f) return false;
      if (read_eef_9d(data[0 .. $ - 1], 1, v)) return false; }
    { float v; if (!read_gripper_position(data, v) || v != 0.75f) return false;
      if (read_gripper_position(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_joint_position(data, 1, v) || v != -0.25f) return false;
      if (read_joint_position(data[0 .. $ - 1], 1, v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
