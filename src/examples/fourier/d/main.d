import uwrosv2.fourier.observation;
bool check(scope const(ubyte)[] data) {
    { long v; if (!read_timestamp(data, v) || v != 4294967302L) return false;
      if (read_timestamp(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_q(data, 1, v) || v != -0.125) return false;
      if (read_q(data[0 .. $ - 1], 1, v)) return false; }
    { double v; if (!read_q_dot(data, 1, v) || v != 0.5) return false;
      if (read_q_dot(data[0 .. $ - 1], 1, v)) return false; }
    { double v; if (!read_lf_touch(data, v) || v != 0.25) return false;
      if (read_lf_touch(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_rf_touch(data, v) || v != 0.75) return false;
      if (read_rf_touch(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
