#include <uwrosv2/limx/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x0c, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xe4, 0x3f, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61,
    0x6d, 0x65
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_estimate_height(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_limx_read_estimate_height(data, size, out);
}
int32_t wros_plat_read_header_seq(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_limx_read_header_seq(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { double v = 0; int ok = wros_plat_read_estimate_height(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0.625)) return 0; }
    { uint32_t v = 0; int ok = wros_plat_read_header_seq(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 524)) return 0; }
    return 1;
}
