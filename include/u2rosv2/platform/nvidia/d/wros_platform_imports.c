#include <uwrosv2/nvidia/robot.h>
uint32_t uwrosv2_d_plat_nvidia_version(void) { return uwrosv2_nvidia_client_version(); }
uint32_t uwrosv2_d_plat_nvidia_profile(void) { return uwrosv2_nvidia_client_profile(); }
uint32_t uwrosv2_d_plat_nvidia_encode(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) { return u2ros_nvidia_encode(sel, mem, src, sz, dst, cap, wr); }
uint32_t uwrosv2_d_plat_nvidia_decode(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) { return u2ros_nvidia_decode(sel, mem, src, sz, dst, cap, wr); }
uint32_t uwrosv2_d_plat_nvidia_feedback_submit(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_nvidia_feedback_submit(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_nvidia_feedback_take(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_nvidia_feedback_take(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_nvidia_command_submit(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_nvidia_command_submit(cap, mem, req, sz, dst, cap_out, wr); }
uint32_t uwrosv2_d_plat_nvidia_command_result(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) { return u2ros_nvidia_command_result(cap, mem, req, sz, dst, cap_out, wr); }
