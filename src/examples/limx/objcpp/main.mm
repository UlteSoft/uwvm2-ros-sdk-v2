#include <uwrosv2/limx/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x0c, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xe4, 0x3f, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61,
    0x6d, 0x65
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { double v = 0;
      if (!uwrosv2::limx::read_estimate_height(buf, sz, v) || v != 0.625) __builtin_trap();
      if (uwrosv2::limx::read_estimate_height(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::limx::read_header_seq(buf, sz, v) || v != 524) __builtin_trap();
      if (uwrosv2::limx::read_header_seq(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsLimxCpp *obj = [UWRObsLimxCpp create];
    if (!obj || [UWRObsLimxCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
