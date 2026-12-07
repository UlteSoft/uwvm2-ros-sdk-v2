#include <uwrosv2/elephant/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x01, 0xff, 0x02
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint8_t v = 0;
      if (!uwrosv2_elephant_read_status(buf, sz, &v) || v != 1) __builtin_trap();
      if (uwrosv2_elephant_read_status(buf, sz - 1, &v)) __builtin_trap(); }
    { int8_t v = 0;
      if (!uwrosv2_elephant_read_pin1(buf, sz, &v) || v != -1) __builtin_trap();
      if (uwrosv2_elephant_read_pin1(buf, sz - 1, &v)) __builtin_trap(); }
    { int8_t v = 0;
      if (!uwrosv2_elephant_read_pin2(buf, sz, &v) || v != 2) __builtin_trap();
      if (uwrosv2_elephant_read_pin2(buf, sz - 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsElephant *obj = [UWRObsElephant create];
    if (!obj || [UWRObsElephant sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
