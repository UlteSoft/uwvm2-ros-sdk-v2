#include <uwrosv2/hello_robot/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41,
    0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { float v = 0;
      if (!uwrosv2::hello_robot::read_ax(buf, sz, v) || v != 0.5f) __builtin_trap();
      if (uwrosv2::hello_robot::read_ax(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::hello_robot::read_az(buf, sz, v) || v != 9.5f) __builtin_trap();
      if (uwrosv2::hello_robot::read_az(buf, sz - 1, v)) __builtin_trap(); }
    { int16_t v = 0;
      if (!uwrosv2::hello_robot::read_a0(buf, sz, v) || v != -120) __builtin_trap();
      if (uwrosv2::hello_robot::read_a0(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::hello_robot::read_single_tap_count(buf, sz, v) || v != 513) __builtin_trap();
      if (uwrosv2::hello_robot::read_single_tap_count(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::hello_robot::read_timestamp(buf, sz, v) || v != 305419896) __builtin_trap();
      if (uwrosv2::hello_robot::read_timestamp(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsHelloRobotCpp *obj = [UWRObsHelloRobotCpp create];
    if (!obj || [UWRObsHelloRobotCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
