/*
 * Complete kuka C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/kuka/robot.h>
#include <string.h>

static const uint8_t sample_frame[13] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
};
static const uint8_t sample_be[13] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
};
static const uint8_t ws_guest[15] = {
    0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00
};
static const uint8_t ws_wire[19] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00
};
static const uint8_t ws_bad[18] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_kuka_observation_t expected = uwrosv2_kuka_observation_sample();
    uwrosv2_kuka_observation_t actual;
    if (!uwrosv2_kuka_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_kuka_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.cycle_time != expected.cycle_time) __builtin_trap();
    if (actual.drives_powered != expected.drives_powered) __builtin_trap();
    if (actual.guard_stop != expected.guard_stop) __builtin_trap();
    if (actual.operation_mode != expected.operation_mode) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_kuka_observation_t sample = uwrosv2_kuka_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_kuka_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_kuka_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_kuka_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_kuka_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_kuka_client_t client = uwrosv2_kuka_client_init(0u, UINT64_C(0));
    if (uwrosv2_kuka_client_version() != UWROSV2_KUKA_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_kuka_client_profile() != UWROSV2_KUKA_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[79];
    uint8_t wbuf[83];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_kuka_client_decode_wire(&client, UINT32_C(10692987), 0, ws_wire, 19, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 15u || memcmp(gbuf, ws_guest, 15) != 0) __builtin_trap();
    if (uwrosv2_kuka_client_encode_wire(&client, UINT32_C(10692987), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 19u || memcmp(wbuf, ws_wire, 19) != 0) __builtin_trap();
    if (uwrosv2_kuka_client_decode_wire(&client, UINT32_C(10692987), 0, ws_bad, 18, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_KUKA_DOMAIN_DOF != 7u || UWROSV2_KUKA_DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (UWROSV2_KUKA_KUKA_FRI_SESSION_IDLE != INT32_C(1)) __builtin_trap();
    if (UWROSV2_KUKA_WIRE_TYPE_COUNT != 67u || UWROSV2_KUKA_OFFICIAL_RECORD_COUNT != 67u || UWROSV2_KUKA_ROUTE_COUNT != 3575u) __builtin_trap();
    if (uwrosv2_kuka_has_official_record("__wros_nonexistent__") || uwrosv2_kuka_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_kuka_has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2_kuka_has_route("/eac/MotionStateExternal")) __builtin_trap();
    if (!uwrosv2_kuka_has_native_method("kuka.fri.CartesianVector") || uwrosv2_kuka_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_kuka_has_native_group("vendor_native")) __builtin_trap();
    /* Phase 2: Subsystem KukaFriSessionClient (KUKA::FRI::ClientApplication / kuka_drivers::KssController) -> KukaFriSessionModeCmd */
    {
        uwrosv2_kuka_kuka_fri_session_client_t sub = uwrosv2_kuka_kuka_fri_session_client_init(&client);
        uwrosv2_kuka_kuka_fri_session_mode_cmd_t cmd = uwrosv2_kuka_kuka_fri_session_mode_cmd_sample();
        uwrosv2_kuka_kuka_fri_session_mode_cmd_t bad = cmd; bad.session_state_req = INT32_C(88);
        uwrosv2_kuka_kuka_fri_session_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_kuka_kuka_fri_session_mode_cmd_validate(&bad) != 0 || uwrosv2_kuka_kuka_fri_session_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_session_client_configure_fri_session_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_session_mode_cmd_validate(&cmd) == 0 || uwrosv2_kuka_kuka_fri_session_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_kuka_kuka_fri_session_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.session_state_req != cmd.session_state_req || dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.drives_enable_bit != cmd.drives_enable_bit || dec.safety_ack_bit != cmd.safety_ack_bit || dec.sample_rate_ms != cmd.sample_rate_ms)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_session_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_kuka_kuka_fri_session_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_session_client_configure_fri_session_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem KukaFriJointOverlayClient (KUKA::FRI::LBRCommand::setJointPosition / setTorque) -> KukaFriJointTorqueCmd */
    {
        uwrosv2_kuka_kuka_fri_joint_overlay_client_t sub = uwrosv2_kuka_kuka_fri_joint_overlay_client_init(&client);
        uwrosv2_kuka_kuka_fri_joint_torque_cmd_t cmd = uwrosv2_kuka_kuka_fri_joint_torque_cmd_sample();
        uwrosv2_kuka_kuka_fri_joint_torque_cmd_t bad = cmd; bad.axis_index = INT32_C(18);
        uwrosv2_kuka_kuka_fri_joint_torque_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_kuka_kuka_fri_joint_torque_cmd_validate(&bad) != 0 || uwrosv2_kuka_kuka_fri_joint_torque_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_joint_torque_cmd_validate(&cmd) == 0 || uwrosv2_kuka_kuka_fri_joint_torque_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_kuka_kuka_fri_joint_torque_cmd_decode(w24, sizeof w24, &dec) || (dec.axis_index != cmd.axis_index || dec.pos_q_mrad != cmd.pos_q_mrad || dec.stiffness_nm_rad != cmd.stiffness_nm_rad || dec.damping_permille != cmd.damping_permille || dec.torque_overlay_mnm != cmd.torque_overlay_mnm)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_joint_torque_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_kuka_kuka_fri_joint_torque_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem KukaRsiCartesianIoClient (kuka_drivers::RsiDriver / KRL IO) -> KukaRsiCartesianCmd */
    {
        uwrosv2_kuka_kuka_rsi_cartesian_io_client_t sub = uwrosv2_kuka_kuka_rsi_cartesian_io_client_init(&client);
        uwrosv2_kuka_kuka_rsi_cartesian_cmd_t cmd = uwrosv2_kuka_kuka_rsi_cartesian_cmd_sample();
        uwrosv2_kuka_kuka_rsi_cartesian_cmd_t bad = cmd; bad.rsi_frame_id = INT32_C(-3);
        uwrosv2_kuka_kuka_rsi_cartesian_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_kuka_kuka_rsi_cartesian_cmd_validate(&bad) != 0 || uwrosv2_kuka_kuka_rsi_cartesian_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_kuka_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_kuka_kuka_rsi_cartesian_cmd_validate(&cmd) == 0 || uwrosv2_kuka_kuka_rsi_cartesian_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_kuka_kuka_rsi_cartesian_cmd_decode(w24, sizeof w24, &dec) || (dec.rsi_frame_id != cmd.rsi_frame_id || dec.dx_um != cmd.dx_um || dec.dy_um != cmd.dy_um || dec.dz_um != cmd.dz_um || dec.krc_dout_mask != cmd.krc_dout_mask)) __builtin_trap();
        if (uwrosv2_kuka_kuka_rsi_cartesian_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_kuka_kuka_rsi_cartesian_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_kuka_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem KukaFriMonitorClient (kuka_driver_interfaces::msg::KssStatus / LBRState) -> KukaFriMonitorTelemetry */
    {
        uwrosv2_kuka_kuka_fri_monitor_client_t sub = uwrosv2_kuka_kuka_fri_monitor_client_init(&client);
        uwrosv2_kuka_kuka_fri_monitor_telemetry_t cmd = uwrosv2_kuka_kuka_fri_monitor_telemetry_sample();
        uwrosv2_kuka_kuka_fri_monitor_telemetry_t bad = cmd; bad.session_state_code = INT32_C(77);
        uwrosv2_kuka_kuka_fri_monitor_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_kuka_kuka_fri_monitor_telemetry_validate(&bad) != 0 || uwrosv2_kuka_kuka_fri_monitor_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_monitor_client_read_kss_and_fri_telemetry(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_monitor_telemetry_validate(&cmd) == 0 || uwrosv2_kuka_kuka_fri_monitor_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_kuka_kuka_fri_monitor_telemetry_decode(w24, sizeof w24, &dec) || (dec.session_state_code != cmd.session_state_code || dec.tracking_perf_pct != cmd.tracking_perf_pct || dec.meas_q_mrad != cmd.meas_q_mrad || dec.ext_tau_mnm != cmd.ext_tau_mnm || dec.kss_drives_on_bit != cmd.kss_drives_on_bit)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_monitor_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_kuka_kuka_fri_monitor_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_monitor_client_read_kss_and_fri_telemetry(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_kuka_kuka_fri_joint_torque_cmd_t b1 = uwrosv2_kuka_kuka_fri_joint_torque_cmd_sample();
        uwrosv2_kuka_kuka_fri_monitor_telemetry_t b3 = uwrosv2_kuka_kuka_fri_monitor_telemetry_sample();
        if (uwrosv2_kuka_kuka_fri_joint_torque_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_kuka_kuka_fri_monitor_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_kuka_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_kuka_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_kuka_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_kuka_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_kuka_agp_page_t dp0, dp1;
        if (!uwrosv2_kuka_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_kuka_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_kuka_kuka_fri_joint_torque_cmd_t d1; uwrosv2_kuka_kuka_fri_monitor_telemetry_t d3;
        if (!uwrosv2_kuka_kuka_fri_joint_torque_cmd_decode(reasm, 24u, &d1) || !uwrosv2_kuka_kuka_fri_monitor_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.axis_index != b1.axis_index || d3.session_state_code != b3.session_state_code) __builtin_trap();
        if (uwrosv2_kuka_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_kuka_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_KUKA_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_KUKA_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_kuka_mujoco_admit_target_mrad(500) || uwrosv2_kuka_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_kuka_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_kuka_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_kuka_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_kuka_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_kuka_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_kuka_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
