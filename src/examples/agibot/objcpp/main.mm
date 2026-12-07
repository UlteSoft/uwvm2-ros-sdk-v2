#include <uwrosv2/agibot/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { double v = 0;
      if (!uwrosv2::agibot::read_position(buf, sz, v) || v != 0.5) __builtin_trap();
      if (uwrosv2::agibot::read_position(buf, sz - 1, v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2::agibot::read_velocity(buf, sz, v) || v != -0.25) __builtin_trap();
      if (uwrosv2::agibot::read_velocity(buf, sz - 1, v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2::agibot::read_effort(buf, sz, v) || v != 1.75) __builtin_trap();
      if (uwrosv2::agibot::read_effort(buf, sz - 1, v)) __builtin_trap(); }
    { uint16_t v = 0;
      if (!uwrosv2::agibot::read_error_code(buf, sz, v) || v != 257) __builtin_trap();
      if (uwrosv2::agibot::read_error_code(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsAgibotCpp *obj = [UWRObsAgibotCpp create];
    if (!obj || [UWRObsAgibotCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
