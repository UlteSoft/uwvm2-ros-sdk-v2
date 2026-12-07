#include <uwrosv2/agilex/Observation.hh>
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
      if (!uwrosv2::agilex::read_soc(buf, sz, v) || v != 73.5) __builtin_trap();
      if (uwrosv2::agilex::read_soc(buf, sz - 1, v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2::agilex::read_battery_voltage(buf, sz, v) || v != 48.25) __builtin_trap();
      if (uwrosv2::agilex::read_battery_voltage(buf, sz - 1, v)) __builtin_trap(); }
    { double v = 0;
      if (!uwrosv2::agilex::read_battery_current(buf, sz, v) || v != -1.5) __builtin_trap();
      if (uwrosv2::agilex::read_battery_current(buf, sz - 1, v)) __builtin_trap(); }
    { uint8_t v = 0;
      if (!uwrosv2::agilex::read_alarm_status_1(buf, sz, v) || v != 2) __builtin_trap();
      if (uwrosv2::agilex::read_alarm_status_1(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsAgilexCpp *obj = [UWRObsAgilexCpp create];
    if (!obj || [UWRObsAgilexCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
