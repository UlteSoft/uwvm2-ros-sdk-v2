#include <uwrosv2/yaskawa/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff,
    0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_number(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_yaskawa_read_number(data, size, out);
}
int32_t wros_plat_read_sub_code(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_yaskawa_read_sub_code(data, size, out);
}
int32_t wros_plat_read_datetime_sec(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_yaskawa_read_datetime_sec(data, size, out);
}
int32_t wros_plat_read_datetime_nanosec(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_yaskawa_read_datetime_nanosec(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint32_t v = 0; int ok = wros_plat_read_number(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1027)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_sub_code(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -2)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_datetime_sec(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -1)) return 0; }
    { uint32_t v = 0; int ok = wros_plat_read_datetime_nanosec(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1000)) return 0; }
    return 1;
}
