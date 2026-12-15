#include <uwrosv2/doosan/robot.h>
size_t wros_plat_recode_observation(const uint8_t *src, size_t n, uint8_t *dst, size_t cap, int32_t reading, uint64_t bits) {
    uwrosv2_doosan_observation_t rec;
    if (!dst || cap < n || !uwrosv2_doosan_observation_decode(src, n, &rec)) return 0;
    switch (reading) {
    case -1: break;
    case 0: { /* level */
        if (bits > 4294967295ULL) return 0;
        uint32_t value = (uint32_t)bits;
        memcpy(&rec.level, &value, sizeof value);
        break;
    }
    case 1: { /* group */
        if (bits > 4294967295ULL) return 0;
        uint32_t value = (uint32_t)bits;
        memcpy(&rec.group, &value, sizeof value);
        break;
    }
    case 2: { /* index */
        if (bits > 4294967295ULL) return 0;
        uint32_t value = (uint32_t)bits;
        memcpy(&rec.index, &value, sizeof value);
        break;
    }
    default: return 0;
    }
    return uwrosv2_doosan_observation_encode(&rec, dst, cap);
}
static const uint8_t wros_plat_sample[] = {
    0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0xf9, 0xff, 0xff, 0xff,
    0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00,
    0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x06, 0x00, 0x00, 0x00,
    0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x32
};
size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {
    if (!out || cap < sizeof wros_plat_sample) return 0;
    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);
    return sizeof wros_plat_sample;
}
int32_t wros_plat_read_level(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_level(data, size, out);
}
int32_t wros_plat_read_group(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_group(data, size, out);
}
int32_t wros_plat_read_index(const uint8_t *data, size_t size, int32_t *out) {
    return uwrosv2_doosan_read_index(data, size, out);
}

int32_t wros_pas_verify_sample(int32_t truncate_one) {
    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);
    { int32_t v = 0; int ok = wros_plat_read_level(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 2)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_group(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != 3)) return 0; }
    { int32_t v = 0; int ok = wros_plat_read_index(wros_plat_sample, sz, &v);
      if (truncate_one ? (ok != 0) : (!ok || v != -7)) return 0; }
    return 1;
}

uint32_t wros_plat_default_version(void) { return UWROSV2_DOOSAN_DEFAULT_VERSION; }
uint32_t wros_plat_default_profile(void) { return UWROSV2_DOOSAN_DEFAULT_PROFILE_ID; }
uint32_t wros_plat_wire_type_count(void) { return (uint32_t)UWROSV2_DOOSAN_WIRE_TYPE_COUNT; }
uint32_t wros_plat_profile_count(void) { return (uint32_t)UWROSV2_DOOSAN_PROFILE_COUNT; }
uint32_t wros_plat_official_record_count(void) { return (uint32_t)UWROSV2_DOOSAN_OFFICIAL_RECORD_COUNT; }
uint32_t wros_plat_official_constant_count(void) { return (uint32_t)UWROSV2_DOOSAN_OFFICIAL_CONSTANT_COUNT; }
uint32_t wros_plat_route_count(void) { return (uint32_t)UWROSV2_DOOSAN_ROUTE_COUNT; }
uint32_t wros_plat_route_sample_count(void) { return (uint32_t)UWROSV2_DOOSAN_ROUTE_SAMPLE_COUNT; }
uint32_t wros_plat_feedback_route_count(void) { return (uint32_t)UWROSV2_DOOSAN_FEEDBACK_ROUTE_COUNT; }
uint32_t wros_plat_command_route_count(void) { return (uint32_t)UWROSV2_DOOSAN_COMMAND_ROUTE_COUNT; }
uint32_t wros_plat_rt_op_count(void) { return (uint32_t)UWROSV2_DOOSAN_RT_OP_COUNT; }
uint32_t wros_plat_native_method_count(void) { return (uint32_t)UWROSV2_DOOSAN_NATIVE_METHOD_COUNT; }
int32_t wros_plat_has_official_record(const char *name) {
    return uwrosv2_doosan_has_official_record(name);
}
int32_t wros_plat_has_official_record_n(const char *name, size_t n) {
    if (!name || n == 0u || n >= 256u) return 0;
    char buf[256]; memcpy(buf, name, n); buf[n] = '\0';
    return uwrosv2_doosan_has_official_record(buf);
}
int32_t wros_plat_has_route(const char *ep) {
    return uwrosv2_doosan_has_route(ep);
}
int32_t wros_plat_has_route_n(const char *ep, size_t n) {
    if (!ep || n == 0u || n >= 256u) return 0;
    char buf[256]; memcpy(buf, ep, n); buf[n] = '\0';
    return uwrosv2_doosan_has_route(buf);
}
const char *wros_plat_route_role(const char *ep) {
    return uwrosv2_doosan_route_role(ep);
}
uint64_t wros_plat_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    return uwrosv2_doosan_agp_page_count(total_len, page_cap);
}
size_t wros_plat_agp_encode_page(uint32_t flags, uint64_t total_len, uint32_t off, const uint8_t *pay, uint32_t plen, uint8_t *out, size_t cap) {
    return uwrosv2_doosan_agp_encode_page(flags, total_len, off, pay, plen, out, cap);
}
int32_t wros_plat_agp_decode_page(const uint8_t *frame, size_t flen, uint32_t *flags_out, uint64_t *total_out, uint32_t *off_out, uint32_t *plen_out) {
    uwrosv2_doosan_agp_page_t page;
    if (!uwrosv2_doosan_agp_decode_page(frame, flen, &page)) return 0;
    if (flags_out) *flags_out = page.flags;
    if (total_out) *total_out = page.total_len;
    if (off_out) *off_out = page.page_offset;
    if (plen_out) *plen_out = page.page_len;
    return 1;
}
int32_t wros_plat_verify_agp(void) {
    const uint8_t pay[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t fr[28];
    if (wros_plat_agp_encode_page(1u, UINT64_C(4), 0u, pay, 4u, fr, sizeof fr) != 28u) return 0;
    uint32_t fl = 0u, off = 0u, pl = 0u; uint64_t tl = 0u;
    if (!wros_plat_agp_decode_page(fr, 28u, &fl, &tl, &off, &pl) || fl != 1u || tl != UINT64_C(4) || pl != 4u) return 0;
    fr[0] = 0x42u;
    if (wros_plat_agp_decode_page(fr, 28u, &fl, &tl, &off, &pl)) return 0;
    if (wros_plat_agp_decode_page(fr, 23u, &fl, &tl, &off, &pl)) return 0;
    return 1;
}
int32_t wros_plat_verify_parity(void) {
    if (!wros_plat_verify_agp()) return 0;
    if (wros_plat_wire_type_count() != 356u) return 0;
    if (wros_plat_official_record_count() != 356u) return 0;
    if (wros_plat_has_official_record("__wros_nonexistent__")) return 0;
    if (wros_plat_has_route("/__wros_nonexistent__")) return 0;
    if (!wros_plat_has_official_record("action_msgs/msg/GoalInfo")) return 0;
    if (!wros_plat_has_route("/dsr_joint_position_controller/command")) return 0;
    return 1;
}
uint32_t wros_plat_version(void) { return uwrosv2_doosan_client_version(); }
uint32_t wros_plat_profile(void) { return uwrosv2_doosan_client_profile(); }
uint32_t wros_plat_encode_wire(uint32_t type_id, uint32_t big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written) {
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, UINT64_C(0));
    return uwrosv2_doosan_client_encode_wire(&c, type_id, (int)big_endian, src, src_len, dst, dst_cap, written);
}
uint32_t wros_plat_decode_wire(uint32_t type_id, uint32_t rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written) {
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, UINT64_C(0));
    return uwrosv2_doosan_client_decode_wire(&c, type_id, (int)rmw_buffer, src, src_len, dst, dst_cap, written);
}
uint32_t wros_plat_feedback_submit(uint64_t cap, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written) {
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, cap);
    return uwrosv2_doosan_client_feedback_submit(&c, req, req_len, dst, dst_cap, written);
}
uint32_t wros_plat_submit_command_seq(uint64_t cap, uint64_t seq, const uint8_t *payload, size_t plen, uint8_t *dst, size_t dst_cap, uint64_t *written) {
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, cap);
    return uwrosv2_doosan_client_submit_command_seq(&c, seq, payload, plen, dst, dst_cap, written);
}
uint32_t wros_plat_submit_feedback_seq(uint64_t cap, uint64_t seq, const uint8_t *payload, size_t plen, uint8_t *dst, size_t dst_cap, uint64_t *written) {
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, cap);
    return uwrosv2_doosan_client_submit_feedback_seq(&c, seq, payload, plen, dst, dst_cap, written);
}
uint32_t wros_plat_encode_observation_wire(uint32_t type_id, uint32_t big_endian, const uint8_t *obs_raw, uint8_t *dst, size_t dst_cap, uint64_t *written) {
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, UINT64_C(0));
    const uint8_t *src = obs_raw ? obs_raw : wros_plat_sample;
    return uwrosv2_doosan_client_encode_wire(&c, type_id, (int)big_endian, src, sizeof wros_plat_sample, dst, dst_cap, written);
}
size_t wros_plat_driver_encode_cmd(uint64_t seq, const uint8_t *payload, size_t plen, uint8_t *out, size_t cap) {
    return uwrosv2_doosan_driver_encode_command(seq, payload, plen, out, cap);
}
int32_t wros_plat_driver_decode_fb(const uint8_t *frame, size_t flen, uint64_t *seq_out) {
    return uwrosv2_doosan_driver_decode_feedback(frame, flen, seq_out, NULL, NULL);
}
int32_t wros_plat_verify_robot(void) {
    uwrosv2_doosan_observation_t obs;
    if (!uwrosv2_doosan_observation_decode(wros_plat_sample, sizeof wros_plat_sample, &obs)) return 0;
    uint8_t obuf[sizeof wros_plat_sample];
    if (uwrosv2_doosan_observation_encode(&obs, obuf, sizeof obuf) != sizeof wros_plat_sample) return 0;
    if (memcmp(obuf, wros_plat_sample, sizeof wros_plat_sample) != 0) return 0;
    const uint8_t cmd_payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];
    size_t elen = uwrosv2_doosan_driver_encode_command(UINT64_C(7), cmd_payload, 4u, env, sizeof env);
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_doosan_driver_decode_feedback(env, elen, &seq, &back, &blen) || seq != UINT64_C(7) || blen != 4u || memcmp(back, cmd_payload, 4u) != 0) return 0;
    uwrosv2_doosan_client_t client = uwrosv2_doosan_client_init(0u, UINT64_C(0));
    if (uwrosv2_doosan_client_version() != UWROSV2_DOOSAN_DEFAULT_VERSION) return 0;
    if (uwrosv2_doosan_client_profile() != UWROSV2_DOOSAN_DEFAULT_PROFILE_ID) return 0;
    static const uint8_t ws_guest[] = {
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t ws_wire[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    static const uint8_t ws_bad[] = {
        0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
    };
    uint8_t gbuf[sizeof ws_guest + 64u]; uint8_t wbuf[sizeof ws_wire + 64u];
    uint64_t gw = 0u; uint64_t ww = 0u;
    if (uwrosv2_doosan_client_decode_wire(&client, UINT32_C(5509679), 0, ws_wire, sizeof ws_wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;
    if (gw != sizeof ws_guest || memcmp(gbuf, ws_guest, sizeof ws_guest) != 0) return 0;
    if (uwrosv2_doosan_client_encode_wire(&client, UINT32_C(5509679), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) return 0;
    if (ww != sizeof ws_wire || memcmp(wbuf, ws_wire, sizeof ws_wire) != 0) return 0;
    if (uwrosv2_doosan_client_decode_wire(&client, UINT32_C(5509679), 0, ws_bad, sizeof ws_bad, gbuf, sizeof gbuf, &gw) == 0u) return 0;
    uint64_t rw = 0u; uint8_t rb[8] = {0};
    if (uwrosv2_doosan_client_feedback_submit(&client, ws_guest, sizeof ws_guest, rb, sizeof rb, &rw) == 0u) return 0;
    return 1;
}

int32_t wros_plat_has_native_method(const char *name) { return uwrosv2_doosan_has_native_method(name); }
int32_t wros_plat_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n >= 256u) return 0;
    char buf[256]; memcpy(buf, name, n); buf[n] = '\0';
    return uwrosv2_doosan_has_native_method(buf);
}
int32_t wros_plat_has_native_group(const char *name) { return uwrosv2_doosan_has_native_group(name); }
int32_t wros_plat_has_native_group_n(const char *name, size_t n) {
    if (!name || n == 0u || n >= 256u) return 0;
    char buf[256]; memcpy(buf, name, n); buf[n] = '\0';
    return uwrosv2_doosan_has_native_group(buf);
}
int32_t wros_plat_has_first_native_method(void) {
    return (uwrosv2_doosan_has_native_method("c/CheckNewFlange") != 0 &&
            uwrosv2_doosan_has_native_method("__wros_nonexistent__") == 0 &&
            uwrosv2_doosan_has_native_group("drfl") != 0) ? 1 : 0;
}
int32_t wros_plat_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return uwrosv2_doosan_mujoco_admit_target_mrad(angle_mrad);
}
int32_t wros_plat_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_doosan_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
size_t wros_plat_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_doosan_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
int32_t wros_plat_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    return uwrosv2_doosan_mujoco_decode_driver_result(frame, len, status_out, body_len_out, seq_out);
}
int32_t wros_plat_mujoco_encode_driver_submit_32(uint32_t seq_lo, uint32_t dl_lo, uint32_t dl_hi, int32_t angle_mrad, uint8_t *out, int32_t cap) {
    if (cap < 288) return 0;
    uint64_t dl = ((uint64_t)dl_hi << 32) | (uint64_t)dl_lo;
    return (int32_t)uwrosv2_doosan_mujoco_encode_driver_submit((uint64_t)seq_lo, dl, angle_mrad, out, (size_t)cap);
}
int32_t wros_plat_mujoco_decode_driver_result_32(const uint8_t *frame, int32_t len, uint32_t *status_lo, uint32_t *body_len_lo, uint32_t *seq_lo) {
    if (len < 24) return 0;
    uint64_t st = 0u, bl = 0u, sq = 0u;
    if (!uwrosv2_doosan_mujoco_decode_driver_result(frame, (size_t)len, &st, &bl, &sq)) return 0;
    if (status_lo) *status_lo = (uint32_t)st;
    if (body_len_lo) *body_len_lo = (uint32_t)bl;
    if (seq_lo) *seq_lo = (uint32_t)sq;
    return 1;
}
int32_t wros_plat_verify_mujoco_protocol(void) {
    if (!wros_plat_has_first_native_method()) return 0;
    if (!wros_plat_mujoco_admit_target_mrad(500) || !wros_plat_mujoco_admit_target_mrad(-1000)) return 0;
    if (wros_plat_mujoco_admit_target_mrad(2000) || wros_plat_mujoco_admit_target_mrad(-1001)) return 0;
    if (wros_plat_mujoco_compute_pd_milli(500, 100, 200) != 780) return 0;
    if (wros_plat_mujoco_compute_pd_milli(-500, 100, 200) != -1000) return 0;
    uint8_t f288[288];
    if (wros_plat_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, f288, sizeof f288) != 0u) return 0;
    if (wros_plat_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, f288, sizeof f288) != 288u) return 0;
    if (f288[262] != 0xe0u || f288[263] != 0x3fu) return 0;
    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;
    uint64_t st = 1u, bl = 0u, sq = 0u;
    if (!wros_plat_mujoco_decode_driver_result(r40, sizeof r40, &st, &bl, &sq)) return 0;
    if (st != 0u || bl != 16u || sq != 7u) return 0;
    return 1;
}

uint32_t wros_plat_dom_dof(void) { return (uint32_t)UWROSV2_DOOSAN_DOMAIN_DOF; }
uint32_t wros_plat_dom_control_hz(void) { return (uint32_t)UWROSV2_DOOSAN_DOMAIN_CONTROL_HZ; }
uint32_t wros_plat_doosan_access_control_client_request_access_and_mode(uint64_t cap, uint64_t seq, const int32_t *fields5, uint8_t *dst, size_t dcap, uint64_t *written) {
    if (!fields5) return 22u;
    uwrosv2_doosan_doosan_access_mode_cmd_t rec;
    rec.access_ctrl_code = fields5[0];
    rec.robot_mode_code = fields5[1];
    rec.safety_mode_code = fields5[2];
    rec.servo_power_bit = fields5[3];
    rec.speed_mode_pct = fields5[4];
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, cap);
    uwrosv2_doosan_doosan_access_control_client_t sub = uwrosv2_doosan_doosan_access_control_client_init(&c);
    sub.next_seq = seq;
    return uwrosv2_doosan_doosan_access_control_client_request_access_and_mode(&sub, &rec, dst, dcap, written);
}
uint32_t wros_plat_doosan_rt_motion_client_send_rt_servo_joint(uint64_t cap, uint64_t seq, const int32_t *fields5, uint8_t *dst, size_t dcap, uint64_t *written) {
    if (!fields5) return 22u;
    uwrosv2_doosan_doosan_move_j_rt_cmd_t rec;
    rec.traj_coord_mode = fields5[0];
    rec.axis_index = fields5[1];
    rec.pos_j_mdeg = fields5[2];
    rec.vel_j_mdeg_s = fields5[3];
    rec.acc_j_mdeg_s2 = fields5[4];
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, cap);
    uwrosv2_doosan_doosan_rt_motion_client_t sub = uwrosv2_doosan_doosan_rt_motion_client_init(&c);
    sub.next_seq = seq;
    return uwrosv2_doosan_doosan_rt_motion_client_send_rt_servo_joint(&sub, &rec, dst, dcap, written);
}
uint32_t wros_plat_doosan_force_compliance_client_configure_task_compliance(uint64_t cap, uint64_t seq, const int32_t *fields5, uint8_t *dst, size_t dcap, uint64_t *written) {
    if (!fields5) return 22u;
    uwrosv2_doosan_doosan_force_control_cmd_t rec;
    rec.compliance_enable = fields5[0];
    rec.force_axis_mask = fields5[1];
    rec.target_force_mn = fields5[2];
    rec.stiffness_n_m = fields5[3];
    rec.tool_do_idx = fields5[4];
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, cap);
    uwrosv2_doosan_doosan_force_compliance_client_t sub = uwrosv2_doosan_doosan_force_compliance_client_init(&c);
    sub.next_seq = seq;
    return uwrosv2_doosan_doosan_force_compliance_client_configure_task_compliance(&sub, &rec, dst, dcap, written);
}
uint32_t wros_plat_doosan_monitoring_telemetry_client_poll_monitoring_and_alarm(uint64_t cap, uint64_t seq, const int32_t *fields5, uint8_t *dst, size_t dcap, uint64_t *written) {
    if (!fields5) return 22u;
    uwrosv2_doosan_doosan_monitoring_telemetry_t rec;
    rec.robot_state_code = fields5[0];
    rec.alarm_level_code = fields5[1];
    rec.joint_pos_mdeg = fields5[2];
    rec.joint_torque_mnm = fields5[3];
    rec.safety_stop_bit = fields5[4];
    uwrosv2_doosan_client_t c = uwrosv2_doosan_client_init(0u, cap);
    uwrosv2_doosan_doosan_monitoring_telemetry_client_t sub = uwrosv2_doosan_doosan_monitoring_telemetry_client_init(&c);
    sub.next_seq = seq;
    return uwrosv2_doosan_doosan_monitoring_telemetry_client_poll_monitoring_and_alarm(&sub, &rec, dst, dcap, written);
}
int32_t wros_plat_verify_domain_workflow(void) {
    uwrosv2_doosan_client_t client = uwrosv2_doosan_client_init(0u, UINT64_C(0));
    uint8_t batch48[48];
    uint8_t rb[32] = {0}; uint64_t rw = 0u;
    {
        uwrosv2_doosan_doosan_access_mode_cmd_t s = uwrosv2_doosan_doosan_access_mode_cmd_sample();
        uwrosv2_doosan_doosan_access_mode_cmd_t bad = s;
        bad.access_ctrl_code = INT32_C(20);
        uint8_t w24[24];
        if (!uwrosv2_doosan_doosan_access_mode_cmd_validate(&s) || uwrosv2_doosan_doosan_access_mode_cmd_validate(&bad)) return 0;
        if (uwrosv2_doosan_doosan_access_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) return 0;
        if (uwrosv2_doosan_doosan_access_mode_cmd_encode(&s, w24, sizeof w24) != 24u) return 0;
        uwrosv2_doosan_doosan_access_mode_cmd_t d;
        if (!uwrosv2_doosan_doosan_access_mode_cmd_decode(w24, 24u, &d)) return 0;
        if (d.access_ctrl_code != s.access_ctrl_code) return 0;
        if (d.robot_mode_code != s.robot_mode_code) return 0;
        if (d.safety_mode_code != s.safety_mode_code) return 0;
        if (d.servo_power_bit != s.servo_power_bit) return 0;
        if (d.speed_mode_pct != s.speed_mode_pct) return 0;
        if (uwrosv2_doosan_doosan_access_mode_cmd_decode(w24, 23u, &d)) return 0;
        w24[0] ^= 0xffu;
        if (uwrosv2_doosan_doosan_access_mode_cmd_decode(w24, 24u, &d)) return 0;
    }
    {
        uwrosv2_doosan_doosan_move_j_rt_cmd_t s = uwrosv2_doosan_doosan_move_j_rt_cmd_sample();
        uwrosv2_doosan_doosan_move_j_rt_cmd_t bad = s;
        bad.traj_coord_mode = INT32_C(18);
        uint8_t w24[24];
        if (!uwrosv2_doosan_doosan_move_j_rt_cmd_validate(&s) || uwrosv2_doosan_doosan_move_j_rt_cmd_validate(&bad)) return 0;
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_encode(&bad, w24, sizeof w24) != 0u) return 0;
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_encode(&s, w24, sizeof w24) != 24u) return 0;
        uwrosv2_doosan_doosan_move_j_rt_cmd_t d;
        if (!uwrosv2_doosan_doosan_move_j_rt_cmd_decode(w24, 24u, &d)) return 0;
        if (d.traj_coord_mode != s.traj_coord_mode) return 0;
        if (d.axis_index != s.axis_index) return 0;
        if (d.pos_j_mdeg != s.pos_j_mdeg) return 0;
        if (d.vel_j_mdeg_s != s.vel_j_mdeg_s) return 0;
        if (d.acc_j_mdeg_s2 != s.acc_j_mdeg_s2) return 0;
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_decode(w24, 23u, &d)) return 0;
        w24[0] ^= 0xffu;
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_decode(w24, 24u, &d)) return 0;
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_encode(&s, batch48, 24u) != 24u) return 0;
    }
    {
        uwrosv2_doosan_doosan_force_control_cmd_t s = uwrosv2_doosan_doosan_force_control_cmd_sample();
        uwrosv2_doosan_doosan_force_control_cmd_t bad = s;
        bad.compliance_enable = INT32_C(5);
        uint8_t w24[24];
        if (!uwrosv2_doosan_doosan_force_control_cmd_validate(&s) || uwrosv2_doosan_doosan_force_control_cmd_validate(&bad)) return 0;
        if (uwrosv2_doosan_doosan_force_control_cmd_encode(&bad, w24, sizeof w24) != 0u) return 0;
        if (uwrosv2_doosan_doosan_force_control_cmd_encode(&s, w24, sizeof w24) != 24u) return 0;
        uwrosv2_doosan_doosan_force_control_cmd_t d;
        if (!uwrosv2_doosan_doosan_force_control_cmd_decode(w24, 24u, &d)) return 0;
        if (d.compliance_enable != s.compliance_enable) return 0;
        if (d.force_axis_mask != s.force_axis_mask) return 0;
        if (d.target_force_mn != s.target_force_mn) return 0;
        if (d.stiffness_n_m != s.stiffness_n_m) return 0;
        if (d.tool_do_idx != s.tool_do_idx) return 0;
        if (uwrosv2_doosan_doosan_force_control_cmd_decode(w24, 23u, &d)) return 0;
        w24[0] ^= 0xffu;
        if (uwrosv2_doosan_doosan_force_control_cmd_decode(w24, 24u, &d)) return 0;
    }
    {
        uwrosv2_doosan_doosan_monitoring_telemetry_t s = uwrosv2_doosan_doosan_monitoring_telemetry_sample();
        uwrosv2_doosan_doosan_monitoring_telemetry_t bad = s;
        bad.robot_state_code = INT32_C(99);
        uint8_t w24[24];
        if (!uwrosv2_doosan_doosan_monitoring_telemetry_validate(&s) || uwrosv2_doosan_doosan_monitoring_telemetry_validate(&bad)) return 0;
        if (uwrosv2_doosan_doosan_monitoring_telemetry_encode(&bad, w24, sizeof w24) != 0u) return 0;
        if (uwrosv2_doosan_doosan_monitoring_telemetry_encode(&s, w24, sizeof w24) != 24u) return 0;
        uwrosv2_doosan_doosan_monitoring_telemetry_t d;
        if (!uwrosv2_doosan_doosan_monitoring_telemetry_decode(w24, 24u, &d)) return 0;
        if (d.robot_state_code != s.robot_state_code) return 0;
        if (d.alarm_level_code != s.alarm_level_code) return 0;
        if (d.joint_pos_mdeg != s.joint_pos_mdeg) return 0;
        if (d.joint_torque_mnm != s.joint_torque_mnm) return 0;
        if (d.safety_stop_bit != s.safety_stop_bit) return 0;
        if (uwrosv2_doosan_doosan_monitoring_telemetry_decode(w24, 23u, &d)) return 0;
        w24[0] ^= 0xffu;
        if (uwrosv2_doosan_doosan_monitoring_telemetry_decode(w24, 24u, &d)) return 0;
        if (uwrosv2_doosan_doosan_monitoring_telemetry_encode(&s, batch48 + 24u, 24u) != 24u) return 0;
    }
    {
        uwrosv2_doosan_doosan_access_control_client_t sub = uwrosv2_doosan_doosan_access_control_client_init(&client);
        uwrosv2_doosan_doosan_access_mode_cmd_t cmd = uwrosv2_doosan_doosan_access_mode_cmd_sample();
        cmd.access_ctrl_code = INT32_C(20);
        if (uwrosv2_doosan_doosan_access_control_client_request_access_and_mode(&sub, &cmd, rb, sizeof rb, &rw) != 22u) return 0;
        cmd = uwrosv2_doosan_doosan_access_mode_cmd_sample();
        if (uwrosv2_doosan_doosan_access_control_client_request_access_and_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u) return 0;
    }
    {
        uwrosv2_doosan_doosan_rt_motion_client_t sub = uwrosv2_doosan_doosan_rt_motion_client_init(&client);
        uwrosv2_doosan_doosan_move_j_rt_cmd_t cmd = uwrosv2_doosan_doosan_move_j_rt_cmd_sample();
        cmd.traj_coord_mode = INT32_C(18);
        if (uwrosv2_doosan_doosan_rt_motion_client_send_rt_servo_joint(&sub, &cmd, rb, sizeof rb, &rw) != 22u) return 0;
        cmd = uwrosv2_doosan_doosan_move_j_rt_cmd_sample();
        if (uwrosv2_doosan_doosan_rt_motion_client_send_rt_servo_joint(&sub, &cmd, rb, sizeof rb, &rw) == 0u) return 0;
    }
    {
        uwrosv2_doosan_doosan_force_compliance_client_t sub = uwrosv2_doosan_doosan_force_compliance_client_init(&client);
        uwrosv2_doosan_doosan_force_control_cmd_t cmd = uwrosv2_doosan_doosan_force_control_cmd_sample();
        cmd.compliance_enable = INT32_C(5);
        if (uwrosv2_doosan_doosan_force_compliance_client_configure_task_compliance(&sub, &cmd, rb, sizeof rb, &rw) != 22u) return 0;
        cmd = uwrosv2_doosan_doosan_force_control_cmd_sample();
        if (uwrosv2_doosan_doosan_force_compliance_client_configure_task_compliance(&sub, &cmd, rb, sizeof rb, &rw) == 0u) return 0;
    }
    {
        uwrosv2_doosan_doosan_monitoring_telemetry_client_t sub = uwrosv2_doosan_doosan_monitoring_telemetry_client_init(&client);
        uwrosv2_doosan_doosan_monitoring_telemetry_t cmd = uwrosv2_doosan_doosan_monitoring_telemetry_sample();
        cmd.robot_state_code = INT32_C(99);
        if (uwrosv2_doosan_doosan_monitoring_telemetry_client_poll_monitoring_and_alarm(&sub, &cmd, rb, sizeof rb, &rw) != 22u) return 0;
        cmd = uwrosv2_doosan_doosan_monitoring_telemetry_sample();
        if (uwrosv2_doosan_doosan_monitoring_telemetry_client_poll_monitoring_and_alarm(&sub, &cmd, rb, sizeof rb, &rw) == 0u) return 0;
    }
    if (wros_plat_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) return 0;
    uint8_t p0[48], p1[48], reasm[48];
    if (wros_plat_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, p0, sizeof p0) != 48u) return 0;
    if (wros_plat_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, p1, sizeof p1) != 48u) return 0;
    uwrosv2_doosan_agp_page_t dp0, dp1;
    if (!uwrosv2_doosan_agp_decode_page(p0, 48u, &dp0) || !uwrosv2_doosan_agp_decode_page(p1, 48u, &dp1)) return 0;
    memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
    uwrosv2_doosan_doosan_move_j_rt_cmd_t dec_m; uwrosv2_doosan_doosan_monitoring_telemetry_t dec_t;
    if (!uwrosv2_doosan_doosan_move_j_rt_cmd_decode(reasm, 24u, &dec_m)) return 0;
    if (!uwrosv2_doosan_doosan_monitoring_telemetry_decode(reasm + 24u, 24u, &dec_t)) return 0;
    if (!wros_plat_verify_mujoco_protocol()) return 0;
    return 1;
}

uint32_t wros_plat_encode_at(uint64_t key, uint32_t memory, uint64_t req, uint64_t size,
    uint64_t output, uint64_t capacity, uint64_t written) {
    return u2ros_doosan_encode(key, memory, req, size, output, capacity, written);
}
uint32_t wros_plat_decode_at(uint64_t key, uint32_t memory, uint64_t req, uint64_t size,
    uint64_t output, uint64_t capacity, uint64_t written) {
    return u2ros_doosan_decode(key, memory, req, size, output, capacity, written);
}
uint32_t wros_plat_feedback_submit_at(uint64_t key, uint32_t memory, uint64_t req, uint64_t size,
    uint64_t output, uint64_t capacity, uint64_t written) {
    return u2ros_doosan_feedback_submit(key, memory, req, size, output, capacity, written);
}
uint32_t wros_plat_feedback_take_at(uint64_t key, uint32_t memory, uint64_t req, uint64_t size,
    uint64_t output, uint64_t capacity, uint64_t written) {
    return u2ros_doosan_feedback_take(key, memory, req, size, output, capacity, written);
}
uint32_t wros_plat_command_submit_at(uint64_t key, uint32_t memory, uint64_t req, uint64_t size,
    uint64_t output, uint64_t capacity, uint64_t written) {
    return u2ros_doosan_command_submit(key, memory, req, size, output, capacity, written);
}
uint32_t wros_plat_command_result_at(uint64_t key, uint32_t memory, uint64_t req, uint64_t size,
    uint64_t output, uint64_t capacity, uint64_t written) {
    return u2ros_doosan_command_result(key, memory, req, size, output, capacity, written);
}
