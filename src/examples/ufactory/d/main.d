import uwrosv2.ufactory.observation;
bool check(scope const(ubyte)[] data) {
    { int v; if (!read_digital_1(data, v) || v != 1) return false;
      if (read_digital_1(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_digital_2(data, v) || v != 0) return false;
      if (read_digital_2(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_analog_1(data, v) || v != 1.25f) return false;
      if (read_analog_1(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_analog_2(data, v) || v != 3.5f) return false;
      if (read_analog_2(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
