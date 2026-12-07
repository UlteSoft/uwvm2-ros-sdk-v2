#include <uwrosv2/booster/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41,
    0x00, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_rpy(const uint8_t *data, size_t size, size_t idx, float *out) {
    return uwrosv2_booster_read_rpy(data, size, idx, out);
}
int32_t wros_plat_read_gyro(const uint8_t *data, size_t size, size_t idx, float *out) {
    return uwrosv2_booster_read_gyro(data, size, idx, out);
}
int32_t wros_plat_read_acc(const uint8_t *data, size_t size, size_t idx, float *out) {
    return uwrosv2_booster_read_acc(data, size, idx, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { float v = 0; int ok = wros_plat_read_rpy(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0.25f)) return 0; }
    { float v = 0; int ok = wros_plat_read_gyro(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -1.5f)) return 0; }
    { float v = 0; int ok = wros_plat_read_acc(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 9.75f)) return 0; }
    return 1;
}
