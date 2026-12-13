/*
 * Complete dobot C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/dobot/robot.h>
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

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_dobot_observation_t expected = uwrosv2_dobot_observation_sample();
    uwrosv2_dobot_observation_t actual;
    if (!uwrosv2_dobot_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_dobot_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.is_enable != expected.is_enable) __builtin_trap();
    if (actual.is_connected != expected.is_connected) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_dobot_observation_t sample = uwrosv2_dobot_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_dobot_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_dobot_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_dobot_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_dobot_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_dobot_client_t client = uwrosv2_dobot_client_init(0u, UINT64_C(0));
    if (uwrosv2_dobot_client_version() != UWROSV2_DOBOT_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_dobot_client_profile() != UWROSV2_DOBOT_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[76];
    uint8_t wbuf[80];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_dobot_client_decode_wire(&client, UINT32_C(9043073), 0, ws_wire, 16, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 12u || memcmp(gbuf, ws_guest, 12) != 0) __builtin_trap();
    if (uwrosv2_dobot_client_encode_wire(&client, UINT32_C(9043073), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 16u || memcmp(wbuf, ws_wire, 16) != 0) __builtin_trap();
    if (uwrosv2_dobot_client_decode_wire(&client, UINT32_C(9043073), 0, ws_bad, 15, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_DOBOT_DOMAIN_DOF != 6u || UWROSV2_DOBOT_DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (UWROSV2_DOBOT_DOBOT_MODE_INIT != INT32_C(1)) __builtin_trap();
    if (UWROSV2_DOBOT_WIRE_TYPE_COUNT != 294u || UWROSV2_DOBOT_OFFICIAL_RECORD_COUNT != 294u || UWROSV2_DOBOT_ROUTE_COUNT != 1206u) __builtin_trap();
    if (uwrosv2_dobot_has_official_record("__wros_nonexistent__") || uwrosv2_dobot_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_dobot_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_dobot_has_route("/amr/state")) __builtin_trap();
    if (!uwrosv2_dobot_has_native_method("DobotDashboard::EnableRobot") || uwrosv2_dobot_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_dobot_has_native_group("dobot_msgs_v4")) __builtin_trap();
    /* Phase 2: Subsystem DobotDashboardClient (dobot_msgs_v4::srv::EnableRobot / ClearError) -> DobotDashboardModeCmd */
    {
        uwrosv2_dobot_dobot_dashboard_client_t sub = uwrosv2_dobot_dobot_dashboard_client_init(&client);
        uwrosv2_dobot_dobot_dashboard_mode_cmd_t cmd = uwrosv2_dobot_dobot_dashboard_mode_cmd_sample();
        uwrosv2_dobot_dobot_dashboard_mode_cmd_t bad = cmd; bad.dashboard_op_code = INT32_C(99);
        uwrosv2_dobot_dobot_dashboard_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_dobot_dobot_dashboard_mode_cmd_validate(&bad) != 0 || uwrosv2_dobot_dobot_dashboard_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_dobot_dobot_dashboard_client_enable_and_clear_error(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_dobot_dobot_dashboard_mode_cmd_validate(&cmd) == 0 || uwrosv2_dobot_dobot_dashboard_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_dobot_dobot_dashboard_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.dashboard_op_code != cmd.dashboard_op_code || dec.speed_factor_pct != cmd.speed_factor_pct || dec.payload_g != cmd.payload_g || dec.user_frame_idx != cmd.user_frame_idx || dec.clear_alarm_bit != cmd.clear_alarm_bit)) __builtin_trap();
        if (uwrosv2_dobot_dobot_dashboard_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_dobot_dobot_dashboard_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_dobot_dobot_dashboard_client_enable_and_clear_error(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem DobotMotionMoveClient (dobot_msgs_v4::srv::MovJ / ServoJ) -> DobotMovJServoCmd */
    {
        uwrosv2_dobot_dobot_motion_move_client_t sub = uwrosv2_dobot_dobot_motion_move_client_init(&client);
        uwrosv2_dobot_dobot_mov_j_servo_cmd_t cmd = uwrosv2_dobot_dobot_mov_j_servo_cmd_sample();
        uwrosv2_dobot_dobot_mov_j_servo_cmd_t bad = cmd; bad.motion_cmd_code = INT32_C(40);
        uwrosv2_dobot_dobot_mov_j_servo_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_dobot_dobot_mov_j_servo_cmd_validate(&bad) != 0 || uwrosv2_dobot_dobot_mov_j_servo_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_dobot_dobot_motion_move_client_send_mov_j_or_servo_j(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_dobot_dobot_mov_j_servo_cmd_validate(&cmd) == 0 || uwrosv2_dobot_dobot_mov_j_servo_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_dobot_dobot_mov_j_servo_cmd_decode(w24, sizeof w24, &dec) || (dec.motion_cmd_code != cmd.motion_cmd_code || dec.axis_index != cmd.axis_index || dec.target_mdeg != cmd.target_mdeg || dec.vel_ratio_pct != cmd.vel_ratio_pct || dec.acc_ratio_pct != cmd.acc_ratio_pct)) __builtin_trap();
        if (uwrosv2_dobot_dobot_mov_j_servo_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_dobot_dobot_mov_j_servo_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_dobot_dobot_motion_move_client_send_mov_j_or_servo_j(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem DobotToolIoGripperClient (dobot_msgs_v4::srv::ToolDO / SetCollisionLevel) -> DobotToolIoCmd */
    {
        uwrosv2_dobot_dobot_tool_io_gripper_client_t sub = uwrosv2_dobot_dobot_tool_io_gripper_client_init(&client);
        uwrosv2_dobot_dobot_tool_io_cmd_t cmd = uwrosv2_dobot_dobot_tool_io_cmd_sample();
        uwrosv2_dobot_dobot_tool_io_cmd_t bad = cmd; bad.tool_do_idx = INT32_C(128);
        uwrosv2_dobot_dobot_tool_io_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_dobot_dobot_tool_io_cmd_validate(&bad) != 0 || uwrosv2_dobot_dobot_tool_io_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_dobot_dobot_tool_io_gripper_client_set_tool_digital_output(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_dobot_dobot_tool_io_cmd_validate(&cmd) == 0 || uwrosv2_dobot_dobot_tool_io_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_dobot_dobot_tool_io_cmd_decode(w24, sizeof w24, &dec) || (dec.tool_do_idx != cmd.tool_do_idx || dec.tool_do_state != cmd.tool_do_state || dec.tool_ao_mv != cmd.tool_ao_mv || dec.collision_lvl != cmd.collision_lvl || dec.suction_enable_bit != cmd.suction_enable_bit)) __builtin_trap();
        if (uwrosv2_dobot_dobot_tool_io_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_dobot_dobot_tool_io_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_dobot_dobot_tool_io_gripper_client_set_tool_digital_output(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem DobotRealtimeTelemetryClient (dobot_msgs_v4::msg::RobotStatus) -> DobotRealtimeTelemetry */
    {
        uwrosv2_dobot_dobot_realtime_telemetry_client_t sub = uwrosv2_dobot_dobot_realtime_telemetry_client_init(&client);
        uwrosv2_dobot_dobot_realtime_telemetry_t cmd = uwrosv2_dobot_dobot_realtime_telemetry_sample();
        uwrosv2_dobot_dobot_realtime_telemetry_t bad = cmd; bad.robot_mode_code = INT32_C(99);
        uwrosv2_dobot_dobot_realtime_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_dobot_dobot_realtime_telemetry_validate(&bad) != 0 || uwrosv2_dobot_dobot_realtime_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_dobot_dobot_realtime_telemetry_client_read_robot_status_packet(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_dobot_dobot_realtime_telemetry_validate(&cmd) == 0 || uwrosv2_dobot_dobot_realtime_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_dobot_dobot_realtime_telemetry_decode(w24, sizeof w24, &dec) || (dec.robot_mode_code != cmd.robot_mode_code || dec.error_status_flag != cmd.error_status_flag || dec.speed_scaling_pct != cmd.speed_scaling_pct || dec.actual_q_mdeg != cmd.actual_q_mdeg || dec.tool_di_mask != cmd.tool_di_mask)) __builtin_trap();
        if (uwrosv2_dobot_dobot_realtime_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_dobot_dobot_realtime_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_dobot_dobot_realtime_telemetry_client_read_robot_status_packet(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_dobot_dobot_mov_j_servo_cmd_t b1 = uwrosv2_dobot_dobot_mov_j_servo_cmd_sample();
        uwrosv2_dobot_dobot_realtime_telemetry_t b3 = uwrosv2_dobot_dobot_realtime_telemetry_sample();
        if (uwrosv2_dobot_dobot_mov_j_servo_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_dobot_dobot_realtime_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_dobot_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_dobot_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_dobot_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_dobot_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_dobot_agp_page_t dp0, dp1;
        if (!uwrosv2_dobot_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_dobot_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_dobot_dobot_mov_j_servo_cmd_t d1; uwrosv2_dobot_dobot_realtime_telemetry_t d3;
        if (!uwrosv2_dobot_dobot_mov_j_servo_cmd_decode(reasm, 24u, &d1) || !uwrosv2_dobot_dobot_realtime_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.motion_cmd_code != b1.motion_cmd_code || d3.robot_mode_code != b3.robot_mode_code) __builtin_trap();
        if (uwrosv2_dobot_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_dobot_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_DOBOT_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_DOBOT_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_dobot_mujoco_admit_target_mrad(500) || uwrosv2_dobot_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_dobot_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_dobot_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_dobot_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_dobot_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_dobot_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_dobot_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
