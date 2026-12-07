#include <uwrosv2/abb/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x00, 0x48, 0x41, 0x00, 0x00, 0x30, 0xc0, 0x00, 0x00, 0x00, 0x3f
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { float v = 0;
      if (!uwrosv2::abb::read_x(buf, sz, v) || v != 12.5f) __builtin_trap();
      if (uwrosv2::abb::read_x(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::abb::read_y(buf, sz, v) || v != -2.75f) __builtin_trap();
      if (uwrosv2::abb::read_y(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::abb::read_z(buf, sz, v) || v != 0.5f) __builtin_trap();
      if (uwrosv2::abb::read_z(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsAbbCpp *obj = [UWRObsAbbCpp create];
    if (!obj || [UWRObsAbbCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
