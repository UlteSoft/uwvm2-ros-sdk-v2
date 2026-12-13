/*
 * Complete realman C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/realman/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[13] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01,
    0x02
};
static const uint8_t sample_be[13] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x01, 0x02,
    0x02
};
static const uint8_t ws_guest[9] = {
    0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[13] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00
};
static const uint8_t ws_bad[12] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::realman::ObservationRecord;
using uwrosv2::realman::DriverEnvelope;
using uwrosv2::realman::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.joint_error != expected.raw.joint_error) __builtin_trap();
    if (actual.raw.dof != expected.raw.dof) __builtin_trap();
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
    if (client.version() != uwrosv2::realman::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::realman::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[73];
    uint8_t wbuf[77];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 13, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 9u || memcmp(gbuf, ws_guest, 9) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 13u || memcmp(wbuf, ws_wire, 13) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 12, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::realman::DOMAIN_DOF != 7u || uwrosv2::realman::DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (uwrosv2::realman::REALMAN_ARM_DISABLED != INT32_C(0)) __builtin_trap();
    if (uwrosv2::realman::WIRE_TYPE_COUNT != 1u || uwrosv2::realman::OFFICIAL_RECORD_COUNT != 18u || uwrosv2::realman::ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2::realman::has_official_record("__wros_nonexistent__") || uwrosv2::realman::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::realman::has_official_record("rm_ros_interfaces/Jointerrorcode")) __builtin_trap();
    if (!uwrosv2::realman::has_route("/realman/read")) __builtin_trap();
    if (!uwrosv2::realman::has_native_method("RM_Arm::rm_create_robot_arm") || uwrosv2::realman::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::realman::has_native_group("rm_ros_interfaces")) __builtin_trap();
    {
        uwrosv2::realman::RealmanArmStateClient sub(client);
        uwrosv2::realman::RealmanArmEnableCmd cmd = uwrosv2::realman::RealmanArmEnableCmd::sample();
        uwrosv2::realman::RealmanArmEnableCmd bad = cmd; bad.arm_enable_bit = INT32_C(8);
        uwrosv2::realman::RealmanArmEnableCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_arm_power_and_collision(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::realman::RealmanArmEnableCmd::decode(w24, sizeof w24, dec) || (dec.arm_enable_bit != cmd.arm_enable_bit || dec.clear_err_bit != cmd.clear_err_bit || dec.collision_stage != cmd.collision_stage || dec.work_frame_idx != cmd.work_frame_idx || dec.tool_frame_idx != cmd.tool_frame_idx)) __builtin_trap();
        if (uwrosv2::realman::RealmanArmEnableCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::realman::RealmanArmEnableCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_arm_power_and_collision(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::realman::RealmanCanfdMoveClient sub(client);
        uwrosv2::realman::RealmanMoveJServoCmd cmd = uwrosv2::realman::RealmanMoveJServoCmd::sample();
        uwrosv2::realman::RealmanMoveJServoCmd bad = cmd; bad.cmd_kind_code = INT32_C(18);
        uwrosv2::realman::RealmanMoveJServoCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_movej_canfd(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::realman::RealmanMoveJServoCmd::decode(w24, sizeof w24, dec) || (dec.cmd_kind_code != cmd.cmd_kind_code || dec.joint_idx != cmd.joint_idx || dec.angle_mdeg != cmd.angle_mdeg || dec.speed_pct != cmd.speed_pct || dec.follow_flag_bit != cmd.follow_flag_bit)) __builtin_trap();
        if (uwrosv2::realman::RealmanMoveJServoCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::realman::RealmanMoveJServoCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_movej_canfd(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::realman::RealmanForceGripperClient sub(client);
        uwrosv2::realman::RealmanForceGripperCmd cmd = uwrosv2::realman::RealmanForceGripperCmd::sample();
        uwrosv2::realman::RealmanForceGripperCmd bad = cmd; bad.effector_op_code = INT32_C(15);
        uwrosv2::realman::RealmanForceGripperCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.pick_gripper_and_zero_force(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::realman::RealmanForceGripperCmd::decode(w24, sizeof w24, dec) || (dec.effector_op_code != cmd.effector_op_code || dec.gripper_speed_u16 != cmd.gripper_speed_u16 || dec.gripper_force_u16 != cmd.gripper_force_u16 || dec.force_zero_bit != cmd.force_zero_bit || dec.hand_posture_idx != cmd.hand_posture_idx)) __builtin_trap();
        if (uwrosv2::realman::RealmanForceGripperCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::realman::RealmanForceGripperCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.pick_gripper_and_zero_force(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::realman::RealmanRealtimeTelemetryClient sub(client);
        uwrosv2::realman::RealmanArmTelemetry cmd = uwrosv2::realman::RealmanArmTelemetry::sample();
        uwrosv2::realman::RealmanArmTelemetry bad = cmd; bad.arm_err_code = INT32_C(99999);
        uwrosv2::realman::RealmanArmTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_joint_error_and_state(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::realman::RealmanArmTelemetry::decode(w24, sizeof w24, dec) || (dec.arm_err_code != cmd.arm_err_code || dec.joint_err_mask != cmd.joint_err_mask || dec.meas_angle_mdeg != cmd.meas_angle_mdeg || dec.joint_current_ma != cmd.joint_current_ma || dec.force_fz_mn != cmd.force_fz_mn)) __builtin_trap();
        if (uwrosv2::realman::RealmanArmTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::realman::RealmanArmTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_joint_error_and_state(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::realman::RealmanMoveJServoCmd b1 = uwrosv2::realman::RealmanMoveJServoCmd::sample();
        uwrosv2::realman::RealmanArmTelemetry b3 = uwrosv2::realman::RealmanArmTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::realman::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::realman::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::realman::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::realman::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::realman::AgpPage dp0, dp1;
        if (!uwrosv2::realman::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::realman::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::realman::RealmanMoveJServoCmd d1; uwrosv2::realman::RealmanArmTelemetry d3;
        if (!uwrosv2::realman::RealmanMoveJServoCmd::decode(reasm, 24u, d1) || !uwrosv2::realman::RealmanArmTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.cmd_kind_code != b1.cmd_kind_code || d3.arm_err_code != b3.arm_err_code) __builtin_trap();
        if (uwrosv2::realman::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::realman::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::realman::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::realman::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::realman::mujoco_admit_target_mrad(500) || uwrosv2::realman::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::realman::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::realman::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::realman::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::realman::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::realman::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
