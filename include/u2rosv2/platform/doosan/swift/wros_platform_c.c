#include <uwrosv2/doosan/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0xf9, 0xff, 0xff, 0xff,
    0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00,
    0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x06, 0x00, 0x00, 0x00,
    0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x32
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_level(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_level(data, size, out);
}
int32_t wros_plat_read_group(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_group(data, size, out);
}
int32_t wros_plat_read_index(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_index(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { int32_t v = 0; int ok = wros_plat_read_level(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 2)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_group(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 3)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_index(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -7)) return 0; }
    return 1;
}
