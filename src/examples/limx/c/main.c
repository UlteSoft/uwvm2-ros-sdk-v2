/*
 * Complete limx C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/limx/robot.h>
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

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_limx_observation_t expected = uwrosv2_limx_observation_sample();
    uwrosv2_limx_observation_t actual;
    if (!uwrosv2_limx_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_limx_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.estimate_height != expected.estimate_height) __builtin_trap();
    if (actual.header_seq != expected.header_seq) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_limx_observation_t sample = uwrosv2_limx_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_limx_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_limx_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_limx_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_limx_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_limx_client_t client = uwrosv2_limx_client_init(0u, UINT64_C(0));
    if (uwrosv2_limx_client_version() != UWROSV2_LIMX_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_limx_client_profile() != UWROSV2_LIMX_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[97];
    uint8_t wbuf[97];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_limx_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 33, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 33u || memcmp(gbuf, ws_guest, 33) != 0) __builtin_trap();
    if (uwrosv2_limx_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 33u || memcmp(wbuf, ws_wire, 33) != 0) __builtin_trap();
    if (uwrosv2_limx_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 32, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_LIMX_DOMAIN_DOF != 12u || UWROSV2_LIMX_DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (UWROSV2_LIMX_LIMX_MODE_IDLE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_LIMX_WIRE_TYPE_COUNT != 1u || UWROSV2_LIMX_OFFICIAL_RECORD_COUNT != 18u || UWROSV2_LIMX_ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2_limx_has_official_record("__wros_nonexistent__") || uwrosv2_limx_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_limx_has_official_record("limxsdk::msg::perception_msgs::HeightEstimateResult")) __builtin_trap();
    if (!uwrosv2_limx_has_route("/limx/read")) __builtin_trap();
    if (!uwrosv2_limx_has_native_method("PointFoot::getInstance") || uwrosv2_limx_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_limx_has_native_group("limxsdk")) __builtin_trap();
    /* Phase 2: Subsystem LimxStandLifecycleClient (limxsdk::PointFoot::subscribeRobotCmd / switchMode) -> LimxLocomotionModeCmd */
    {
        uwrosv2_limx_limx_stand_lifecycle_client_t sub = uwrosv2_limx_limx_stand_lifecycle_client_init(&client);
        uwrosv2_limx_limx_locomotion_mode_cmd_t cmd = uwrosv2_limx_limx_locomotion_mode_cmd_sample();
        uwrosv2_limx_limx_locomotion_mode_cmd_t bad = cmd; bad.loco_mode_code = INT32_C(88);
        uwrosv2_limx_limx_locomotion_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_limx_limx_locomotion_mode_cmd_validate(&bad) != 0 || uwrosv2_limx_limx_locomotion_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_limx_limx_stand_lifecycle_client_switch_locomotion_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_limx_limx_locomotion_mode_cmd_validate(&cmd) == 0 || uwrosv2_limx_limx_locomotion_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_limx_limx_locomotion_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.loco_mode_code != cmd.loco_mode_code || dec.percept_mode_code != cmd.percept_mode_code || dec.motor_enable_bit != cmd.motor_enable_bit || dec.stand_height_mm != cmd.stand_height_mm || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_limx_limx_locomotion_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_limx_limx_locomotion_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_limx_limx_stand_lifecycle_client_switch_locomotion_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem LimxLowLevelMotorClient (limxsdk::PointFoot::publishRobotCmd) -> LimxPointFootMotorCmd */
    {
        uwrosv2_limx_limx_low_level_motor_client_t sub = uwrosv2_limx_limx_low_level_motor_client_init(&client);
        uwrosv2_limx_limx_point_foot_motor_cmd_t cmd = uwrosv2_limx_limx_point_foot_motor_cmd_sample();
        uwrosv2_limx_limx_point_foot_motor_cmd_t bad = cmd; bad.leg_slot_idx = INT32_C(8);
        uwrosv2_limx_limx_point_foot_motor_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_limx_limx_point_foot_motor_cmd_validate(&bad) != 0 || uwrosv2_limx_limx_point_foot_motor_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_limx_limx_low_level_motor_client_publish_robot_cmd(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_limx_limx_point_foot_motor_cmd_validate(&cmd) == 0 || uwrosv2_limx_limx_point_foot_motor_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_limx_limx_point_foot_motor_cmd_decode(w24, sizeof w24, &dec) || (dec.leg_slot_idx != cmd.leg_slot_idx || dec.motor_idx != cmd.motor_idx || dec.q_des_mrad != cmd.q_des_mrad || dec.dq_des_mrad_s != cmd.dq_des_mrad_s || dec.tau_ff_mnm != cmd.tau_ff_mnm)) __builtin_trap();
        if (uwrosv2_limx_limx_point_foot_motor_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_limx_limx_point_foot_motor_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_limx_limx_low_level_motor_client_publish_robot_cmd(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem LimxImuCalibrationClient (limxsdk::msg::perception_msgs::HeightEstimateCmd) -> LimxSensorCalibCmd */
    {
        uwrosv2_limx_limx_imu_calibration_client_t sub = uwrosv2_limx_limx_imu_calibration_client_init(&client);
        uwrosv2_limx_limx_sensor_calib_cmd_t cmd = uwrosv2_limx_limx_sensor_calib_cmd_sample();
        uwrosv2_limx_limx_sensor_calib_cmd_t bad = cmd; bad.calib_action_code = INT32_C(25);
        uwrosv2_limx_limx_sensor_calib_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_limx_limx_sensor_calib_cmd_validate(&bad) != 0 || uwrosv2_limx_limx_sensor_calib_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_limx_limx_imu_calibration_client_trigger_perception_and_calib(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_limx_limx_sensor_calib_cmd_validate(&cmd) == 0 || uwrosv2_limx_limx_sensor_calib_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_limx_limx_sensor_calib_cmd_decode(w24, sizeof w24, &dec) || (dec.calib_action_code != cmd.calib_action_code || dec.height_grid_hz != cmd.height_grid_hz || dec.imu_rate_hz != cmd.imu_rate_hz || dec.frame_width_cells != cmd.frame_width_cells || dec.diag_verbose_bit != cmd.diag_verbose_bit)) __builtin_trap();
        if (uwrosv2_limx_limx_sensor_calib_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_limx_limx_sensor_calib_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_limx_limx_imu_calibration_client_trigger_perception_and_calib(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem LimxDiagnosticTelemetryClient (limxsdk::msg::perception_msgs::HeightEstimateResult) -> LimxDiagnosticTelemetry */
    {
        uwrosv2_limx_limx_diagnostic_telemetry_client_t sub = uwrosv2_limx_limx_diagnostic_telemetry_client_init(&client);
        uwrosv2_limx_limx_diagnostic_telemetry_t cmd = uwrosv2_limx_limx_diagnostic_telemetry_sample();
        uwrosv2_limx_limx_diagnostic_telemetry_t bad = cmd; bad.loco_mode_code = INT32_C(77);
        uwrosv2_limx_limx_diagnostic_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_limx_limx_diagnostic_telemetry_validate(&bad) != 0 || uwrosv2_limx_limx_diagnostic_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_limx_limx_diagnostic_telemetry_client_decode_height_and_diag(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_limx_limx_diagnostic_telemetry_validate(&cmd) == 0 || uwrosv2_limx_limx_diagnostic_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_limx_limx_diagnostic_telemetry_decode(w24, sizeof w24, &dec) || (dec.loco_mode_code != cmd.loco_mode_code || dec.est_height_mm != cmd.est_height_mm || dec.imu_pitch_mrad != cmd.imu_pitch_mrad || dec.batt_voltage_mv != cmd.batt_voltage_mv || dec.diag_fault_mask != cmd.diag_fault_mask)) __builtin_trap();
        if (uwrosv2_limx_limx_diagnostic_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_limx_limx_diagnostic_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_limx_limx_diagnostic_telemetry_client_decode_height_and_diag(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_limx_limx_point_foot_motor_cmd_t b1 = uwrosv2_limx_limx_point_foot_motor_cmd_sample();
        uwrosv2_limx_limx_diagnostic_telemetry_t b3 = uwrosv2_limx_limx_diagnostic_telemetry_sample();
        if (uwrosv2_limx_limx_point_foot_motor_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_limx_limx_diagnostic_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_limx_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_limx_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_limx_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_limx_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_limx_agp_page_t dp0, dp1;
        if (!uwrosv2_limx_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_limx_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_limx_limx_point_foot_motor_cmd_t d1; uwrosv2_limx_limx_diagnostic_telemetry_t d3;
        if (!uwrosv2_limx_limx_point_foot_motor_cmd_decode(reasm, 24u, &d1) || !uwrosv2_limx_limx_diagnostic_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.leg_slot_idx != b1.leg_slot_idx || d3.loco_mode_code != b3.loco_mode_code) __builtin_trap();
        if (uwrosv2_limx_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_limx_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_LIMX_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_LIMX_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_limx_mujoco_admit_target_mrad(500) || uwrosv2_limx_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_limx_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_limx_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_limx_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_limx_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_limx_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_limx_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
