/*
 * Complete elephant C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/elephant/robot.h>
#include <string.h>

static const uint8_t sample_frame[3] = {
    0x01, 0xff, 0x02
};
static const uint8_t ws_guest[16] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[20] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[19] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_elephant_observation_t expected = uwrosv2_elephant_observation_sample();
    uwrosv2_elephant_observation_t actual;
    if (!uwrosv2_elephant_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_elephant_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.status != expected.status) __builtin_trap();
    if (actual.pin1 != expected.pin1) __builtin_trap();
    if (actual.pin2 != expected.pin2) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_elephant_observation_t sample = uwrosv2_elephant_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_elephant_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_elephant_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_elephant_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_elephant_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_elephant_client_t client = uwrosv2_elephant_client_init(0u, UINT64_C(0));
    if (uwrosv2_elephant_client_version() != UWROSV2_ELEPHANT_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_elephant_client_profile() != UWROSV2_ELEPHANT_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[80];
    uint8_t wbuf[84];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_elephant_client_decode_wire(&client, UINT32_C(5037111), 0, ws_wire, 20, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 16u || memcmp(gbuf, ws_guest, 16) != 0) __builtin_trap();
    if (uwrosv2_elephant_client_encode_wire(&client, UINT32_C(5037111), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 20u || memcmp(wbuf, ws_wire, 20) != 0) __builtin_trap();
    if (uwrosv2_elephant_client_decode_wire(&client, UINT32_C(5037111), 0, ws_bad, 19, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_ELEPHANT_DOMAIN_DOF != 6u || UWROSV2_ELEPHANT_DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (UWROSV2_ELEPHANT_MYCOBOT_POWER_OFF != INT32_C(0)) __builtin_trap();
    if (UWROSV2_ELEPHANT_WIRE_TYPE_COUNT != 196u || UWROSV2_ELEPHANT_OFFICIAL_RECORD_COUNT != 196u || UWROSV2_ELEPHANT_ROUTE_COUNT != 12161u) __builtin_trap();
    if (uwrosv2_elephant_has_official_record("__wros_nonexistent__") || uwrosv2_elephant_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_elephant_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_elephant_has_route("/battery_status")) __builtin_trap();
    if (!uwrosv2_elephant_has_native_method("ChassisControl/close") || uwrosv2_elephant_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_elephant_has_native_group("vendor_native")) __builtin_trap();
    /* Phase 2: Subsystem MyCobotPowerServoClient (MyCobot::power_on / set_fresh_mode) -> MyCobotPowerModeCmd */
    {
        uwrosv2_elephant_my_cobot_power_servo_client_t sub = uwrosv2_elephant_my_cobot_power_servo_client_init(&client);
        uwrosv2_elephant_my_cobot_power_mode_cmd_t cmd = uwrosv2_elephant_my_cobot_power_mode_cmd_sample();
        uwrosv2_elephant_my_cobot_power_mode_cmd_t bad = cmd; bad.power_on_bit = INT32_C(8);
        uwrosv2_elephant_my_cobot_power_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_elephant_my_cobot_power_mode_cmd_validate(&bad) != 0 || uwrosv2_elephant_my_cobot_power_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_power_servo_client_power_on_and_enable_fresh_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_power_mode_cmd_validate(&cmd) == 0 || uwrosv2_elephant_my_cobot_power_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_elephant_my_cobot_power_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.power_on_bit != cmd.power_on_bit || dec.fresh_mode_code != cmd.fresh_mode_code || dec.servo_focus_bit != cmd.servo_focus_bit || dec.baud_preset_code != cmd.baud_preset_code || dec.rgb_led_code != cmd.rgb_led_code)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_power_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_elephant_my_cobot_power_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_power_servo_client_power_on_and_enable_fresh_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem MyCobotJointAnglesClient (MyCobot::send_angles / send_angle) -> MyCobotAnglesSpeedCmd */
    {
        uwrosv2_elephant_my_cobot_joint_angles_client_t sub = uwrosv2_elephant_my_cobot_joint_angles_client_init(&client);
        uwrosv2_elephant_my_cobot_angles_speed_cmd_t cmd = uwrosv2_elephant_my_cobot_angles_speed_cmd_sample();
        uwrosv2_elephant_my_cobot_angles_speed_cmd_t bad = cmd; bad.servo_id = INT32_C(32);
        uwrosv2_elephant_my_cobot_angles_speed_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_elephant_my_cobot_angles_speed_cmd_validate(&bad) != 0 || uwrosv2_elephant_my_cobot_angles_speed_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_joint_angles_client_send_joint_angles(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_angles_speed_cmd_validate(&cmd) == 0 || uwrosv2_elephant_my_cobot_angles_speed_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_elephant_my_cobot_angles_speed_cmd_decode(w24, sizeof w24, &dec) || (dec.servo_id != cmd.servo_id || dec.coord_mode != cmd.coord_mode || dec.angle_mdeg != cmd.angle_mdeg || dec.speed_pct != cmd.speed_pct || dec.interp_mode != cmd.interp_mode)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_angles_speed_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_elephant_my_cobot_angles_speed_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_joint_angles_client_send_joint_angles(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem MyCobotGripperPumpClient (MyCobot::set_gripper_value / pump_control) -> MyCobotGripperIoCmd */
    {
        uwrosv2_elephant_my_cobot_gripper_pump_client_t sub = uwrosv2_elephant_my_cobot_gripper_pump_client_init(&client);
        uwrosv2_elephant_my_cobot_gripper_io_cmd_t cmd = uwrosv2_elephant_my_cobot_gripper_io_cmd_sample();
        uwrosv2_elephant_my_cobot_gripper_io_cmd_t bad = cmd; bad.gripper_state_code = INT32_C(7);
        uwrosv2_elephant_my_cobot_gripper_io_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_elephant_my_cobot_gripper_io_cmd_validate(&bad) != 0 || uwrosv2_elephant_my_cobot_gripper_io_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_gripper_pump_client_control_gripper_and_pump(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_gripper_io_cmd_validate(&cmd) == 0 || uwrosv2_elephant_my_cobot_gripper_io_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_elephant_my_cobot_gripper_io_cmd_decode(w24, sizeof w24, &dec) || (dec.gripper_state_code != cmd.gripper_state_code || dec.gripper_value_u8 != cmd.gripper_value_u8 || dec.gripper_speed_pct != cmd.gripper_speed_pct || dec.pump_enable_bit != cmd.pump_enable_bit || dec.pin_io_mask != cmd.pin_io_mask)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_gripper_io_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_elephant_my_cobot_gripper_io_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_gripper_pump_client_control_gripper_and_pump(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem MyCobotStatusTelemetryClient (myarm_communication::MyArmPumpStatus) -> MyCobotStatusTelemetry */
    {
        uwrosv2_elephant_my_cobot_status_telemetry_client_t sub = uwrosv2_elephant_my_cobot_status_telemetry_client_init(&client);
        uwrosv2_elephant_my_cobot_status_telemetry_t cmd = uwrosv2_elephant_my_cobot_status_telemetry_sample();
        uwrosv2_elephant_my_cobot_status_telemetry_t bad = cmd; bad.power_status_bit = INT32_C(9);
        uwrosv2_elephant_my_cobot_status_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_elephant_my_cobot_status_telemetry_validate(&bad) != 0 || uwrosv2_elephant_my_cobot_status_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_status_telemetry_client_decode_pump_and_servo_state(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_status_telemetry_validate(&cmd) == 0 || uwrosv2_elephant_my_cobot_status_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_elephant_my_cobot_status_telemetry_decode(w24, sizeof w24, &dec) || (dec.power_status_bit != cmd.power_status_bit || dec.pump_active_bit != cmd.pump_active_bit || dec.meas_angle_mdeg != cmd.meas_angle_mdeg || dec.servo_temp_mc != cmd.servo_temp_mc || dec.error_flag_word != cmd.error_flag_word)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_status_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_elephant_my_cobot_status_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_status_telemetry_client_decode_pump_and_servo_state(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_elephant_my_cobot_angles_speed_cmd_t b1 = uwrosv2_elephant_my_cobot_angles_speed_cmd_sample();
        uwrosv2_elephant_my_cobot_status_telemetry_t b3 = uwrosv2_elephant_my_cobot_status_telemetry_sample();
        if (uwrosv2_elephant_my_cobot_angles_speed_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_elephant_my_cobot_status_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_elephant_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_elephant_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_elephant_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_elephant_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_elephant_agp_page_t dp0, dp1;
        if (!uwrosv2_elephant_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_elephant_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_elephant_my_cobot_angles_speed_cmd_t d1; uwrosv2_elephant_my_cobot_status_telemetry_t d3;
        if (!uwrosv2_elephant_my_cobot_angles_speed_cmd_decode(reasm, 24u, &d1) || !uwrosv2_elephant_my_cobot_status_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.servo_id != b1.servo_id || d3.power_status_bit != b3.power_status_bit) __builtin_trap();
        if (uwrosv2_elephant_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_elephant_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_ELEPHANT_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_ELEPHANT_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_elephant_mujoco_admit_target_mrad(500) || uwrosv2_elephant_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_elephant_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_elephant_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_elephant_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_elephant_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_elephant_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_elephant_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
