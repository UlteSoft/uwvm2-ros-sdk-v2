#include <uwrosv2/universal_robots/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x03
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x03
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { int8_t v = 0;
      if (!uwrosv2_universal_robots_read_status(buf, sz, &v) || v != 3) __builtin_trap();
      if (uwrosv2_universal_robots_read_status(buf, sz - 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsUniversalRobots *obj = [UWRObsUniversalRobots create];
    if (!obj || [UWRObsUniversalRobots sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
