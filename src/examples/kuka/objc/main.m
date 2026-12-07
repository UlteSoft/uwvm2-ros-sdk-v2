#include <uwrosv2/kuka/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint8_t v = 0;
      if (!uwrosv2_kuka_read_cycle_time(buf, sz, &v) || v != 2) __builtin_trap();
      if (uwrosv2_kuka_read_cycle_time(buf, sz - 1, &v)) __builtin_trap(); }
    { uint8_t v = 0;
      if (!uwrosv2_kuka_read_drives_powered(buf, sz, &v) || v != 1) __builtin_trap();
      if (uwrosv2_kuka_read_drives_powered(buf, sz - 1, &v)) __builtin_trap(); }
    { uint8_t v = 0;
      if (!uwrosv2_kuka_read_guard_stop(buf, sz, &v) || v != 0) __builtin_trap();
      if (uwrosv2_kuka_read_guard_stop(buf, sz - 1, &v)) __builtin_trap(); }
    { uint8_t v = 0;
      if (!uwrosv2_kuka_read_operation_mode(buf, sz, &v) || v != 3) __builtin_trap();
      if (uwrosv2_kuka_read_operation_mode(buf, sz - 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsKuka *obj = [UWRObsKuka create];
    if (!obj || [UWRObsKuka sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
