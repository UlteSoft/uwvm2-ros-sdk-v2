#include <uwrosv2/nvidia_groot/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x40, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xbe,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_eef_9d(const uint8_t *data, size_t size, size_t idx, float *out) {
    return uwrosv2_nvidia_groot_read_eef_9d(data, size, idx, out);
}
int32_t wros_plat_read_gripper_position(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_nvidia_groot_read_gripper_position(data, size, out);
}
int32_t wros_plat_read_joint_position(const uint8_t *data, size_t size, size_t idx, float *out) {
    return uwrosv2_nvidia_groot_read_joint_position(data, size, idx, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { float v = 0; int ok = wros_plat_read_eef_9d(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0.125f)) return 0; }
    { float v = 0; int ok = wros_plat_read_gripper_position(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0.75f)) return 0; }
    { float v = 0; int ok = wros_plat_read_joint_position(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -0.25f)) return 0; }
    return 1;
}
