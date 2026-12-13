/*
 * Complete fanuc C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/fanuc/robot.h>
#include <string.h>

static const uint8_t sample_frame[32] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00
};
static const uint8_t sample_be[32] = {
    0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02
};
static const uint8_t ws_guest[10] = {
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[16] = {
    0x00, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[15] = {
    0x00, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_fanuc_observation_t expected = uwrosv2_fanuc_observation_sample();
    uwrosv2_fanuc_observation_t actual;
    if (!uwrosv2_fanuc_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_fanuc_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.force_x != expected.force_x) __builtin_trap();
    if (actual.force_z != expected.force_z) __builtin_trap();
    if (actual.moment_z != expected.moment_z) __builtin_trap();
    if (actual.fs_type != expected.fs_type) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_fanuc_observation_t sample = uwrosv2_fanuc_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_fanuc_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_fanuc_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_fanuc_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_fanuc_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_fanuc_client_t client = uwrosv2_fanuc_client_init(0u, UINT64_C(0));
    if (uwrosv2_fanuc_client_version() != UWROSV2_FANUC_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_fanuc_client_profile() != UWROSV2_FANUC_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[74];
    uint8_t wbuf[80];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_fanuc_client_decode_wire(&client, UINT32_C(7549850), 0, ws_wire, 16, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 10u || memcmp(gbuf, ws_guest, 10) != 0) __builtin_trap();
    if (uwrosv2_fanuc_client_encode_wire(&client, UINT32_C(7549850), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 16u || memcmp(wbuf, ws_wire, 16) != 0) __builtin_trap();
    if (uwrosv2_fanuc_client_decode_wire(&client, UINT32_C(7549850), 0, ws_bad, 15, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_FANUC_DOMAIN_DOF != 6u || UWROSV2_FANUC_DOMAIN_CONTROL_HZ != 125u) __builtin_trap();
    if (UWROSV2_FANUC_FANUC_RMI_CONNECT != INT32_C(1)) __builtin_trap();
    if (UWROSV2_FANUC_WIRE_TYPE_COUNT != 151u || UWROSV2_FANUC_OFFICIAL_RECORD_COUNT != 151u || UWROSV2_FANUC_ROUTE_COUNT != 1274u) __builtin_trap();
    if (uwrosv2_fanuc_has_official_record("__wros_nonexistent__") || uwrosv2_fanuc_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_fanuc_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_fanuc_has_route("/feedback_states")) __builtin_trap();
    if (!uwrosv2_fanuc_has_native_method("fanuc_stream/msg/CommandPacket") || uwrosv2_fanuc_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_fanuc_has_native_group("fanuc_stream")) __builtin_trap();
    /* Phase 2: Subsystem FanucRmiControllerClient (FANUC::RMI::FRC_Initialize / StartStreamMotion) -> FanucRmiModeCmd */
    {
        uwrosv2_fanuc_fanuc_rmi_controller_client_t sub = uwrosv2_fanuc_fanuc_rmi_controller_client_init(&client);
        uwrosv2_fanuc_fanuc_rmi_mode_cmd_t cmd = uwrosv2_fanuc_fanuc_rmi_mode_cmd_sample();
        uwrosv2_fanuc_fanuc_rmi_mode_cmd_t bad = cmd; bad.rmi_op_code = INT32_C(88);
        uwrosv2_fanuc_fanuc_rmi_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_fanuc_fanuc_rmi_mode_cmd_validate(&bad) != 0 || uwrosv2_fanuc_fanuc_rmi_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_rmi_controller_client_initialize_rmi_and_start_stream(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_rmi_mode_cmd_validate(&cmd) == 0 || uwrosv2_fanuc_fanuc_rmi_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_fanuc_fanuc_rmi_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.rmi_op_code != cmd.rmi_op_code || dec.stream_mode_bit != cmd.stream_mode_bit || dec.motion_group_idx != cmd.motion_group_idx || dec.speed_override_pct != cmd.speed_override_pct || dec.seq_sync_id != cmd.seq_sync_id)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_rmi_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_fanuc_fanuc_rmi_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_rmi_controller_client_initialize_rmi_and_start_stream(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem FanucStreamMotionClient (FANUC::StreamMotion::CommandPacket) -> FanucStreamJointCmd */
    {
        uwrosv2_fanuc_fanuc_stream_motion_client_t sub = uwrosv2_fanuc_fanuc_stream_motion_client_init(&client);
        uwrosv2_fanuc_fanuc_stream_joint_cmd_t cmd = uwrosv2_fanuc_fanuc_stream_joint_cmd_sample();
        uwrosv2_fanuc_fanuc_stream_joint_cmd_t bad = cmd; bad.coord_select_code = INT32_C(9);
        uwrosv2_fanuc_fanuc_stream_joint_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_fanuc_fanuc_stream_joint_cmd_validate(&bad) != 0 || uwrosv2_fanuc_fanuc_stream_joint_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_motion_client_send_stream_joint_command(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_joint_cmd_validate(&cmd) == 0 || uwrosv2_fanuc_fanuc_stream_joint_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_fanuc_fanuc_stream_joint_cmd_decode(w24, sizeof w24, &dec) || (dec.coord_select_code != cmd.coord_select_code || dec.axis_index != cmd.axis_index || dec.joint_cmd_mdeg != cmd.joint_cmd_mdeg || dec.io_type_code != cmd.io_type_code || dec.last_packet_flag != cmd.last_packet_flag)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_joint_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_fanuc_fanuc_stream_joint_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_motion_client_send_stream_joint_command(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem FanucToolIoRegisterClient (FANUC::RMI::FRC_WriteNumericRegister / WriteDOUT) -> FanucToolIoRegCmd */
    {
        uwrosv2_fanuc_fanuc_tool_io_register_client_t sub = uwrosv2_fanuc_fanuc_tool_io_register_client_init(&client);
        uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t cmd = uwrosv2_fanuc_fanuc_tool_io_reg_cmd_sample();
        uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t bad = cmd; bad.reg_kind_code = INT32_C(25);
        uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_fanuc_fanuc_tool_io_reg_cmd_validate(&bad) != 0 || uwrosv2_fanuc_fanuc_tool_io_reg_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_tool_io_register_client_write_register_or_dout(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_tool_io_reg_cmd_validate(&cmd) == 0 || uwrosv2_fanuc_fanuc_tool_io_reg_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_fanuc_fanuc_tool_io_reg_cmd_decode(w24, sizeof w24, &dec) || (dec.reg_kind_code != cmd.reg_kind_code || dec.port_index != cmd.port_index || dec.reg_int_val != cmd.reg_int_val || dec.do_bit_val != cmd.do_bit_val || dec.group_mask != cmd.group_mask)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_tool_io_reg_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_fanuc_fanuc_tool_io_reg_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_tool_io_register_client_write_register_or_dout(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem FanucStreamStatusClient (fanuc_msgs::msg::ForceSensor / StreamState) -> FanucStreamStatusTelemetry */
    {
        uwrosv2_fanuc_fanuc_stream_status_client_t sub = uwrosv2_fanuc_fanuc_stream_status_client_init(&client);
        uwrosv2_fanuc_fanuc_stream_status_telemetry_t cmd = uwrosv2_fanuc_fanuc_stream_status_telemetry_sample();
        uwrosv2_fanuc_fanuc_stream_status_telemetry_t bad = cmd; bad.stream_status_code = INT32_C(77);
        uwrosv2_fanuc_fanuc_stream_status_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_fanuc_fanuc_stream_status_telemetry_validate(&bad) != 0 || uwrosv2_fanuc_fanuc_stream_status_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_status_client_read_force_and_stream_status(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_status_telemetry_validate(&cmd) == 0 || uwrosv2_fanuc_fanuc_stream_status_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_fanuc_fanuc_stream_status_telemetry_decode(w24, sizeof w24, &dec) || (dec.stream_status_code != cmd.stream_status_code || dec.servo_ready_bit != cmd.servo_ready_bit || dec.meas_force_mn != cmd.meas_force_mn || dec.meas_joint_mdeg != cmd.meas_joint_mdeg || dec.fault_code != cmd.fault_code)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_status_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_fanuc_fanuc_stream_status_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_status_client_read_force_and_stream_status(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_fanuc_fanuc_stream_joint_cmd_t b1 = uwrosv2_fanuc_fanuc_stream_joint_cmd_sample();
        uwrosv2_fanuc_fanuc_stream_status_telemetry_t b3 = uwrosv2_fanuc_fanuc_stream_status_telemetry_sample();
        if (uwrosv2_fanuc_fanuc_stream_joint_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_fanuc_fanuc_stream_status_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_fanuc_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_fanuc_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_fanuc_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_fanuc_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_fanuc_agp_page_t dp0, dp1;
        if (!uwrosv2_fanuc_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_fanuc_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_fanuc_fanuc_stream_joint_cmd_t d1; uwrosv2_fanuc_fanuc_stream_status_telemetry_t d3;
        if (!uwrosv2_fanuc_fanuc_stream_joint_cmd_decode(reasm, 24u, &d1) || !uwrosv2_fanuc_fanuc_stream_status_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.coord_select_code != b1.coord_select_code || d3.stream_status_code != b3.stream_status_code) __builtin_trap();
        if (uwrosv2_fanuc_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_fanuc_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_FANUC_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_FANUC_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_fanuc_mujoco_admit_target_mrad(500) || uwrosv2_fanuc_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_fanuc_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_fanuc_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_fanuc_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_fanuc_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_fanuc_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_fanuc_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
