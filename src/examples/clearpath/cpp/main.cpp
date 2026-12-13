/*
 * Complete clearpath C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/clearpath/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[1] = {
    0x03
};
static const uint8_t ws_guest[8] = {
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[12] = {
    0x00, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[11] = {
    0x00, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::clearpath::ObservationRecord;
using uwrosv2::clearpath::DriverEnvelope;
using uwrosv2::clearpath::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.state != expected.raw.state) __builtin_trap();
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
    if (client.version() != uwrosv2::clearpath::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::clearpath::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[72];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(33557060), false, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 8u || memcmp(gbuf, ws_guest, 8) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(33557060), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(33557060), false, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::clearpath::DOMAIN_DOF != 4u || uwrosv2::clearpath::DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (uwrosv2::clearpath::CLEARPATH_DOCK_IDLE != INT32_C(0)) __builtin_trap();
    if (uwrosv2::clearpath::WIRE_TYPE_COUNT != 96u || uwrosv2::clearpath::OFFICIAL_RECORD_COUNT != 96u || uwrosv2::clearpath::ROUTE_COUNT != 1240u) __builtin_trap();
    if (uwrosv2::clearpath::has_official_record("__wros_nonexistent__") || uwrosv2::clearpath::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::clearpath::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::clearpath::has_route("/autonomy_api/v1_3/appliance/pallet_pose")) __builtin_trap();
    if (!uwrosv2::clearpath::has_native_method("PlatformController::SetStopStatus") || uwrosv2::clearpath::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::clearpath::has_native_group("clearpath_platform_msgs")) __builtin_trap();
    {
        uwrosv2::clearpath::ClearpathPlatformModeClient sub(client);
        uwrosv2::clearpath::ClearpathPlatformModeCmd cmd = uwrosv2::clearpath::ClearpathPlatformModeCmd::sample();
        uwrosv2::clearpath::ClearpathPlatformModeCmd bad = cmd; bad.platform_mode_code = INT32_C(44);
        uwrosv2::clearpath::ClearpathPlatformModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.configure_safety_and_drive_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::clearpath::ClearpathPlatformModeCmd::decode(w24, sizeof w24, dec) || (dec.platform_mode_code != cmd.platform_mode_code || dec.estop_clear_flag != cmd.estop_clear_flag || dec.mcu_enable_mask != cmd.mcu_enable_mask || dec.safety_stop_flag != cmd.safety_stop_flag || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::clearpath::ClearpathPlatformModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::clearpath::ClearpathPlatformModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.configure_safety_and_drive_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::clearpath::ClearpathDriveMotionClient sub(client);
        uwrosv2::clearpath::ClearpathCmdVelDriveCmd cmd = uwrosv2::clearpath::ClearpathCmdVelDriveCmd::sample();
        uwrosv2::clearpath::ClearpathCmdVelDriveCmd bad = cmd; bad.kinematics_mode = INT32_C(20);
        uwrosv2::clearpath::ClearpathCmdVelDriveCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.publish_velocity_twist(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::clearpath::ClearpathCmdVelDriveCmd::decode(w24, sizeof w24, dec) || (dec.kinematics_mode != cmd.kinematics_mode || dec.wheel_mask != cmd.wheel_mask || dec.vx_mm_s != cmd.vx_mm_s || dec.vy_mm_s != cmd.vy_mm_s || dec.wz_mrad_s != cmd.wz_mrad_s)) __builtin_trap();
        if (uwrosv2::clearpath::ClearpathCmdVelDriveCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::clearpath::ClearpathCmdVelDriveCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.publish_velocity_twist(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::clearpath::ClearpathDockLightingClient sub(client);
        uwrosv2::clearpath::ClearpathDockLightCmd cmd = uwrosv2::clearpath::ClearpathDockLightCmd::sample();
        uwrosv2::clearpath::ClearpathDockLightCmd bad = cmd; bad.dock_action_code = INT32_C(30);
        uwrosv2::clearpath::ClearpathDockLightCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.trigger_dock_and_lights(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::clearpath::ClearpathDockLightCmd::decode(w24, sizeof w24, dec) || (dec.dock_action_code != cmd.dock_action_code || dec.light_pattern_code != cmd.light_pattern_code || dec.red_lvl != cmd.red_lvl || dec.green_lvl != cmd.green_lvl || dec.blue_lvl != cmd.blue_lvl)) __builtin_trap();
        if (uwrosv2::clearpath::ClearpathDockLightCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::clearpath::ClearpathDockLightCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.trigger_dock_and_lights(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::clearpath::ClearpathBmsTelemetryClient sub(client);
        uwrosv2::clearpath::ClearpathBmsTelemetry cmd = uwrosv2::clearpath::ClearpathBmsTelemetry::sample();
        uwrosv2::clearpath::ClearpathBmsTelemetry bad = cmd; bad.dock_state_code = INT32_C(77);
        uwrosv2::clearpath::ClearpathBmsTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_dock_and_battery(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::clearpath::ClearpathBmsTelemetry::decode(w24, sizeof w24, dec) || (dec.dock_state_code != cmd.dock_state_code || dec.bms_soc_pct != cmd.bms_soc_pct || dec.pack_voltage_mv != cmd.pack_voltage_mv || dec.meas_vx_mm_s != cmd.meas_vx_mm_s || dec.stop_engaged_flag != cmd.stop_engaged_flag)) __builtin_trap();
        if (uwrosv2::clearpath::ClearpathBmsTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::clearpath::ClearpathBmsTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_dock_and_battery(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::clearpath::ClearpathCmdVelDriveCmd b1 = uwrosv2::clearpath::ClearpathCmdVelDriveCmd::sample();
        uwrosv2::clearpath::ClearpathBmsTelemetry b3 = uwrosv2::clearpath::ClearpathBmsTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::clearpath::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::clearpath::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::clearpath::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::clearpath::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::clearpath::AgpPage dp0, dp1;
        if (!uwrosv2::clearpath::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::clearpath::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::clearpath::ClearpathCmdVelDriveCmd d1; uwrosv2::clearpath::ClearpathBmsTelemetry d3;
        if (!uwrosv2::clearpath::ClearpathCmdVelDriveCmd::decode(reasm, 24u, d1) || !uwrosv2::clearpath::ClearpathBmsTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.kinematics_mode != b1.kinematics_mode || d3.dock_state_code != b3.dock_state_code) __builtin_trap();
        if (uwrosv2::clearpath::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::clearpath::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::clearpath::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::clearpath::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::clearpath::mujoco_admit_target_mrad(500) || uwrosv2::clearpath::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::clearpath::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::clearpath::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::clearpath::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::clearpath::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::clearpath::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
