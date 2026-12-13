/*
 * Complete flexiv C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/flexiv/robot.h>
#include <string.h>

static const uint8_t sample_frame[6] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x01
};
static const uint8_t sample_be[6] = {
    0x00, 0x00, 0x00, 0x00, 0x06, 0x01
};
static const uint8_t ws_guest[25] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00
};
static const uint8_t ws_wire[29] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[28] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_flexiv_observation_t expected = uwrosv2_flexiv_observation_sample();
    uwrosv2_flexiv_observation_t actual;
    if (!uwrosv2_flexiv_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_flexiv_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.pin != expected.pin) __builtin_trap();
    if (actual.state != expected.state) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_flexiv_observation_t sample = uwrosv2_flexiv_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_flexiv_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_flexiv_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_flexiv_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_flexiv_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_flexiv_client_t client = uwrosv2_flexiv_client_init(0u, UINT64_C(0));
    if (uwrosv2_flexiv_client_version() != UWROSV2_FLEXIV_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_flexiv_client_profile() != UWROSV2_FLEXIV_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[89];
    uint8_t wbuf[93];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_flexiv_client_decode_wire(&client, UINT32_C(120001644), 0, ws_wire, 29, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 25u || memcmp(gbuf, ws_guest, 25) != 0) __builtin_trap();
    if (uwrosv2_flexiv_client_encode_wire(&client, UINT32_C(120001644), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 29u || memcmp(wbuf, ws_wire, 29) != 0) __builtin_trap();
    if (uwrosv2_flexiv_client_decode_wire(&client, UINT32_C(120001644), 0, ws_bad, 28, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_FLEXIV_DOMAIN_DOF != 7u || UWROSV2_FLEXIV_DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (UWROSV2_FLEXIV_FLEXIV_MODE_IDLE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_FLEXIV_WIRE_TYPE_COUNT != 80u || UWROSV2_FLEXIV_OFFICIAL_RECORD_COUNT != 80u || UWROSV2_FLEXIV_ROUTE_COUNT != 4915u) __builtin_trap();
    if (uwrosv2_flexiv_has_official_record("__wros_nonexistent__") || uwrosv2_flexiv_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_flexiv_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_flexiv_has_route("/dynamic_joint_states")) __builtin_trap();
    if (!uwrosv2_flexiv_has_native_method("Gripper.getGripperStates") || uwrosv2_flexiv_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_flexiv_has_native_group("flexiv_rdk")) __builtin_trap();
    /* Phase 2: Subsystem FlexivModeLifecycleClient (flexiv::rdk::Robot::Enable / SetMode / ClearFault) -> FlexivOperationalModeCmd */
    {
        uwrosv2_flexiv_flexiv_mode_lifecycle_client_t sub = uwrosv2_flexiv_flexiv_mode_lifecycle_client_init(&client);
        uwrosv2_flexiv_flexiv_operational_mode_cmd_t cmd = uwrosv2_flexiv_flexiv_operational_mode_cmd_sample();
        uwrosv2_flexiv_flexiv_operational_mode_cmd_t bad = cmd; bad.rdk_mode_code = INT32_C(99);
        uwrosv2_flexiv_flexiv_operational_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_flexiv_flexiv_operational_mode_cmd_validate(&bad) != 0 || uwrosv2_flexiv_flexiv_operational_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_mode_lifecycle_client_enable_and_set_rdk_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_operational_mode_cmd_validate(&cmd) == 0 || uwrosv2_flexiv_flexiv_operational_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_flexiv_flexiv_operational_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.rdk_mode_code != cmd.rdk_mode_code || dec.enable_drive_bit != cmd.enable_drive_bit || dec.clear_fault_bit != cmd.clear_fault_bit || dec.plan_index_id != cmd.plan_index_id || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_operational_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_flexiv_flexiv_operational_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_mode_lifecycle_client_enable_and_set_rdk_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem FlexivRtTorqueMotionClient (flexiv::rdk::Robot::StreamJointTorque) -> FlexivRtJointTorqueCmd */
    {
        uwrosv2_flexiv_flexiv_rt_torque_motion_client_t sub = uwrosv2_flexiv_flexiv_rt_torque_motion_client_init(&client);
        uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t cmd = uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_sample();
        uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t bad = cmd; bad.control_mode_code = INT32_C(18);
        uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_validate(&bad) != 0 || uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_rt_torque_motion_client_stream_joint_torque_command(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_validate(&cmd) == 0 || uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_decode(w24, sizeof w24, &dec) || (dec.control_mode_code != cmd.control_mode_code || dec.axis_index != cmd.axis_index || dec.pos_q_mrad != cmd.pos_q_mrad || dec.torque_mnm != cmd.torque_mnm || dec.max_vel_mrad_s != cmd.max_vel_mrad_s)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_rt_torque_motion_client_stream_joint_torque_command(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem FlexivCartesianGripperClient (flexiv::rdk::Gripper::Grasp / Robot::SetCartesianImpedance) -> FlexivCartesianImpedanceCmd */
    {
        uwrosv2_flexiv_flexiv_cartesian_gripper_client_t sub = uwrosv2_flexiv_flexiv_cartesian_gripper_client_init(&client);
        uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t cmd = uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_sample();
        uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t bad = cmd; bad.gripper_op_code = INT32_C(19);
        uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_validate(&bad) != 0 || uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_validate(&cmd) == 0 || uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_decode(w24, sizeof w24, &dec) || (dec.gripper_op_code != cmd.gripper_op_code || dec.width_um != cmd.width_um || dec.force_limit_mn != cmd.force_limit_mn || dec.trans_stiff_n_m != cmd.trans_stiff_n_m || dec.do_port_mask != cmd.do_port_mask)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem FlexivRobotStatesClient (flexiv_msgs::msg::Digital / flexiv::rdk::RobotStates) -> FlexivRobotStatesTelemetry */
    {
        uwrosv2_flexiv_flexiv_robot_states_client_t sub = uwrosv2_flexiv_flexiv_robot_states_client_init(&client);
        uwrosv2_flexiv_flexiv_robot_states_telemetry_t cmd = uwrosv2_flexiv_flexiv_robot_states_telemetry_sample();
        uwrosv2_flexiv_flexiv_robot_states_telemetry_t bad = cmd; bad.rdk_mode_code = INT32_C(99);
        uwrosv2_flexiv_flexiv_robot_states_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_flexiv_flexiv_robot_states_telemetry_validate(&bad) != 0 || uwrosv2_flexiv_flexiv_robot_states_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_robot_states_client_decode_robot_states_and_digital_io(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_robot_states_telemetry_validate(&cmd) == 0 || uwrosv2_flexiv_flexiv_robot_states_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_flexiv_flexiv_robot_states_telemetry_decode(w24, sizeof w24, &dec) || (dec.rdk_mode_code != cmd.rdk_mode_code || dec.fault_state_bit != cmd.fault_state_bit || dec.joint_q_mrad != cmd.joint_q_mrad || dec.ext_force_mn != cmd.ext_force_mn || dec.digital_in_mask != cmd.digital_in_mask)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_robot_states_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_flexiv_flexiv_robot_states_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_robot_states_client_decode_robot_states_and_digital_io(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t b1 = uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_sample();
        uwrosv2_flexiv_flexiv_robot_states_telemetry_t b3 = uwrosv2_flexiv_flexiv_robot_states_telemetry_sample();
        if (uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_flexiv_flexiv_robot_states_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_flexiv_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_flexiv_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_flexiv_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_flexiv_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_flexiv_agp_page_t dp0, dp1;
        if (!uwrosv2_flexiv_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_flexiv_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t d1; uwrosv2_flexiv_flexiv_robot_states_telemetry_t d3;
        if (!uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_decode(reasm, 24u, &d1) || !uwrosv2_flexiv_flexiv_robot_states_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.control_mode_code != b1.control_mode_code || d3.rdk_mode_code != b3.rdk_mode_code) __builtin_trap();
        if (uwrosv2_flexiv_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_flexiv_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_FLEXIV_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_FLEXIV_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_flexiv_mujoco_admit_target_mrad(500) || uwrosv2_flexiv_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_flexiv_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_flexiv_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_flexiv_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_flexiv_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_flexiv_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_flexiv_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
