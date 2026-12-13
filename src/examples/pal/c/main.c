/*
 * Complete pal C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/pal/robot.h>
#include <string.h>

static const uint8_t sample_frame[5] = {
    0x03, 0x00, 0x00, 0x87, 0x42
};
static const uint8_t ws_guest[5] = {
    0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[5] = {
    0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[4] = {
    0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_pal_observation_t expected = uwrosv2_pal_observation_sample();
    uwrosv2_pal_observation_t actual;
    if (!uwrosv2_pal_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_pal_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.charge_state != expected.charge_state) __builtin_trap();
    if (actual.battery_percentage != expected.battery_percentage) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_pal_observation_t sample = uwrosv2_pal_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_pal_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_pal_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_pal_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_pal_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_pal_client_t client = uwrosv2_pal_client_init(0u, UINT64_C(0));
    if (uwrosv2_pal_client_version() != UWROSV2_PAL_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_pal_client_profile() != UWROSV2_PAL_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[69];
    uint8_t wbuf[69];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_pal_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 5, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 5u || memcmp(gbuf, ws_guest, 5) != 0) __builtin_trap();
    if (uwrosv2_pal_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 5u || memcmp(wbuf, ws_wire, 5) != 0) __builtin_trap();
    if (uwrosv2_pal_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 4, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_PAL_DOMAIN_DOF != 14u || UWROSV2_PAL_DOMAIN_CONTROL_HZ != 200u) __builtin_trap();
    if (UWROSV2_PAL_PAL_CHARGE_FULL != INT32_C(5)) __builtin_trap();
    if (UWROSV2_PAL_WIRE_TYPE_COUNT != 1u || UWROSV2_PAL_OFFICIAL_RECORD_COUNT != 18u || UWROSV2_PAL_ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2_pal_has_official_record("__wros_nonexistent__") || uwrosv2_pal_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_pal_has_official_record("pal_device_msgs/BatteryState")) __builtin_trap();
    if (!uwrosv2_pal_has_route("/pal/read")) __builtin_trap();
    if (!uwrosv2_pal_has_native_method("PlayMotionClient::sendGoal") || uwrosv2_pal_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_pal_has_native_group("pal_device_msgs")) __builtin_trap();
    /* Phase 2: Subsystem PalMotionManagerClient (play_motion2_msgs::action::PlayMotion2 / ControllerManager) -> PalPlayMotionModeCmd */
    {
        uwrosv2_pal_pal_motion_manager_client_t sub = uwrosv2_pal_pal_motion_manager_client_init(&client);
        uwrosv2_pal_pal_play_motion_mode_cmd_t cmd = uwrosv2_pal_pal_play_motion_mode_cmd_sample();
        uwrosv2_pal_pal_play_motion_mode_cmd_t bad = cmd; bad.motion_preset_code = INT32_C(99);
        uwrosv2_pal_pal_play_motion_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_pal_pal_play_motion_mode_cmd_validate(&bad) != 0 || uwrosv2_pal_pal_play_motion_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_pal_pal_motion_manager_client_execute_play_motion_preset(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_pal_pal_play_motion_mode_cmd_validate(&cmd) == 0 || uwrosv2_pal_pal_play_motion_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_pal_pal_play_motion_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.motion_preset_code != cmd.motion_preset_code || dec.skip_planning_bit != cmd.skip_planning_bit || dec.controller_slot_idx != cmd.controller_slot_idx || dec.activate_ctrl_bit != cmd.activate_ctrl_bit || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_pal_pal_play_motion_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_pal_pal_play_motion_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_pal_pal_motion_manager_client_execute_play_motion_preset(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem PalWholeBodyTrajClient (control_msgs::action::FollowJointTrajectory) -> PalWholeBodyJointCmd */
    {
        uwrosv2_pal_pal_whole_body_traj_client_t sub = uwrosv2_pal_pal_whole_body_traj_client_init(&client);
        uwrosv2_pal_pal_whole_body_joint_cmd_t cmd = uwrosv2_pal_pal_whole_body_joint_cmd_sample();
        uwrosv2_pal_pal_whole_body_joint_cmd_t bad = cmd; bad.group_idx = INT32_C(12);
        uwrosv2_pal_pal_whole_body_joint_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_pal_pal_whole_body_joint_cmd_validate(&bad) != 0 || uwrosv2_pal_pal_whole_body_joint_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_pal_pal_whole_body_traj_client_send_torso_and_arm_goal(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_pal_pal_whole_body_joint_cmd_validate(&cmd) == 0 || uwrosv2_pal_pal_whole_body_joint_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_pal_pal_whole_body_joint_cmd_decode(w24, sizeof w24, &dec) || (dec.group_idx != cmd.group_idx || dec.joint_idx != cmd.joint_idx || dec.torso_lift_mm != cmd.torso_lift_mm || dec.arm_q_mrad != cmd.arm_q_mrad || dec.base_vx_mm_s != cmd.base_vx_mm_s)) __builtin_trap();
        if (uwrosv2_pal_pal_whole_body_joint_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_pal_pal_whole_body_joint_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_pal_pal_whole_body_traj_client_send_torso_and_arm_goal(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem PalGripperTtsClient (pal_interaction_msgs::action::Tts / GripperCommand) -> PalGripperSpeechCmd */
    {
        uwrosv2_pal_pal_gripper_tts_client_t sub = uwrosv2_pal_pal_gripper_tts_client_init(&client);
        uwrosv2_pal_pal_gripper_speech_cmd_t cmd = uwrosv2_pal_pal_gripper_speech_cmd_sample();
        uwrosv2_pal_pal_gripper_speech_cmd_t bad = cmd; bad.gripper_op_code = INT32_C(19);
        uwrosv2_pal_pal_gripper_speech_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_pal_pal_gripper_speech_cmd_validate(&bad) != 0 || uwrosv2_pal_pal_gripper_speech_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_pal_pal_gripper_tts_client_command_gripper_and_tts(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_pal_pal_gripper_speech_cmd_validate(&cmd) == 0 || uwrosv2_pal_pal_gripper_speech_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_pal_pal_gripper_speech_cmd_decode(w24, sizeof w24, &dec) || (dec.gripper_op_code != cmd.gripper_op_code || dec.finger_gap_um != cmd.finger_gap_um || dec.effort_mn != cmd.effort_mn || dec.tts_phrase_id != cmd.tts_phrase_id || dec.head_tilt_mrad != cmd.head_tilt_mrad)) __builtin_trap();
        if (uwrosv2_pal_pal_gripper_speech_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_pal_pal_gripper_speech_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_pal_pal_gripper_tts_client_command_gripper_and_tts(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem PalDiagnosticsClient (pal_device_msgs::msg::BatteryState) -> PalControllerTelemetry */
    {
        uwrosv2_pal_pal_diagnostics_client_t sub = uwrosv2_pal_pal_diagnostics_client_init(&client);
        uwrosv2_pal_pal_controller_telemetry_t cmd = uwrosv2_pal_pal_controller_telemetry_sample();
        uwrosv2_pal_pal_controller_telemetry_t bad = cmd; bad.charge_level_code = INT32_C(88);
        uwrosv2_pal_pal_controller_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_pal_pal_controller_telemetry_validate(&bad) != 0 || uwrosv2_pal_pal_controller_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_pal_pal_diagnostics_client_read_battery_and_diagnostics(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_pal_pal_controller_telemetry_validate(&cmd) == 0 || uwrosv2_pal_pal_controller_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_pal_pal_controller_telemetry_decode(w24, sizeof w24, &dec) || (dec.charge_level_code != cmd.charge_level_code || dec.batt_voltage_mv != cmd.batt_voltage_mv || dec.torso_meas_mm != cmd.torso_meas_mm || dec.arm_meas_mrad != cmd.arm_meas_mrad || dec.estop_active_bit != cmd.estop_active_bit)) __builtin_trap();
        if (uwrosv2_pal_pal_controller_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_pal_pal_controller_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_pal_pal_diagnostics_client_read_battery_and_diagnostics(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_pal_pal_whole_body_joint_cmd_t b1 = uwrosv2_pal_pal_whole_body_joint_cmd_sample();
        uwrosv2_pal_pal_controller_telemetry_t b3 = uwrosv2_pal_pal_controller_telemetry_sample();
        if (uwrosv2_pal_pal_whole_body_joint_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_pal_pal_controller_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_pal_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_pal_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_pal_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_pal_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_pal_agp_page_t dp0, dp1;
        if (!uwrosv2_pal_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_pal_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_pal_pal_whole_body_joint_cmd_t d1; uwrosv2_pal_pal_controller_telemetry_t d3;
        if (!uwrosv2_pal_pal_whole_body_joint_cmd_decode(reasm, 24u, &d1) || !uwrosv2_pal_pal_controller_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.group_idx != b1.group_idx || d3.charge_level_code != b3.charge_level_code) __builtin_trap();
        if (uwrosv2_pal_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_pal_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_PAL_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_PAL_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_pal_mujoco_admit_target_mrad(500) || uwrosv2_pal_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_pal_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_pal_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_pal_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_pal_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_pal_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_pal_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
