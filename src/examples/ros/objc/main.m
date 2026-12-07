#include <uwrosv2/ros/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { double v = 0;
      if (!uwrosv2_ros_read_x(buf, sz, &v) || v != 0.5) __builtin_trap();
      if (uwrosv2_ros_read_x(buf, sz - 1, &v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2_ros_read_y(buf, sz, &v) || v != -0.5) __builtin_trap();
      if (uwrosv2_ros_read_y(buf, sz - 1, &v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2_ros_read_z(buf, sz, &v) || v != 0.5) __builtin_trap();
      if (uwrosv2_ros_read_z(buf, sz - 1, &v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2_ros_read_w(buf, sz, &v) || v != 0.5) __builtin_trap();
      if (uwrosv2_ros_read_w(buf, sz - 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsRos *obj = [UWRObsRos create];
    if (!obj || [UWRObsRos sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    check_buf(sample_le + 4, sizeof sample_le - 4);
    [obj dispose];
}
