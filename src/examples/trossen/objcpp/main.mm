#include <uwrosv2/trossen/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x02, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e,
    0x74, 0x30, 0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31,
    0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x29, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { int32_t v = 0;
      if (!uwrosv2::trossen::read_temps(buf, sz, 1, v) || v != 41) __builtin_trap();
      if (uwrosv2::trossen::read_temps(buf, sz - 1, 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsTrossenCpp *obj = [UWRObsTrossenCpp create];
    if (!obj || [UWRObsTrossenCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
