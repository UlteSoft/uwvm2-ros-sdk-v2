import uwrosv2.abb.observation;
bool check(scope const(ubyte)[] data) {
    { float v; if (!read_x(data, v) || v != 12.5f) return false;
      if (read_x(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_y(data, v) || v != -2.75f) return false;
      if (read_y(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_z(data, v) || v != 0.5f) return false;
      if (read_z(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
