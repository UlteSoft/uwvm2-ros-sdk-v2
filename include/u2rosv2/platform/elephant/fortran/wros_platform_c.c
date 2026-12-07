#include <uwrosv2/elephant/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x01, 0xff, 0x02
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_status(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_elephant_read_status(data, size, out);
}
int32_t wros_plat_read_pin1(const uint8_t *data, size_t size, int8_t *out) {
    return uwrosv2_elephant_read_pin1(data, size, out);
}
int32_t wros_plat_read_pin2(const uint8_t *data, size_t size, int8_t *out) {
    return uwrosv2_elephant_read_pin2(data, size, out);
}
