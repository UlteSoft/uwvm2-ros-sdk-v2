import uwrosv2.kinova.observation;
bool check(scope const(ubyte)[] data) {
    { uint v; if (!read_feedback_id_identifier(data, v) || v != 1234) return false;
      if (read_feedback_id_identifier(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_jitter_comm(data, v) || v != 150) return false;
      if (read_jitter_comm(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_voltage(data, v) || v != 47.5f) return false;
      if (read_voltage(data[0 .. $ - 1], v)) return false; }
    { float v; if (!read_temperature_motor(data, v) || v != 42.25f) return false;
      if (read_temperature_motor(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
