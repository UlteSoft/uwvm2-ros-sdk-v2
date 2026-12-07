import uwrosv2.pal.observation;
bool check(scope const(ubyte)[] data) {
    { byte v; if (!read_charge_state(data, v) || v != 3) return false;
      if (read_charge_state(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_battery_percentage(data, v) || v != 67.5f) return false;
      if (read_battery_percentage(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
