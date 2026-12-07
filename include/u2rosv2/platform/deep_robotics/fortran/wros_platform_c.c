#include <uwrosv2/deep_robotics/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x40, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x18, 0x41
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_roll(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_deep_robotics_read_roll(data, size, out);
}
int32_t wros_plat_read_yaw(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_deep_robotics_read_yaw(data, size, out);
}
int32_t wros_plat_read_omega_z(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_deep_robotics_read_omega_z(data, size, out);
}
int32_t wros_plat_read_acc_z(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_deep_robotics_read_acc_z(data, size, out);
}
