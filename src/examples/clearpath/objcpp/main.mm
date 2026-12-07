#include <uwrosv2/clearpath/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x03
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint8_t v = 0;
      if (!uwrosv2::clearpath::read_state(buf, sz, v) || v != 3) __builtin_trap();
      if (uwrosv2::clearpath::read_state(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsClearpathCpp *obj = [UWRObsClearpathCpp create];
    if (!obj || [UWRObsClearpathCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
