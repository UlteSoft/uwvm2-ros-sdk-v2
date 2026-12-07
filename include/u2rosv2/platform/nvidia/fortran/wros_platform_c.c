#include <uwrosv2/nvidia/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x78, 0x56, 0x34, 0x12, 0xb1, 0xcb, 0x74, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_left_ticks(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_nvidia_read_left_ticks(data, size, out);
}
int32_t wros_plat_read_right_ticks(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_nvidia_read_right_ticks(data, size, out);
}
int32_t wros_plat_read_encoder_timestamp(const uint8_t *data, size_t size, uint64_t *out) {
    return uwrosv2_nvidia_read_encoder_timestamp(data, size, out);
}
int32_t wros_plat_read_encoder_timestamp_words(const uint8_t *data, size_t size, uint32_t *lo, uint32_t *hi) {
    uint64_t v = 0;
    if (!uwrosv2_nvidia_read_encoder_timestamp(data, size, &v)) return 0;
    uint64_t u = (uint64_t)v;
    *lo = (uint32_t)(u & 0xffffffffu);
    *hi = (uint32_t)(u >> 32);
    return 1;
}
