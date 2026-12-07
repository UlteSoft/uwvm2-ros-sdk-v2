import uwrosv2.elephant.observation;
bool check(scope const(ubyte)[] data) {
    { bool v; if (!read_status(data, v) || v != true) return false;
      if (read_status(data[0 .. $ - 1], v)) return false; }
    { byte v; if (!read_pin1(data, v) || v != -1) return false;
      if (read_pin1(data[0 .. $ - 1], v)) return false; }
    { byte v; if (!read_pin2(data, v) || v != 2) return false;
      if (read_pin2(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
