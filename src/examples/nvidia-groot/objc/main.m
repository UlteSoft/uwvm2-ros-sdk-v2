#include <uwrosv2/nvidia_groot/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x40, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xbe,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { float v = 0;
      if (!uwrosv2_nvidia_groot_read_eef_9d(buf, sz, 1, &v) || v != 0.125f) __builtin_trap();
      if (uwrosv2_nvidia_groot_read_eef_9d(buf, sz - 1, 1, &v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2_nvidia_groot_read_gripper_position(buf, sz, &v) || v != 0.75f) __builtin_trap();
      if (uwrosv2_nvidia_groot_read_gripper_position(buf, sz - 1, &v)) __builtin_trap(); }
    { float v = 0;
      if (!uwrosv2_nvidia_groot_read_joint_position(buf, sz, 1, &v) || v != -0.25f) __builtin_trap();
      if (uwrosv2_nvidia_groot_read_joint_position(buf, sz - 1, 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsNvidiaGroot *obj = [UWRObsNvidiaGroot create];
    if (!obj || [UWRObsNvidiaGroot sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
