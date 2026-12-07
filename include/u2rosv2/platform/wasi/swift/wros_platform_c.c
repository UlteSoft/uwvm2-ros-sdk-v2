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

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { uint8_t v = 0; int ok = wros_plat_read_fs_filetype(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 4)) return 0; }
    { uint16_t v = 0; int ok = wros_plat_read_fs_flags(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 1)) return 0; }
    { uint64_t v = 0; int ok = wros_plat_read_fs_rights_base(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != UINT64_C(66))) return 0; }
    { uint64_t v = 0; int ok = wros_plat_read_fs_rights_inheriting(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != UINT64_C(4294967297))) return 0; }
    return 1;
}
