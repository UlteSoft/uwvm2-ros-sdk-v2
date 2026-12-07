#include <uwrosv2/agibot/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_position(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_agibot_read_position(data, size, out);
}
int32_t wros_plat_read_velocity(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_agibot_read_velocity(data, size, out);
}
int32_t wros_plat_read_effort(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_agibot_read_effort(data, size, out);
}
int32_t wros_plat_read_error_code(const uint8_t *data, size_t size, uint16_t *out) {
    return uwrosv2_agibot_read_error_code(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { double v = 0; int ok = wros_plat_read_position(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0.5)) return 0; }
    { double v = 0; int ok = wros_plat_read_velocity(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -0.25)) return 0; }
    { double v = 0; int ok = wros_plat_read_effort(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1.75)) return 0; }
    { uint16_t v = 0; int ok = wros_plat_read_error_code(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 257)) return 0; }
    return 1;
}
