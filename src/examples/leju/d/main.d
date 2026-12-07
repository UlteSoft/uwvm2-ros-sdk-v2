import uwrosv2.leju.observation;
bool check(scope const(ubyte)[] data) {
    { uint v; if (!read_voltage(data, v) || v != 48750) return false;
      if (read_voltage(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_current(data, v) || v != -2100) return false;
      if (read_current(data[0 .. $ - 1], v)) return false; }
    { ubyte v; if (!read_percentage(data, v) || v != 65) return false;
      if (read_percentage(data[0 .. $ - 1], v)) return false; }
    { short v; if (!read_temperatures(data, 1, v) || v != -3) return false;
      if (read_temperatures(data[0 .. $ - 1], 1, v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
