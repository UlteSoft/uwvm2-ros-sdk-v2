#include <uwrosv2/leju/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x6e, 0xbe, 0x00, 0x00, 0xcc, 0xf7, 0xff, 0xff, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xfd, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_voltage(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_leju_read_voltage(data, size, out);
}
int32_t wros_plat_read_current(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_leju_read_current(data, size, out);
}
int32_t wros_plat_read_percentage(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_leju_read_percentage(data, size, out);
}
int32_t wros_plat_read_temperatures(const uint8_t *data, size_t size, size_t idx, int16_t *out) {
    return uwrosv2_leju_read_temperatures(data, size, idx, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint32_t v = 0; int ok = wros_plat_read_voltage(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 48750)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_current(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -2100)) return 0; }
    { uint8_t v = 0; int ok = wros_plat_read_percentage(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 65)) return 0; }
    { int16_t v = 0; int ok = wros_plat_read_temperatures(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -3)) return 0; }
    return 1;
}
