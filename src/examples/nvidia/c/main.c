/*
 * Complete nvidia C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/nvidia/robot.h>
#include <string.h>

static const uint8_t sample_frame[44] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x78, 0x56, 0x34, 0x12, 0xb1, 0xcb, 0x74, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};
static const uint8_t sample_be[44] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x12, 0x34, 0x56, 0x78, 0x00, 0x74, 0xcb, 0xb1, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x05
};
static const uint8_t ws_guest[33] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00,
    0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[44] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[43] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_nvidia_observation_t expected = uwrosv2_nvidia_observation_sample();
    uwrosv2_nvidia_observation_t actual;
    if (!uwrosv2_nvidia_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_nvidia_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.left_ticks != expected.left_ticks) __builtin_trap();
    if (actual.right_ticks != expected.right_ticks) __builtin_trap();
    if (actual.encoder_timestamp != expected.encoder_timestamp) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_nvidia_observation_t sample = uwrosv2_nvidia_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_nvidia_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_nvidia_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_nvidia_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_nvidia_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_nvidia_client_t client = uwrosv2_nvidia_client_init(0u, UINT64_C(0));
    if (uwrosv2_nvidia_client_version() != UWROSV2_NVIDIA_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_nvidia_client_profile() != UWROSV2_NVIDIA_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[97];
    uint8_t wbuf[108];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_nvidia_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 44, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 33u || memcmp(gbuf, ws_guest, 33) != 0) __builtin_trap();
    if (uwrosv2_nvidia_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 44u || memcmp(wbuf, ws_wire, 44) != 0) __builtin_trap();
    if (uwrosv2_nvidia_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 43, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_NVIDIA_DOMAIN_DOF != 4u || UWROSV2_NVIDIA_DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (UWROSV2_NVIDIA_NOVA_STATE_UNCONFIGURED != INT32_C(1)) __builtin_trap();
    if (UWROSV2_NVIDIA_WIRE_TYPE_COUNT != 1u || UWROSV2_NVIDIA_OFFICIAL_RECORD_COUNT != 19u || UWROSV2_NVIDIA_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_nvidia_has_official_record("__wros_nonexistent__") || uwrosv2_nvidia_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_nvidia_has_official_record("isaac_ros_nova_interfaces/EncoderTicks")) __builtin_trap();
    if (!uwrosv2_nvidia_has_route("/nvidia/read")) __builtin_trap();
    if (!uwrosv2_nvidia_has_native_method("NovaNode::OnConfigure") || uwrosv2_nvidia_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_nvidia_has_native_group("isaac_ros_nova_interfaces")) __builtin_trap();
    /* Phase 2: Subsystem NovaSystemLifecycleClient (nova_preflight_checker / isaac_ros_nova) -> NovaLifecycleModeCmd */
    {
        uwrosv2_nvidia_nova_system_lifecycle_client_t sub = uwrosv2_nvidia_nova_system_lifecycle_client_init(&client);
        uwrosv2_nvidia_nova_lifecycle_mode_cmd_t cmd = uwrosv2_nvidia_nova_lifecycle_mode_cmd_sample();
        uwrosv2_nvidia_nova_lifecycle_mode_cmd_t bad = cmd; bad.lifecycle_req_code = INT32_C(99);
        uwrosv2_nvidia_nova_lifecycle_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_nova_lifecycle_mode_cmd_validate(&bad) != 0 || uwrosv2_nvidia_nova_lifecycle_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_nova_system_lifecycle_client_activate_nova_manager(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_nova_lifecycle_mode_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_nova_lifecycle_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_nova_lifecycle_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.lifecycle_req_code != cmd.lifecycle_req_code || dec.nav_mode_code != cmd.nav_mode_code || dec.rmp_drive_enable != cmd.rmp_drive_enable || dec.sensor_rig_mask != cmd.sensor_rig_mask || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_nvidia_nova_lifecycle_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_nova_lifecycle_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_nova_system_lifecycle_client_activate_nova_manager(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem NovaOdometryNavClient (isaac_ros_segway_rmp / nav2_controller) -> NovaChassisNavCmd */
    {
        uwrosv2_nvidia_nova_odometry_nav_client_t sub = uwrosv2_nvidia_nova_odometry_nav_client_init(&client);
        uwrosv2_nvidia_nova_chassis_nav_cmd_t cmd = uwrosv2_nvidia_nova_chassis_nav_cmd_sample();
        uwrosv2_nvidia_nova_chassis_nav_cmd_t bad = cmd; bad.cmd_priority_code = INT32_C(32);
        uwrosv2_nvidia_nova_chassis_nav_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_nova_chassis_nav_cmd_validate(&bad) != 0 || uwrosv2_nvidia_nova_chassis_nav_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_nova_odometry_nav_client_send_carter_twist_command(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_nova_chassis_nav_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_nova_chassis_nav_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_nova_chassis_nav_cmd_decode(w24, sizeof w24, &dec) || (dec.cmd_priority_code != cmd.cmd_priority_code || dec.vx_mm_s != cmd.vx_mm_s || dec.vy_mm_s != cmd.vy_mm_s || dec.wz_mrad_s != cmd.wz_mrad_s || dec.wheel_limit_rpm != cmd.wheel_limit_rpm)) __builtin_trap();
        if (uwrosv2_nvidia_nova_chassis_nav_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_nova_chassis_nav_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_nova_odometry_nav_client_send_carter_twist_command(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem NovaHawkSensorSyncClient (isaac_ros_nova::CorrelatedTimestampDriver) -> NovaSensorSyncCmd */
    {
        uwrosv2_nvidia_nova_hawk_sensor_sync_client_t sub = uwrosv2_nvidia_nova_hawk_sensor_sync_client_init(&client);
        uwrosv2_nvidia_nova_sensor_sync_cmd_t cmd = uwrosv2_nvidia_nova_sensor_sync_cmd_sample();
        uwrosv2_nvidia_nova_sensor_sync_cmd_t bad = cmd; bad.sync_enable_bit = INT32_C(8);
        uwrosv2_nvidia_nova_sensor_sync_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_nova_sensor_sync_cmd_validate(&bad) != 0 || uwrosv2_nvidia_nova_sensor_sync_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_nova_hawk_sensor_sync_client_configure_hawk_ptp_sync(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_nova_sensor_sync_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_nova_sensor_sync_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_nova_sensor_sync_cmd_decode(w24, sizeof w24, &dec) || (dec.sync_enable_bit != cmd.sync_enable_bit || dec.hawk_fps_hz != cmd.hawk_fps_hz || dec.lidar_hz != cmd.lidar_hz || dec.ptp_offset_us != cmd.ptp_offset_us || dec.exposure_us != cmd.exposure_us)) __builtin_trap();
        if (uwrosv2_nvidia_nova_sensor_sync_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_nova_sensor_sync_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_nova_hawk_sensor_sync_client_configure_hawk_ptp_sync(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem NovaHealthTelemetryClient (isaac_ros_nova_interfaces::msg::EncoderTicks) -> NovaHealthTelemetry */
    {
        uwrosv2_nvidia_nova_health_telemetry_client_t sub = uwrosv2_nvidia_nova_health_telemetry_client_init(&client);
        uwrosv2_nvidia_nova_health_telemetry_t cmd = uwrosv2_nvidia_nova_health_telemetry_sample();
        uwrosv2_nvidia_nova_health_telemetry_t bad = cmd; bad.platform_state_code = INT32_C(88);
        uwrosv2_nvidia_nova_health_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_nova_health_telemetry_validate(&bad) != 0 || uwrosv2_nvidia_nova_health_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_nova_health_telemetry_client_decode_encoder_ticks(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_nova_health_telemetry_validate(&cmd) == 0 || uwrosv2_nvidia_nova_health_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_nova_health_telemetry_decode(w24, sizeof w24, &dec) || (dec.platform_state_code != cmd.platform_state_code || dec.left_ticks_delta != cmd.left_ticks_delta || dec.right_ticks_delta != cmd.right_ticks_delta || dec.correlate_err_us != cmd.correlate_err_us || dec.orin_temp_mc != cmd.orin_temp_mc)) __builtin_trap();
        if (uwrosv2_nvidia_nova_health_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_nova_health_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_nova_health_telemetry_client_decode_encoder_ticks(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_nvidia_nova_chassis_nav_cmd_t b1 = uwrosv2_nvidia_nova_chassis_nav_cmd_sample();
        uwrosv2_nvidia_nova_health_telemetry_t b3 = uwrosv2_nvidia_nova_health_telemetry_sample();
        if (uwrosv2_nvidia_nova_chassis_nav_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_nvidia_nova_health_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_nvidia_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_nvidia_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_nvidia_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_nvidia_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_nvidia_agp_page_t dp0, dp1;
        if (!uwrosv2_nvidia_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_nvidia_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_nvidia_nova_chassis_nav_cmd_t d1; uwrosv2_nvidia_nova_health_telemetry_t d3;
        if (!uwrosv2_nvidia_nova_chassis_nav_cmd_decode(reasm, 24u, &d1) || !uwrosv2_nvidia_nova_health_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.cmd_priority_code != b1.cmd_priority_code || d3.platform_state_code != b3.platform_state_code) __builtin_trap();
        if (uwrosv2_nvidia_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_nvidia_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_NVIDIA_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_NVIDIA_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_nvidia_mujoco_admit_target_mrad(500) || uwrosv2_nvidia_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_nvidia_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_nvidia_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_nvidia_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_nvidia_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_nvidia_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
