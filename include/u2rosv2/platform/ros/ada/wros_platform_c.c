#include <uwrosv2/ros/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_x(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_ros_read_x(data, size, out);
}
int32_t wros_plat_read_y(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_ros_read_y(data, size, out);
}
int32_t wros_plat_read_z(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_ros_read_z(data, size, out);
}
int32_t wros_plat_read_w(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_ros_read_w(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { double v = 0; int ok = wros_plat_read_x(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0.5)) return 0; }
    { double v = 0; int ok = wros_plat_read_y(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -0.5)) return 0; }
    { double v = 0; int ok = wros_plat_read_z(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0.5)) return 0; }
    { double v = 0; int ok = wros_plat_read_w(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0.5)) return 0; }
    return 1;
}
