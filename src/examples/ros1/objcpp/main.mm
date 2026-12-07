#include <uwrosv2/ros1/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x2d, 0x01, 0x00, 0x00, 0x80, 0x17, 0xb4, 0x2c
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint32_t v = 0;
      if (!uwrosv2::ros1::read_data_sec(buf, sz, v) || v != 301) __builtin_trap();
      if (uwrosv2::ros1::read_data_sec(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::ros1::read_data_nsec(buf, sz, v) || v != 750000000) __builtin_trap();
      if (uwrosv2::ros1::read_data_nsec(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsRos1Cpp *obj = [UWRObsRos1Cpp create];
    if (!obj || [UWRObsRos1Cpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
