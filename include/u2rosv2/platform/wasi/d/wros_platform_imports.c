#include <uwrosv2/wasi/robot.h>
uint32_t uwrosv2_d_plat_wasi_version(void) { return uwrosv2_wasi_client_version(); }
uint32_t uwrosv2_d_plat_wasi_profile(void) { return uwrosv2_wasi_client_profile(); }
uint32_t uwrosv2_d_plat_wasi_encode(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) { return u2ros_wasi_encode(sel, mem, src, sz, dst, cap, wr); }
uint32_t uwrosv2_d_plat_wasi_decode(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) { return u2ros_wasi_decode(sel, mem, src, sz, dst, cap, wr); }
uint32_t uwrosv2_d_plat_wasi_feedback_submit(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_wasi_feedback_submit(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_wasi_feedback_take(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_wasi_feedback_take(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_wasi_command_submit(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_wasi_command_submit(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_wasi_command_result(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_wasi_command_result(cap, mem, req, sz, dst, cap_out, wr); }
