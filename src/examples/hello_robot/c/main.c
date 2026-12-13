/*
 * Complete hello_robot C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/hello_robot/robot.h>
#include <string.h>

static const uint8_t sample_frame[34] = {
    0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41,
    0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[31] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[36] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[35] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_hello_robot_observation_t expected = uwrosv2_hello_robot_observation_sample();
    uwrosv2_hello_robot_observation_t actual;
    if (!uwrosv2_hello_robot_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_hello_robot_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.ax != expected.ax) __builtin_trap();
    if (actual.az != expected.az) __builtin_trap();
    if (actual.a0 != expected.a0) __builtin_trap();
    if (actual.single_tap_count != expected.single_tap_count) __builtin_trap();
    if (actual.timestamp != expected.timestamp) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_hello_robot_observation_t sample = uwrosv2_hello_robot_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_hello_robot_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_hello_robot_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_hello_robot_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_hello_robot_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_hello_robot_client_t client = uwrosv2_hello_robot_client_init(0u, UINT64_C(0));
    if (uwrosv2_hello_robot_client_version() != UWROSV2_HELLO_ROBOT_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_hello_robot_client_profile() != UWROSV2_HELLO_ROBOT_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[95];
    uint8_t wbuf[100];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_hello_robot_client_decode_wire(&client, UINT32_C(27731427), 0, ws_wire, 36, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 31u || memcmp(gbuf, ws_guest, 31) != 0) __builtin_trap();
    if (uwrosv2_hello_robot_client_encode_wire(&client, UINT32_C(27731427), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 36u || memcmp(wbuf, ws_wire, 36) != 0) __builtin_trap();
    if (uwrosv2_hello_robot_client_decode_wire(&client, UINT32_C(27731427), 0, ws_bad, 35, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_HELLO_ROBOT_DOMAIN_DOF != 5u || UWROSV2_HELLO_ROBOT_DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (UWROSV2_HELLO_ROBOT_STRETCH_RUNSTOP_OFF != INT32_C(0)) __builtin_trap();
    if (UWROSV2_HELLO_ROBOT_WIRE_TYPE_COUNT != 120u || UWROSV2_HELLO_ROBOT_OFFICIAL_RECORD_COUNT != 120u || UWROSV2_HELLO_ROBOT_ROUTE_COUNT != 9280u) __builtin_trap();
    if (uwrosv2_hello_robot_has_official_record("__wros_nonexistent__") || uwrosv2_hello_robot_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_hello_robot_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_hello_robot_has_route("/aruco/axes")) __builtin_trap();
    if (!uwrosv2_hello_robot_has_native_method("AbstractRobotClient.at_goal") || uwrosv2_hello_robot_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_hello_robot_has_native_group("vendor_native")) __builtin_trap();
    /* Phase 2: Subsystem StretchHomingModeClient (stretch_body.robot.Robot.home / switch_to_position_mode) -> StretchRunstopModeCmd */
    {
        uwrosv2_hello_robot_stretch_homing_mode_client_t sub = uwrosv2_hello_robot_stretch_homing_mode_client_init(&client);
        uwrosv2_hello_robot_stretch_runstop_mode_cmd_t cmd = uwrosv2_hello_robot_stretch_runstop_mode_cmd_sample();
        uwrosv2_hello_robot_stretch_runstop_mode_cmd_t bad = cmd; bad.ctrl_mode_code = INT32_C(32);
        uwrosv2_hello_robot_stretch_runstop_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_hello_robot_stretch_runstop_mode_cmd_validate(&bad) != 0 || uwrosv2_hello_robot_stretch_runstop_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_homing_mode_client_home_and_set_runstop(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_runstop_mode_cmd_validate(&cmd) == 0 || uwrosv2_hello_robot_stretch_runstop_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_hello_robot_stretch_runstop_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.runstop_engage_bit != cmd.runstop_engage_bit || dec.home_lift_arm_bit != cmd.home_lift_arm_bit || dec.wacc_safety_flag != cmd.wacc_safety_flag || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_runstop_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_hello_robot_stretch_runstop_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_homing_mode_client_home_and_set_runstop(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem StretchBaseLiftArmClient (stretch_body.robot.Robot.base / lift / arm) -> StretchMobileArmCmd */
    {
        uwrosv2_hello_robot_stretch_base_lift_arm_client_t sub = uwrosv2_hello_robot_stretch_base_lift_arm_client_init(&client);
        uwrosv2_hello_robot_stretch_mobile_arm_cmd_t cmd = uwrosv2_hello_robot_stretch_mobile_arm_cmd_sample();
        uwrosv2_hello_robot_stretch_mobile_arm_cmd_t bad = cmd; bad.axis_group_code = INT32_C(15);
        uwrosv2_hello_robot_stretch_mobile_arm_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_hello_robot_stretch_mobile_arm_cmd_validate(&bad) != 0 || uwrosv2_hello_robot_stretch_mobile_arm_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_base_lift_arm_client_move_base_lift_and_arm(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_mobile_arm_cmd_validate(&cmd) == 0 || uwrosv2_hello_robot_stretch_mobile_arm_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_hello_robot_stretch_mobile_arm_cmd_decode(w24, sizeof w24, &dec) || (dec.axis_group_code != cmd.axis_group_code || dec.base_vx_mm_s != cmd.base_vx_mm_s || dec.lift_pos_mm != cmd.lift_pos_mm || dec.arm_ext_mm != cmd.arm_ext_mm || dec.base_wz_mrad_s != cmd.base_wz_mrad_s)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_mobile_arm_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_hello_robot_stretch_mobile_arm_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_base_lift_arm_client_move_base_lift_and_arm(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem StretchWristGripperHeadClient (stretch_body.end_of_arm.EndOfArm / Head) -> StretchDexWristGripperCmd */
    {
        uwrosv2_hello_robot_stretch_wrist_gripper_head_client_t sub = uwrosv2_hello_robot_stretch_wrist_gripper_head_client_init(&client);
        uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_t cmd = uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_sample();
        uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_t bad = cmd; bad.wrist_yaw_mrad = INT32_C(9000);
        uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_validate(&bad) != 0 || uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_wrist_gripper_head_client_set_dex_wrist_and_gripper(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_validate(&cmd) == 0 || uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_decode(w24, sizeof w24, &dec) || (dec.wrist_yaw_mrad != cmd.wrist_yaw_mrad || dec.wrist_pitch_mrad != cmd.wrist_pitch_mrad || dec.gripper_pct != cmd.gripper_pct || dec.head_pan_mrad != cmd.head_pan_mrad || dec.head_tilt_mrad != cmd.head_tilt_mrad)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_hello_robot_stretch_dex_wrist_gripper_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_wrist_gripper_head_client_set_dex_wrist_and_gripper(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem StretchTelemetryClient (Wacc_Protocol_P0.unpack_status / stretch_body.robot.Robot.get_status) -> StretchRobotTelemetry */
    {
        uwrosv2_hello_robot_stretch_telemetry_client_t sub = uwrosv2_hello_robot_stretch_telemetry_client_init(&client);
        uwrosv2_hello_robot_stretch_robot_telemetry_t cmd = uwrosv2_hello_robot_stretch_robot_telemetry_sample();
        uwrosv2_hello_robot_stretch_robot_telemetry_t bad = cmd; bad.runstop_active_bit = INT32_C(8);
        uwrosv2_hello_robot_stretch_robot_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_hello_robot_stretch_robot_telemetry_validate(&bad) != 0 || uwrosv2_hello_robot_stretch_robot_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_telemetry_client_unpack_wacc_status(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_robot_telemetry_validate(&cmd) == 0 || uwrosv2_hello_robot_stretch_robot_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_hello_robot_stretch_robot_telemetry_decode(w24, sizeof w24, &dec) || (dec.runstop_active_bit != cmd.runstop_active_bit || dec.homed_ready_bit != cmd.homed_ready_bit || dec.pack_voltage_mv != cmd.pack_voltage_mv || dec.lift_meas_mm != cmd.lift_meas_mm || dec.arm_meas_mm != cmd.arm_meas_mm)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_robot_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_hello_robot_stretch_robot_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_telemetry_client_unpack_wacc_status(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_hello_robot_stretch_mobile_arm_cmd_t b1 = uwrosv2_hello_robot_stretch_mobile_arm_cmd_sample();
        uwrosv2_hello_robot_stretch_robot_telemetry_t b3 = uwrosv2_hello_robot_stretch_robot_telemetry_sample();
        if (uwrosv2_hello_robot_stretch_mobile_arm_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_hello_robot_stretch_robot_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_hello_robot_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_hello_robot_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_hello_robot_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_hello_robot_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_hello_robot_agp_page_t dp0, dp1;
        if (!uwrosv2_hello_robot_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_hello_robot_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_hello_robot_stretch_mobile_arm_cmd_t d1; uwrosv2_hello_robot_stretch_robot_telemetry_t d3;
        if (!uwrosv2_hello_robot_stretch_mobile_arm_cmd_decode(reasm, 24u, &d1) || !uwrosv2_hello_robot_stretch_robot_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.axis_group_code != b1.axis_group_code || d3.runstop_active_bit != b3.runstop_active_bit) __builtin_trap();
        if (uwrosv2_hello_robot_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_hello_robot_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_HELLO_ROBOT_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_HELLO_ROBOT_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_hello_robot_mujoco_admit_target_mrad(500) || uwrosv2_hello_robot_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_hello_robot_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_hello_robot_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_hello_robot_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_hello_robot_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_hello_robot_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_hello_robot_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
