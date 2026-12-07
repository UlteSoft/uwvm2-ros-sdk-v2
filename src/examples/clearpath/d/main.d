import uwrosv2.clearpath.observation;
bool check(scope const(ubyte)[] data) {
    { ubyte v; if (!read_state(data, v) || v != 3) return false;
      if (read_state(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
