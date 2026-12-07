import uwrosv2.nvidia_isaac_ros.observation;
bool check(scope const(ubyte)[] data) {
    { ubyte v; if (!read_rank(data, v) || v != 2) return false;
      if (read_rank(data[0 .. $ - 1], v)) return false; }
    { uint v; if (!read_dims(data, 1, v) || v != 640) return false;
      if (read_dims(data[0 .. $ - 1], 1, v)) return false; }
    return true;
}
int main() {
    if (!check(SAMPLE_FRAME[])) return 1;
    immutable ubyte[20] be = [
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x80
    ];
    if (!check(be[])) return 2;
    return 0;
}
