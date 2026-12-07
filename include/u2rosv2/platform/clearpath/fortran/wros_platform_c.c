#include <uwrosv2/clearpath/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x03
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_state(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_clearpath_read_state(data, size, out);
}
