#include <uwrosv2/boston_dynamics/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbf, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x40, 0x3f
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_x(const uint8_t *data, size_t size, size_t idx, float *out) {
    return uwrosv2_boston_dynamics_read_x(data, size, idx, out);
}
int32_t wros_plat_read_y(const uint8_t *data, size_t size, size_t idx, float *out) {
    return uwrosv2_boston_dynamics_read_y(data, size, idx, out);
}
int32_t wros_plat_read_z(const uint8_t *data, size_t size, size_t idx, float *out) {
    return uwrosv2_boston_dynamics_read_z(data, size, idx, out);
}
