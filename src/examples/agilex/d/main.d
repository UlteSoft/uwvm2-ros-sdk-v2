import uwrosv2.agilex.observation;
bool check(scope const(ubyte)[] data) {
    { double v; if (!read_soc(data, v) || v != 73.5) return false;
      if (read_soc(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_battery_voltage(data, v) || v != 48.25) return false;
      if (read_battery_voltage(data[0 .. $ - 1], v)) return false; }
    { double v; if (!read_battery_current(data, v) || v != -1.5) return false;
      if (read_battery_current(data[0 .. $ - 1], v)) return false; }
    { ubyte v; if (!read_alarm_status_1(data, v) || v != 2) return false;
      if (read_alarm_status_1(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
