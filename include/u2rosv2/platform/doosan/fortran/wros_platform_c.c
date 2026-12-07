#include <uwrosv2/doosan/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0xf9, 0xff, 0xff, 0xff,
    0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00,
    0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x06, 0x00, 0x00, 0x00,
    0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x32
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_level(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_level(data, size, out);
}
int32_t wros_plat_read_group(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_group(data, size, out);
}
int32_t wros_plat_read_index(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_index(data, size, out);
}
