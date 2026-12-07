#include <uwrosv2/wasi/Observation.h>
static const volatile uint8_t sample_le[] = {
    0x04, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x42, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint8_t v = 0;
      if (!uwrosv2_wasi_read_fs_filetype(buf, sz, &v) || v != 4) __builtin_trap();
      if (uwrosv2_wasi_read_fs_filetype(buf, sz - 1, &v)) __builtin_trap(); }
    { uint16_t v = 0;
      if (!uwrosv2_wasi_read_fs_flags(buf, sz, &v) || v != 1) __builtin_trap();
      if (uwrosv2_wasi_read_fs_flags(buf, sz - 1, &v)) __builtin_trap(); }
    { uint64_t v = 0;
      if (!uwrosv2_wasi_read_fs_rights_base(buf, sz, &v) || v != UINT64_C(66)) __builtin_trap();
      if (uwrosv2_wasi_read_fs_rights_base(buf, sz - 1, &v)) __builtin_trap(); }
    { uint64_t v = 0;
      if (!uwrosv2_wasi_read_fs_rights_inheriting(buf, sz, &v) || v != UINT64_C(4294967297)) __builtin_trap();
      if (uwrosv2_wasi_read_fs_rights_inheriting(buf, sz - 1, &v)) __builtin_trap(); }
}
void _start(void) {
    UWRObsWasi *obj = [UWRObsWasi create];
    if (!obj || [UWRObsWasi sampleSize] != sizeof sample_le) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
