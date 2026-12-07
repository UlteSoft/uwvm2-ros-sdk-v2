#include <uwrosv2/pal/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x03, 0x00, 0x00, 0x87, 0x42
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { int8_t v = 0;
      if (!uwrosv2::pal::read_charge_state(buf, sz, v) || v != 3) __builtin_trap();
      if (uwrosv2::pal::read_charge_state(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::pal::read_battery_percentage(buf, sz, v) || v != 67.5f) __builtin_trap();
      if (uwrosv2::pal::read_battery_percentage(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsPalCpp *obj = [UWRObsPalCpp create];
    if (!obj || [UWRObsPalCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
