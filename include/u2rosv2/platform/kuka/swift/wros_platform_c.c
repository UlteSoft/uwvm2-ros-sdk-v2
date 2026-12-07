#include <uwrosv2/kuka/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_cycle_time(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_kuka_read_cycle_time(data, size, out);
}
int32_t wros_plat_read_drives_powered(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_kuka_read_drives_powered(data, size, out);
}
int32_t wros_plat_read_guard_stop(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_kuka_read_guard_stop(data, size, out);
}
int32_t wros_plat_read_operation_mode(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_kuka_read_operation_mode(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint8_t v = 0; int ok = wros_plat_read_cycle_time(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 2)) return 0; }
    { uint8_t v = 0; int ok = wros_plat_read_drives_powered(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1)) return 0; }
    { uint8_t v = 0; int ok = wros_plat_read_guard_stop(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 0)) return 0; }
    { uint8_t v = 0; int ok = wros_plat_read_operation_mode(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 3)) return 0; }
    return 1;
}
