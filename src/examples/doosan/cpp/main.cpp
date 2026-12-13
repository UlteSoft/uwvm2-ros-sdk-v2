/*
 * Complete doosan C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/doosan/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[42] = {
    0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0xf9, 0xff, 0xff, 0xff,
    0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00,
    0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x06, 0x00, 0x00, 0x00,
    0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x32
};
static const uint8_t ws_guest[6] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[12] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[11] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::doosan::ObservationRecord;
using uwrosv2::doosan::DriverEnvelope;
using uwrosv2::doosan::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.level != expected.raw.level) __builtin_trap();
    if (actual.raw.group != expected.raw.group) __builtin_trap();
    if (actual.raw.index != expected.raw.index) __builtin_trap();
}

extern "C" void _start(void) UWROSV2_OBS_NOEXCEPT {
    check_obs(sample_frame, sizeof sample_frame);
    ObservationRecord sample = ObservationRecord::sample();
    uint8_t reencoded[sizeof sample_frame];
    if (sample.encode(reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = DriverEnvelope::encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (DriverEnvelope::decode_feedback(env, 7u, seq, &back, &blen)) __builtin_trap();

    RobotClient client;
    if (client.version() != uwrosv2::doosan::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::doosan::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[70];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(5509679), false, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 6u || memcmp(gbuf, ws_guest, 6) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(5509679), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(5509679), false, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::doosan::DOMAIN_DOF != 6u || uwrosv2::doosan::DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (uwrosv2::doosan::DR_STATE_INITIALIZING != INT32_C(0)) __builtin_trap();
    if (uwrosv2::doosan::WIRE_TYPE_COUNT != 356u || uwrosv2::doosan::OFFICIAL_RECORD_COUNT != 356u || uwrosv2::doosan::ROUTE_COUNT != 3854u) __builtin_trap();
    if (uwrosv2::doosan::has_official_record("__wros_nonexistent__") || uwrosv2::doosan::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::doosan::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::doosan::has_route("/dsr_joint_position_controller/command")) __builtin_trap();
    if (!uwrosv2::doosan::has_native_method("c/CheckNewFlange") || uwrosv2::doosan::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::doosan::has_native_group("drfl")) __builtin_trap();
    {
        uwrosv2::doosan::DoosanAccessControlClient sub(client);
        uwrosv2::doosan::DoosanAccessModeCmd cmd = uwrosv2::doosan::DoosanAccessModeCmd::sample();
        uwrosv2::doosan::DoosanAccessModeCmd bad = cmd; bad.access_ctrl_code = INT32_C(20);
        uwrosv2::doosan::DoosanAccessModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.request_access_and_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::doosan::DoosanAccessModeCmd::decode(w24, sizeof w24, dec) || (dec.access_ctrl_code != cmd.access_ctrl_code || dec.robot_mode_code != cmd.robot_mode_code || dec.safety_mode_code != cmd.safety_mode_code || dec.servo_power_bit != cmd.servo_power_bit || dec.speed_mode_pct != cmd.speed_mode_pct)) __builtin_trap();
        if (uwrosv2::doosan::DoosanAccessModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::doosan::DoosanAccessModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.request_access_and_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::doosan::DoosanRtMotionClient sub(client);
        uwrosv2::doosan::DoosanMoveJRtCmd cmd = uwrosv2::doosan::DoosanMoveJRtCmd::sample();
        uwrosv2::doosan::DoosanMoveJRtCmd bad = cmd; bad.traj_coord_mode = INT32_C(18);
        uwrosv2::doosan::DoosanMoveJRtCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_rt_servo_joint(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::doosan::DoosanMoveJRtCmd::decode(w24, sizeof w24, dec) || (dec.traj_coord_mode != cmd.traj_coord_mode || dec.axis_index != cmd.axis_index || dec.pos_j_mdeg != cmd.pos_j_mdeg || dec.vel_j_mdeg_s != cmd.vel_j_mdeg_s || dec.acc_j_mdeg_s2 != cmd.acc_j_mdeg_s2)) __builtin_trap();
        if (uwrosv2::doosan::DoosanMoveJRtCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::doosan::DoosanMoveJRtCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_rt_servo_joint(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::doosan::DoosanForceComplianceClient sub(client);
        uwrosv2::doosan::DoosanForceControlCmd cmd = uwrosv2::doosan::DoosanForceControlCmd::sample();
        uwrosv2::doosan::DoosanForceControlCmd bad = cmd; bad.compliance_enable = INT32_C(5);
        uwrosv2::doosan::DoosanForceControlCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.configure_task_compliance(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::doosan::DoosanForceControlCmd::decode(w24, sizeof w24, dec) || (dec.compliance_enable != cmd.compliance_enable || dec.force_axis_mask != cmd.force_axis_mask || dec.target_force_mn != cmd.target_force_mn || dec.stiffness_n_m != cmd.stiffness_n_m || dec.tool_do_idx != cmd.tool_do_idx)) __builtin_trap();
        if (uwrosv2::doosan::DoosanForceControlCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::doosan::DoosanForceControlCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.configure_task_compliance(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::doosan::DoosanMonitoringTelemetryClient sub(client);
        uwrosv2::doosan::DoosanMonitoringTelemetry cmd = uwrosv2::doosan::DoosanMonitoringTelemetry::sample();
        uwrosv2::doosan::DoosanMonitoringTelemetry bad = cmd; bad.robot_state_code = INT32_C(99);
        uwrosv2::doosan::DoosanMonitoringTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.poll_monitoring_and_alarm(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::doosan::DoosanMonitoringTelemetry::decode(w24, sizeof w24, dec) || (dec.robot_state_code != cmd.robot_state_code || dec.alarm_level_code != cmd.alarm_level_code || dec.joint_pos_mdeg != cmd.joint_pos_mdeg || dec.joint_torque_mnm != cmd.joint_torque_mnm || dec.safety_stop_bit != cmd.safety_stop_bit)) __builtin_trap();
        if (uwrosv2::doosan::DoosanMonitoringTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::doosan::DoosanMonitoringTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.poll_monitoring_and_alarm(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::doosan::DoosanMoveJRtCmd b1 = uwrosv2::doosan::DoosanMoveJRtCmd::sample();
        uwrosv2::doosan::DoosanMonitoringTelemetry b3 = uwrosv2::doosan::DoosanMonitoringTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::doosan::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::doosan::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::doosan::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::doosan::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::doosan::AgpPage dp0, dp1;
        if (!uwrosv2::doosan::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::doosan::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::doosan::DoosanMoveJRtCmd d1; uwrosv2::doosan::DoosanMonitoringTelemetry d3;
        if (!uwrosv2::doosan::DoosanMoveJRtCmd::decode(reasm, 24u, d1) || !uwrosv2::doosan::DoosanMonitoringTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.traj_coord_mode != b1.traj_coord_mode || d3.robot_state_code != b3.robot_state_code) __builtin_trap();
        if (uwrosv2::doosan::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::doosan::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::doosan::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::doosan::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::doosan::mujoco_admit_target_mrad(500) || uwrosv2::doosan::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::doosan::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::doosan::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::doosan::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::doosan::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::doosan::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
