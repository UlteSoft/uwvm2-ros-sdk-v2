#include <uwrosv2/franka/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_position(const uint8_t *data, size_t size, size_t idx, double *out) {
    return uwrosv2_franka_read_position(data, size, idx, out);
}
int32_t wros_plat_read_desired_position(const uint8_t *data, size_t size, size_t idx, double *out) {
    return uwrosv2_franka_read_desired_position(data, size, idx, out);
}
int32_t wros_plat_read_commanded_position(const uint8_t *data, size_t size, size_t idx, double *out) {
    return uwrosv2_franka_read_commanded_position(data, size, idx, out);
}
int32_t wros_plat_read_commanded_velocity(const uint8_t *data, size_t size, size_t idx, double *out) {
    return uwrosv2_franka_read_commanded_velocity(data, size, idx, out);
}
int32_t wros_plat_read_commanded_acceleration(const uint8_t *data, size_t size, size_t idx, double *out) {
    return uwrosv2_franka_read_commanded_acceleration(data, size, idx, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { double v = 0; int ok = wros_plat_read_position(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -1.0)) return 0; }
    { double v = 0; int ok = wros_plat_read_desired_position(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1.0)) return 0; }
    { double v = 0; int ok = wros_plat_read_commanded_position(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -1.0)) return 0; }
    { double v = 0; int ok = wros_plat_read_commanded_velocity(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -0.0625)) return 0; }
    { double v = 0; int ok = wros_plat_read_commanded_acceleration(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -0.25)) return 0; }
    return 1;
}
