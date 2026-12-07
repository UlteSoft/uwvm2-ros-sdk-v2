#include <uwrosv2/nvidia_isaac_sim/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0xa0, 0xac, 0xb9, 0x03
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_clock_sec(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_nvidia_isaac_sim_read_clock_sec(data, size, out);
}
int32_t wros_plat_read_clock_nanosec(const uint8_t *data, size_t size, uint32_t *out) {
    return uwrosv2_nvidia_isaac_sim_read_clock_nanosec(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { int32_t v = 0; int ok = wros_plat_read_clock_sec(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 5)) return 0; }
    { uint32_t v = 0; int ok = wros_plat_read_clock_nanosec(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 62500000)) return 0; }
    return 1;
}
