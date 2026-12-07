#include <uwrosv2/boston_dynamics/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbf, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x40, 0x3f
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { float v = 0;
      if (!uwrosv2_boston_dynamics_read_x(buf, sz, 1, &v) || v != -0.5f) __builtin_trap();
      if (uwrosv2_boston_dynamics_read_x(buf, sz - 1, 1, &v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2_boston_dynamics_read_y(buf, sz, 1, &v) || v != 1.25f) __builtin_trap();
      if (uwrosv2_boston_dynamics_read_y(buf, sz - 1, 1, &v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2_boston_dynamics_read_z(buf, sz, 1, &v) || v != 0.75f) __builtin_trap();
      if (uwrosv2_boston_dynamics_read_z(buf, sz - 1, 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsBostonDynamics *obj = [UWRObsBostonDynamics create];
    if (!obj || [UWRObsBostonDynamics sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
