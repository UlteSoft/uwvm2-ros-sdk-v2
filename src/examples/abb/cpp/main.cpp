/*
 * Complete abb C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/abb/robot.hpp>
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

using uwrosv2::abb::ObservationRecord;
using uwrosv2::abb::DriverEnvelope;
using uwrosv2::abb::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.x != expected.raw.x) __builtin_trap();
    if (actual.raw.y != expected.raw.y) __builtin_trap();
    if (actual.raw.z != expected.raw.z) __builtin_trap();
}

extern "C" void _start(void) UWROSV2_OBS_NOEXCEPT {
    check_obs(sample_frame, sizeof sample_frame);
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
    if (client.version() != uwrosv2::abb::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::abb::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[76];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 12u || memcmp(gbuf, ws_guest, 12) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::abb::DOMAIN_DOF != 6u || uwrosv2::abb::DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (uwrosv2::abb::ABB_RWS_OPMODE_INIT != INT32_C(0)) __builtin_trap();
    if (uwrosv2::abb::WIRE_TYPE_COUNT != 3u || uwrosv2::abb::OFFICIAL_RECORD_COUNT != 139u || uwrosv2::abb::ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2::abb::has_official_record("__wros_nonexistent__") || uwrosv2::abb::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::abb::has_official_record("std_msgs/Header")) __builtin_trap();
    if (!uwrosv2::abb::has_route("/abb/read")) __builtin_trap();
    if (!uwrosv2::abb::has_native_method("Channel::getMechanicalUnitGroupName") || uwrosv2::abb::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::abb::has_native_group("std_msgs")) __builtin_trap();
    {
        uwrosv2::abb::AbbRwsStateMachineClient sub(client);
        uwrosv2::abb::AbbRwsStateCmd cmd = uwrosv2::abb::AbbRwsStateCmd::sample();
        uwrosv2::abb::AbbRwsStateCmd bad = cmd; bad.op_mode_code = INT32_C(99);
        uwrosv2::abb::AbbRwsStateCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_auto_motors_and_rapid(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::abb::AbbRwsStateCmd::decode(w24, sizeof w24, dec) || (dec.op_mode_code != cmd.op_mode_code || dec.motors_state != cmd.motors_state || dec.rapid_exec_flag != cmd.rapid_exec_flag || dec.sm_addin_state != cmd.sm_addin_state || dec.mech_unit_idx != cmd.mech_unit_idx)) __builtin_trap();
        if (uwrosv2::abb::AbbRwsStateCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::abb::AbbRwsStateCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_auto_motors_and_rapid(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::abb::AbbEgmGuidanceClient sub(client);
        uwrosv2::abb::AbbEgmJointCmd cmd = uwrosv2::abb::AbbEgmJointCmd::sample();
        uwrosv2::abb::AbbEgmJointCmd bad = cmd; bad.egm_channel_idx = INT32_C(16);
        uwrosv2::abb::AbbEgmJointCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_egm_joint_reference(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::abb::AbbEgmJointCmd::decode(w24, sizeof w24, dec) || (dec.egm_channel_idx != cmd.egm_channel_idx || dec.axis_index != cmd.axis_index || dec.joint_target_mdeg != cmd.joint_target_mdeg || dec.speed_ref_mdeg_s != cmd.speed_ref_mdeg_s || dec.cond_min_ms != cmd.cond_min_ms)) __builtin_trap();
        if (uwrosv2::abb::AbbEgmJointCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::abb::AbbEgmJointCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_egm_joint_reference(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::abb::AbbRapidIoClient sub(client);
        uwrosv2::abb::AbbRapidIoCmd cmd = uwrosv2::abb::AbbRapidIoCmd::sample();
        uwrosv2::abb::AbbRapidIoCmd bad = cmd; bad.signal_port_idx = INT32_C(512);
        uwrosv2::abb::AbbRapidIoCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.write_signal_and_symbol(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::abb::AbbRapidIoCmd::decode(w24, sizeof w24, dec) || (dec.signal_port_idx != cmd.signal_port_idx || dec.digital_out_val != cmd.digital_out_val || dec.analog_mv_out != cmd.analog_mv_out || dec.rapid_task_idx != cmd.rapid_task_idx || dec.symbol_tag_id != cmd.symbol_tag_id)) __builtin_trap();
        if (uwrosv2::abb::AbbRapidIoCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::abb::AbbRapidIoCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.write_signal_and_symbol(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::abb::AbbControllerMonitorClient sub(client);
        uwrosv2::abb::AbbEgmControllerTelemetry cmd = uwrosv2::abb::AbbEgmControllerTelemetry::sample();
        uwrosv2::abb::AbbEgmControllerTelemetry bad = cmd; bad.ctrl_mode_code = INT32_C(99);
        uwrosv2::abb::AbbEgmControllerTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.monitor_controller_state(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::abb::AbbEgmControllerTelemetry::decode(w24, sizeof w24, dec) || (dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.egm_util_pct != cmd.egm_util_pct || dec.axis_pos_mdeg != cmd.axis_pos_mdeg || dec.axis_vel_mdeg_s != cmd.axis_vel_mdeg_s || dec.motors_on_bit != cmd.motors_on_bit)) __builtin_trap();
        if (uwrosv2::abb::AbbEgmControllerTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::abb::AbbEgmControllerTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.monitor_controller_state(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::abb::AbbEgmJointCmd b1 = uwrosv2::abb::AbbEgmJointCmd::sample();
        uwrosv2::abb::AbbEgmControllerTelemetry b3 = uwrosv2::abb::AbbEgmControllerTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::abb::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::abb::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::abb::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::abb::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::abb::AgpPage dp0, dp1;
        if (!uwrosv2::abb::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::abb::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::abb::AbbEgmJointCmd d1; uwrosv2::abb::AbbEgmControllerTelemetry d3;
        if (!uwrosv2::abb::AbbEgmJointCmd::decode(reasm, 24u, d1) || !uwrosv2::abb::AbbEgmControllerTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.egm_channel_idx != b1.egm_channel_idx || d3.ctrl_mode_code != b3.ctrl_mode_code) __builtin_trap();
        if (uwrosv2::abb::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::abb::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::abb::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::abb::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::abb::mujoco_admit_target_mrad(500) || uwrosv2::abb::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::abb::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::abb::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::abb::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::abb::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::abb::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
