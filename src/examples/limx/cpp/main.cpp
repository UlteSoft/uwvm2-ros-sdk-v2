/*
 * Complete limx C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/limx/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[38] = {
    0x0c, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xe4, 0x3f, 0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61,
    0x6d, 0x65
};
static const uint8_t ws_guest[33] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6d, 0x61, 0x70, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x6f, 0x6b
};
static const uint8_t ws_wire[33] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6d, 0x61, 0x70, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x6f, 0x6b
};
static const uint8_t ws_bad[32] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6d, 0x61, 0x70, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x6f
};

using uwrosv2::limx::ObservationRecord;
using uwrosv2::limx::DriverEnvelope;
using uwrosv2::limx::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.estimate_height != expected.raw.estimate_height) __builtin_trap();
    if (actual.raw.header_seq != expected.raw.header_seq) __builtin_trap();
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
    if (client.version() != uwrosv2::limx::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::limx::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[97];
    uint8_t wbuf[97];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 33, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 33u || memcmp(gbuf, ws_guest, 33) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 33u || memcmp(wbuf, ws_wire, 33) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 32, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::limx::DOMAIN_DOF != 12u || uwrosv2::limx::DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (uwrosv2::limx::LIMX_MODE_IDLE != INT32_C(0)) __builtin_trap();
    if (uwrosv2::limx::WIRE_TYPE_COUNT != 1u || uwrosv2::limx::OFFICIAL_RECORD_COUNT != 18u || uwrosv2::limx::ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2::limx::has_official_record("__wros_nonexistent__") || uwrosv2::limx::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::limx::has_official_record("limxsdk::msg::perception_msgs::HeightEstimateResult")) __builtin_trap();
    if (!uwrosv2::limx::has_route("/limx/read")) __builtin_trap();
    if (!uwrosv2::limx::has_native_method("PointFoot::getInstance") || uwrosv2::limx::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::limx::has_native_group("limxsdk")) __builtin_trap();
    {
        uwrosv2::limx::LimxStandLifecycleClient sub(client);
        uwrosv2::limx::LimxLocomotionModeCmd cmd = uwrosv2::limx::LimxLocomotionModeCmd::sample();
        uwrosv2::limx::LimxLocomotionModeCmd bad = cmd; bad.loco_mode_code = INT32_C(88);
        uwrosv2::limx::LimxLocomotionModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.switch_locomotion_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::limx::LimxLocomotionModeCmd::decode(w24, sizeof w24, dec) || (dec.loco_mode_code != cmd.loco_mode_code || dec.percept_mode_code != cmd.percept_mode_code || dec.motor_enable_bit != cmd.motor_enable_bit || dec.stand_height_mm != cmd.stand_height_mm || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::limx::LimxLocomotionModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::limx::LimxLocomotionModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.switch_locomotion_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::limx::LimxLowLevelMotorClient sub(client);
        uwrosv2::limx::LimxPointFootMotorCmd cmd = uwrosv2::limx::LimxPointFootMotorCmd::sample();
        uwrosv2::limx::LimxPointFootMotorCmd bad = cmd; bad.leg_slot_idx = INT32_C(8);
        uwrosv2::limx::LimxPointFootMotorCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.publish_robot_cmd(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::limx::LimxPointFootMotorCmd::decode(w24, sizeof w24, dec) || (dec.leg_slot_idx != cmd.leg_slot_idx || dec.motor_idx != cmd.motor_idx || dec.q_des_mrad != cmd.q_des_mrad || dec.dq_des_mrad_s != cmd.dq_des_mrad_s || dec.tau_ff_mnm != cmd.tau_ff_mnm)) __builtin_trap();
        if (uwrosv2::limx::LimxPointFootMotorCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::limx::LimxPointFootMotorCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.publish_robot_cmd(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::limx::LimxImuCalibrationClient sub(client);
        uwrosv2::limx::LimxSensorCalibCmd cmd = uwrosv2::limx::LimxSensorCalibCmd::sample();
        uwrosv2::limx::LimxSensorCalibCmd bad = cmd; bad.calib_action_code = INT32_C(25);
        uwrosv2::limx::LimxSensorCalibCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.trigger_perception_and_calib(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::limx::LimxSensorCalibCmd::decode(w24, sizeof w24, dec) || (dec.calib_action_code != cmd.calib_action_code || dec.height_grid_hz != cmd.height_grid_hz || dec.imu_rate_hz != cmd.imu_rate_hz || dec.frame_width_cells != cmd.frame_width_cells || dec.diag_verbose_bit != cmd.diag_verbose_bit)) __builtin_trap();
        if (uwrosv2::limx::LimxSensorCalibCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::limx::LimxSensorCalibCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.trigger_perception_and_calib(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::limx::LimxDiagnosticTelemetryClient sub(client);
        uwrosv2::limx::LimxDiagnosticTelemetry cmd = uwrosv2::limx::LimxDiagnosticTelemetry::sample();
        uwrosv2::limx::LimxDiagnosticTelemetry bad = cmd; bad.loco_mode_code = INT32_C(77);
        uwrosv2::limx::LimxDiagnosticTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_height_and_diag(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::limx::LimxDiagnosticTelemetry::decode(w24, sizeof w24, dec) || (dec.loco_mode_code != cmd.loco_mode_code || dec.est_height_mm != cmd.est_height_mm || dec.imu_pitch_mrad != cmd.imu_pitch_mrad || dec.batt_voltage_mv != cmd.batt_voltage_mv || dec.diag_fault_mask != cmd.diag_fault_mask)) __builtin_trap();
        if (uwrosv2::limx::LimxDiagnosticTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::limx::LimxDiagnosticTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_height_and_diag(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::limx::LimxPointFootMotorCmd b1 = uwrosv2::limx::LimxPointFootMotorCmd::sample();
        uwrosv2::limx::LimxDiagnosticTelemetry b3 = uwrosv2::limx::LimxDiagnosticTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::limx::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::limx::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::limx::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::limx::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::limx::AgpPage dp0, dp1;
        if (!uwrosv2::limx::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::limx::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::limx::LimxPointFootMotorCmd d1; uwrosv2::limx::LimxDiagnosticTelemetry d3;
        if (!uwrosv2::limx::LimxPointFootMotorCmd::decode(reasm, 24u, d1) || !uwrosv2::limx::LimxDiagnosticTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.leg_slot_idx != b1.leg_slot_idx || d3.loco_mode_code != b3.loco_mode_code) __builtin_trap();
        if (uwrosv2::limx::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::limx::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::limx::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::limx::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::limx::mujoco_admit_target_mrad(500) || uwrosv2::limx::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::limx::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::limx::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::limx::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::limx::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::limx::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
