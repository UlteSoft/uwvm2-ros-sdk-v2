/*
 * Complete ufactory C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ufactory/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[16] = {
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x60, 0x40
};
static const uint8_t ws_guest[16] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[16] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[15] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00
};

using uwrosv2::ufactory::ObservationRecord;
using uwrosv2::ufactory::DriverEnvelope;
using uwrosv2::ufactory::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.digital_1 != expected.raw.digital_1) __builtin_trap();
    if (actual.raw.digital_2 != expected.raw.digital_2) __builtin_trap();
    if (actual.raw.analog_1 != expected.raw.analog_1) __builtin_trap();
    if (actual.raw.analog_2 != expected.raw.analog_2) __builtin_trap();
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
    if (client.version() != uwrosv2::ufactory::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::ufactory::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[80];
    uint8_t wbuf[80];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 16, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 16u || memcmp(gbuf, ws_guest, 16) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 16u || memcmp(wbuf, ws_wire, 16) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 15, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::ufactory::DOMAIN_DOF != 7u || uwrosv2::ufactory::DOMAIN_CONTROL_HZ != 250u) __builtin_trap();
    if (uwrosv2::ufactory::XARM_MODE_POS_TRAJ != INT32_C(0)) __builtin_trap();
    if (uwrosv2::ufactory::WIRE_TYPE_COUNT != 1u || uwrosv2::ufactory::OFFICIAL_RECORD_COUNT != 20u || uwrosv2::ufactory::ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2::ufactory::has_official_record("__wros_nonexistent__") || uwrosv2::ufactory::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::ufactory::has_official_record("xarm_msgs/IOState")) __builtin_trap();
    if (!uwrosv2::ufactory::has_route("/ufactory/read")) __builtin_trap();
    if (!uwrosv2::ufactory::has_native_method("XArmAPI::motion_enable") || uwrosv2::ufactory::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::ufactory::has_native_group("xarm_msgs")) __builtin_trap();
    {
        uwrosv2::ufactory::XArmMotionStateClient sub(client);
        uwrosv2::ufactory::XArmAxisStateModeCmd cmd = uwrosv2::ufactory::XArmAxisStateModeCmd::sample();
        uwrosv2::ufactory::XArmAxisStateModeCmd bad = cmd; bad.motion_enable_bit = INT32_C(9);
        uwrosv2::ufactory::XArmAxisStateModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.enable_and_configure_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ufactory::XArmAxisStateModeCmd::decode(w24, sizeof w24, dec) || (dec.motion_enable_bit != cmd.motion_enable_bit || dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.robot_state_req != cmd.robot_state_req || dec.clean_error_bit != cmd.clean_error_bit || dec.axis_dof_cnt != cmd.axis_dof_cnt)) __builtin_trap();
        if (uwrosv2::ufactory::XArmAxisStateModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ufactory::XArmAxisStateModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.enable_and_configure_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ufactory::XArmServoMotionClient sub(client);
        uwrosv2::ufactory::XArmServoJointCmd cmd = uwrosv2::ufactory::XArmServoJointCmd::sample();
        uwrosv2::ufactory::XArmServoJointCmd bad = cmd; bad.servo_stream_bit = INT32_C(8);
        uwrosv2::ufactory::XArmServoJointCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_servo_joint_setpoint(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ufactory::XArmServoJointCmd::decode(w24, sizeof w24, dec) || (dec.servo_stream_bit != cmd.servo_stream_bit || dec.axis_index != cmd.axis_index || dec.angle_mdeg != cmd.angle_mdeg || dec.speed_mdeg_s != cmd.speed_mdeg_s || dec.acc_mdeg_s2 != cmd.acc_mdeg_s2)) __builtin_trap();
        if (uwrosv2::ufactory::XArmServoJointCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ufactory::XArmServoJointCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_servo_joint_setpoint(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ufactory::XArmGripperCioClient sub(client);
        uwrosv2::ufactory::XArmGripperIoCmd cmd = uwrosv2::ufactory::XArmGripperIoCmd::sample();
        uwrosv2::ufactory::XArmGripperIoCmd bad = cmd; bad.gripper_enable_bit = INT32_C(6);
        uwrosv2::ufactory::XArmGripperIoCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.control_gripper_and_gpio(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ufactory::XArmGripperIoCmd::decode(w24, sizeof w24, dec) || (dec.gripper_enable_bit != cmd.gripper_enable_bit || dec.gripper_pos_ticks != cmd.gripper_pos_ticks || dec.gripper_speed_ticks != cmd.gripper_speed_ticks || dec.tgpio_do_mask != cmd.tgpio_do_mask || dec.cgpio_do_mask != cmd.cgpio_do_mask)) __builtin_trap();
        if (uwrosv2::ufactory::XArmGripperIoCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ufactory::XArmGripperIoCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.control_gripper_and_gpio(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ufactory::XArmRealtimeTelemetryClient sub(client);
        uwrosv2::ufactory::XArmRealtimeTelemetry cmd = uwrosv2::ufactory::XArmRealtimeTelemetry::sample();
        uwrosv2::ufactory::XArmRealtimeTelemetry bad = cmd; bad.err_code = INT32_C(4096);
        uwrosv2::ufactory::XArmRealtimeTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_io_and_error_state(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ufactory::XArmRealtimeTelemetry::decode(w24, sizeof w24, dec) || (dec.err_code != cmd.err_code || dec.warn_code != cmd.warn_code || dec.digital_io_word != cmd.digital_io_word || dec.meas_q_mdeg != cmd.meas_q_mdeg || dec.collision_sens != cmd.collision_sens)) __builtin_trap();
        if (uwrosv2::ufactory::XArmRealtimeTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ufactory::XArmRealtimeTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_io_and_error_state(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::ufactory::XArmServoJointCmd b1 = uwrosv2::ufactory::XArmServoJointCmd::sample();
        uwrosv2::ufactory::XArmRealtimeTelemetry b3 = uwrosv2::ufactory::XArmRealtimeTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::ufactory::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::ufactory::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::ufactory::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::ufactory::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::ufactory::AgpPage dp0, dp1;
        if (!uwrosv2::ufactory::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::ufactory::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::ufactory::XArmServoJointCmd d1; uwrosv2::ufactory::XArmRealtimeTelemetry d3;
        if (!uwrosv2::ufactory::XArmServoJointCmd::decode(reasm, 24u, d1) || !uwrosv2::ufactory::XArmRealtimeTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.servo_stream_bit != b1.servo_stream_bit || d3.err_code != b3.err_code) __builtin_trap();
        if (uwrosv2::ufactory::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::ufactory::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::ufactory::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::ufactory::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::ufactory::mujoco_admit_target_mrad(500) || uwrosv2::ufactory::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::ufactory::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::ufactory::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::ufactory::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::ufactory::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::ufactory::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
