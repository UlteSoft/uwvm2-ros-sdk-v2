/*
 * Complete abb C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/abb/robot.h>
#include <string.h>

static const uint8_t sample_frame[12] = {
    0x00, 0x00, 0x48, 0x41, 0x00, 0x00, 0x30, 0xc0, 0x00, 0x00, 0x00, 0x3f
};
static const uint8_t ws_guest[12] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[12] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[11] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_abb_observation_t expected = uwrosv2_abb_observation_sample();
    uwrosv2_abb_observation_t actual;
    if (!uwrosv2_abb_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_abb_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.x != expected.x) __builtin_trap();
    if (actual.y != expected.y) __builtin_trap();
    if (actual.z != expected.z) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_abb_observation_t sample = uwrosv2_abb_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_abb_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_abb_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_abb_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_abb_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_abb_client_t client = uwrosv2_abb_client_init(0u, UINT64_C(0));
    if (uwrosv2_abb_client_version() != UWROSV2_ABB_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_abb_client_profile() != UWROSV2_ABB_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[76];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_abb_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 12u || memcmp(gbuf, ws_guest, 12) != 0) __builtin_trap();
    if (uwrosv2_abb_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (uwrosv2_abb_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_ABB_DOMAIN_DOF != 6u || UWROSV2_ABB_DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (UWROSV2_ABB_ABB_RWS_OPMODE_INIT != INT32_C(0)) __builtin_trap();
    if (UWROSV2_ABB_WIRE_TYPE_COUNT != 3u || UWROSV2_ABB_OFFICIAL_RECORD_COUNT != 139u || UWROSV2_ABB_ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2_abb_has_official_record("__wros_nonexistent__") || uwrosv2_abb_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_abb_has_official_record("std_msgs/Header")) __builtin_trap();
    if (!uwrosv2_abb_has_route("/abb/read")) __builtin_trap();
    if (!uwrosv2_abb_has_native_method("Channel::getMechanicalUnitGroupName") || uwrosv2_abb_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_abb_has_native_group("std_msgs")) __builtin_trap();
    /* Phase 2: Subsystem AbbRwsStateMachineClient (abb::rws::RWSStateMachineInterface::services) -> AbbRwsStateCmd */
    {
        uwrosv2_abb_abb_rws_state_machine_client_t sub = uwrosv2_abb_abb_rws_state_machine_client_init(&client);
        uwrosv2_abb_abb_rws_state_cmd_t cmd = uwrosv2_abb_abb_rws_state_cmd_sample();
        uwrosv2_abb_abb_rws_state_cmd_t bad = cmd; bad.op_mode_code = INT32_C(99);
        uwrosv2_abb_abb_rws_state_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_abb_abb_rws_state_cmd_validate(&bad) != 0 || uwrosv2_abb_abb_rws_state_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_abb_abb_rws_state_machine_client_set_auto_motors_and_rapid(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_abb_abb_rws_state_cmd_validate(&cmd) == 0 || uwrosv2_abb_abb_rws_state_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_abb_abb_rws_state_cmd_decode(w24, sizeof w24, &dec) || (dec.op_mode_code != cmd.op_mode_code || dec.motors_state != cmd.motors_state || dec.rapid_exec_flag != cmd.rapid_exec_flag || dec.sm_addin_state != cmd.sm_addin_state || dec.mech_unit_idx != cmd.mech_unit_idx)) __builtin_trap();
        if (uwrosv2_abb_abb_rws_state_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_abb_abb_rws_state_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_abb_abb_rws_state_machine_client_set_auto_motors_and_rapid(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem AbbEgmGuidanceClient (abb::egm::EGMControllerInterface::write) -> AbbEgmJointCmd */
    {
        uwrosv2_abb_abb_egm_guidance_client_t sub = uwrosv2_abb_abb_egm_guidance_client_init(&client);
        uwrosv2_abb_abb_egm_joint_cmd_t cmd = uwrosv2_abb_abb_egm_joint_cmd_sample();
        uwrosv2_abb_abb_egm_joint_cmd_t bad = cmd; bad.egm_channel_idx = INT32_C(16);
        uwrosv2_abb_abb_egm_joint_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_abb_abb_egm_joint_cmd_validate(&bad) != 0 || uwrosv2_abb_abb_egm_joint_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_abb_abb_egm_guidance_client_send_egm_joint_reference(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_abb_abb_egm_joint_cmd_validate(&cmd) == 0 || uwrosv2_abb_abb_egm_joint_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_abb_abb_egm_joint_cmd_decode(w24, sizeof w24, &dec) || (dec.egm_channel_idx != cmd.egm_channel_idx || dec.axis_index != cmd.axis_index || dec.joint_target_mdeg != cmd.joint_target_mdeg || dec.speed_ref_mdeg_s != cmd.speed_ref_mdeg_s || dec.cond_min_ms != cmd.cond_min_ms)) __builtin_trap();
        if (uwrosv2_abb_abb_egm_joint_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_abb_abb_egm_joint_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_abb_abb_egm_guidance_client_send_egm_joint_reference(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem AbbRapidIoClient (abb::rws::RWSInterface::setIOSignal) -> AbbRapidIoCmd */
    {
        uwrosv2_abb_abb_rapid_io_client_t sub = uwrosv2_abb_abb_rapid_io_client_init(&client);
        uwrosv2_abb_abb_rapid_io_cmd_t cmd = uwrosv2_abb_abb_rapid_io_cmd_sample();
        uwrosv2_abb_abb_rapid_io_cmd_t bad = cmd; bad.signal_port_idx = INT32_C(512);
        uwrosv2_abb_abb_rapid_io_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_abb_abb_rapid_io_cmd_validate(&bad) != 0 || uwrosv2_abb_abb_rapid_io_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_abb_abb_rapid_io_client_write_signal_and_symbol(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_abb_abb_rapid_io_cmd_validate(&cmd) == 0 || uwrosv2_abb_abb_rapid_io_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_abb_abb_rapid_io_cmd_decode(w24, sizeof w24, &dec) || (dec.signal_port_idx != cmd.signal_port_idx || dec.digital_out_val != cmd.digital_out_val || dec.analog_mv_out != cmd.analog_mv_out || dec.rapid_task_idx != cmd.rapid_task_idx || dec.symbol_tag_id != cmd.symbol_tag_id)) __builtin_trap();
        if (uwrosv2_abb_abb_rapid_io_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_abb_abb_rapid_io_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_abb_abb_rapid_io_client_write_signal_and_symbol(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem AbbControllerMonitorClient (abb::egm::EGMControllerInterface::read) -> AbbEgmControllerTelemetry */
    {
        uwrosv2_abb_abb_controller_monitor_client_t sub = uwrosv2_abb_abb_controller_monitor_client_init(&client);
        uwrosv2_abb_abb_egm_controller_telemetry_t cmd = uwrosv2_abb_abb_egm_controller_telemetry_sample();
        uwrosv2_abb_abb_egm_controller_telemetry_t bad = cmd; bad.ctrl_mode_code = INT32_C(99);
        uwrosv2_abb_abb_egm_controller_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_abb_abb_egm_controller_telemetry_validate(&bad) != 0 || uwrosv2_abb_abb_egm_controller_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_abb_abb_controller_monitor_client_monitor_controller_state(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_abb_abb_egm_controller_telemetry_validate(&cmd) == 0 || uwrosv2_abb_abb_egm_controller_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_abb_abb_egm_controller_telemetry_decode(w24, sizeof w24, &dec) || (dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.egm_util_pct != cmd.egm_util_pct || dec.axis_pos_mdeg != cmd.axis_pos_mdeg || dec.axis_vel_mdeg_s != cmd.axis_vel_mdeg_s || dec.motors_on_bit != cmd.motors_on_bit)) __builtin_trap();
        if (uwrosv2_abb_abb_egm_controller_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_abb_abb_egm_controller_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_abb_abb_controller_monitor_client_monitor_controller_state(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_abb_abb_egm_joint_cmd_t b1 = uwrosv2_abb_abb_egm_joint_cmd_sample();
        uwrosv2_abb_abb_egm_controller_telemetry_t b3 = uwrosv2_abb_abb_egm_controller_telemetry_sample();
        if (uwrosv2_abb_abb_egm_joint_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_abb_abb_egm_controller_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_abb_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_abb_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_abb_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_abb_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_abb_agp_page_t dp0, dp1;
        if (!uwrosv2_abb_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_abb_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_abb_abb_egm_joint_cmd_t d1; uwrosv2_abb_abb_egm_controller_telemetry_t d3;
        if (!uwrosv2_abb_abb_egm_joint_cmd_decode(reasm, 24u, &d1) || !uwrosv2_abb_abb_egm_controller_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.egm_channel_idx != b1.egm_channel_idx || d3.ctrl_mode_code != b3.ctrl_mode_code) __builtin_trap();
        if (uwrosv2_abb_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_abb_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_ABB_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_ABB_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_abb_mujoco_admit_target_mrad(500) || uwrosv2_abb_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_abb_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_abb_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_abb_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_abb_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_abb_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_abb_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
