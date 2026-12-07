#include <uwrosv2/nvidia_isaac_ros/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_rank(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_nvidia_isaac_ros_read_rank(data, size, out);
}
int32_t wros_plat_read_dims(const uint8_t *data, size_t size, size_t idx, uint32_t *out) {
    return uwrosv2_nvidia_isaac_ros_read_dims(data, size, idx, out);
}
