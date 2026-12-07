#include <uwrosv2/realman/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01,
    0x02
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_joint_error(const uint8_t *data, size_t size, size_t idx, uint16_t *out) {
    return uwrosv2_realman_read_joint_error(data, size, idx, out);
}
int32_t wros_plat_read_dof(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_realman_read_dof(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint16_t v = 0; int ok = wros_plat_read_joint_error(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 258)) return 0; }
    { uint8_t v = 0; int ok = wros_plat_read_dof(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 2)) return 0; }
    return 1;
}
