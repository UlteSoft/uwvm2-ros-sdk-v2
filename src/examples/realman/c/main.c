/*
 * Complete realman C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/realman/robot.h>
#include <string.h>

static const uint8_t sample_frame[13] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01,
    0x02
};
static const uint8_t sample_be[13] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x01, 0x02,
    0x02
};
static const uint8_t ws_guest[9] = {
    0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[13] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00
};
static const uint8_t ws_bad[12] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_realman_observation_t expected = uwrosv2_realman_observation_sample();
    uwrosv2_realman_observation_t actual;
    if (!uwrosv2_realman_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_realman_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.joint_error != expected.joint_error) __builtin_trap();
    if (actual.dof != expected.dof) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_realman_observation_t sample = uwrosv2_realman_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_realman_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_realman_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_realman_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_realman_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_realman_client_t client = uwrosv2_realman_client_init(0u, UINT64_C(0));
    if (uwrosv2_realman_client_version() != UWROSV2_REALMAN_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_realman_client_profile() != UWROSV2_REALMAN_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[73];
    uint8_t wbuf[77];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_realman_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 13, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 9u || memcmp(gbuf, ws_guest, 9) != 0) __builtin_trap();
    if (uwrosv2_realman_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 13u || memcmp(wbuf, ws_wire, 13) != 0) __builtin_trap();
    if (uwrosv2_realman_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 12, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_REALMAN_DOMAIN_DOF != 7u || UWROSV2_REALMAN_DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (UWROSV2_REALMAN_REALMAN_ARM_DISABLED != INT32_C(0)) __builtin_trap();
    if (UWROSV2_REALMAN_WIRE_TYPE_COUNT != 1u || UWROSV2_REALMAN_OFFICIAL_RECORD_COUNT != 18u || UWROSV2_REALMAN_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_realman_has_official_record("__wros_nonexistent__") || uwrosv2_realman_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_realman_has_official_record("rm_ros_interfaces/Jointerrorcode")) __builtin_trap();
    if (!uwrosv2_realman_has_route("/realman/read")) __builtin_trap();
    if (!uwrosv2_realman_has_native_method("RM_Arm::rm_create_robot_arm") || uwrosv2_realman_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_realman_has_native_group("rm_ros_interfaces")) __builtin_trap();
    /* Phase 2: Subsystem RealmanArmStateClient (rm_ros_interfaces::msg::Setrealtimepush / ClearErr) -> RealmanArmEnableCmd */
    {
        uwrosv2_realman_realman_arm_state_client_t sub = uwrosv2_realman_realman_arm_state_client_init(&client);
        uwrosv2_realman_realman_arm_enable_cmd_t cmd = uwrosv2_realman_realman_arm_enable_cmd_sample();
        uwrosv2_realman_realman_arm_enable_cmd_t bad = cmd; bad.arm_enable_bit = INT32_C(8);
        uwrosv2_realman_realman_arm_enable_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_realman_realman_arm_enable_cmd_validate(&bad) != 0 || uwrosv2_realman_realman_arm_enable_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_realman_realman_arm_state_client_set_arm_power_and_collision(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_realman_realman_arm_enable_cmd_validate(&cmd) == 0 || uwrosv2_realman_realman_arm_enable_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_realman_realman_arm_enable_cmd_decode(w24, sizeof w24, &dec) || (dec.arm_enable_bit != cmd.arm_enable_bit || dec.clear_err_bit != cmd.clear_err_bit || dec.collision_stage != cmd.collision_stage || dec.work_frame_idx != cmd.work_frame_idx || dec.tool_frame_idx != cmd.tool_frame_idx)) __builtin_trap();
        if (uwrosv2_realman_realman_arm_enable_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_realman_realman_arm_enable_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_realman_realman_arm_state_client_set_arm_power_and_collision(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem RealmanCanfdMoveClient (rm_ros_interfaces::msg::Movej / Jointpos) -> RealmanMoveJServoCmd */
    {
        uwrosv2_realman_realman_canfd_move_client_t sub = uwrosv2_realman_realman_canfd_move_client_init(&client);
        uwrosv2_realman_realman_move_j_servo_cmd_t cmd = uwrosv2_realman_realman_move_j_servo_cmd_sample();
        uwrosv2_realman_realman_move_j_servo_cmd_t bad = cmd; bad.cmd_kind_code = INT32_C(18);
        uwrosv2_realman_realman_move_j_servo_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_realman_realman_move_j_servo_cmd_validate(&bad) != 0 || uwrosv2_realman_realman_move_j_servo_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_realman_realman_canfd_move_client_send_movej_canfd(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_realman_realman_move_j_servo_cmd_validate(&cmd) == 0 || uwrosv2_realman_realman_move_j_servo_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_realman_realman_move_j_servo_cmd_decode(w24, sizeof w24, &dec) || (dec.cmd_kind_code != cmd.cmd_kind_code || dec.joint_idx != cmd.joint_idx || dec.angle_mdeg != cmd.angle_mdeg || dec.speed_pct != cmd.speed_pct || dec.follow_flag_bit != cmd.follow_flag_bit)) __builtin_trap();
        if (uwrosv2_realman_realman_move_j_servo_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_realman_realman_move_j_servo_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_realman_realman_canfd_move_client_send_movej_canfd(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem RealmanForceGripperClient (rm_ros_interfaces::msg::Gripperpick / Handposture) -> RealmanForceGripperCmd */
    {
        uwrosv2_realman_realman_force_gripper_client_t sub = uwrosv2_realman_realman_force_gripper_client_init(&client);
        uwrosv2_realman_realman_force_gripper_cmd_t cmd = uwrosv2_realman_realman_force_gripper_cmd_sample();
        uwrosv2_realman_realman_force_gripper_cmd_t bad = cmd; bad.effector_op_code = INT32_C(15);
        uwrosv2_realman_realman_force_gripper_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_realman_realman_force_gripper_cmd_validate(&bad) != 0 || uwrosv2_realman_realman_force_gripper_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_realman_realman_force_gripper_client_pick_gripper_and_zero_force(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_realman_realman_force_gripper_cmd_validate(&cmd) == 0 || uwrosv2_realman_realman_force_gripper_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_realman_realman_force_gripper_cmd_decode(w24, sizeof w24, &dec) || (dec.effector_op_code != cmd.effector_op_code || dec.gripper_speed_u16 != cmd.gripper_speed_u16 || dec.gripper_force_u16 != cmd.gripper_force_u16 || dec.force_zero_bit != cmd.force_zero_bit || dec.hand_posture_idx != cmd.hand_posture_idx)) __builtin_trap();
        if (uwrosv2_realman_realman_force_gripper_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_realman_realman_force_gripper_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_realman_realman_force_gripper_client_pick_gripper_and_zero_force(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem RealmanRealtimeTelemetryClient (rm_ros_interfaces::msg::Jointerrorcode / Armstate) -> RealmanArmTelemetry */
    {
        uwrosv2_realman_realman_realtime_telemetry_client_t sub = uwrosv2_realman_realman_realtime_telemetry_client_init(&client);
        uwrosv2_realman_realman_arm_telemetry_t cmd = uwrosv2_realman_realman_arm_telemetry_sample();
        uwrosv2_realman_realman_arm_telemetry_t bad = cmd; bad.arm_err_code = INT32_C(99999);
        uwrosv2_realman_realman_arm_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_realman_realman_arm_telemetry_validate(&bad) != 0 || uwrosv2_realman_realman_arm_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_realman_realman_realtime_telemetry_client_decode_joint_error_and_state(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_realman_realman_arm_telemetry_validate(&cmd) == 0 || uwrosv2_realman_realman_arm_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_realman_realman_arm_telemetry_decode(w24, sizeof w24, &dec) || (dec.arm_err_code != cmd.arm_err_code || dec.joint_err_mask != cmd.joint_err_mask || dec.meas_angle_mdeg != cmd.meas_angle_mdeg || dec.joint_current_ma != cmd.joint_current_ma || dec.force_fz_mn != cmd.force_fz_mn)) __builtin_trap();
        if (uwrosv2_realman_realman_arm_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_realman_realman_arm_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_realman_realman_realtime_telemetry_client_decode_joint_error_and_state(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_realman_realman_move_j_servo_cmd_t b1 = uwrosv2_realman_realman_move_j_servo_cmd_sample();
        uwrosv2_realman_realman_arm_telemetry_t b3 = uwrosv2_realman_realman_arm_telemetry_sample();
        if (uwrosv2_realman_realman_move_j_servo_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_realman_realman_arm_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_realman_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_realman_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_realman_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_realman_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_realman_agp_page_t dp0, dp1;
        if (!uwrosv2_realman_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_realman_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_realman_realman_move_j_servo_cmd_t d1; uwrosv2_realman_realman_arm_telemetry_t d3;
        if (!uwrosv2_realman_realman_move_j_servo_cmd_decode(reasm, 24u, &d1) || !uwrosv2_realman_realman_arm_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.cmd_kind_code != b1.cmd_kind_code || d3.arm_err_code != b3.arm_err_code) __builtin_trap();
        if (uwrosv2_realman_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_realman_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_REALMAN_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_REALMAN_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_realman_mujoco_admit_target_mrad(500) || uwrosv2_realman_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_realman_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_realman_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_realman_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_realman_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_realman_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_realman_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
