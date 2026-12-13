/*
 * Complete dobot C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/dobot/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[6] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x01
};
static const uint8_t sample_be[6] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x01
};
static const uint8_t ws_guest[12] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[16] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[15] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00
};

using uwrosv2::dobot::ObservationRecord;
using uwrosv2::dobot::DriverEnvelope;
using uwrosv2::dobot::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.is_enable != expected.raw.is_enable) __builtin_trap();
    if (actual.raw.is_connected != expected.raw.is_connected) __builtin_trap();
}

extern "C" void _start(void) UWROSV2_OBS_NOEXCEPT {
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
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
    if (client.version() != uwrosv2::dobot::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::dobot::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[76];
    uint8_t wbuf[80];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(9043073), false, ws_wire, 16, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 12u || memcmp(gbuf, ws_guest, 12) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(9043073), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 16u || memcmp(wbuf, ws_wire, 16) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(9043073), false, ws_bad, 15, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::dobot::DOMAIN_DOF != 6u || uwrosv2::dobot::DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (uwrosv2::dobot::DOBOT_MODE_INIT != INT32_C(1)) __builtin_trap();
    if (uwrosv2::dobot::WIRE_TYPE_COUNT != 294u || uwrosv2::dobot::OFFICIAL_RECORD_COUNT != 294u || uwrosv2::dobot::ROUTE_COUNT != 1206u) __builtin_trap();
    if (uwrosv2::dobot::has_official_record("__wros_nonexistent__") || uwrosv2::dobot::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::dobot::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::dobot::has_route("/amr/state")) __builtin_trap();
    if (!uwrosv2::dobot::has_native_method("DobotDashboard::EnableRobot") || uwrosv2::dobot::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::dobot::has_native_group("dobot_msgs_v4")) __builtin_trap();
    {
        uwrosv2::dobot::DobotDashboardClient sub(client);
        uwrosv2::dobot::DobotDashboardModeCmd cmd = uwrosv2::dobot::DobotDashboardModeCmd::sample();
        uwrosv2::dobot::DobotDashboardModeCmd bad = cmd; bad.dashboard_op_code = INT32_C(99);
        uwrosv2::dobot::DobotDashboardModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.enable_and_clear_error(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::dobot::DobotDashboardModeCmd::decode(w24, sizeof w24, dec) || (dec.dashboard_op_code != cmd.dashboard_op_code || dec.speed_factor_pct != cmd.speed_factor_pct || dec.payload_g != cmd.payload_g || dec.user_frame_idx != cmd.user_frame_idx || dec.clear_alarm_bit != cmd.clear_alarm_bit)) __builtin_trap();
        if (uwrosv2::dobot::DobotDashboardModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::dobot::DobotDashboardModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.enable_and_clear_error(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::dobot::DobotMotionMoveClient sub(client);
        uwrosv2::dobot::DobotMovJServoCmd cmd = uwrosv2::dobot::DobotMovJServoCmd::sample();
        uwrosv2::dobot::DobotMovJServoCmd bad = cmd; bad.motion_cmd_code = INT32_C(40);
        uwrosv2::dobot::DobotMovJServoCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_mov_j_or_servo_j(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::dobot::DobotMovJServoCmd::decode(w24, sizeof w24, dec) || (dec.motion_cmd_code != cmd.motion_cmd_code || dec.axis_index != cmd.axis_index || dec.target_mdeg != cmd.target_mdeg || dec.vel_ratio_pct != cmd.vel_ratio_pct || dec.acc_ratio_pct != cmd.acc_ratio_pct)) __builtin_trap();
        if (uwrosv2::dobot::DobotMovJServoCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::dobot::DobotMovJServoCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_mov_j_or_servo_j(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::dobot::DobotToolIoGripperClient sub(client);
        uwrosv2::dobot::DobotToolIoCmd cmd = uwrosv2::dobot::DobotToolIoCmd::sample();
        uwrosv2::dobot::DobotToolIoCmd bad = cmd; bad.tool_do_idx = INT32_C(128);
        uwrosv2::dobot::DobotToolIoCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_tool_digital_output(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::dobot::DobotToolIoCmd::decode(w24, sizeof w24, dec) || (dec.tool_do_idx != cmd.tool_do_idx || dec.tool_do_state != cmd.tool_do_state || dec.tool_ao_mv != cmd.tool_ao_mv || dec.collision_lvl != cmd.collision_lvl || dec.suction_enable_bit != cmd.suction_enable_bit)) __builtin_trap();
        if (uwrosv2::dobot::DobotToolIoCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::dobot::DobotToolIoCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_tool_digital_output(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::dobot::DobotRealtimeTelemetryClient sub(client);
        uwrosv2::dobot::DobotRealtimeTelemetry cmd = uwrosv2::dobot::DobotRealtimeTelemetry::sample();
        uwrosv2::dobot::DobotRealtimeTelemetry bad = cmd; bad.robot_mode_code = INT32_C(99);
        uwrosv2::dobot::DobotRealtimeTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.read_robot_status_packet(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::dobot::DobotRealtimeTelemetry::decode(w24, sizeof w24, dec) || (dec.robot_mode_code != cmd.robot_mode_code || dec.error_status_flag != cmd.error_status_flag || dec.speed_scaling_pct != cmd.speed_scaling_pct || dec.actual_q_mdeg != cmd.actual_q_mdeg || dec.tool_di_mask != cmd.tool_di_mask)) __builtin_trap();
        if (uwrosv2::dobot::DobotRealtimeTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::dobot::DobotRealtimeTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.read_robot_status_packet(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::dobot::DobotMovJServoCmd b1 = uwrosv2::dobot::DobotMovJServoCmd::sample();
        uwrosv2::dobot::DobotRealtimeTelemetry b3 = uwrosv2::dobot::DobotRealtimeTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::dobot::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::dobot::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::dobot::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::dobot::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::dobot::AgpPage dp0, dp1;
        if (!uwrosv2::dobot::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::dobot::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::dobot::DobotMovJServoCmd d1; uwrosv2::dobot::DobotRealtimeTelemetry d3;
        if (!uwrosv2::dobot::DobotMovJServoCmd::decode(reasm, 24u, d1) || !uwrosv2::dobot::DobotRealtimeTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.motion_cmd_code != b1.motion_cmd_code || d3.robot_mode_code != b3.robot_mode_code) __builtin_trap();
        if (uwrosv2::dobot::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::dobot::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::dobot::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::dobot::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::dobot::mujoco_admit_target_mrad(500) || uwrosv2::dobot::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::dobot::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::dobot::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::dobot::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::dobot::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::dobot::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
