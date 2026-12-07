#include <uwrosv2/kinova/observation.h>
static const uint8_t wros_plat_sample[] = {
    0xd2, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x96, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x42, 0x00, 0x00, 0x29, 0x42,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_feedback_id_identifier(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_kinova_read_feedback_id_identifier(data, size, out);
}
int32_t wros_plat_read_jitter_comm(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_kinova_read_jitter_comm(data, size, out);
}
int32_t wros_plat_read_voltage(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_kinova_read_voltage(data, size, out);
}
int32_t wros_plat_read_temperature_motor(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_kinova_read_temperature_motor(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint32_t v = 0; int ok = wros_plat_read_feedback_id_identifier(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1234)) return 0; }
    { uint32_t v = 0; int ok = wros_plat_read_jitter_comm(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 150)) return 0; }
    { float v = 0; int ok = wros_plat_read_voltage(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 47.5f)) return 0; }
    { float v = 0; int ok = wros_plat_read_temperature_motor(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 42.25f)) return 0; }
    return 1;
}
