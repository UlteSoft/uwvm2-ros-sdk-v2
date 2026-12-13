/*
 * Complete kuka C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/kuka/robot.hpp>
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

using uwrosv2::kuka::ObservationRecord;
using uwrosv2::kuka::DriverEnvelope;
using uwrosv2::kuka::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.cycle_time != expected.raw.cycle_time) __builtin_trap();
    if (actual.raw.drives_powered != expected.raw.drives_powered) __builtin_trap();
    if (actual.raw.guard_stop != expected.raw.guard_stop) __builtin_trap();
    if (actual.raw.operation_mode != expected.raw.operation_mode) __builtin_trap();
}

extern "C" void _start(void) UWROSV2_OBS_NOEXCEPT {
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    ObservationRecord sample = ObservationRecord::sample();
    uint8_t reencoded[sizeof sample_frame];
    if (sample.encode(reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = DriverEnvelope::encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (DriverEnvelope::decode_feedback(env, 7u, seq, &back, &blen)) __builtin_trap();

    RobotClient client;
    if (client.version() != uwrosv2::kuka::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::kuka::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[79];
    uint8_t wbuf[83];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(10692987), false, ws_wire, 19, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 15u || memcmp(gbuf, ws_guest, 15) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(10692987), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 19u || memcmp(wbuf, ws_wire, 19) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(10692987), false, ws_bad, 18, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::kuka::DOMAIN_DOF != 7u || uwrosv2::kuka::DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (uwrosv2::kuka::KUKA_FRI_SESSION_IDLE != INT32_C(1)) __builtin_trap();
    if (uwrosv2::kuka::WIRE_TYPE_COUNT != 67u || uwrosv2::kuka::OFFICIAL_RECORD_COUNT != 67u || uwrosv2::kuka::ROUTE_COUNT != 3575u) __builtin_trap();
    if (uwrosv2::kuka::has_official_record("__wros_nonexistent__") || uwrosv2::kuka::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::kuka::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::kuka::has_route("/eac/MotionStateExternal")) __builtin_trap();
    if (!uwrosv2::kuka::has_native_method("kuka.fri.CartesianVector") || uwrosv2::kuka::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::kuka::has_native_group("vendor_native")) __builtin_trap();
    {
        uwrosv2::kuka::KukaFriSessionClient sub(client);
        uwrosv2::kuka::KukaFriSessionModeCmd cmd = uwrosv2::kuka::KukaFriSessionModeCmd::sample();
        uwrosv2::kuka::KukaFriSessionModeCmd bad = cmd; bad.session_state_req = INT32_C(88);
        uwrosv2::kuka::KukaFriSessionModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.configure_fri_session_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::kuka::KukaFriSessionModeCmd::decode(w24, sizeof w24, dec) || (dec.session_state_req != cmd.session_state_req || dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.drives_enable_bit != cmd.drives_enable_bit || dec.safety_ack_bit != cmd.safety_ack_bit || dec.sample_rate_ms != cmd.sample_rate_ms)) __builtin_trap();
        if (uwrosv2::kuka::KukaFriSessionModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::kuka::KukaFriSessionModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.configure_fri_session_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::kuka::KukaFriJointOverlayClient sub(client);
        uwrosv2::kuka::KukaFriJointTorqueCmd cmd = uwrosv2::kuka::KukaFriJointTorqueCmd::sample();
        uwrosv2::kuka::KukaFriJointTorqueCmd bad = cmd; bad.axis_index = INT32_C(18);
        uwrosv2::kuka::KukaFriJointTorqueCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_fri_joint_impedance_cmd(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::kuka::KukaFriJointTorqueCmd::decode(w24, sizeof w24, dec) || (dec.axis_index != cmd.axis_index || dec.pos_q_mrad != cmd.pos_q_mrad || dec.stiffness_nm_rad != cmd.stiffness_nm_rad || dec.damping_permille != cmd.damping_permille || dec.torque_overlay_mnm != cmd.torque_overlay_mnm)) __builtin_trap();
        if (uwrosv2::kuka::KukaFriJointTorqueCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::kuka::KukaFriJointTorqueCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_fri_joint_impedance_cmd(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::kuka::KukaRsiCartesianIoClient sub(client);
        uwrosv2::kuka::KukaRsiCartesianCmd cmd = uwrosv2::kuka::KukaRsiCartesianCmd::sample();
        uwrosv2::kuka::KukaRsiCartesianCmd bad = cmd; bad.rsi_frame_id = INT32_C(-3);
        uwrosv2::kuka::KukaRsiCartesianCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_rsi_cartesian_corr(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::kuka::KukaRsiCartesianCmd::decode(w24, sizeof w24, dec) || (dec.rsi_frame_id != cmd.rsi_frame_id || dec.dx_um != cmd.dx_um || dec.dy_um != cmd.dy_um || dec.dz_um != cmd.dz_um || dec.krc_dout_mask != cmd.krc_dout_mask)) __builtin_trap();
        if (uwrosv2::kuka::KukaRsiCartesianCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::kuka::KukaRsiCartesianCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_rsi_cartesian_corr(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::kuka::KukaFriMonitorClient sub(client);
        uwrosv2::kuka::KukaFriMonitorTelemetry cmd = uwrosv2::kuka::KukaFriMonitorTelemetry::sample();
        uwrosv2::kuka::KukaFriMonitorTelemetry bad = cmd; bad.session_state_code = INT32_C(77);
        uwrosv2::kuka::KukaFriMonitorTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.read_kss_and_fri_telemetry(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::kuka::KukaFriMonitorTelemetry::decode(w24, sizeof w24, dec) || (dec.session_state_code != cmd.session_state_code || dec.tracking_perf_pct != cmd.tracking_perf_pct || dec.meas_q_mrad != cmd.meas_q_mrad || dec.ext_tau_mnm != cmd.ext_tau_mnm || dec.kss_drives_on_bit != cmd.kss_drives_on_bit)) __builtin_trap();
        if (uwrosv2::kuka::KukaFriMonitorTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::kuka::KukaFriMonitorTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.read_kss_and_fri_telemetry(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::kuka::KukaFriJointTorqueCmd b1 = uwrosv2::kuka::KukaFriJointTorqueCmd::sample();
        uwrosv2::kuka::KukaFriMonitorTelemetry b3 = uwrosv2::kuka::KukaFriMonitorTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::kuka::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::kuka::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::kuka::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::kuka::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::kuka::AgpPage dp0, dp1;
        if (!uwrosv2::kuka::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::kuka::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::kuka::KukaFriJointTorqueCmd d1; uwrosv2::kuka::KukaFriMonitorTelemetry d3;
        if (!uwrosv2::kuka::KukaFriJointTorqueCmd::decode(reasm, 24u, d1) || !uwrosv2::kuka::KukaFriMonitorTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.axis_index != b1.axis_index || d3.session_state_code != b3.session_state_code) __builtin_trap();
        if (uwrosv2::kuka::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::kuka::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::kuka::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::kuka::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::kuka::mujoco_admit_target_mrad(500) || uwrosv2::kuka::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::kuka::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::kuka::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::kuka::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::kuka::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::kuka::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
