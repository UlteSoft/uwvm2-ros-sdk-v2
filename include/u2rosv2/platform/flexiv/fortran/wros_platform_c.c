#include <uwrosv2/flexiv/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x01
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_pin(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_flexiv_read_pin(data, size, out);
}
int32_t wros_plat_read_state(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_flexiv_read_state(data, size, out);
}
