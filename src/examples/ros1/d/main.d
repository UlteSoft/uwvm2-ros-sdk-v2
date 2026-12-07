import uwrosv2.ros1.observation;
bool check(scope const(ubyte)[] data) {
    { uint v; if (!read_data_sec(data, v) || v != 301) return false;
      if (read_data_sec(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_data_nsec(data, v) || v != 750000000) return false;
      if (read_data_nsec(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
