import uwrosv2.doosan.observation;
bool check(scope const(ubyte)[] data) {
    { int v; if (!read_level(data, v) || v != 2) return false;
      if (read_level(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_group(data, v) || v != 3) return false;
      if (read_group(data[0 .. $ - 1], v)) return false; }
    { int v; if (!read_index(data, v) || v != -7) return false;
      if (read_index(data[0 .. $ - 1], v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    return 0;
}
