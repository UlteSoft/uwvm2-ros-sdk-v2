#include <uwrosv2/dobot/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x01
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x01
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint8_t v = 0;
      if (!uwrosv2_dobot_read_is_enable(buf, sz, &v) || v != 0) __builtin_trap();
      if (uwrosv2_dobot_read_is_enable(buf, sz - 1, &v)) __builtin_trap(); }
    { uint8_t v = 0;
      if (!uwrosv2_dobot_read_is_connected(buf, sz, &v) || v != 1) __builtin_trap();
      if (uwrosv2_dobot_read_is_connected(buf, sz - 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsDobot *obj = [UWRObsDobot create];
    if (!obj || [UWRObsDobot sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
