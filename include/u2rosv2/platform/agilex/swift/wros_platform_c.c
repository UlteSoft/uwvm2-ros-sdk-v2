#include <uwrosv2/agilex/observation.h>
static const uint8_t wros_plat_sample[] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_soc(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_agilex_read_soc(data, size, out);
}
int32_t wros_plat_read_battery_voltage(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_agilex_read_battery_voltage(data, size, out);
}
int32_t wros_plat_read_battery_current(const uint8_t *data, size_t size, double *out) {
    return uwrosv2_agilex_read_battery_current(data, size, out);
}
int32_t wros_plat_read_alarm_status_1(const uint8_t *data, size_t size, uint8_t *out) {
    return uwrosv2_agilex_read_alarm_status_1(data, size, out);
}

int wros_pas_verify_sample(int truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { double v = 0; int ok = wros_plat_read_soc(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 73.5)) return 0; }
    { double v = 0; int ok = wros_plat_read_battery_voltage(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 48.25)) return 0; }
    { double v = 0; int ok = wros_plat_read_battery_current(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -1.5)) return 0; }
    { uint8_t v = 0; int ok = wros_plat_read_alarm_status_1(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 2)) return 0; }
    return 1;
}
