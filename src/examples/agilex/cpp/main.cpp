/*
 * Complete agilex C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/agilex/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[44] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x60, 0x52, 0x40, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x20, 0x48, 0x40,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf8, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[24] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[24] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[23] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::agilex::ObservationRecord;
using uwrosv2::agilex::DriverEnvelope;
using uwrosv2::agilex::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.soc != expected.raw.soc) __builtin_trap();
    if (actual.raw.battery_voltage != expected.raw.battery_voltage) __builtin_trap();
    if (actual.raw.battery_current != expected.raw.battery_current) __builtin_trap();
    if (actual.raw.alarm_status_1 != expected.raw.alarm_status_1) __builtin_trap();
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
    if (client.version() != uwrosv2::agilex::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::agilex::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[88];
    uint8_t wbuf[88];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(330273489), false, ws_wire, 24, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 24u || memcmp(gbuf, ws_guest, 24) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(330273489), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 24u || memcmp(wbuf, ws_wire, 24) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(330273489), false, ws_bad, 23, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::agilex::DOMAIN_DOF != 6u || uwrosv2::agilex::DOMAIN_CONTROL_HZ != 200u) __builtin_trap();
    if (uwrosv2::agilex::AGILEX_CTRL_IDLE != INT32_C(0)) __builtin_trap();
    if (uwrosv2::agilex::WIRE_TYPE_COUNT != 20u || uwrosv2::agilex::OFFICIAL_RECORD_COUNT != 20u || uwrosv2::agilex::ROUTE_COUNT != 89u) __builtin_trap();
    if (uwrosv2::agilex::has_official_record("__wros_nonexistent__") || uwrosv2::agilex::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::agilex::has_official_record("builtin_interfaces/msg/Time")) __builtin_trap();
    if (!uwrosv2::agilex::has_route("/bunker_rc_state")) __builtin_trap();
    if (!uwrosv2::agilex::has_native_method("ScoutBase::Connect") || uwrosv2::agilex::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::agilex::has_native_group("scout_msgs")) __builtin_trap();
    {
        uwrosv2::agilex::AgilexChassisModeClient sub(client);
        uwrosv2::agilex::AgilexChassisModeCmd cmd = uwrosv2::agilex::AgilexChassisModeCmd::sample();
        uwrosv2::agilex::AgilexChassisModeCmd bad = cmd; bad.ctrl_mode_code = INT32_C(42);
        uwrosv2::agilex::AgilexChassisModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.enable_can_control_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::agilex::AgilexChassisModeCmd::decode(w24, sizeof w24, dec) || (dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.park_brake_flag != cmd.park_brake_flag || dec.can_bus_idx != cmd.can_bus_idx || dec.base_state_req != cmd.base_state_req || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::agilex::AgilexChassisModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::agilex::AgilexChassisModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.enable_can_control_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::agilex::AgilexMobilityArmClient sub(client);
        uwrosv2::agilex::AgilexTwistArmCmd cmd = uwrosv2::agilex::AgilexTwistArmCmd::sample();
        uwrosv2::agilex::AgilexTwistArmCmd bad = cmd; bad.drive_mode_code = INT32_C(15);
        uwrosv2::agilex::AgilexTwistArmCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_motion_twist_or_joint(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::agilex::AgilexTwistArmCmd::decode(w24, sizeof w24, dec) || (dec.drive_mode_code != cmd.drive_mode_code || dec.arm_joint_idx != cmd.arm_joint_idx || dec.linear_x_mm_s != cmd.linear_x_mm_s || dec.angular_z_mrad_s != cmd.angular_z_mrad_s || dec.joint_pos_mrad != cmd.joint_pos_mrad)) __builtin_trap();
        if (uwrosv2::agilex::AgilexTwistArmCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::agilex::AgilexTwistArmCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_motion_twist_or_joint(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::agilex::AgilexPiperGripperClient sub(client);
        uwrosv2::agilex::AgilexPiperGripperCmd cmd = uwrosv2::agilex::AgilexPiperGripperCmd::sample();
        uwrosv2::agilex::AgilexPiperGripperCmd bad = cmd; bad.gripper_enable_flag = INT32_C(5);
        uwrosv2::agilex::AgilexPiperGripperCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_gripper_and_lights(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::agilex::AgilexPiperGripperCmd::decode(w24, sizeof w24, dec) || (dec.gripper_enable_flag != cmd.gripper_enable_flag || dec.stroke_um != cmd.stroke_um || dec.effort_mn != cmd.effort_mn || dec.light_mode_code != cmd.light_mode_code || dec.light_pct != cmd.light_pct)) __builtin_trap();
        if (uwrosv2::agilex::AgilexPiperGripperCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::agilex::AgilexPiperGripperCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_gripper_and_lights(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::agilex::AgilexPlatformTelemetryClient sub(client);
        uwrosv2::agilex::AgilexPlatformTelemetry cmd = uwrosv2::agilex::AgilexPlatformTelemetry::sample();
        uwrosv2::agilex::AgilexPlatformTelemetry bad = cmd; bad.ctrl_mode_code = INT32_C(22);
        uwrosv2::agilex::AgilexPlatformTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_bms_and_motion(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::agilex::AgilexPlatformTelemetry::decode(w24, sizeof w24, dec) || (dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.bms_voltage_mv != cmd.bms_voltage_mv || dec.bms_current_ma != cmd.bms_current_ma || dec.meas_vel_mm_s != cmd.meas_vel_mm_s || dec.fault_code_word != cmd.fault_code_word)) __builtin_trap();
        if (uwrosv2::agilex::AgilexPlatformTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::agilex::AgilexPlatformTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_bms_and_motion(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::agilex::AgilexTwistArmCmd b1 = uwrosv2::agilex::AgilexTwistArmCmd::sample();
        uwrosv2::agilex::AgilexPlatformTelemetry b3 = uwrosv2::agilex::AgilexPlatformTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::agilex::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::agilex::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::agilex::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::agilex::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::agilex::AgpPage dp0, dp1;
        if (!uwrosv2::agilex::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::agilex::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::agilex::AgilexTwistArmCmd d1; uwrosv2::agilex::AgilexPlatformTelemetry d3;
        if (!uwrosv2::agilex::AgilexTwistArmCmd::decode(reasm, 24u, d1) || !uwrosv2::agilex::AgilexPlatformTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.drive_mode_code != b1.drive_mode_code || d3.ctrl_mode_code != b3.ctrl_mode_code) __builtin_trap();
        if (uwrosv2::agilex::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::agilex::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::agilex::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::agilex::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::agilex::mujoco_admit_target_mrad(500) || uwrosv2::agilex::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::agilex::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::agilex::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::agilex::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::agilex::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::agilex::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
