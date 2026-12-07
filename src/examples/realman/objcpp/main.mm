#include <uwrosv2/realman/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01,
    0x02
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x01, 0x02,
    0x02
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint16_t v = 0;
      if (!uwrosv2::realman::read_joint_error(buf, sz, 1, v) || v != 258) __builtin_trap();
      if (uwrosv2::realman::read_joint_error(buf, sz - 1, 1, v)) __builtin_trap(); }
    { uint8_t v = 0;
      if (!uwrosv2::realman::read_dof(buf, sz, v) || v != 2) __builtin_trap();
      if (uwrosv2::realman::read_dof(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsRealmanCpp *obj = [UWRObsRealmanCpp create];
    if (!obj || [UWRObsRealmanCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
