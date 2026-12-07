#include <uwrosv2/fanuc/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { float v = 0;
      if (!uwrosv2::fanuc::read_force_x(buf, sz, v) || v != -2.5f) __builtin_trap();
      if (uwrosv2::fanuc::read_force_x(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::fanuc::read_force_z(buf, sz, v) || v != 8.25f) __builtin_trap();
      if (uwrosv2::fanuc::read_force_z(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::fanuc::read_moment_z(buf, sz, v) || v != -0.125f) __builtin_trap();
      if (uwrosv2::fanuc::read_moment_z(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::fanuc::read_fs_type(buf, sz, v) || v != 2) __builtin_trap();
      if (uwrosv2::fanuc::read_fs_type(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsFanucCpp *obj = [UWRObsFanucCpp create];
    if (!obj || [UWRObsFanucCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
