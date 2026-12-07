#include <uwrosv2/booster/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41,
    0x00, 0x00, 0x00, 0x00
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x1c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { float v = 0;
      if (!uwrosv2::booster::read_rpy(buf, sz, 1, v) || v != 0.25f) __builtin_trap();
      if (uwrosv2::booster::read_rpy(buf, sz - 1, 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::booster::read_gyro(buf, sz, 1, v) || v != -1.5f) __builtin_trap();
      if (uwrosv2::booster::read_gyro(buf, sz - 1, 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::booster::read_acc(buf, sz, 1, v) || v != 9.75f) __builtin_trap();
      if (uwrosv2::booster::read_acc(buf, sz - 1, 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsBoosterCpp *obj = [UWRObsBoosterCpp create];
    if (!obj || [UWRObsBoosterCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
