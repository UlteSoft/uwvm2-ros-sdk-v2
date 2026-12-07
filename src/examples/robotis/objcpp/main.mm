#include <uwrosv2/robotis/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x03, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x97, 0xff, 0xff, 0xff, 0x2c, 0x01, 0x00, 0x00, 0x00, 0x00, 0x44,
    0x41
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint8_t v = 0;
      if (!uwrosv2::robotis::read_bumper(buf, sz, v) || v != 3) __builtin_trap();
      if (uwrosv2::robotis::read_bumper(buf, sz - 1, v)) __builtin_trap(); }
    { int32_t v = 0;
      if (!uwrosv2::robotis::read_left_encoder(buf, sz, v) || v != -105) __builtin_trap();
      if (uwrosv2::robotis::read_left_encoder(buf, sz - 1, v)) __builtin_trap(); }
    { int32_t v = 0;
      if (!uwrosv2::robotis::read_right_encoder(buf, sz, v) || v != 300) __builtin_trap();
      if (uwrosv2::robotis::read_right_encoder(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::robotis::read_battery(buf, sz, v) || v != 12.25f) __builtin_trap();
      if (uwrosv2::robotis::read_battery(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsRobotisCpp *obj = [UWRObsRobotisCpp create];
    if (!obj || [UWRObsRobotisCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
