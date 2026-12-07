#include <uwrosv2/nvidia_isaac_sim/Observation.hh>
static const volatile uint8_t sample_le[] = {
    0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0xa0, 0xac, 0xb9, 0x03
};
static const volatile uint8_t sample_be[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x03, 0xb9, 0xac, 0xa0
};
static void check_buf(const volatile uint8_t *src, size_t sz) {
    uint8_t buf[sizeof sample_le];
    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];
    { int32_t v = 0;
      if (!uwrosv2::nvidia_isaac_sim::read_clock_sec(buf, sz, v) || v != 5) __builtin_trap();
      if (uwrosv2::nvidia_isaac_sim::read_clock_sec(buf, sz - 1, v)) __builtin_trap(); }
    { uint32_t v = 0;
      if (!uwrosv2::nvidia_isaac_sim::read_clock_nanosec(buf, sz, v) || v != 62500000) __builtin_trap();
      if (uwrosv2::nvidia_isaac_sim::read_clock_nanosec(buf, sz - 1, v)) __builtin_trap(); }
}
extern "C" void _start(void) {
    UWRObsNvidiaIsaacSimCpp *obj = [UWRObsNvidiaIsaacSimCpp create];
    if (!obj || [UWRObsNvidiaIsaacSimCpp ready] != 1u) __builtin_trap();
    check_buf(sample_le, sizeof sample_le);
    check_buf(sample_be, sizeof sample_be);
    [obj dispose];
}
