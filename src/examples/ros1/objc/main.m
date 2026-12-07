#include <uwrosv2/ros1/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x2d, 0x01, 0x00, 0x00, 0x80, 0x17, 0xb4, 0x2c
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint32_t v = 0;
      if (!uwrosv2_ros1_read_data_sec(buf, sz, &v) || v != 301) __builtin_trap();
      if (uwrosv2_ros1_read_data_sec(buf, sz - 1, &v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2_ros1_read_data_nsec(buf, sz, &v) || v != 750000000) __builtin_trap();
      if (uwrosv2_ros1_read_data_nsec(buf, sz - 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsRos1 *obj = [UWRObsRos1 create];
    if (!obj || [UWRObsRos1 sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
