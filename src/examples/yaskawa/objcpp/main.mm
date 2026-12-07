#include <uwrosv2/yaskawa/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff,
    0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe,
    0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { uint32_t v = 0;
      if (!uwrosv2::yaskawa::read_number(buf, sz, v) || v != 1027) __builtin_trap();
      if (uwrosv2::yaskawa::read_number(buf, sz - 1, v)) __builtin_trap(); }
    { int32_t v = 0;
      if (!uwrosv2::yaskawa::read_sub_code(buf, sz, v) || v != -2) __builtin_trap();
      if (uwrosv2::yaskawa::read_sub_code(buf, sz - 1, v)) __builtin_trap(); }
    { int32_t v = 0;
      if (!uwrosv2::yaskawa::read_datetime_sec(buf, sz, v) || v != -1) __builtin_trap();
      if (uwrosv2::yaskawa::read_datetime_sec(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::yaskawa::read_datetime_nanosec(buf, sz, v) || v != 1000) __builtin_trap();
      if (uwrosv2::yaskawa::read_datetime_nanosec(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsYaskawaCpp *obj = [UWRObsYaskawaCpp create];
    if (!obj || [UWRObsYaskawaCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
