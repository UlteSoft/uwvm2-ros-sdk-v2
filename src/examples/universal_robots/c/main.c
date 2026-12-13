/*
 * Complete universal_robots C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/universal_robots/robot.h>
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

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_universal_robots_observation_t expected = uwrosv2_universal_robots_observation_sample();
    uwrosv2_universal_robots_observation_t actual;
    if (!uwrosv2_universal_robots_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_universal_robots_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.status != expected.status) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_universal_robots_observation_t sample = uwrosv2_universal_robots_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_universal_robots_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_universal_robots_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_universal_robots_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_universal_robots_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_universal_robots_client_t client = uwrosv2_universal_robots_client_init(0u, UINT64_C(0));
    if (uwrosv2_universal_robots_client_version() != UWROSV2_UNIVERSAL_ROBOTS_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_universal_robots_client_profile() != UWROSV2_UNIVERSAL_ROBOTS_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[65];
    uint8_t wbuf[69];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_universal_robots_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 5, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 1u || memcmp(gbuf, ws_guest, 1) != 0) __builtin_trap();
    if (uwrosv2_universal_robots_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 5u || memcmp(wbuf, ws_wire, 5) != 0) __builtin_trap();
    if (uwrosv2_universal_robots_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 4, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_UNIVERSAL_ROBOTS_DOMAIN_DOF != 6u || UWROSV2_UNIVERSAL_ROBOTS_DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (UWROSV2_UNIVERSAL_ROBOTS_UR_MODE_POWER_OFF != INT32_C(3)) __builtin_trap();
    if (UWROSV2_UNIVERSAL_ROBOTS_WIRE_TYPE_COUNT != 3u || UWROSV2_UNIVERSAL_ROBOTS_OFFICIAL_RECORD_COUNT != 96u || UWROSV2_UNIVERSAL_ROBOTS_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_universal_robots_has_official_record("__wros_nonexistent__") || uwrosv2_universal_robots_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_universal_robots_has_official_record("ur_dashboard_msgs/msg/OperationalMode")) __builtin_trap();
    if (!uwrosv2_universal_robots_has_route("/universal_robots/read")) __builtin_trap();
    if (!uwrosv2_universal_robots_has_native_method("RTDEControlInterface::moveJ") || uwrosv2_universal_robots_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_universal_robots_has_native_group("ur_dashboard_msgs")) __builtin_trap();
    /* Phase 2: Subsystem UrDashboardClient (ur_dashboard_msgs::srv::RawRequest / Load / Play) -> UrDashboardModeCmd */
    {
        uwrosv2_universal_robots_ur_dashboard_client_t sub = uwrosv2_universal_robots_ur_dashboard_client_init(&client);
        uwrosv2_universal_robots_ur_dashboard_mode_cmd_t cmd = uwrosv2_universal_robots_ur_dashboard_mode_cmd_sample();
        uwrosv2_universal_robots_ur_dashboard_mode_cmd_t bad = cmd; bad.dashboard_op_code = INT32_C(77);
        uwrosv2_universal_robots_ur_dashboard_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_universal_robots_ur_dashboard_mode_cmd_validate(&bad) != 0 || uwrosv2_universal_robots_ur_dashboard_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_universal_robots_ur_dashboard_client_power_on_and_release_brakes(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_dashboard_mode_cmd_validate(&cmd) == 0 || uwrosv2_universal_robots_ur_dashboard_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_universal_robots_ur_dashboard_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.dashboard_op_code != cmd.dashboard_op_code || dec.robot_mode_target != cmd.robot_mode_target || dec.safety_reset_bit != cmd.safety_reset_bit || dec.program_slot_id != cmd.program_slot_id || dec.speed_slider_pct != cmd.speed_slider_pct)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_dashboard_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_universal_robots_ur_dashboard_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_dashboard_client_power_on_and_release_brakes(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem UrRtdeControlClient (ur_rtde::RTDEControlInterface::servoJ / moveJ) -> UrRtdeServoJCmd */
    {
        uwrosv2_universal_robots_ur_rtde_control_client_t sub = uwrosv2_universal_robots_ur_rtde_control_client_init(&client);
        uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t cmd = uwrosv2_universal_robots_ur_rtde_servo_j_cmd_sample();
        uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t bad = cmd; bad.axis_index = INT32_C(12);
        uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_universal_robots_ur_rtde_servo_j_cmd_validate(&bad) != 0 || uwrosv2_universal_robots_ur_rtde_servo_j_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_control_client_send_rtde_servo_j(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_servo_j_cmd_validate(&cmd) == 0 || uwrosv2_universal_robots_ur_rtde_servo_j_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_universal_robots_ur_rtde_servo_j_cmd_decode(w24, sizeof w24, &dec) || (dec.axis_index != cmd.axis_index || dec.q_des_mrad != cmd.q_des_mrad || dec.dq_des_mrad_s != cmd.dq_des_mrad_s || dec.lookahead_ms != cmd.lookahead_ms || dec.gain_p != cmd.gain_p)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_servo_j_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_universal_robots_ur_rtde_servo_j_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_control_client_send_rtde_servo_j(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem UrToolIoClient (ur_msgs::srv::SetIO / SetPayload) -> UrToolIoPayloadCmd */
    {
        uwrosv2_universal_robots_ur_tool_io_client_t sub = uwrosv2_universal_robots_ur_tool_io_client_init(&client);
        uwrosv2_universal_robots_ur_tool_io_payload_cmd_t cmd = uwrosv2_universal_robots_ur_tool_io_payload_cmd_sample();
        uwrosv2_universal_robots_ur_tool_io_payload_cmd_t bad = cmd; bad.tool_voltage_v = INT32_C(60);
        uwrosv2_universal_robots_ur_tool_io_payload_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_universal_robots_ur_tool_io_payload_cmd_validate(&bad) != 0 || uwrosv2_universal_robots_ur_tool_io_payload_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_universal_robots_ur_tool_io_client_set_tool_voltage_and_payload(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_tool_io_payload_cmd_validate(&cmd) == 0 || uwrosv2_universal_robots_ur_tool_io_payload_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_universal_robots_ur_tool_io_payload_cmd_decode(w24, sizeof w24, &dec) || (dec.tool_voltage_v != cmd.tool_voltage_v || dec.dout_pin_idx != cmd.dout_pin_idx || dec.dout_level_bit != cmd.dout_level_bit || dec.payload_mass_g != cmd.payload_mass_g || dec.aout_permille != cmd.aout_permille)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_tool_io_payload_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_universal_robots_ur_tool_io_payload_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_tool_io_client_set_tool_voltage_and_payload(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem UrRtdeReceiveClient (ur_dashboard_msgs::msg::SafetyStatus / RTDE) -> UrRtdeReceiveTelemetry */
    {
        uwrosv2_universal_robots_ur_rtde_receive_client_t sub = uwrosv2_universal_robots_ur_rtde_receive_client_init(&client);
        uwrosv2_universal_robots_ur_rtde_receive_telemetry_t cmd = uwrosv2_universal_robots_ur_rtde_receive_telemetry_sample();
        uwrosv2_universal_robots_ur_rtde_receive_telemetry_t bad = cmd; bad.robot_mode_code = INT32_C(99);
        uwrosv2_universal_robots_ur_rtde_receive_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_universal_robots_ur_rtde_receive_telemetry_validate(&bad) != 0 || uwrosv2_universal_robots_ur_rtde_receive_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_receive_client_read_rtde_and_safety_status(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_receive_telemetry_validate(&cmd) == 0 || uwrosv2_universal_robots_ur_rtde_receive_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_universal_robots_ur_rtde_receive_telemetry_decode(w24, sizeof w24, &dec) || (dec.robot_mode_code != cmd.robot_mode_code || dec.safety_mode_code != cmd.safety_mode_code || dec.program_running != cmd.program_running || dec.actual_q_mrad != cmd.actual_q_mrad || dec.speed_scaling_pct != cmd.speed_scaling_pct)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_receive_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_universal_robots_ur_rtde_receive_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_receive_client_read_rtde_and_safety_status(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t b1 = uwrosv2_universal_robots_ur_rtde_servo_j_cmd_sample();
        uwrosv2_universal_robots_ur_rtde_receive_telemetry_t b3 = uwrosv2_universal_robots_ur_rtde_receive_telemetry_sample();
        if (uwrosv2_universal_robots_ur_rtde_servo_j_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_universal_robots_ur_rtde_receive_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_universal_robots_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_universal_robots_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_universal_robots_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_universal_robots_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_universal_robots_agp_page_t dp0, dp1;
        if (!uwrosv2_universal_robots_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_universal_robots_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t d1; uwrosv2_universal_robots_ur_rtde_receive_telemetry_t d3;
        if (!uwrosv2_universal_robots_ur_rtde_servo_j_cmd_decode(reasm, 24u, &d1) || !uwrosv2_universal_robots_ur_rtde_receive_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.axis_index != b1.axis_index || d3.robot_mode_code != b3.robot_mode_code) __builtin_trap();
        if (uwrosv2_universal_robots_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_universal_robots_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_universal_robots_mujoco_admit_target_mrad(500) || uwrosv2_universal_robots_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_universal_robots_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_universal_robots_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_universal_robots_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_universal_robots_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_universal_robots_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_universal_robots_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
