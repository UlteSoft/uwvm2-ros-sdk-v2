#include <uwrosv2/fanuc/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_force_x(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_fanuc_read_force_x(data, size, out);
}
int32_t wros_plat_read_force_z(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_fanuc_read_force_z(data, size, out);
}
int32_t wros_plat_read_moment_z(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_fanuc_read_moment_z(data, size, out);
}
int32_t wros_plat_read_fs_type(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_fanuc_read_fs_type(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { float v = 0; int ok = wros_plat_read_force_x(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -2.5f)) return 0; }
    { float v = 0; int ok = wros_plat_read_force_z(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 8.25f)) return 0; }
    { float v = 0; int ok = wros_plat_read_moment_z(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -0.125f)) return 0; }
    { uint32_t v = 0; int ok = wros_plat_read_fs_type(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 2)) return 0; }
    return 1;
}
