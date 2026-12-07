#include <uwrosv2/ros1/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x2d, 0x01, 0x00, 0x00, 0x80, 0x17, 0xb4, 0x2c
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_data_sec(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_ros1_read_data_sec(data, size, out);
}
int32_t wros_plat_read_data_nsec(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_ros1_read_data_nsec(data, size, out);
}
