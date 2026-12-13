/*
 * Complete clearpath C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/clearpath/robot.h>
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

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_clearpath_observation_t expected = uwrosv2_clearpath_observation_sample();
    uwrosv2_clearpath_observation_t actual;
    if (!uwrosv2_clearpath_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_clearpath_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.state != expected.state) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_clearpath_observation_t sample = uwrosv2_clearpath_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_clearpath_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_clearpath_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_clearpath_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_clearpath_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_clearpath_client_t client = uwrosv2_clearpath_client_init(0u, UINT64_C(0));
    if (uwrosv2_clearpath_client_version() != UWROSV2_CLEARPATH_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_clearpath_client_profile() != UWROSV2_CLEARPATH_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[72];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_clearpath_client_decode_wire(&client, UINT32_C(33557060), 0, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 8u || memcmp(gbuf, ws_guest, 8) != 0) __builtin_trap();
    if (uwrosv2_clearpath_client_encode_wire(&client, UINT32_C(33557060), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (uwrosv2_clearpath_client_decode_wire(&client, UINT32_C(33557060), 0, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_CLEARPATH_DOMAIN_DOF != 4u || UWROSV2_CLEARPATH_DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (UWROSV2_CLEARPATH_CLEARPATH_DOCK_IDLE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_CLEARPATH_WIRE_TYPE_COUNT != 96u || UWROSV2_CLEARPATH_OFFICIAL_RECORD_COUNT != 96u || UWROSV2_CLEARPATH_ROUTE_COUNT != 1240u) __builtin_trap();
    if (uwrosv2_clearpath_has_official_record("__wros_nonexistent__") || uwrosv2_clearpath_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_clearpath_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_clearpath_has_route("/autonomy_api/v1_3/appliance/pallet_pose")) __builtin_trap();
    if (!uwrosv2_clearpath_has_native_method("PlatformController::SetStopStatus") || uwrosv2_clearpath_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_clearpath_has_native_group("clearpath_platform_msgs")) __builtin_trap();
    /* Phase 2: Subsystem ClearpathPlatformModeClient (clearpath_platform_msgs::msg::StopStatus) -> ClearpathPlatformModeCmd */
    {
        uwrosv2_clearpath_clearpath_platform_mode_client_t sub = uwrosv2_clearpath_clearpath_platform_mode_client_init(&client);
        uwrosv2_clearpath_clearpath_platform_mode_cmd_t cmd = uwrosv2_clearpath_clearpath_platform_mode_cmd_sample();
        uwrosv2_clearpath_clearpath_platform_mode_cmd_t bad = cmd; bad.platform_mode_code = INT32_C(44);
        uwrosv2_clearpath_clearpath_platform_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_clearpath_clearpath_platform_mode_cmd_validate(&bad) != 0 || uwrosv2_clearpath_clearpath_platform_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_platform_mode_client_configure_safety_and_drive_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_platform_mode_cmd_validate(&cmd) == 0 || uwrosv2_clearpath_clearpath_platform_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_clearpath_clearpath_platform_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.platform_mode_code != cmd.platform_mode_code || dec.estop_clear_flag != cmd.estop_clear_flag || dec.mcu_enable_mask != cmd.mcu_enable_mask || dec.safety_stop_flag != cmd.safety_stop_flag || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_platform_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_clearpath_clearpath_platform_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_platform_mode_client_configure_safety_and_drive_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem ClearpathDriveMotionClient (geometry_msgs::msg::TwistStamped) -> ClearpathCmdVelDriveCmd */
    {
        uwrosv2_clearpath_clearpath_drive_motion_client_t sub = uwrosv2_clearpath_clearpath_drive_motion_client_init(&client);
        uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_t cmd = uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_sample();
        uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_t bad = cmd; bad.kinematics_mode = INT32_C(20);
        uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_validate(&bad) != 0 || uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_drive_motion_client_publish_velocity_twist(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_validate(&cmd) == 0 || uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_decode(w24, sizeof w24, &dec) || (dec.kinematics_mode != cmd.kinematics_mode || dec.wheel_mask != cmd.wheel_mask || dec.vx_mm_s != cmd.vx_mm_s || dec.vy_mm_s != cmd.vy_mm_s || dec.wz_mrad_s != cmd.wz_mrad_s)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_drive_motion_client_publish_velocity_twist(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem ClearpathDockLightingClient (clearpath_platform_msgs::msg::Lights) -> ClearpathDockLightCmd */
    {
        uwrosv2_clearpath_clearpath_dock_lighting_client_t sub = uwrosv2_clearpath_clearpath_dock_lighting_client_init(&client);
        uwrosv2_clearpath_clearpath_dock_light_cmd_t cmd = uwrosv2_clearpath_clearpath_dock_light_cmd_sample();
        uwrosv2_clearpath_clearpath_dock_light_cmd_t bad = cmd; bad.dock_action_code = INT32_C(30);
        uwrosv2_clearpath_clearpath_dock_light_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_clearpath_clearpath_dock_light_cmd_validate(&bad) != 0 || uwrosv2_clearpath_clearpath_dock_light_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_dock_lighting_client_trigger_dock_and_lights(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_dock_light_cmd_validate(&cmd) == 0 || uwrosv2_clearpath_clearpath_dock_light_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_clearpath_clearpath_dock_light_cmd_decode(w24, sizeof w24, &dec) || (dec.dock_action_code != cmd.dock_action_code || dec.light_pattern_code != cmd.light_pattern_code || dec.red_lvl != cmd.red_lvl || dec.green_lvl != cmd.green_lvl || dec.blue_lvl != cmd.blue_lvl)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_dock_light_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_clearpath_clearpath_dock_light_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_dock_lighting_client_trigger_dock_and_lights(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem ClearpathBmsTelemetryClient (clearpath_dock_msgs::msg::DockState) -> ClearpathBmsTelemetry */
    {
        uwrosv2_clearpath_clearpath_bms_telemetry_client_t sub = uwrosv2_clearpath_clearpath_bms_telemetry_client_init(&client);
        uwrosv2_clearpath_clearpath_bms_telemetry_t cmd = uwrosv2_clearpath_clearpath_bms_telemetry_sample();
        uwrosv2_clearpath_clearpath_bms_telemetry_t bad = cmd; bad.dock_state_code = INT32_C(77);
        uwrosv2_clearpath_clearpath_bms_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_clearpath_clearpath_bms_telemetry_validate(&bad) != 0 || uwrosv2_clearpath_clearpath_bms_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_bms_telemetry_client_decode_dock_and_battery(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_bms_telemetry_validate(&cmd) == 0 || uwrosv2_clearpath_clearpath_bms_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_clearpath_clearpath_bms_telemetry_decode(w24, sizeof w24, &dec) || (dec.dock_state_code != cmd.dock_state_code || dec.bms_soc_pct != cmd.bms_soc_pct || dec.pack_voltage_mv != cmd.pack_voltage_mv || dec.meas_vx_mm_s != cmd.meas_vx_mm_s || dec.stop_engaged_flag != cmd.stop_engaged_flag)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_bms_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_clearpath_clearpath_bms_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_bms_telemetry_client_decode_dock_and_battery(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_t b1 = uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_sample();
        uwrosv2_clearpath_clearpath_bms_telemetry_t b3 = uwrosv2_clearpath_clearpath_bms_telemetry_sample();
        if (uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_clearpath_clearpath_bms_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_clearpath_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_clearpath_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_clearpath_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_clearpath_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_clearpath_agp_page_t dp0, dp1;
        if (!uwrosv2_clearpath_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_clearpath_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_t d1; uwrosv2_clearpath_clearpath_bms_telemetry_t d3;
        if (!uwrosv2_clearpath_clearpath_cmd_vel_drive_cmd_decode(reasm, 24u, &d1) || !uwrosv2_clearpath_clearpath_bms_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.kinematics_mode != b1.kinematics_mode || d3.dock_state_code != b3.dock_state_code) __builtin_trap();
        if (uwrosv2_clearpath_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_clearpath_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_CLEARPATH_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_CLEARPATH_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_clearpath_mujoco_admit_target_mrad(500) || uwrosv2_clearpath_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_clearpath_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_clearpath_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_clearpath_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_clearpath_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_clearpath_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_clearpath_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
