#include <uwrosv2/dobot/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x01
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x01
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { bool v = 0;
      if (!uwrosv2::dobot::read_is_enable(buf, sz, v) || v != false) __builtin_trap();
      if (uwrosv2::dobot::read_is_enable(buf, sz - 1, v)) __builtin_trap(); }
    { bool v = 0;
      if (!uwrosv2::dobot::read_is_connected(buf, sz, v) || v != true) __builtin_trap();
      if (uwrosv2::dobot::read_is_connected(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsDobotCpp *obj = [UWRObsDobotCpp create];
    if (!obj || [UWRObsDobotCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
