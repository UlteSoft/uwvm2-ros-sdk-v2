/*
 * Complete yaskawa C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/yaskawa/robot.hpp>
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

using uwrosv2::yaskawa::ObservationRecord;
using uwrosv2::yaskawa::DriverEnvelope;
using uwrosv2::yaskawa::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.number != expected.raw.number) __builtin_trap();
    if (actual.raw.sub_code != expected.raw.sub_code) __builtin_trap();
    if (actual.raw.datetime_sec != expected.raw.datetime_sec) __builtin_trap();
    if (actual.raw.datetime_nanosec != expected.raw.datetime_nanosec) __builtin_trap();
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
    if (client.version() != uwrosv2::yaskawa::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::yaskawa::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[87];
    uint8_t wbuf[92];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 28, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 23u || memcmp(gbuf, ws_guest, 23) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 28u || memcmp(wbuf, ws_wire, 28) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 27, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::yaskawa::DOMAIN_DOF != 6u || uwrosv2::yaskawa::DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (uwrosv2::yaskawa::MOTOROS2_READY_CODE != INT32_C(0)) __builtin_trap();
    if (uwrosv2::yaskawa::WIRE_TYPE_COUNT != 1u || uwrosv2::yaskawa::OFFICIAL_RECORD_COUNT != 19u || uwrosv2::yaskawa::ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2::yaskawa::has_official_record("__wros_nonexistent__") || uwrosv2::yaskawa::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::yaskawa::has_official_record("motoros2_interfaces/ErrorInfo")) __builtin_trap();
    if (!uwrosv2::yaskawa::has_route("/yaskawa/read")) __builtin_trap();
    if (!uwrosv2::yaskawa::has_native_method("MotoRos2::Init") || uwrosv2::yaskawa::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::yaskawa::has_native_group("motoros2_interfaces")) __builtin_trap();
    {
        uwrosv2::yaskawa::MotoRos2ServoModeClient sub(client);
        uwrosv2::yaskawa::MotoRos2TrajModeCmd cmd = uwrosv2::yaskawa::MotoRos2TrajModeCmd::sample();
        uwrosv2::yaskawa::MotoRos2TrajModeCmd bad = cmd; bad.traj_mode_op = INT32_C(25);
        uwrosv2::yaskawa::MotoRos2TrajModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.start_trajectory_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::yaskawa::MotoRos2TrajModeCmd::decode(w24, sizeof w24, dec) || (dec.traj_mode_op != cmd.traj_mode_op || dec.servo_enable_bit != cmd.servo_enable_bit || dec.motion_group_idx != cmd.motion_group_idx || dec.clear_alarm_bit != cmd.clear_alarm_bit || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::yaskawa::MotoRos2TrajModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::yaskawa::MotoRos2TrajModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.start_trajectory_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::yaskawa::MotoRos2TrajQueueClient sub(client);
        uwrosv2::yaskawa::MotoRos2JointTrajPtCmd cmd = uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::sample();
        uwrosv2::yaskawa::MotoRos2JointTrajPtCmd bad = cmd; bad.group_idx = INT32_C(12);
        uwrosv2::yaskawa::MotoRos2JointTrajPtCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_joint_trajectory_point(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::decode(w24, sizeof w24, dec) || (dec.group_idx != cmd.group_idx || dec.joint_idx != cmd.joint_idx || dec.pos_mrad != cmd.pos_mrad || dec.vel_mrad_s != cmd.vel_mrad_s || dec.time_from_start_ms != cmd.time_from_start_ms)) __builtin_trap();
        if (uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_joint_trajectory_point(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::yaskawa::MotoRos2IoRegisterClient sub(client);
        uwrosv2::yaskawa::MotoRos2SingleIoCmd cmd = uwrosv2::yaskawa::MotoRos2SingleIoCmd::sample();
        uwrosv2::yaskawa::MotoRos2SingleIoCmd bad = cmd; bad.io_write_bit = INT32_C(7);
        uwrosv2::yaskawa::MotoRos2SingleIoCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.write_single_io_address(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::yaskawa::MotoRos2SingleIoCmd::decode(w24, sizeof w24, dec) || (dec.io_write_bit != cmd.io_write_bit || dec.io_address != cmd.io_address || dec.io_byte_val != cmd.io_byte_val || dec.group_io_width != cmd.group_io_width || dec.register_val != cmd.register_val)) __builtin_trap();
        if (uwrosv2::yaskawa::MotoRos2SingleIoCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::yaskawa::MotoRos2SingleIoCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.write_single_io_address(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::yaskawa::MotoRos2StatusTelemetryClient sub(client);
        uwrosv2::yaskawa::MotoRos2ControllerTelemetry cmd = uwrosv2::yaskawa::MotoRos2ControllerTelemetry::sample();
        uwrosv2::yaskawa::MotoRos2ControllerTelemetry bad = cmd; bad.motion_ready_bit = INT32_C(8);
        uwrosv2::yaskawa::MotoRos2ControllerTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_error_info_and_status(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::yaskawa::MotoRos2ControllerTelemetry::decode(w24, sizeof w24, dec) || (dec.motion_ready_bit != cmd.motion_ready_bit || dec.error_code != cmd.error_code || dec.servos_on_bit != cmd.servos_on_bit || dec.meas_q_mrad != cmd.meas_q_mrad || dec.teach_pendant_mode != cmd.teach_pendant_mode)) __builtin_trap();
        if (uwrosv2::yaskawa::MotoRos2ControllerTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::yaskawa::MotoRos2ControllerTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_error_info_and_status(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::yaskawa::MotoRos2JointTrajPtCmd b1 = uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::sample();
        uwrosv2::yaskawa::MotoRos2ControllerTelemetry b3 = uwrosv2::yaskawa::MotoRos2ControllerTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::yaskawa::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::yaskawa::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::yaskawa::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::yaskawa::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::yaskawa::AgpPage dp0, dp1;
        if (!uwrosv2::yaskawa::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::yaskawa::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::yaskawa::MotoRos2JointTrajPtCmd d1; uwrosv2::yaskawa::MotoRos2ControllerTelemetry d3;
        if (!uwrosv2::yaskawa::MotoRos2JointTrajPtCmd::decode(reasm, 24u, d1) || !uwrosv2::yaskawa::MotoRos2ControllerTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.group_idx != b1.group_idx || d3.motion_ready_bit != b3.motion_ready_bit) __builtin_trap();
        if (uwrosv2::yaskawa::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::yaskawa::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::yaskawa::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::yaskawa::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::yaskawa::mujoco_admit_target_mrad(500) || uwrosv2::yaskawa::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::yaskawa::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::yaskawa::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::yaskawa::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::yaskawa::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::yaskawa::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
