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

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint8_t v = 0; int ok = wros_plat_read_pin(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 6)) return 0; }
    { uint8_t v = 0; int ok = wros_plat_read_state(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1)) return 0; }
    return 1;
}
