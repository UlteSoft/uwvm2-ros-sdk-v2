#include <uwrosv2/ros2/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0x00, 0xa3, 0xe1, 0x11
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0x11, 0xe1, 0xa3, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { int32_t v = 0;
      if (!uwrosv2::ros2::read_sec(buf, sz, v) || v != -2) __builtin_trap();
      if (uwrosv2::ros2::read_sec(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::ros2::read_nanosec(buf, sz, v) || v != 300000000) __builtin_trap();
      if (uwrosv2::ros2::read_nanosec(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsRos2Cpp *obj = [UWRObsRos2Cpp create];
    if (!obj || [UWRObsRos2Cpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
