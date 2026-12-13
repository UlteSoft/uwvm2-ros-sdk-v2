/*
 * Complete doosan C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/doosan/robot.h>
#include <string.h>

static const uint8_t sample_frame[42] = {
    0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0xf9, 0xff, 0xff, 0xff,
    0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x30, 0x06, 0x00,
    0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31, 0x06, 0x00, 0x00, 0x00,
    0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x32
};
static const uint8_t ws_guest[6] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[12] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[11] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_doosan_observation_t expected = uwrosv2_doosan_observation_sample();
    uwrosv2_doosan_observation_t actual;
    if (!uwrosv2_doosan_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_doosan_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.level != expected.level) __builtin_trap();
    if (actual.group != expected.group) __builtin_trap();
    if (actual.index != expected.index) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_doosan_observation_t sample = uwrosv2_doosan_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_doosan_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_doosan_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_doosan_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_doosan_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_doosan_client_t client = uwrosv2_doosan_client_init(0u, UINT64_C(0));
    if (uwrosv2_doosan_client_version() != UWROSV2_DOOSAN_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_doosan_client_profile() != UWROSV2_DOOSAN_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[70];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_doosan_client_decode_wire(&client, UINT32_C(5509679), 0, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 6u || memcmp(gbuf, ws_guest, 6) != 0) __builtin_trap();
    if (uwrosv2_doosan_client_encode_wire(&client, UINT32_C(5509679), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (uwrosv2_doosan_client_decode_wire(&client, UINT32_C(5509679), 0, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_DOOSAN_DOMAIN_DOF != 6u || UWROSV2_DOOSAN_DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (UWROSV2_DOOSAN_DR_STATE_INITIALIZING != INT32_C(0)) __builtin_trap();
    if (UWROSV2_DOOSAN_WIRE_TYPE_COUNT != 356u || UWROSV2_DOOSAN_OFFICIAL_RECORD_COUNT != 356u || UWROSV2_DOOSAN_ROUTE_COUNT != 3854u) __builtin_trap();
    if (uwrosv2_doosan_has_official_record("__wros_nonexistent__") || uwrosv2_doosan_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_doosan_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_doosan_has_route("/dsr_joint_position_controller/command")) __builtin_trap();
    if (!uwrosv2_doosan_has_native_method("c/CheckNewFlange") || uwrosv2_doosan_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_doosan_has_native_group("drfl")) __builtin_trap();
    /* Phase 2: Subsystem DoosanAccessControlClient (DRFL::manage_access_control / set_robot_mode) -> DoosanAccessModeCmd */
    {
        uwrosv2_doosan_doosan_access_control_client_t sub = uwrosv2_doosan_doosan_access_control_client_init(&client);
        uwrosv2_doosan_doosan_access_mode_cmd_t cmd = uwrosv2_doosan_doosan_access_mode_cmd_sample();
        uwrosv2_doosan_doosan_access_mode_cmd_t bad = cmd; bad.access_ctrl_code = INT32_C(20);
        uwrosv2_doosan_doosan_access_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_doosan_doosan_access_mode_cmd_validate(&bad) != 0 || uwrosv2_doosan_doosan_access_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_doosan_doosan_access_control_client_request_access_and_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_doosan_doosan_access_mode_cmd_validate(&cmd) == 0 || uwrosv2_doosan_doosan_access_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_doosan_doosan_access_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.access_ctrl_code != cmd.access_ctrl_code || dec.robot_mode_code != cmd.robot_mode_code || dec.safety_mode_code != cmd.safety_mode_code || dec.servo_power_bit != cmd.servo_power_bit || dec.speed_mode_pct != cmd.speed_mode_pct)) __builtin_trap();
        if (uwrosv2_doosan_doosan_access_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_doosan_doosan_access_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_doosan_doosan_access_control_client_request_access_and_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem DoosanRtMotionClient (DRFL::servoj_rt / movej) -> DoosanMoveJRtCmd */
    {
        uwrosv2_doosan_doosan_rt_motion_client_t sub = uwrosv2_doosan_doosan_rt_motion_client_init(&client);
        uwrosv2_doosan_doosan_move_j_rt_cmd_t cmd = uwrosv2_doosan_doosan_move_j_rt_cmd_sample();
        uwrosv2_doosan_doosan_move_j_rt_cmd_t bad = cmd; bad.traj_coord_mode = INT32_C(18);
        uwrosv2_doosan_doosan_move_j_rt_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_validate(&bad) != 0 || uwrosv2_doosan_doosan_move_j_rt_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_doosan_doosan_rt_motion_client_send_rt_servo_joint(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_validate(&cmd) == 0 || uwrosv2_doosan_doosan_move_j_rt_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_doosan_doosan_move_j_rt_cmd_decode(w24, sizeof w24, &dec) || (dec.traj_coord_mode != cmd.traj_coord_mode || dec.axis_index != cmd.axis_index || dec.pos_j_mdeg != cmd.pos_j_mdeg || dec.vel_j_mdeg_s != cmd.vel_j_mdeg_s || dec.acc_j_mdeg_s2 != cmd.acc_j_mdeg_s2)) __builtin_trap();
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_doosan_doosan_rt_motion_client_send_rt_servo_joint(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem DoosanForceComplianceClient (DRFL::task_compliance_ctrl / set_desired_force) -> DoosanForceControlCmd */
    {
        uwrosv2_doosan_doosan_force_compliance_client_t sub = uwrosv2_doosan_doosan_force_compliance_client_init(&client);
        uwrosv2_doosan_doosan_force_control_cmd_t cmd = uwrosv2_doosan_doosan_force_control_cmd_sample();
        uwrosv2_doosan_doosan_force_control_cmd_t bad = cmd; bad.compliance_enable = INT32_C(5);
        uwrosv2_doosan_doosan_force_control_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_doosan_doosan_force_control_cmd_validate(&bad) != 0 || uwrosv2_doosan_doosan_force_control_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_doosan_doosan_force_compliance_client_configure_task_compliance(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_doosan_doosan_force_control_cmd_validate(&cmd) == 0 || uwrosv2_doosan_doosan_force_control_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_doosan_doosan_force_control_cmd_decode(w24, sizeof w24, &dec) || (dec.compliance_enable != cmd.compliance_enable || dec.force_axis_mask != cmd.force_axis_mask || dec.target_force_mn != cmd.target_force_mn || dec.stiffness_n_m != cmd.stiffness_n_m || dec.tool_do_idx != cmd.tool_do_idx)) __builtin_trap();
        if (uwrosv2_doosan_doosan_force_control_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_doosan_doosan_force_control_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_doosan_doosan_force_compliance_client_configure_task_compliance(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem DoosanMonitoringTelemetryClient (DRFL::get_robot_state / dsr_msgs::LogAlarm) -> DoosanMonitoringTelemetry */
    {
        uwrosv2_doosan_doosan_monitoring_telemetry_client_t sub = uwrosv2_doosan_doosan_monitoring_telemetry_client_init(&client);
        uwrosv2_doosan_doosan_monitoring_telemetry_t cmd = uwrosv2_doosan_doosan_monitoring_telemetry_sample();
        uwrosv2_doosan_doosan_monitoring_telemetry_t bad = cmd; bad.robot_state_code = INT32_C(99);
        uwrosv2_doosan_doosan_monitoring_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_doosan_doosan_monitoring_telemetry_validate(&bad) != 0 || uwrosv2_doosan_doosan_monitoring_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_doosan_doosan_monitoring_telemetry_client_poll_monitoring_and_alarm(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_doosan_doosan_monitoring_telemetry_validate(&cmd) == 0 || uwrosv2_doosan_doosan_monitoring_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_doosan_doosan_monitoring_telemetry_decode(w24, sizeof w24, &dec) || (dec.robot_state_code != cmd.robot_state_code || dec.alarm_level_code != cmd.alarm_level_code || dec.joint_pos_mdeg != cmd.joint_pos_mdeg || dec.joint_torque_mnm != cmd.joint_torque_mnm || dec.safety_stop_bit != cmd.safety_stop_bit)) __builtin_trap();
        if (uwrosv2_doosan_doosan_monitoring_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_doosan_doosan_monitoring_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_doosan_doosan_monitoring_telemetry_client_poll_monitoring_and_alarm(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_doosan_doosan_move_j_rt_cmd_t b1 = uwrosv2_doosan_doosan_move_j_rt_cmd_sample();
        uwrosv2_doosan_doosan_monitoring_telemetry_t b3 = uwrosv2_doosan_doosan_monitoring_telemetry_sample();
        if (uwrosv2_doosan_doosan_move_j_rt_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_doosan_doosan_monitoring_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_doosan_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_doosan_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_doosan_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_doosan_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_doosan_agp_page_t dp0, dp1;
        if (!uwrosv2_doosan_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_doosan_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_doosan_doosan_move_j_rt_cmd_t d1; uwrosv2_doosan_doosan_monitoring_telemetry_t d3;
        if (!uwrosv2_doosan_doosan_move_j_rt_cmd_decode(reasm, 24u, &d1) || !uwrosv2_doosan_doosan_monitoring_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.traj_coord_mode != b1.traj_coord_mode || d3.robot_state_code != b3.robot_state_code) __builtin_trap();
        if (uwrosv2_doosan_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_doosan_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_DOOSAN_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_DOOSAN_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_doosan_mujoco_admit_target_mrad(500) || uwrosv2_doosan_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_doosan_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_doosan_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_doosan_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_doosan_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_doosan_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_doosan_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
