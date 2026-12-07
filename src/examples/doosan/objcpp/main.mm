#include <uwrosv2/doosan/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0xf9, 0xff, 0xff, 0xff,
    0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00,
    0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x06, 0x00, 0x00, 0x00,
    0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x32
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { int32_t v = 0;
      if (!uwrosv2::doosan::read_level(buf, sz, v) || v != 2) __builtin_trap();
      if (uwrosv2::doosan::read_level(buf, sz - 1, v)) __builtin_trap(); }
    { int32_t v = 0;
      if (!uwrosv2::doosan::read_group(buf, sz, v) || v != 3) __builtin_trap();
      if (uwrosv2::doosan::read_group(buf, sz - 1, v)) __builtin_trap(); }
    { int32_t v = 0;
      if (!uwrosv2::doosan::read_index(buf, sz, v) || v != -7) __builtin_trap();
      if (uwrosv2::doosan::read_index(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsDoosanCpp *obj = [UWRObsDoosanCpp create];
    if (!obj || [UWRObsDoosanCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
