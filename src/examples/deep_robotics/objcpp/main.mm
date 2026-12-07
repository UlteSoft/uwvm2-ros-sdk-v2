#include <uwrosv2/deep_robotics/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x40, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x18, 0x41
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x18, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { float v = 0;
      if (!uwrosv2::deep_robotics::read_roll(buf, sz, v) || v != 0.25f) __builtin_trap();
      if (uwrosv2::deep_robotics::read_roll(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::deep_robotics::read_yaw(buf, sz, v) || v != -0.75f) __builtin_trap();
      if (uwrosv2::deep_robotics::read_yaw(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::deep_robotics::read_omega_z(buf, sz, v) || v != 1.5f) __builtin_trap();
      if (uwrosv2::deep_robotics::read_omega_z(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::deep_robotics::read_acc_z(buf, sz, v) || v != 9.5f) __builtin_trap();
      if (uwrosv2::deep_robotics::read_acc_z(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsDeepRoboticsCpp *obj = [UWRObsDeepRoboticsCpp create];
    if (!obj || [UWRObsDeepRoboticsCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
