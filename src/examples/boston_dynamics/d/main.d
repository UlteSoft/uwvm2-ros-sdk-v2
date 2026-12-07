import uwrosv2.boston_dynamics.observation;
bool check(scope const(ubyte)[] data) {
    { float v; if (!read_x(data, 1, v) || v != -0.5f) return false;
      if (read_x(data[0 .. $ - 1], 1, v)) return false; }
    { float v; if (!read_y(data, 1, v) || v != 1.25f) return false;
      if (read_y(data[0 .. $ - 1], 1, v)) return false; }
    { float v; if (!read_z(data, 1, v) || v != 0.75f) return false;
      if (read_z(data[0 .. $ - 1], 1, v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
