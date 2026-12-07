#include <uwrosv2/wasi/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x04, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x42, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_fs_filetype(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_wasi_read_fs_filetype(data, size, out);
}
int32_t wros_plat_read_fs_flags(const uint8_t *data, size_t size, uint16_t *out) {
    return uwrosv2_wasi_read_fs_flags(data, size, out);
}
int32_t wros_plat_read_fs_rights_base(const uint8_t *data, size_t size, uint64_t *out) {
    return uwrosv2_wasi_read_fs_rights_base(data, size, out);
}
int32_t wros_plat_read_fs_rights_base_words(const uint8_t *data, size_t size, uint32_t *lo, uint32_t *hi) {
    uint64_t v = 0;
    if (!uwrosv2_wasi_read_fs_rights_base(data, size, &v)) return 0;
    uint64_t u = (uint64_t)v;
    *lo = (uint32_t)(u & 0xffffffffu);
    *hi = (uint32_t)(u >> 32);
    return 1;
}
int32_t wros_plat_read_fs_rights_inheriting(const uint8_t *data, size_t size, uint64_t *out) {
    return uwrosv2_wasi_read_fs_rights_inheriting(data, size, out);
}
int32_t wros_plat_read_fs_rights_inheriting_words(const uint8_t *data, size_t size, uint32_t *lo, uint32_t *hi) {
    uint64_t v = 0;
    if (!uwrosv2_wasi_read_fs_rights_inheriting(data, size, &v)) return 0;
    uint64_t u = (uint64_t)v;
    *lo = (uint32_t)(u & 0xffffffffu);
    *hi = (uint32_t)(u >> 32);
    return 1;
}
