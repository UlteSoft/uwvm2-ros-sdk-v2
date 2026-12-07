#include <uwrosv2/elephant/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x01, 0xff, 0x02
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { bool v = 0;
      if (!uwrosv2::elephant::read_status(buf, sz, v) || v != true) __builtin_trap();
      if (uwrosv2::elephant::read_status(buf, sz - 1, v)) __builtin_trap(); }
    { int8_t v = 0;
      if (!uwrosv2::elephant::read_pin1(buf, sz, v) || v != -1) __builtin_trap();
      if (uwrosv2::elephant::read_pin1(buf, sz - 1, v)) __builtin_trap(); }
    { int8_t v = 0;
      if (!uwrosv2::elephant::read_pin2(buf, sz, v) || v != 2) __builtin_trap();
      if (uwrosv2::elephant::read_pin2(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsElephantCpp *obj = [UWRObsElephantCpp create];
    if (!obj || [UWRObsElephantCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
