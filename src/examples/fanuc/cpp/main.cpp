/*
 * Complete fanuc C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/fanuc/robot.hpp>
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

using uwrosv2::fanuc::ObservationRecord;
using uwrosv2::fanuc::DriverEnvelope;
using uwrosv2::fanuc::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.force_x != expected.raw.force_x) __builtin_trap();
    if (actual.raw.force_z != expected.raw.force_z) __builtin_trap();
    if (actual.raw.moment_z != expected.raw.moment_z) __builtin_trap();
    if (actual.raw.fs_type != expected.raw.fs_type) __builtin_trap();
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
    if (client.version() != uwrosv2::fanuc::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::fanuc::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[74];
    uint8_t wbuf[80];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(7549850), false, ws_wire, 16, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 10u || memcmp(gbuf, ws_guest, 10) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(7549850), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 16u || memcmp(wbuf, ws_wire, 16) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(7549850), false, ws_bad, 15, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::fanuc::DOMAIN_DOF != 6u || uwrosv2::fanuc::DOMAIN_CONTROL_HZ != 125u) __builtin_trap();
    if (uwrosv2::fanuc::FANUC_RMI_CONNECT != INT32_C(1)) __builtin_trap();
    if (uwrosv2::fanuc::WIRE_TYPE_COUNT != 151u || uwrosv2::fanuc::OFFICIAL_RECORD_COUNT != 151u || uwrosv2::fanuc::ROUTE_COUNT != 1274u) __builtin_trap();
    if (uwrosv2::fanuc::has_official_record("__wros_nonexistent__") || uwrosv2::fanuc::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::fanuc::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::fanuc::has_route("/feedback_states")) __builtin_trap();
    if (!uwrosv2::fanuc::has_native_method("fanuc_stream/msg/CommandPacket") || uwrosv2::fanuc::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::fanuc::has_native_group("fanuc_stream")) __builtin_trap();
    {
        uwrosv2::fanuc::FanucRmiControllerClient sub(client);
        uwrosv2::fanuc::FanucRmiModeCmd cmd = uwrosv2::fanuc::FanucRmiModeCmd::sample();
        uwrosv2::fanuc::FanucRmiModeCmd bad = cmd; bad.rmi_op_code = INT32_C(88);
        uwrosv2::fanuc::FanucRmiModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.initialize_rmi_and_start_stream(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::fanuc::FanucRmiModeCmd::decode(w24, sizeof w24, dec) || (dec.rmi_op_code != cmd.rmi_op_code || dec.stream_mode_bit != cmd.stream_mode_bit || dec.motion_group_idx != cmd.motion_group_idx || dec.speed_override_pct != cmd.speed_override_pct || dec.seq_sync_id != cmd.seq_sync_id)) __builtin_trap();
        if (uwrosv2::fanuc::FanucRmiModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::fanuc::FanucRmiModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.initialize_rmi_and_start_stream(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::fanuc::FanucStreamMotionClient sub(client);
        uwrosv2::fanuc::FanucStreamJointCmd cmd = uwrosv2::fanuc::FanucStreamJointCmd::sample();
        uwrosv2::fanuc::FanucStreamJointCmd bad = cmd; bad.coord_select_code = INT32_C(9);
        uwrosv2::fanuc::FanucStreamJointCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_stream_joint_command(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::fanuc::FanucStreamJointCmd::decode(w24, sizeof w24, dec) || (dec.coord_select_code != cmd.coord_select_code || dec.axis_index != cmd.axis_index || dec.joint_cmd_mdeg != cmd.joint_cmd_mdeg || dec.io_type_code != cmd.io_type_code || dec.last_packet_flag != cmd.last_packet_flag)) __builtin_trap();
        if (uwrosv2::fanuc::FanucStreamJointCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::fanuc::FanucStreamJointCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_stream_joint_command(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::fanuc::FanucToolIoRegisterClient sub(client);
        uwrosv2::fanuc::FanucToolIoRegCmd cmd = uwrosv2::fanuc::FanucToolIoRegCmd::sample();
        uwrosv2::fanuc::FanucToolIoRegCmd bad = cmd; bad.reg_kind_code = INT32_C(25);
        uwrosv2::fanuc::FanucToolIoRegCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.write_register_or_dout(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::fanuc::FanucToolIoRegCmd::decode(w24, sizeof w24, dec) || (dec.reg_kind_code != cmd.reg_kind_code || dec.port_index != cmd.port_index || dec.reg_int_val != cmd.reg_int_val || dec.do_bit_val != cmd.do_bit_val || dec.group_mask != cmd.group_mask)) __builtin_trap();
        if (uwrosv2::fanuc::FanucToolIoRegCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::fanuc::FanucToolIoRegCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.write_register_or_dout(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::fanuc::FanucStreamStatusClient sub(client);
        uwrosv2::fanuc::FanucStreamStatusTelemetry cmd = uwrosv2::fanuc::FanucStreamStatusTelemetry::sample();
        uwrosv2::fanuc::FanucStreamStatusTelemetry bad = cmd; bad.stream_status_code = INT32_C(77);
        uwrosv2::fanuc::FanucStreamStatusTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.read_force_and_stream_status(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::fanuc::FanucStreamStatusTelemetry::decode(w24, sizeof w24, dec) || (dec.stream_status_code != cmd.stream_status_code || dec.servo_ready_bit != cmd.servo_ready_bit || dec.meas_force_mn != cmd.meas_force_mn || dec.meas_joint_mdeg != cmd.meas_joint_mdeg || dec.fault_code != cmd.fault_code)) __builtin_trap();
        if (uwrosv2::fanuc::FanucStreamStatusTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::fanuc::FanucStreamStatusTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.read_force_and_stream_status(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::fanuc::FanucStreamJointCmd b1 = uwrosv2::fanuc::FanucStreamJointCmd::sample();
        uwrosv2::fanuc::FanucStreamStatusTelemetry b3 = uwrosv2::fanuc::FanucStreamStatusTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::fanuc::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::fanuc::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::fanuc::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::fanuc::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::fanuc::AgpPage dp0, dp1;
        if (!uwrosv2::fanuc::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::fanuc::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::fanuc::FanucStreamJointCmd d1; uwrosv2::fanuc::FanucStreamStatusTelemetry d3;
        if (!uwrosv2::fanuc::FanucStreamJointCmd::decode(reasm, 24u, d1) || !uwrosv2::fanuc::FanucStreamStatusTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.coord_select_code != b1.coord_select_code || d3.stream_status_code != b3.stream_status_code) __builtin_trap();
        if (uwrosv2::fanuc::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::fanuc::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::fanuc::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::fanuc::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::fanuc::mujoco_admit_target_mrad(500) || uwrosv2::fanuc::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::fanuc::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::fanuc::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::fanuc::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::fanuc::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::fanuc::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
