#include <uwrosv2/boston_dynamics/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbf, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x40, 0x3f
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { float v = 0;
      if (!uwrosv2::boston_dynamics::read_x(buf, sz, 1, v) || v != -0.5f) __builtin_trap();
      if (uwrosv2::boston_dynamics::read_x(buf, sz - 1, 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::boston_dynamics::read_y(buf, sz, 1, v) || v != 1.25f) __builtin_trap();
      if (uwrosv2::boston_dynamics::read_y(buf, sz - 1, 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::boston_dynamics::read_z(buf, sz, 1, v) || v != 0.75f) __builtin_trap();
      if (uwrosv2::boston_dynamics::read_z(buf, sz - 1, 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsBostonDynamicsCpp *obj = [UWRObsBostonDynamicsCpp create];
    if (!obj || [UWRObsBostonDynamicsCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
