/*
 * Complete kinova C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/kinova/robot.h>
#include <string.h>

static const uint8_t sample_frame[56] = {
    0xd2, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x96, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x42, 0x00, 0x00, 0x29, 0x42,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[1] = {
    0x00
};
static const uint8_t ws_wire[5] = {
    0x00, 0x01, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[4] = {
    0x00, 0x01, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_kinova_observation_t expected = uwrosv2_kinova_observation_sample();
    uwrosv2_kinova_observation_t actual;
    if (!uwrosv2_kinova_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_kinova_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.feedback_id_identifier != expected.feedback_id_identifier) __builtin_trap();
    if (actual.jitter_comm != expected.jitter_comm) __builtin_trap();
    if (actual.voltage != expected.voltage) __builtin_trap();
    if (actual.temperature_motor != expected.temperature_motor) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_kinova_observation_t sample = uwrosv2_kinova_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_kinova_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_kinova_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_kinova_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_kinova_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_kinova_client_t client = uwrosv2_kinova_client_init(0u, UINT64_C(0));
    if (uwrosv2_kinova_client_version() != UWROSV2_KINOVA_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_kinova_client_profile() != UWROSV2_KINOVA_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[65];
    uint8_t wbuf[69];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_kinova_client_decode_wire(&client, UINT32_C(73513993), 0, ws_wire, 5, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 1u || memcmp(gbuf, ws_guest, 1) != 0) __builtin_trap();
    if (uwrosv2_kinova_client_encode_wire(&client, UINT32_C(73513993), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 5u || memcmp(wbuf, ws_wire, 5) != 0) __builtin_trap();
    if (uwrosv2_kinova_client_decode_wire(&client, UINT32_C(73513993), 0, ws_bad, 4, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_KINOVA_DOMAIN_DOF != 7u || UWROSV2_KINOVA_DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (UWROSV2_KINOVA_KORTEX_SERVO_SINGLE_LEVEL != INT32_C(2)) __builtin_trap();
    if (UWROSV2_KINOVA_WIRE_TYPE_COUNT != 55u || UWROSV2_KINOVA_OFFICIAL_RECORD_COUNT != 55u || UWROSV2_KINOVA_ROUTE_COUNT != 11489u) __builtin_trap();
    if (uwrosv2_kinova_has_official_record("__wros_nonexistent__") || uwrosv2_kinova_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_kinova_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_kinova_has_route("/arm_joint_angles/feedback")) __builtin_trap();
    if (!uwrosv2_kinova_has_native_method("ethcomm.Ethernet_Communication_BroadcastSendPacket") || uwrosv2_kinova_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_kinova_has_native_group("kinova_classic")) __builtin_trap();
    /* Phase 2: Subsystem KortexBaseConfigClient (Kinova::Api::Base::BaseClient / ActuatorConfigClient) -> KortexServoingModeCmd */
    {
        uwrosv2_kinova_kortex_base_config_client_t sub = uwrosv2_kinova_kortex_base_config_client_init(&client);
        uwrosv2_kinova_kortex_servoing_mode_cmd_t cmd = uwrosv2_kinova_kortex_servoing_mode_cmd_sample();
        uwrosv2_kinova_kortex_servoing_mode_cmd_t bad = cmd; bad.servoing_mode_code = INT32_C(25);
        uwrosv2_kinova_kortex_servoing_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_kinova_kortex_servoing_mode_cmd_validate(&bad) != 0 || uwrosv2_kinova_kortex_servoing_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_kinova_kortex_base_config_client_configure_servoing_and_faults(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_kinova_kortex_servoing_mode_cmd_validate(&cmd) == 0 || uwrosv2_kinova_kortex_servoing_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_kinova_kortex_servoing_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.servoing_mode_code != cmd.servoing_mode_code || dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.clear_faults_bit != cmd.clear_faults_bit || dec.brake_engage_bit != cmd.brake_engage_bit || dec.session_id != cmd.session_id)) __builtin_trap();
        if (uwrosv2_kinova_kortex_servoing_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_kinova_kortex_servoing_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_kinova_kortex_base_config_client_configure_servoing_and_faults(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem KortexBaseCyclicClient (Kinova::Api::BaseCyclic::BaseCyclicClient::Refresh) -> KortexCyclicActuatorCmd */
    {
        uwrosv2_kinova_kortex_base_cyclic_client_t sub = uwrosv2_kinova_kortex_base_cyclic_client_init(&client);
        uwrosv2_kinova_kortex_cyclic_actuator_cmd_t cmd = uwrosv2_kinova_kortex_cyclic_actuator_cmd_sample();
        uwrosv2_kinova_kortex_cyclic_actuator_cmd_t bad = cmd; bad.actuator_idx = INT32_C(16);
        uwrosv2_kinova_kortex_cyclic_actuator_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_kinova_kortex_cyclic_actuator_cmd_validate(&bad) != 0 || uwrosv2_kinova_kortex_cyclic_actuator_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_kinova_kortex_base_cyclic_client_refresh_cyclic_actuator_cmd(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_kinova_kortex_cyclic_actuator_cmd_validate(&cmd) == 0 || uwrosv2_kinova_kortex_cyclic_actuator_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_kinova_kortex_cyclic_actuator_cmd_decode(w24, sizeof w24, &dec) || (dec.actuator_idx != cmd.actuator_idx || dec.cmd_flags != cmd.cmd_flags || dec.position_mdeg != cmd.position_mdeg || dec.velocity_mdeg_s != cmd.velocity_mdeg_s || dec.torque_mnm != cmd.torque_mnm)) __builtin_trap();
        if (uwrosv2_kinova_kortex_cyclic_actuator_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_kinova_kortex_cyclic_actuator_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_kinova_kortex_base_cyclic_client_refresh_cyclic_actuator_cmd(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem KortexGripperClient (Kinova::Api::Base::SendGripperCommand) -> KortexGripperFingerCmd */
    {
        uwrosv2_kinova_kortex_gripper_client_t sub = uwrosv2_kinova_kortex_gripper_client_init(&client);
        uwrosv2_kinova_kortex_gripper_finger_cmd_t cmd = uwrosv2_kinova_kortex_gripper_finger_cmd_sample();
        uwrosv2_kinova_kortex_gripper_finger_cmd_t bad = cmd; bad.gripper_mode_code = INT32_C(18);
        uwrosv2_kinova_kortex_gripper_finger_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_kinova_kortex_gripper_finger_cmd_validate(&bad) != 0 || uwrosv2_kinova_kortex_gripper_finger_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_kinova_kortex_gripper_client_send_gripper_command(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_kinova_kortex_gripper_finger_cmd_validate(&cmd) == 0 || uwrosv2_kinova_kortex_gripper_finger_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_kinova_kortex_gripper_finger_cmd_decode(w24, sizeof w24, &dec) || (dec.gripper_mode_code != cmd.gripper_mode_code || dec.finger_id != cmd.finger_id || dec.position_permille != cmd.position_permille || dec.speed_permille != cmd.speed_permille || dec.force_permille != cmd.force_permille)) __builtin_trap();
        if (uwrosv2_kinova_kortex_gripper_finger_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_kinova_kortex_gripper_finger_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_kinova_kortex_gripper_client_send_gripper_command(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem KortexFeedbackTelemetryClient (kortex_driver::ActuatorCyclic_Feedback) -> KortexCyclicTelemetry */
    {
        uwrosv2_kinova_kortex_feedback_telemetry_client_t sub = uwrosv2_kinova_kortex_feedback_telemetry_client_init(&client);
        uwrosv2_kinova_kortex_cyclic_telemetry_t cmd = uwrosv2_kinova_kortex_cyclic_telemetry_sample();
        uwrosv2_kinova_kortex_cyclic_telemetry_t bad = cmd; bad.arm_state_code = INT32_C(66);
        uwrosv2_kinova_kortex_cyclic_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_kinova_kortex_cyclic_telemetry_validate(&bad) != 0 || uwrosv2_kinova_kortex_cyclic_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_kinova_kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_kinova_kortex_cyclic_telemetry_validate(&cmd) == 0 || uwrosv2_kinova_kortex_cyclic_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_kinova_kortex_cyclic_telemetry_decode(w24, sizeof w24, &dec) || (dec.arm_state_code != cmd.arm_state_code || dec.bus_voltage_mv != cmd.bus_voltage_mv || dec.actuator_pos_mdeg != cmd.actuator_pos_mdeg || dec.motor_current_ma != cmd.motor_current_ma || dec.fault_bank_a != cmd.fault_bank_a)) __builtin_trap();
        if (uwrosv2_kinova_kortex_cyclic_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_kinova_kortex_cyclic_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_kinova_kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_kinova_kortex_cyclic_actuator_cmd_t b1 = uwrosv2_kinova_kortex_cyclic_actuator_cmd_sample();
        uwrosv2_kinova_kortex_cyclic_telemetry_t b3 = uwrosv2_kinova_kortex_cyclic_telemetry_sample();
        if (uwrosv2_kinova_kortex_cyclic_actuator_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_kinova_kortex_cyclic_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_kinova_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_kinova_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_kinova_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_kinova_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_kinova_agp_page_t dp0, dp1;
        if (!uwrosv2_kinova_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_kinova_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_kinova_kortex_cyclic_actuator_cmd_t d1; uwrosv2_kinova_kortex_cyclic_telemetry_t d3;
        if (!uwrosv2_kinova_kortex_cyclic_actuator_cmd_decode(reasm, 24u, &d1) || !uwrosv2_kinova_kortex_cyclic_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.actuator_idx != b1.actuator_idx || d3.arm_state_code != b3.arm_state_code) __builtin_trap();
        if (uwrosv2_kinova_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_kinova_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_KINOVA_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_KINOVA_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_kinova_mujoco_admit_target_mrad(500) || uwrosv2_kinova_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_kinova_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_kinova_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_kinova_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_kinova_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_kinova_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_kinova_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
