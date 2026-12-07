#include <uwrosv2/pal/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x03, 0x00, 0x00, 0x87, 0x42
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_charge_state(const uint8_t *data, size_t size, int8_t *out) {
    return uwrosv2_pal_read_charge_state(data, size, out);
}
int32_t wros_plat_read_battery_percentage(const uint8_t *data, size_t size, float *out) {
    return uwrosv2_pal_read_battery_percentage(data, size, out);
}
