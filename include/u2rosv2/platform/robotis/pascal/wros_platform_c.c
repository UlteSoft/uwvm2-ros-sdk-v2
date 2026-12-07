#include <uwrosv2/robotis/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x03, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x97, 0xff, 0xff, 0xff, 0x2c, 0x01, 0x00, 0x00, 0x00, 0x00, 0x44,
    0x41
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_bumper(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_robotis_read_bumper(data, size, out);
}
int32_t wros_plat_read_left_encoder(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_robotis_read_left_encoder(data, size, out);
}
int32_t wros_plat_read_right_encoder(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_robotis_read_right_encoder(data, size, out);
}
int32_t wros_plat_read_battery(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_robotis_read_battery(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint8_t v = 0; int ok = wros_plat_read_bumper(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 3)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_left_encoder(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -105)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_right_encoder(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 300)) return 0; }
    { float v = 0; int ok = wros_plat_read_battery(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 12.25f)) return 0; }
    return 1;
}
