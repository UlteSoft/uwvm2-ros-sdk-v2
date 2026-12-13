/*
 * Complete ufactory C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ufactory/robot.h>
#include <string.h>

static const uint8_t sample_frame[16] = {
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x60, 0x40
};
static const uint8_t ws_guest[16] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[16] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[15] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_ufactory_observation_t expected = uwrosv2_ufactory_observation_sample();
    uwrosv2_ufactory_observation_t actual;
    if (!uwrosv2_ufactory_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_ufactory_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.digital_1 != expected.digital_1) __builtin_trap();
    if (actual.digital_2 != expected.digital_2) __builtin_trap();
    if (actual.analog_1 != expected.analog_1) __builtin_trap();
    if (actual.analog_2 != expected.analog_2) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_ufactory_observation_t sample = uwrosv2_ufactory_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_ufactory_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_ufactory_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_ufactory_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_ufactory_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_ufactory_client_t client = uwrosv2_ufactory_client_init(0u, UINT64_C(0));
    if (uwrosv2_ufactory_client_version() != UWROSV2_UFACTORY_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_ufactory_client_profile() != UWROSV2_UFACTORY_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[80];
    uint8_t wbuf[80];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_ufactory_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 16, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 16u || memcmp(gbuf, ws_guest, 16) != 0) __builtin_trap();
    if (uwrosv2_ufactory_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 16u || memcmp(wbuf, ws_wire, 16) != 0) __builtin_trap();
    if (uwrosv2_ufactory_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 15, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_UFACTORY_DOMAIN_DOF != 7u || UWROSV2_UFACTORY_DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (UWROSV2_UFACTORY_XARM_MODE_POS_TRAJ != INT32_C(0)) __builtin_trap();
    if (UWROSV2_UFACTORY_WIRE_TYPE_COUNT != 1u || UWROSV2_UFACTORY_OFFICIAL_RECORD_COUNT != 20u || UWROSV2_UFACTORY_ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2_ufactory_has_official_record("__wros_nonexistent__") || uwrosv2_ufactory_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ufactory_has_official_record("xarm_msgs/IOState")) __builtin_trap();
    if (!uwrosv2_ufactory_has_route("/ufactory/read")) __builtin_trap();
    if (!uwrosv2_ufactory_has_native_method("XArmAPI::motion_enable") || uwrosv2_ufactory_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ufactory_has_native_group("xarm_msgs")) __builtin_trap();
    /* Phase 2: Subsystem XArmMotionStateClient (xarm_msgs::srv::SetInt16 / Call) -> XArmAxisStateModeCmd */
    {
        uwrosv2_ufactory_x_arm_motion_state_client_t sub = uwrosv2_ufactory_x_arm_motion_state_client_init(&client);
        uwrosv2_ufactory_x_arm_axis_state_mode_cmd_t cmd = uwrosv2_ufactory_x_arm_axis_state_mode_cmd_sample();
        uwrosv2_ufactory_x_arm_axis_state_mode_cmd_t bad = cmd; bad.motion_enable_bit = INT32_C(9);
        uwrosv2_ufactory_x_arm_axis_state_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ufactory_x_arm_axis_state_mode_cmd_validate(&bad) != 0 || uwrosv2_ufactory_x_arm_axis_state_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_motion_state_client_enable_and_configure_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_axis_state_mode_cmd_validate(&cmd) == 0 || uwrosv2_ufactory_x_arm_axis_state_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ufactory_x_arm_axis_state_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.motion_enable_bit != cmd.motion_enable_bit || dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.robot_state_req != cmd.robot_state_req || dec.clean_error_bit != cmd.clean_error_bit || dec.axis_dof_cnt != cmd.axis_dof_cnt)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_axis_state_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ufactory_x_arm_axis_state_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_motion_state_client_enable_and_configure_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem XArmServoMotionClient (xarm_msgs::srv::MoveJoint) -> XArmServoJointCmd */
    {
        uwrosv2_ufactory_x_arm_servo_motion_client_t sub = uwrosv2_ufactory_x_arm_servo_motion_client_init(&client);
        uwrosv2_ufactory_x_arm_servo_joint_cmd_t cmd = uwrosv2_ufactory_x_arm_servo_joint_cmd_sample();
        uwrosv2_ufactory_x_arm_servo_joint_cmd_t bad = cmd; bad.servo_stream_bit = INT32_C(8);
        uwrosv2_ufactory_x_arm_servo_joint_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ufactory_x_arm_servo_joint_cmd_validate(&bad) != 0 || uwrosv2_ufactory_x_arm_servo_joint_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_servo_motion_client_send_servo_joint_setpoint(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_servo_joint_cmd_validate(&cmd) == 0 || uwrosv2_ufactory_x_arm_servo_joint_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ufactory_x_arm_servo_joint_cmd_decode(w24, sizeof w24, &dec) || (dec.servo_stream_bit != cmd.servo_stream_bit || dec.axis_index != cmd.axis_index || dec.angle_mdeg != cmd.angle_mdeg || dec.speed_mdeg_s != cmd.speed_mdeg_s || dec.acc_mdeg_s2 != cmd.acc_mdeg_s2)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_servo_joint_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ufactory_x_arm_servo_joint_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_servo_motion_client_send_servo_joint_setpoint(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem XArmGripperCioClient (xarm_msgs::srv::GripperMove / SetDigitalIO) -> XArmGripperIoCmd */
    {
        uwrosv2_ufactory_x_arm_gripper_cio_client_t sub = uwrosv2_ufactory_x_arm_gripper_cio_client_init(&client);
        uwrosv2_ufactory_x_arm_gripper_io_cmd_t cmd = uwrosv2_ufactory_x_arm_gripper_io_cmd_sample();
        uwrosv2_ufactory_x_arm_gripper_io_cmd_t bad = cmd; bad.gripper_enable_bit = INT32_C(6);
        uwrosv2_ufactory_x_arm_gripper_io_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ufactory_x_arm_gripper_io_cmd_validate(&bad) != 0 || uwrosv2_ufactory_x_arm_gripper_io_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_gripper_cio_client_control_gripper_and_gpio(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_gripper_io_cmd_validate(&cmd) == 0 || uwrosv2_ufactory_x_arm_gripper_io_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ufactory_x_arm_gripper_io_cmd_decode(w24, sizeof w24, &dec) || (dec.gripper_enable_bit != cmd.gripper_enable_bit || dec.gripper_pos_ticks != cmd.gripper_pos_ticks || dec.gripper_speed_ticks != cmd.gripper_speed_ticks || dec.tgpio_do_mask != cmd.tgpio_do_mask || dec.cgpio_do_mask != cmd.cgpio_do_mask)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_gripper_io_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ufactory_x_arm_gripper_io_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_gripper_cio_client_control_gripper_and_gpio(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem XArmRealtimeTelemetryClient (xarm_msgs::msg::IOState / RobotMsg) -> XArmRealtimeTelemetry */
    {
        uwrosv2_ufactory_x_arm_realtime_telemetry_client_t sub = uwrosv2_ufactory_x_arm_realtime_telemetry_client_init(&client);
        uwrosv2_ufactory_x_arm_realtime_telemetry_t cmd = uwrosv2_ufactory_x_arm_realtime_telemetry_sample();
        uwrosv2_ufactory_x_arm_realtime_telemetry_t bad = cmd; bad.err_code = INT32_C(4096);
        uwrosv2_ufactory_x_arm_realtime_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ufactory_x_arm_realtime_telemetry_validate(&bad) != 0 || uwrosv2_ufactory_x_arm_realtime_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_realtime_telemetry_client_decode_io_and_error_state(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_realtime_telemetry_validate(&cmd) == 0 || uwrosv2_ufactory_x_arm_realtime_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ufactory_x_arm_realtime_telemetry_decode(w24, sizeof w24, &dec) || (dec.err_code != cmd.err_code || dec.warn_code != cmd.warn_code || dec.digital_io_word != cmd.digital_io_word || dec.meas_q_mdeg != cmd.meas_q_mdeg || dec.collision_sens != cmd.collision_sens)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_realtime_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ufactory_x_arm_realtime_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_realtime_telemetry_client_decode_io_and_error_state(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_ufactory_x_arm_servo_joint_cmd_t b1 = uwrosv2_ufactory_x_arm_servo_joint_cmd_sample();
        uwrosv2_ufactory_x_arm_realtime_telemetry_t b3 = uwrosv2_ufactory_x_arm_realtime_telemetry_sample();
        if (uwrosv2_ufactory_x_arm_servo_joint_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ufactory_x_arm_realtime_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ufactory_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_ufactory_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_ufactory_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_ufactory_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_ufactory_agp_page_t dp0, dp1;
        if (!uwrosv2_ufactory_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_ufactory_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_ufactory_x_arm_servo_joint_cmd_t d1; uwrosv2_ufactory_x_arm_realtime_telemetry_t d3;
        if (!uwrosv2_ufactory_x_arm_servo_joint_cmd_decode(reasm, 24u, &d1) || !uwrosv2_ufactory_x_arm_realtime_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.servo_stream_bit != b1.servo_stream_bit || d3.err_code != b3.err_code) __builtin_trap();
        if (uwrosv2_ufactory_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_ufactory_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_UFACTORY_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_UFACTORY_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_ufactory_mujoco_admit_target_mrad(500) || uwrosv2_ufactory_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_ufactory_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_ufactory_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_ufactory_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_ufactory_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_ufactory_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_ufactory_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
