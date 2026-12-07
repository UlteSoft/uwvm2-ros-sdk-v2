#include <uwrosv2/flexiv/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x01
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x06, 0x01
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint8_t v = 0;
      if (!uwrosv2::flexiv::read_pin(buf, sz, v) || v != 6) __builtin_trap();
      if (uwrosv2::flexiv::read_pin(buf, sz - 1, v)) __builtin_trap(); }
    { bool v = 0;
      if (!uwrosv2::flexiv::read_state(buf, sz, v) || v != true) __builtin_trap();
      if (uwrosv2::flexiv::read_state(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsFlexivCpp *obj = [UWRObsFlexivCpp create];
    if (!obj || [UWRObsFlexivCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
