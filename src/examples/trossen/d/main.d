import uwrosv2.trossen.observation;
bool check(scope const(ubyte)[] data) {
    { int v; if (!read_temps(data, 1, v) || v != 41) return false;
      if (read_temps(data[0 .. $ - 1], 1, v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
