import uwrosv2.hello_robot.observation;
bool check(scope const(ubyte)[] data) {
    { float v; if (!read_ax(data, v) || v != 0.5f) return false;
      if (read_ax(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_az(data, v) || v != 9.5f) return false;
      if (read_az(data[0 .. $ - 1], v)) return false; }
    { short v; if (!read_a0(data, v) || v != -120) return false;
      if (read_a0(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_single_tap_count(data, v) || v != 513) return false;
      if (read_single_tap_count(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_timestamp(data, v) || v != 305419896) return false;
      if (read_timestamp(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
