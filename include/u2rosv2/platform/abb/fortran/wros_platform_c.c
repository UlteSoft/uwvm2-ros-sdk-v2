#include <uwrosv2/abb/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x00, 0x48, 0x41, 0x00, 0x00, 0x30, 0xc0, 0x00, 0x00, 0x00, 0x3f
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_x(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_abb_read_x(data, size, out);
}
int32_t wros_plat_read_y(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_abb_read_y(data, size, out);
}
int32_t wros_plat_read_z(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_abb_read_z(data, size, out);
}
