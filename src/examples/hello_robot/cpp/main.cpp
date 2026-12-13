/*
 * Complete hello_robot C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/hello_robot/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[34] = {
    0x00, 0x00, 0x00, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x41,
    0x88, 0xff, 0x00, 0x00, 0x00, 0x00, 0x01, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x78, 0x56, 0x34, 0x12, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[31] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[36] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[35] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::hello_robot::ObservationRecord;
using uwrosv2::hello_robot::DriverEnvelope;
using uwrosv2::hello_robot::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.ax != expected.raw.ax) __builtin_trap();
    if (actual.raw.az != expected.raw.az) __builtin_trap();
    if (actual.raw.a0 != expected.raw.a0) __builtin_trap();
    if (actual.raw.single_tap_count != expected.raw.single_tap_count) __builtin_trap();
    if (actual.raw.timestamp != expected.raw.timestamp) __builtin_trap();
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
    if (client.version() != uwrosv2::hello_robot::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::hello_robot::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[95];
    uint8_t wbuf[100];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(27731427), false, ws_wire, 36, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 31u || memcmp(gbuf, ws_guest, 31) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(27731427), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 36u || memcmp(wbuf, ws_wire, 36) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(27731427), false, ws_bad, 35, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::hello_robot::DOMAIN_DOF != 5u || uwrosv2::hello_robot::DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (uwrosv2::hello_robot::STRETCH_RUNSTOP_OFF != INT32_C(0)) __builtin_trap();
    if (uwrosv2::hello_robot::WIRE_TYPE_COUNT != 120u || uwrosv2::hello_robot::OFFICIAL_RECORD_COUNT != 120u || uwrosv2::hello_robot::ROUTE_COUNT != 9280u) __builtin_trap();
    if (uwrosv2::hello_robot::has_official_record("__wros_nonexistent__") || uwrosv2::hello_robot::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::hello_robot::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::hello_robot::has_route("/aruco/axes")) __builtin_trap();
    if (!uwrosv2::hello_robot::has_native_method("AbstractRobotClient.at_goal") || uwrosv2::hello_robot::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::hello_robot::has_native_group("vendor_native")) __builtin_trap();
    {
        uwrosv2::hello_robot::StretchHomingModeClient sub(client);
        uwrosv2::hello_robot::StretchRunstopModeCmd cmd = uwrosv2::hello_robot::StretchRunstopModeCmd::sample();
        uwrosv2::hello_robot::StretchRunstopModeCmd bad = cmd; bad.ctrl_mode_code = INT32_C(32);
        uwrosv2::hello_robot::StretchRunstopModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.home_and_set_runstop(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::hello_robot::StretchRunstopModeCmd::decode(w24, sizeof w24, dec) || (dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.runstop_engage_bit != cmd.runstop_engage_bit || dec.home_lift_arm_bit != cmd.home_lift_arm_bit || dec.wacc_safety_flag != cmd.wacc_safety_flag || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::hello_robot::StretchRunstopModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::hello_robot::StretchRunstopModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.home_and_set_runstop(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::hello_robot::StretchBaseLiftArmClient sub(client);
        uwrosv2::hello_robot::StretchMobileArmCmd cmd = uwrosv2::hello_robot::StretchMobileArmCmd::sample();
        uwrosv2::hello_robot::StretchMobileArmCmd bad = cmd; bad.axis_group_code = INT32_C(15);
        uwrosv2::hello_robot::StretchMobileArmCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.move_base_lift_and_arm(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::hello_robot::StretchMobileArmCmd::decode(w24, sizeof w24, dec) || (dec.axis_group_code != cmd.axis_group_code || dec.base_vx_mm_s != cmd.base_vx_mm_s || dec.lift_pos_mm != cmd.lift_pos_mm || dec.arm_ext_mm != cmd.arm_ext_mm || dec.base_wz_mrad_s != cmd.base_wz_mrad_s)) __builtin_trap();
        if (uwrosv2::hello_robot::StretchMobileArmCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::hello_robot::StretchMobileArmCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.move_base_lift_and_arm(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::hello_robot::StretchWristGripperHeadClient sub(client);
        uwrosv2::hello_robot::StretchDexWristGripperCmd cmd = uwrosv2::hello_robot::StretchDexWristGripperCmd::sample();
        uwrosv2::hello_robot::StretchDexWristGripperCmd bad = cmd; bad.wrist_yaw_mrad = INT32_C(9000);
        uwrosv2::hello_robot::StretchDexWristGripperCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_dex_wrist_and_gripper(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::hello_robot::StretchDexWristGripperCmd::decode(w24, sizeof w24, dec) || (dec.wrist_yaw_mrad != cmd.wrist_yaw_mrad || dec.wrist_pitch_mrad != cmd.wrist_pitch_mrad || dec.gripper_pct != cmd.gripper_pct || dec.head_pan_mrad != cmd.head_pan_mrad || dec.head_tilt_mrad != cmd.head_tilt_mrad)) __builtin_trap();
        if (uwrosv2::hello_robot::StretchDexWristGripperCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::hello_robot::StretchDexWristGripperCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_dex_wrist_and_gripper(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::hello_robot::StretchTelemetryClient sub(client);
        uwrosv2::hello_robot::StretchRobotTelemetry cmd = uwrosv2::hello_robot::StretchRobotTelemetry::sample();
        uwrosv2::hello_robot::StretchRobotTelemetry bad = cmd; bad.runstop_active_bit = INT32_C(8);
        uwrosv2::hello_robot::StretchRobotTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.unpack_wacc_status(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::hello_robot::StretchRobotTelemetry::decode(w24, sizeof w24, dec) || (dec.runstop_active_bit != cmd.runstop_active_bit || dec.homed_ready_bit != cmd.homed_ready_bit || dec.pack_voltage_mv != cmd.pack_voltage_mv || dec.lift_meas_mm != cmd.lift_meas_mm || dec.arm_meas_mm != cmd.arm_meas_mm)) __builtin_trap();
        if (uwrosv2::hello_robot::StretchRobotTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::hello_robot::StretchRobotTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.unpack_wacc_status(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::hello_robot::StretchMobileArmCmd b1 = uwrosv2::hello_robot::StretchMobileArmCmd::sample();
        uwrosv2::hello_robot::StretchRobotTelemetry b3 = uwrosv2::hello_robot::StretchRobotTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::hello_robot::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::hello_robot::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::hello_robot::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::hello_robot::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::hello_robot::AgpPage dp0, dp1;
        if (!uwrosv2::hello_robot::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::hello_robot::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::hello_robot::StretchMobileArmCmd d1; uwrosv2::hello_robot::StretchRobotTelemetry d3;
        if (!uwrosv2::hello_robot::StretchMobileArmCmd::decode(reasm, 24u, d1) || !uwrosv2::hello_robot::StretchRobotTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.axis_group_code != b1.axis_group_code || d3.runstop_active_bit != b3.runstop_active_bit) __builtin_trap();
        if (uwrosv2::hello_robot::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::hello_robot::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::hello_robot::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::hello_robot::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::hello_robot::mujoco_admit_target_mrad(500) || uwrosv2::hello_robot::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::hello_robot::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::hello_robot::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::hello_robot::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::hello_robot::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::hello_robot::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
