/*
 * Complete elephant C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/elephant/robot.hpp>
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

using uwrosv2::elephant::ObservationRecord;
using uwrosv2::elephant::DriverEnvelope;
using uwrosv2::elephant::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.status != expected.raw.status) __builtin_trap();
    if (actual.raw.pin1 != expected.raw.pin1) __builtin_trap();
    if (actual.raw.pin2 != expected.raw.pin2) __builtin_trap();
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
    if (client.version() != uwrosv2::elephant::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::elephant::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[80];
    uint8_t wbuf[84];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(5037111), false, ws_wire, 20, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 16u || memcmp(gbuf, ws_guest, 16) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(5037111), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 20u || memcmp(wbuf, ws_wire, 20) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(5037111), false, ws_bad, 19, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::elephant::DOMAIN_DOF != 6u || uwrosv2::elephant::DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (uwrosv2::elephant::MYCOBOT_POWER_OFF != INT32_C(0)) __builtin_trap();
    if (uwrosv2::elephant::WIRE_TYPE_COUNT != 196u || uwrosv2::elephant::OFFICIAL_RECORD_COUNT != 196u || uwrosv2::elephant::ROUTE_COUNT != 12161u) __builtin_trap();
    if (uwrosv2::elephant::has_official_record("__wros_nonexistent__") || uwrosv2::elephant::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::elephant::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::elephant::has_route("/battery_status")) __builtin_trap();
    if (!uwrosv2::elephant::has_native_method("ChassisControl/close") || uwrosv2::elephant::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::elephant::has_native_group("vendor_native")) __builtin_trap();
    {
        uwrosv2::elephant::MyCobotPowerServoClient sub(client);
        uwrosv2::elephant::MyCobotPowerModeCmd cmd = uwrosv2::elephant::MyCobotPowerModeCmd::sample();
        uwrosv2::elephant::MyCobotPowerModeCmd bad = cmd; bad.power_on_bit = INT32_C(8);
        uwrosv2::elephant::MyCobotPowerModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.power_on_and_enable_fresh_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::elephant::MyCobotPowerModeCmd::decode(w24, sizeof w24, dec) || (dec.power_on_bit != cmd.power_on_bit || dec.fresh_mode_code != cmd.fresh_mode_code || dec.servo_focus_bit != cmd.servo_focus_bit || dec.baud_preset_code != cmd.baud_preset_code || dec.rgb_led_code != cmd.rgb_led_code)) __builtin_trap();
        if (uwrosv2::elephant::MyCobotPowerModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::elephant::MyCobotPowerModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.power_on_and_enable_fresh_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::elephant::MyCobotJointAnglesClient sub(client);
        uwrosv2::elephant::MyCobotAnglesSpeedCmd cmd = uwrosv2::elephant::MyCobotAnglesSpeedCmd::sample();
        uwrosv2::elephant::MyCobotAnglesSpeedCmd bad = cmd; bad.servo_id = INT32_C(32);
        uwrosv2::elephant::MyCobotAnglesSpeedCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_joint_angles(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::elephant::MyCobotAnglesSpeedCmd::decode(w24, sizeof w24, dec) || (dec.servo_id != cmd.servo_id || dec.coord_mode != cmd.coord_mode || dec.angle_mdeg != cmd.angle_mdeg || dec.speed_pct != cmd.speed_pct || dec.interp_mode != cmd.interp_mode)) __builtin_trap();
        if (uwrosv2::elephant::MyCobotAnglesSpeedCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::elephant::MyCobotAnglesSpeedCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_joint_angles(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::elephant::MyCobotGripperPumpClient sub(client);
        uwrosv2::elephant::MyCobotGripperIoCmd cmd = uwrosv2::elephant::MyCobotGripperIoCmd::sample();
        uwrosv2::elephant::MyCobotGripperIoCmd bad = cmd; bad.gripper_state_code = INT32_C(7);
        uwrosv2::elephant::MyCobotGripperIoCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.control_gripper_and_pump(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::elephant::MyCobotGripperIoCmd::decode(w24, sizeof w24, dec) || (dec.gripper_state_code != cmd.gripper_state_code || dec.gripper_value_u8 != cmd.gripper_value_u8 || dec.gripper_speed_pct != cmd.gripper_speed_pct || dec.pump_enable_bit != cmd.pump_enable_bit || dec.pin_io_mask != cmd.pin_io_mask)) __builtin_trap();
        if (uwrosv2::elephant::MyCobotGripperIoCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::elephant::MyCobotGripperIoCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.control_gripper_and_pump(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::elephant::MyCobotStatusTelemetryClient sub(client);
        uwrosv2::elephant::MyCobotStatusTelemetry cmd = uwrosv2::elephant::MyCobotStatusTelemetry::sample();
        uwrosv2::elephant::MyCobotStatusTelemetry bad = cmd; bad.power_status_bit = INT32_C(9);
        uwrosv2::elephant::MyCobotStatusTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_pump_and_servo_state(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::elephant::MyCobotStatusTelemetry::decode(w24, sizeof w24, dec) || (dec.power_status_bit != cmd.power_status_bit || dec.pump_active_bit != cmd.pump_active_bit || dec.meas_angle_mdeg != cmd.meas_angle_mdeg || dec.servo_temp_mc != cmd.servo_temp_mc || dec.error_flag_word != cmd.error_flag_word)) __builtin_trap();
        if (uwrosv2::elephant::MyCobotStatusTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::elephant::MyCobotStatusTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_pump_and_servo_state(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::elephant::MyCobotAnglesSpeedCmd b1 = uwrosv2::elephant::MyCobotAnglesSpeedCmd::sample();
        uwrosv2::elephant::MyCobotStatusTelemetry b3 = uwrosv2::elephant::MyCobotStatusTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::elephant::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::elephant::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::elephant::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::elephant::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::elephant::AgpPage dp0, dp1;
        if (!uwrosv2::elephant::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::elephant::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::elephant::MyCobotAnglesSpeedCmd d1; uwrosv2::elephant::MyCobotStatusTelemetry d3;
        if (!uwrosv2::elephant::MyCobotAnglesSpeedCmd::decode(reasm, 24u, d1) || !uwrosv2::elephant::MyCobotStatusTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.servo_id != b1.servo_id || d3.power_status_bit != b3.power_status_bit) __builtin_trap();
        if (uwrosv2::elephant::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::elephant::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::elephant::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::elephant::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::elephant::mujoco_admit_target_mrad(500) || uwrosv2::elephant::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::elephant::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::elephant::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::elephant::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::elephant::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::elephant::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
