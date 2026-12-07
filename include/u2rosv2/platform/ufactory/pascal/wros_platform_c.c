#include <uwrosv2/ufactory/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x60, 0x40
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_digital_1(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_ufactory_read_digital_1(data, size, out);
}
int32_t wros_plat_read_digital_2(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_ufactory_read_digital_2(data, size, out);
}
int32_t wros_plat_read_analog_1(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_ufactory_read_analog_1(data, size, out);
}
int32_t wros_plat_read_analog_2(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_ufactory_read_analog_2(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { int32_t v = 0; int ok = wros_plat_read_digital_1(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_digital_2(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0)) return 0; }
    { float v = 0; int ok = wros_plat_read_analog_1(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1.25f)) return 0; }
    { float v = 0; int ok = wros_plat_read_analog_2(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 3.5f)) return 0; }
    return 1;
}
