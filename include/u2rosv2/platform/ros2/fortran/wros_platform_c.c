#include <uwrosv2/ros2/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0x00, 0xa3, 0xe1, 0x11
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_sec(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_ros2_read_sec(data, size, out);
}
int32_t wros_plat_read_nanosec(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_ros2_read_nanosec(data, size, out);
}
