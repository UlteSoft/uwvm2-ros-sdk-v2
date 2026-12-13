/*
 * Complete pal C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/pal/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[5] = {
    0x03, 0x00, 0x00, 0x87, 0x42
};
static const uint8_t ws_guest[5] = {
    0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[5] = {
    0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[4] = {
    0x00, 0x00, 0x00, 0x00
};

using uwrosv2::pal::ObservationRecord;
using uwrosv2::pal::DriverEnvelope;
using uwrosv2::pal::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.charge_state != expected.raw.charge_state) __builtin_trap();
    if (actual.raw.battery_percentage != expected.raw.battery_percentage) __builtin_trap();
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
    if (client.version() != uwrosv2::pal::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::pal::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[69];
    uint8_t wbuf[69];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 5, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 5u || memcmp(gbuf, ws_guest, 5) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 5u || memcmp(wbuf, ws_wire, 5) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 4, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::pal::DOMAIN_DOF != 14u || uwrosv2::pal::DOMAIN_CONTROL_HZ != 200u) __builtin_trap();
    if (uwrosv2::pal::PAL_CHARGE_FULL != INT32_C(5)) __builtin_trap();
    if (uwrosv2::pal::WIRE_TYPE_COUNT != 1u || uwrosv2::pal::OFFICIAL_RECORD_COUNT != 18u || uwrosv2::pal::ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2::pal::has_official_record("__wros_nonexistent__") || uwrosv2::pal::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::pal::has_official_record("pal_device_msgs/BatteryState")) __builtin_trap();
    if (!uwrosv2::pal::has_route("/pal/read")) __builtin_trap();
    if (!uwrosv2::pal::has_native_method("PlayMotionClient::sendGoal") || uwrosv2::pal::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::pal::has_native_group("pal_device_msgs")) __builtin_trap();
    {
        uwrosv2::pal::PalMotionManagerClient sub(client);
        uwrosv2::pal::PalPlayMotionModeCmd cmd = uwrosv2::pal::PalPlayMotionModeCmd::sample();
        uwrosv2::pal::PalPlayMotionModeCmd bad = cmd; bad.motion_preset_code = INT32_C(99);
        uwrosv2::pal::PalPlayMotionModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.execute_play_motion_preset(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::pal::PalPlayMotionModeCmd::decode(w24, sizeof w24, dec) || (dec.motion_preset_code != cmd.motion_preset_code || dec.skip_planning_bit != cmd.skip_planning_bit || dec.controller_slot_idx != cmd.controller_slot_idx || dec.activate_ctrl_bit != cmd.activate_ctrl_bit || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::pal::PalPlayMotionModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::pal::PalPlayMotionModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.execute_play_motion_preset(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::pal::PalWholeBodyTrajClient sub(client);
        uwrosv2::pal::PalWholeBodyJointCmd cmd = uwrosv2::pal::PalWholeBodyJointCmd::sample();
        uwrosv2::pal::PalWholeBodyJointCmd bad = cmd; bad.group_idx = INT32_C(12);
        uwrosv2::pal::PalWholeBodyJointCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_torso_and_arm_goal(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::pal::PalWholeBodyJointCmd::decode(w24, sizeof w24, dec) || (dec.group_idx != cmd.group_idx || dec.joint_idx != cmd.joint_idx || dec.torso_lift_mm != cmd.torso_lift_mm || dec.arm_q_mrad != cmd.arm_q_mrad || dec.base_vx_mm_s != cmd.base_vx_mm_s)) __builtin_trap();
        if (uwrosv2::pal::PalWholeBodyJointCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::pal::PalWholeBodyJointCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_torso_and_arm_goal(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::pal::PalGripperTtsClient sub(client);
        uwrosv2::pal::PalGripperSpeechCmd cmd = uwrosv2::pal::PalGripperSpeechCmd::sample();
        uwrosv2::pal::PalGripperSpeechCmd bad = cmd; bad.gripper_op_code = INT32_C(19);
        uwrosv2::pal::PalGripperSpeechCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.command_gripper_and_tts(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::pal::PalGripperSpeechCmd::decode(w24, sizeof w24, dec) || (dec.gripper_op_code != cmd.gripper_op_code || dec.finger_gap_um != cmd.finger_gap_um || dec.effort_mn != cmd.effort_mn || dec.tts_phrase_id != cmd.tts_phrase_id || dec.head_tilt_mrad != cmd.head_tilt_mrad)) __builtin_trap();
        if (uwrosv2::pal::PalGripperSpeechCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::pal::PalGripperSpeechCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.command_gripper_and_tts(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::pal::PalDiagnosticsClient sub(client);
        uwrosv2::pal::PalControllerTelemetry cmd = uwrosv2::pal::PalControllerTelemetry::sample();
        uwrosv2::pal::PalControllerTelemetry bad = cmd; bad.charge_level_code = INT32_C(88);
        uwrosv2::pal::PalControllerTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.read_battery_and_diagnostics(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::pal::PalControllerTelemetry::decode(w24, sizeof w24, dec) || (dec.charge_level_code != cmd.charge_level_code || dec.batt_voltage_mv != cmd.batt_voltage_mv || dec.torso_meas_mm != cmd.torso_meas_mm || dec.arm_meas_mrad != cmd.arm_meas_mrad || dec.estop_active_bit != cmd.estop_active_bit)) __builtin_trap();
        if (uwrosv2::pal::PalControllerTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::pal::PalControllerTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.read_battery_and_diagnostics(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::pal::PalWholeBodyJointCmd b1 = uwrosv2::pal::PalWholeBodyJointCmd::sample();
        uwrosv2::pal::PalControllerTelemetry b3 = uwrosv2::pal::PalControllerTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::pal::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::pal::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::pal::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::pal::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::pal::AgpPage dp0, dp1;
        if (!uwrosv2::pal::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::pal::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::pal::PalWholeBodyJointCmd d1; uwrosv2::pal::PalControllerTelemetry d3;
        if (!uwrosv2::pal::PalWholeBodyJointCmd::decode(reasm, 24u, d1) || !uwrosv2::pal::PalControllerTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.group_idx != b1.group_idx || d3.charge_level_code != b3.charge_level_code) __builtin_trap();
        if (uwrosv2::pal::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::pal::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::pal::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::pal::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::pal::mujoco_admit_target_mrad(500) || uwrosv2::pal::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::pal::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::pal::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::pal::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::pal::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::pal::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
