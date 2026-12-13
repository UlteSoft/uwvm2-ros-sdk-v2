/*
 * Complete franka C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/franka/robot.h>
#include <string.h>

static const uint8_t sample_frame[84] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf
};
static const uint8_t sample_be[84] = {
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xf2, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe8, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xa0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xb0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[17] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[21] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[20] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_franka_observation_t expected = uwrosv2_franka_observation_sample();
    uwrosv2_franka_observation_t actual;
    if (!uwrosv2_franka_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_franka_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.position != expected.position) __builtin_trap();
    if (actual.desired_position != expected.desired_position) __builtin_trap();
    if (actual.commanded_position != expected.commanded_position) __builtin_trap();
    if (actual.commanded_velocity != expected.commanded_velocity) __builtin_trap();
    if (actual.commanded_acceleration != expected.commanded_acceleration) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_franka_observation_t sample = uwrosv2_franka_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_franka_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_franka_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_franka_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_franka_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_franka_client_t client = uwrosv2_franka_client_init(0u, UINT64_C(0));
    if (uwrosv2_franka_client_version() != UWROSV2_FRANKA_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_franka_client_profile() != UWROSV2_FRANKA_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[81];
    uint8_t wbuf[85];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_franka_client_decode_wire(&client, UINT32_C(26861737), 0, ws_wire, 21, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 17u || memcmp(gbuf, ws_guest, 17) != 0) __builtin_trap();
    if (uwrosv2_franka_client_encode_wire(&client, UINT32_C(26861737), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 21u || memcmp(wbuf, ws_wire, 21) != 0) __builtin_trap();
    if (uwrosv2_franka_client_decode_wire(&client, UINT32_C(26861737), 0, ws_bad, 20, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2_franka_client_rt_validate(&client, UINT64_C(26861737), ws_wire, 21, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    (void)uwrosv2_franka_client_rt_compute(&client, UINT64_C(26861737), ws_wire, 21, gbuf, sizeof gbuf, &gw);

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_FRANKA_DOMAIN_DOF != 7u || UWROSV2_FRANKA_DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (UWROSV2_FRANKA_FRANKA_MODE_OTHER != INT32_C(0)) __builtin_trap();
    if (UWROSV2_FRANKA_WIRE_TYPE_COUNT != 172u || UWROSV2_FRANKA_OFFICIAL_RECORD_COUNT != 200u || UWROSV2_FRANKA_ROUTE_COUNT != 13431u) __builtin_trap();
    if (uwrosv2_franka_has_official_record("__wros_nonexistent__") || uwrosv2_franka_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_franka_has_official_record("unique_identifier_msgs/msg/UUID")) __builtin_trap();
    if (!uwrosv2_franka_has_route("/libfranka/Gripper/readOnce_2f7ea1253d54")) __builtin_trap();
    if (!uwrosv2_franka_has_native_method("franka::Torques::Torques") || uwrosv2_franka_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_franka_has_native_group("franka::ControllerMode")) __builtin_trap();
    /* Phase 2: Subsystem FrankaModeRecoveryClient (franka::Robot::automaticErrorRecovery / setCollisionBehavior) -> FrankaModeCmd */
    {
        uwrosv2_franka_franka_mode_recovery_client_t sub = uwrosv2_franka_franka_mode_recovery_client_init(&client);
        uwrosv2_franka_franka_mode_cmd_t cmd = uwrosv2_franka_franka_mode_cmd_sample();
        uwrosv2_franka_franka_mode_cmd_t bad = cmd; bad.robot_mode_req = INT32_C(99);
        uwrosv2_franka_franka_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_franka_franka_mode_cmd_validate(&bad) != 0 || uwrosv2_franka_franka_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_franka_franka_mode_recovery_client_recover_and_set_collision(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_franka_franka_mode_cmd_validate(&cmd) == 0 || uwrosv2_franka_franka_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_franka_franka_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.robot_mode_req != cmd.robot_mode_req || dec.controller_mode != cmd.controller_mode || dec.error_recovery_flag != cmd.error_recovery_flag || dec.rt_enforce_flag != cmd.rt_enforce_flag || dec.collision_torque_mnm != cmd.collision_torque_mnm)) __builtin_trap();
        if (uwrosv2_franka_franka_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_franka_franka_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_franka_franka_mode_recovery_client_recover_and_set_collision(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem FrankaArmMotionClient (franka::Robot::control / franka::rate_limit) -> FrankaJointMotionCmd */
    {
        uwrosv2_franka_franka_arm_motion_client_t sub = uwrosv2_franka_franka_arm_motion_client_init(&client);
        uwrosv2_franka_franka_joint_motion_cmd_t cmd = uwrosv2_franka_franka_joint_motion_cmd_sample();
        uwrosv2_franka_franka_joint_motion_cmd_t bad = cmd; bad.motion_type_code = INT32_C(25);
        uwrosv2_franka_franka_joint_motion_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_franka_franka_joint_motion_cmd_validate(&bad) != 0 || uwrosv2_franka_franka_joint_motion_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_franka_franka_arm_motion_client_send_rt_joint_command(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_franka_franka_joint_motion_cmd_validate(&cmd) == 0 || uwrosv2_franka_franka_joint_motion_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_franka_franka_joint_motion_cmd_decode(w24, sizeof w24, &dec) || (dec.motion_type_code != cmd.motion_type_code || dec.joint_index != cmd.joint_index || dec.pos_q_mrad != cmd.pos_q_mrad || dec.vel_dq_mrad_s != cmd.vel_dq_mrad_s || dec.torque_tau_mnm != cmd.torque_tau_mnm)) __builtin_trap();
        if (uwrosv2_franka_franka_joint_motion_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_franka_franka_joint_motion_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_franka_franka_arm_motion_client_send_rt_joint_command(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem FrankaGripperClient (franka::Gripper::grasp / homing) -> FrankaGripperGraspCmd */
    {
        uwrosv2_franka_franka_gripper_client_t sub = uwrosv2_franka_franka_gripper_client_init(&client);
        uwrosv2_franka_franka_gripper_grasp_cmd_t cmd = uwrosv2_franka_franka_gripper_grasp_cmd_sample();
        uwrosv2_franka_franka_gripper_grasp_cmd_t bad = cmd; bad.gripper_op_code = INT32_C(16);
        uwrosv2_franka_franka_gripper_grasp_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_franka_franka_gripper_grasp_cmd_validate(&bad) != 0 || uwrosv2_franka_franka_gripper_grasp_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_franka_franka_gripper_client_execute_grasp_action(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_franka_franka_gripper_grasp_cmd_validate(&cmd) == 0 || uwrosv2_franka_franka_gripper_grasp_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_franka_franka_gripper_grasp_cmd_decode(w24, sizeof w24, &dec) || (dec.gripper_op_code != cmd.gripper_op_code || dec.target_width_um != cmd.target_width_um || dec.speed_um_s != cmd.speed_um_s || dec.grasp_force_mn != cmd.grasp_force_mn || dec.eps_outer_um != cmd.eps_outer_um)) __builtin_trap();
        if (uwrosv2_franka_franka_gripper_grasp_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_franka_franka_gripper_grasp_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_franka_franka_gripper_client_execute_grasp_action(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem FrankaModelTelemetryClient (franka::Model / franka::RobotState) -> FrankaModelTelemetry */
    {
        uwrosv2_franka_franka_model_telemetry_client_t sub = uwrosv2_franka_franka_model_telemetry_client_init(&client);
        uwrosv2_franka_franka_model_telemetry_t cmd = uwrosv2_franka_franka_model_telemetry_sample();
        uwrosv2_franka_franka_model_telemetry_t bad = cmd; bad.robot_mode_state = INT32_C(99);
        uwrosv2_franka_franka_model_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_franka_franka_model_telemetry_validate(&bad) != 0 || uwrosv2_franka_franka_model_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_franka_franka_model_telemetry_client_decode_robot_state_and_elbow(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_franka_franka_model_telemetry_validate(&cmd) == 0 || uwrosv2_franka_franka_model_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_franka_franka_model_telemetry_decode(w24, sizeof w24, &dec) || (dec.robot_mode_state != cmd.robot_mode_state || dec.control_rate_pct != cmd.control_rate_pct || dec.meas_q_mrad != cmd.meas_q_mrad || dec.ext_tau_mnm != cmd.ext_tau_mnm || dec.contact_flag_mask != cmd.contact_flag_mask)) __builtin_trap();
        if (uwrosv2_franka_franka_model_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_franka_franka_model_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_franka_franka_model_telemetry_client_decode_robot_state_and_elbow(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_franka_franka_joint_motion_cmd_t b1 = uwrosv2_franka_franka_joint_motion_cmd_sample();
        uwrosv2_franka_franka_model_telemetry_t b3 = uwrosv2_franka_franka_model_telemetry_sample();
        if (uwrosv2_franka_franka_joint_motion_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_franka_franka_model_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_franka_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_franka_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_franka_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_franka_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_franka_agp_page_t dp0, dp1;
        if (!uwrosv2_franka_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_franka_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_franka_franka_joint_motion_cmd_t d1; uwrosv2_franka_franka_model_telemetry_t d3;
        if (!uwrosv2_franka_franka_joint_motion_cmd_decode(reasm, 24u, &d1) || !uwrosv2_franka_franka_model_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.motion_type_code != b1.motion_type_code || d3.robot_mode_state != b3.robot_mode_state) __builtin_trap();
        if (uwrosv2_franka_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_franka_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_FRANKA_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_FRANKA_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_franka_mujoco_admit_target_mrad(500) || uwrosv2_franka_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_franka_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_franka_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_franka_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_franka_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_franka_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_franka_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
