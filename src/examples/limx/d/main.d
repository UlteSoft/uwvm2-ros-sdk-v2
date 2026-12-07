import uwrosv2.limx.observation;
bool check(scope const(ubyte)[] data) {
    { double v; if (!read_estimate_height(data, v) || v != 0.625) return false;
      if (read_estimate_height(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_header_seq(data, v) || v != 524) return false;
      if (read_header_seq(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
