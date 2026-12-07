#include <uwrosv2/kinova/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0xd2, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x96, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x42, 0x00, 0x00, 0x29, 0x42,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint32_t v = 0;
      if (!uwrosv2::kinova::read_feedback_id_identifier(buf, sz, v) || v != 1234) __builtin_trap();
      if (uwrosv2::kinova::read_feedback_id_identifier(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::kinova::read_jitter_comm(buf, sz, v) || v != 150) __builtin_trap();
      if (uwrosv2::kinova::read_jitter_comm(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::kinova::read_voltage(buf, sz, v) || v != 47.5f) __builtin_trap();
      if (uwrosv2::kinova::read_voltage(buf, sz - 1, v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2::kinova::read_temperature_motor(buf, sz, v) || v != 42.25f) __builtin_trap();
      if (uwrosv2::kinova::read_temperature_motor(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsKinovaCpp *obj = [UWRObsKinovaCpp create];
    if (!obj || [UWRObsKinovaCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
