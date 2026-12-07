#include <uwrosv2/leju/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x00, 0x6e, 0xbe, 0x00, 0x00, 0xcc, 0xf7, 0xff, 0xff, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xfd, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint32_t v = 0;
      if (!uwrosv2_leju_read_voltage(buf, sz, &v) || v != 48750) __builtin_trap();
      if (uwrosv2_leju_read_voltage(buf, sz - 1, &v)) __builtin_trap(); }
    { int32_t v = 0;
      if (!uwrosv2_leju_read_current(buf, sz, &v) || v != -2100) __builtin_trap();
      if (uwrosv2_leju_read_current(buf, sz - 1, &v)) __builtin_trap(); }
    { uint8_t v = 0;
      if (!uwrosv2_leju_read_percentage(buf, sz, &v) || v != 65) __builtin_trap();
      if (uwrosv2_leju_read_percentage(buf, sz - 1, &v)) __builtin_trap(); }
    { int16_t v = 0;
      if (!uwrosv2_leju_read_temperatures(buf, sz, 1, &v) || v != -3) __builtin_trap();
      if (uwrosv2_leju_read_temperatures(buf, sz - 1, 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsLeju *obj = [UWRObsLeju create];
    if (!obj || [UWRObsLeju sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
