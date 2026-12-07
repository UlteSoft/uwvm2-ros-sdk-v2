import uwrosv2.robotis.observation;
bool check(scope const(ubyte)[] data) {
    { ubyte v; if (!read_bumper(data, v) || v != 3) return false;
      if (read_bumper(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_left_encoder(data, v) || v != -105) return false;
      if (read_left_encoder(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_right_encoder(data, v) || v != 300) return false;
      if (read_right_encoder(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_battery(data, v) || v != 12.25f) return false;
      if (read_battery(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
