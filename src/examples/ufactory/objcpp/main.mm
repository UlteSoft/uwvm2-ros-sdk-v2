#include <uwrosv2/ufactory/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x60, 0x40
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { int32_t v = 0;
      if (!uwrosv2::ufactory::read_digital_1(buf, sz, v) || v != 1) __builtin_trap();
      if (uwrosv2::ufactory::read_digital_1(buf, sz - 1, v)) __builtin_trap(); }
    { int32_t v = 0;
      if (!uwrosv2::ufactory::read_digital_2(buf, sz, v) || v != 0) __builtin_trap();
      if (uwrosv2::ufactory::read_digital_2(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::ufactory::read_analog_1(buf, sz, v) || v != 1.25f) __builtin_trap();
      if (uwrosv2::ufactory::read_analog_1(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::ufactory::read_analog_2(buf, sz, v) || v != 3.5f) __builtin_trap();
      if (uwrosv2::ufactory::read_analog_2(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsUfactoryCpp *obj = [UWRObsUfactoryCpp create];
    if (!obj || [UWRObsUfactoryCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
