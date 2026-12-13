/*
 * Complete yaskawa C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/yaskawa/robot.h>
#include <string.h>

static const uint8_t sample_frame[32] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff,
    0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00
};
static const uint8_t sample_be[32] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe,
    0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8
};
static const uint8_t ws_guest[23] = {
    0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[28] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[27] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_yaskawa_observation_t expected = uwrosv2_yaskawa_observation_sample();
    uwrosv2_yaskawa_observation_t actual;
    if (!uwrosv2_yaskawa_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_yaskawa_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.number != expected.number) __builtin_trap();
    if (actual.sub_code != expected.sub_code) __builtin_trap();
    if (actual.datetime_sec != expected.datetime_sec) __builtin_trap();
    if (actual.datetime_nanosec != expected.datetime_nanosec) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_yaskawa_observation_t sample = uwrosv2_yaskawa_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_yaskawa_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_yaskawa_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_yaskawa_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_yaskawa_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_yaskawa_client_t client = uwrosv2_yaskawa_client_init(0u, UINT64_C(0));
    if (uwrosv2_yaskawa_client_version() != UWROSV2_YASKAWA_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_yaskawa_client_profile() != UWROSV2_YASKAWA_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[87];
    uint8_t wbuf[92];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_yaskawa_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 28, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 23u || memcmp(gbuf, ws_guest, 23) != 0) __builtin_trap();
    if (uwrosv2_yaskawa_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 28u || memcmp(wbuf, ws_wire, 28) != 0) __builtin_trap();
    if (uwrosv2_yaskawa_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 27, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_YASKAWA_DOMAIN_DOF != 6u || UWROSV2_YASKAWA_DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (UWROSV2_YASKAWA_MOTOROS2_READY_CODE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_YASKAWA_WIRE_TYPE_COUNT != 1u || UWROSV2_YASKAWA_OFFICIAL_RECORD_COUNT != 19u || UWROSV2_YASKAWA_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_yaskawa_has_official_record("__wros_nonexistent__") || uwrosv2_yaskawa_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_yaskawa_has_official_record("motoros2_interfaces/ErrorInfo")) __builtin_trap();
    if (!uwrosv2_yaskawa_has_route("/yaskawa/read")) __builtin_trap();
    if (!uwrosv2_yaskawa_has_native_method("MotoRos2::Init") || uwrosv2_yaskawa_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_yaskawa_has_native_group("motoros2_interfaces")) __builtin_trap();
    /* Phase 2: Subsystem MotoRos2ServoModeClient (motoros2_interfaces::srv::StartTrajMode / StopTrajMode) -> MotoRos2TrajModeCmd */
    {
        uwrosv2_yaskawa_moto_ros2_servo_mode_client_t sub = uwrosv2_yaskawa_moto_ros2_servo_mode_client_init(&client);
        uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t cmd = uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_sample();
        uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t bad = cmd; bad.traj_mode_op = INT32_C(25);
        uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_validate(&bad) != 0 || uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_servo_mode_client_start_trajectory_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_validate(&cmd) == 0 || uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.traj_mode_op != cmd.traj_mode_op || dec.servo_enable_bit != cmd.servo_enable_bit || dec.motion_group_idx != cmd.motion_group_idx || dec.clear_alarm_bit != cmd.clear_alarm_bit || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_servo_mode_client_start_trajectory_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem MotoRos2TrajQueueClient (control_msgs::action::FollowJointTrajectory) -> MotoRos2JointTrajPtCmd */
    {
        uwrosv2_yaskawa_moto_ros2_traj_queue_client_t sub = uwrosv2_yaskawa_moto_ros2_traj_queue_client_init(&client);
        uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t cmd = uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_sample();
        uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t bad = cmd; bad.group_idx = INT32_C(12);
        uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_validate(&bad) != 0 || uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_traj_queue_client_send_joint_trajectory_point(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_validate(&cmd) == 0 || uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_decode(w24, sizeof w24, &dec) || (dec.group_idx != cmd.group_idx || dec.joint_idx != cmd.joint_idx || dec.pos_mrad != cmd.pos_mrad || dec.vel_mrad_s != cmd.vel_mrad_s || dec.time_from_start_ms != cmd.time_from_start_ms)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_traj_queue_client_send_joint_trajectory_point(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem MotoRos2IoRegisterClient (motoros2_interfaces::srv::WriteSingleIO / WriteMRegister) -> MotoRos2SingleIoCmd */
    {
        uwrosv2_yaskawa_moto_ros2_io_register_client_t sub = uwrosv2_yaskawa_moto_ros2_io_register_client_init(&client);
        uwrosv2_yaskawa_moto_ros2_single_io_cmd_t cmd = uwrosv2_yaskawa_moto_ros2_single_io_cmd_sample();
        uwrosv2_yaskawa_moto_ros2_single_io_cmd_t bad = cmd; bad.io_write_bit = INT32_C(7);
        uwrosv2_yaskawa_moto_ros2_single_io_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_yaskawa_moto_ros2_single_io_cmd_validate(&bad) != 0 || uwrosv2_yaskawa_moto_ros2_single_io_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_io_register_client_write_single_io_address(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_single_io_cmd_validate(&cmd) == 0 || uwrosv2_yaskawa_moto_ros2_single_io_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_yaskawa_moto_ros2_single_io_cmd_decode(w24, sizeof w24, &dec) || (dec.io_write_bit != cmd.io_write_bit || dec.io_address != cmd.io_address || dec.io_byte_val != cmd.io_byte_val || dec.group_io_width != cmd.group_io_width || dec.register_val != cmd.register_val)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_single_io_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_yaskawa_moto_ros2_single_io_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_io_register_client_write_single_io_address(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem MotoRos2StatusTelemetryClient (motoros2_interfaces::msg::ErrorInfo / MotionReady) -> MotoRos2ControllerTelemetry */
    {
        uwrosv2_yaskawa_moto_ros2_status_telemetry_client_t sub = uwrosv2_yaskawa_moto_ros2_status_telemetry_client_init(&client);
        uwrosv2_yaskawa_moto_ros2_controller_telemetry_t cmd = uwrosv2_yaskawa_moto_ros2_controller_telemetry_sample();
        uwrosv2_yaskawa_moto_ros2_controller_telemetry_t bad = cmd; bad.motion_ready_bit = INT32_C(8);
        uwrosv2_yaskawa_moto_ros2_controller_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_yaskawa_moto_ros2_controller_telemetry_validate(&bad) != 0 || uwrosv2_yaskawa_moto_ros2_controller_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_status_telemetry_client_decode_error_info_and_status(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_controller_telemetry_validate(&cmd) == 0 || uwrosv2_yaskawa_moto_ros2_controller_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_yaskawa_moto_ros2_controller_telemetry_decode(w24, sizeof w24, &dec) || (dec.motion_ready_bit != cmd.motion_ready_bit || dec.error_code != cmd.error_code || dec.servos_on_bit != cmd.servos_on_bit || dec.meas_q_mrad != cmd.meas_q_mrad || dec.teach_pendant_mode != cmd.teach_pendant_mode)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_controller_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_yaskawa_moto_ros2_controller_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_status_telemetry_client_decode_error_info_and_status(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t b1 = uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_sample();
        uwrosv2_yaskawa_moto_ros2_controller_telemetry_t b3 = uwrosv2_yaskawa_moto_ros2_controller_telemetry_sample();
        if (uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_yaskawa_moto_ros2_controller_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_yaskawa_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_yaskawa_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_yaskawa_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_yaskawa_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_yaskawa_agp_page_t dp0, dp1;
        if (!uwrosv2_yaskawa_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_yaskawa_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t d1; uwrosv2_yaskawa_moto_ros2_controller_telemetry_t d3;
        if (!uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_decode(reasm, 24u, &d1) || !uwrosv2_yaskawa_moto_ros2_controller_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.group_idx != b1.group_idx || d3.motion_ready_bit != b3.motion_ready_bit) __builtin_trap();
        if (uwrosv2_yaskawa_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_yaskawa_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_YASKAWA_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_YASKAWA_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_yaskawa_mujoco_admit_target_mrad(500) || uwrosv2_yaskawa_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_yaskawa_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_yaskawa_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_yaskawa_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_yaskawa_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_yaskawa_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_yaskawa_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
