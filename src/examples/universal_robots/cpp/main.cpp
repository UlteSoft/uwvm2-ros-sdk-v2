/*
 * Complete universal_robots C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/universal_robots/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[5] = {
    0x00, 0x01, 0x00, 0x00, 0x03
};
static const uint8_t sample_be[5] = {
    0x00, 0x00, 0x00, 0x00, 0x03
};
static const uint8_t ws_guest[1] = {
    0x03
};
static const uint8_t ws_wire[5] = {
    0x00, 0x01, 0x00, 0x00, 0x03
};
static const uint8_t ws_bad[4] = {
    0x00, 0x01, 0x00, 0x00
};

using uwrosv2::universal_robots::ObservationRecord;
using uwrosv2::universal_robots::DriverEnvelope;
using uwrosv2::universal_robots::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.status != expected.raw.status) __builtin_trap();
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
    if (client.version() != uwrosv2::universal_robots::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::universal_robots::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[65];
    uint8_t wbuf[69];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 5, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 1u || memcmp(gbuf, ws_guest, 1) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 5u || memcmp(wbuf, ws_wire, 5) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 4, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::universal_robots::DOMAIN_DOF != 6u || uwrosv2::universal_robots::DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (uwrosv2::universal_robots::UR_MODE_POWER_OFF != INT32_C(3)) __builtin_trap();
    if (uwrosv2::universal_robots::WIRE_TYPE_COUNT != 3u || uwrosv2::universal_robots::OFFICIAL_RECORD_COUNT != 96u || uwrosv2::universal_robots::ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2::universal_robots::has_official_record("__wros_nonexistent__") || uwrosv2::universal_robots::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::universal_robots::has_official_record("ur_dashboard_msgs/msg/OperationalMode")) __builtin_trap();
    if (!uwrosv2::universal_robots::has_route("/universal_robots/read")) __builtin_trap();
    if (!uwrosv2::universal_robots::has_native_method("RTDEControlInterface::moveJ") || uwrosv2::universal_robots::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::universal_robots::has_native_group("ur_dashboard_msgs")) __builtin_trap();
    {
        uwrosv2::universal_robots::UrDashboardClient sub(client);
        uwrosv2::universal_robots::UrDashboardModeCmd cmd = uwrosv2::universal_robots::UrDashboardModeCmd::sample();
        uwrosv2::universal_robots::UrDashboardModeCmd bad = cmd; bad.dashboard_op_code = INT32_C(77);
        uwrosv2::universal_robots::UrDashboardModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.power_on_and_release_brakes(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::universal_robots::UrDashboardModeCmd::decode(w24, sizeof w24, dec) || (dec.dashboard_op_code != cmd.dashboard_op_code || dec.robot_mode_target != cmd.robot_mode_target || dec.safety_reset_bit != cmd.safety_reset_bit || dec.program_slot_id != cmd.program_slot_id || dec.speed_slider_pct != cmd.speed_slider_pct)) __builtin_trap();
        if (uwrosv2::universal_robots::UrDashboardModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::universal_robots::UrDashboardModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.power_on_and_release_brakes(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::universal_robots::UrRtdeControlClient sub(client);
        uwrosv2::universal_robots::UrRtdeServoJCmd cmd = uwrosv2::universal_robots::UrRtdeServoJCmd::sample();
        uwrosv2::universal_robots::UrRtdeServoJCmd bad = cmd; bad.axis_index = INT32_C(12);
        uwrosv2::universal_robots::UrRtdeServoJCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_rtde_servo_j(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::universal_robots::UrRtdeServoJCmd::decode(w24, sizeof w24, dec) || (dec.axis_index != cmd.axis_index || dec.q_des_mrad != cmd.q_des_mrad || dec.dq_des_mrad_s != cmd.dq_des_mrad_s || dec.lookahead_ms != cmd.lookahead_ms || dec.gain_p != cmd.gain_p)) __builtin_trap();
        if (uwrosv2::universal_robots::UrRtdeServoJCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::universal_robots::UrRtdeServoJCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_rtde_servo_j(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::universal_robots::UrToolIoClient sub(client);
        uwrosv2::universal_robots::UrToolIoPayloadCmd cmd = uwrosv2::universal_robots::UrToolIoPayloadCmd::sample();
        uwrosv2::universal_robots::UrToolIoPayloadCmd bad = cmd; bad.tool_voltage_v = INT32_C(60);
        uwrosv2::universal_robots::UrToolIoPayloadCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_tool_voltage_and_payload(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::universal_robots::UrToolIoPayloadCmd::decode(w24, sizeof w24, dec) || (dec.tool_voltage_v != cmd.tool_voltage_v || dec.dout_pin_idx != cmd.dout_pin_idx || dec.dout_level_bit != cmd.dout_level_bit || dec.payload_mass_g != cmd.payload_mass_g || dec.aout_permille != cmd.aout_permille)) __builtin_trap();
        if (uwrosv2::universal_robots::UrToolIoPayloadCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::universal_robots::UrToolIoPayloadCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_tool_voltage_and_payload(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::universal_robots::UrRtdeReceiveClient sub(client);
        uwrosv2::universal_robots::UrRtdeReceiveTelemetry cmd = uwrosv2::universal_robots::UrRtdeReceiveTelemetry::sample();
        uwrosv2::universal_robots::UrRtdeReceiveTelemetry bad = cmd; bad.robot_mode_code = INT32_C(99);
        uwrosv2::universal_robots::UrRtdeReceiveTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.read_rtde_and_safety_status(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::universal_robots::UrRtdeReceiveTelemetry::decode(w24, sizeof w24, dec) || (dec.robot_mode_code != cmd.robot_mode_code || dec.safety_mode_code != cmd.safety_mode_code || dec.program_running != cmd.program_running || dec.actual_q_mrad != cmd.actual_q_mrad || dec.speed_scaling_pct != cmd.speed_scaling_pct)) __builtin_trap();
        if (uwrosv2::universal_robots::UrRtdeReceiveTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::universal_robots::UrRtdeReceiveTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.read_rtde_and_safety_status(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::universal_robots::UrRtdeServoJCmd b1 = uwrosv2::universal_robots::UrRtdeServoJCmd::sample();
        uwrosv2::universal_robots::UrRtdeReceiveTelemetry b3 = uwrosv2::universal_robots::UrRtdeReceiveTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::universal_robots::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::universal_robots::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::universal_robots::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::universal_robots::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::universal_robots::AgpPage dp0, dp1;
        if (!uwrosv2::universal_robots::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::universal_robots::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::universal_robots::UrRtdeServoJCmd d1; uwrosv2::universal_robots::UrRtdeReceiveTelemetry d3;
        if (!uwrosv2::universal_robots::UrRtdeServoJCmd::decode(reasm, 24u, d1) || !uwrosv2::universal_robots::UrRtdeReceiveTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.axis_index != b1.axis_index || d3.robot_mode_code != b3.robot_mode_code) __builtin_trap();
        if (uwrosv2::universal_robots::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::universal_robots::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::universal_robots::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::universal_robots::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::universal_robots::mujoco_admit_target_mrad(500) || uwrosv2::universal_robots::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::universal_robots::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::universal_robots::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::universal_robots::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::universal_robots::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::universal_robots::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
