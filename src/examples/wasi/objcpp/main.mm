#include <uwrosv2/wasi/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x04, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x42, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint8_t v = 0;
      if (!uwrosv2::wasi::read_fs_filetype(buf, sz, v) || v != 4) __builtin_trap();
      if (uwrosv2::wasi::read_fs_filetype(buf, sz - 1, v)) __builtin_trap(); }
    { uint16_t v = 0;
      if (!uwrosv2::wasi::read_fs_flags(buf, sz, v) || v != 1) __builtin_trap();
      if (uwrosv2::wasi::read_fs_flags(buf, sz - 1, v)) __builtin_trap(); }
    { uint64_t v = 0;
      if (!uwrosv2::wasi::read_fs_rights_base(buf, sz, v) || v != ((static_cast<uint64_t>(0u) << 32) | 66u)) __builtin_trap();
      if (uwrosv2::wasi::read_fs_rights_base(buf, sz - 1, v)) __builtin_trap(); }
    { uint64_t v = 0;
      if (!uwrosv2::wasi::read_fs_rights_inheriting(buf, sz, v) || v != ((static_cast<uint64_t>(1u) << 32) | 1u)) __builtin_trap();
      if (uwrosv2::wasi::read_fs_rights_inheriting(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsWasiCpp *obj = [UWRObsWasiCpp create];
    if (!obj || [UWRObsWasiCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    [obj dispose];
}
