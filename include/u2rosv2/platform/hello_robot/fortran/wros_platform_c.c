#include <uwrosv2/hello_robot/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41,
    0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_ax(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_hello_robot_read_ax(data, size, out);
}
int32_t wros_plat_read_az(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_hello_robot_read_az(data, size, out);
}
int32_t wros_plat_read_a0(const uint8_t *data, size_t size, int16_t *out) {
    return uwrosv2_hello_robot_read_a0(data, size, out);
}
int32_t wros_plat_read_single_tap_count(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_hello_robot_read_single_tap_count(data, size, out);
}
int32_t wros_plat_read_timestamp(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_hello_robot_read_timestamp(data, size, out);
}
