#include <uwrosv2/agilex/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { double v = 0;
      if (!uwrosv2_agilex_read_soc(buf, sz, &v) || v != 73.5) __builtin_trap();
      if (uwrosv2_agilex_read_soc(buf, sz - 1, &v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2_agilex_read_battery_voltage(buf, sz, &v) || v != 48.25) __builtin_trap();
      if (uwrosv2_agilex_read_battery_voltage(buf, sz - 1, &v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2_agilex_read_battery_current(buf, sz, &v) || v != -1.5) __builtin_trap();
      if (uwrosv2_agilex_read_battery_current(buf, sz - 1, &v)) __builtin_trap(); }
    { uint8_t v = 0;
      if (!uwrosv2_agilex_read_alarm_status_1(buf, sz, &v) || v != 2) __builtin_trap();
      if (uwrosv2_agilex_read_alarm_status_1(buf, sz - 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsAgilex *obj = [UWRObsAgilex create];
    if (!obj || [UWRObsAgilex sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
