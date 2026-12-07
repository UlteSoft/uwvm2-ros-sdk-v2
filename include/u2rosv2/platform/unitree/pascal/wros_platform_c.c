#include <uwrosv2/unitree/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0x1e, 0xfb, 0xff, 0xff,
    0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x8c, 0x0f, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_soc(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_unitree_read_soc(data, size, out);
}
int32_t wros_plat_read_current(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_unitree_read_current(data, size, out);
}
int32_t wros_plat_read_cycle(const uint8_t *data, size_t size, uint16_t *out) {
    return uwrosv2_unitree_read_cycle(data, size, out);
}
int32_t wros_plat_read_cell_vol(const uint8_t *data, size_t size, size_t idx, uint16_t *out) {
    return uwrosv2_unitree_read_cell_vol(data, size, idx, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint8_t v = 0; int ok = wros_plat_read_soc(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 85)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_current(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -1250)) return 0; }
    { uint16_t v = 0; int ok = wros_plat_read_cycle(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 42)) return 0; }
    { uint16_t v = 0; int ok = wros_plat_read_cell_vol(wros_plat_sample, sz, 1, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 3980)) return 0; }
    return 1;
}
