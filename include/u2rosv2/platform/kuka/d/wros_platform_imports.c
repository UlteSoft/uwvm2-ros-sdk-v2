#include <uwrosv2/kuka/robot.h>
uint32_t uwrosv2_d_plat_kuka_version(void) { return uwrosv2_kuka_client_version(); }
uint32_t uwrosv2_d_plat_kuka_profile(void) { return uwrosv2_kuka_client_profile(); }
uint32_t uwrosv2_d_plat_kuka_encode(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) { return u2ros_kuka_encode(sel, mem, src, sz, dst, cap, wr); }
uint32_t uwrosv2_d_plat_kuka_decode(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) { return u2ros_kuka_decode(sel, mem, src, sz, dst, cap, wr); }
uint32_t uwrosv2_d_plat_kuka_feedback_submit(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_kuka_feedback_submit(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_kuka_feedback_take(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_kuka_feedback_take(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_kuka_command_submit(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_kuka_command_submit(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_kuka_command_result(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_kuka_command_result(cap, mem, req, sz, dst, cap_out, wr); }
