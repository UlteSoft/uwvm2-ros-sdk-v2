/*
 * Complete franka C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/franka/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[84] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf2, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe8, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xf0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0x3f, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xf0, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xa0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xb0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf
};
static const uint8_t sample_be[84] = {
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xf2, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe8, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xa0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xb0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[17] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[21] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[20] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::franka::ObservationRecord;
using uwrosv2::franka::DriverEnvelope;
using uwrosv2::franka::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.position != expected.raw.position) __builtin_trap();
    if (actual.raw.desired_position != expected.raw.desired_position) __builtin_trap();
    if (actual.raw.commanded_position != expected.raw.commanded_position) __builtin_trap();
    if (actual.raw.commanded_velocity != expected.raw.commanded_velocity) __builtin_trap();
    if (actual.raw.commanded_acceleration != expected.raw.commanded_acceleration) __builtin_trap();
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
    if (client.version() != uwrosv2::franka::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::franka::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[81];
    uint8_t wbuf[85];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(26861737), false, ws_wire, 21, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 17u || memcmp(gbuf, ws_guest, 17) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(26861737), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 21u || memcmp(wbuf, ws_wire, 21) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(26861737), false, ws_bad, 20, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (client.rt_validate(UINT64_C(26861737), ws_wire, 21, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    (void)client.rt_compute(UINT64_C(26861737), ws_wire, 21, gbuf, sizeof gbuf, &gw);
    if (uwrosv2::franka::DOMAIN_DOF != 7u || uwrosv2::franka::DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (uwrosv2::franka::FRANKA_MODE_OTHER != INT32_C(0)) __builtin_trap();
    if (uwrosv2::franka::WIRE_TYPE_COUNT != 172u || uwrosv2::franka::OFFICIAL_RECORD_COUNT != 200u || uwrosv2::franka::ROUTE_COUNT != 13431u) __builtin_trap();
    if (uwrosv2::franka::has_official_record("__wros_nonexistent__") || uwrosv2::franka::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::franka::has_official_record("unique_identifier_msgs/msg/UUID")) __builtin_trap();
    if (!uwrosv2::franka::has_route("/libfranka/Gripper/readOnce_2f7ea1253d54")) __builtin_trap();
    if (!uwrosv2::franka::has_native_method("franka::Torques::Torques") || uwrosv2::franka::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::franka::has_native_group("franka::ControllerMode")) __builtin_trap();
    {
        uwrosv2::franka::FrankaModeRecoveryClient sub(client);
        uwrosv2::franka::FrankaModeCmd cmd = uwrosv2::franka::FrankaModeCmd::sample();
        uwrosv2::franka::FrankaModeCmd bad = cmd; bad.robot_mode_req = INT32_C(99);
        uwrosv2::franka::FrankaModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.recover_and_set_collision(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::franka::FrankaModeCmd::decode(w24, sizeof w24, dec) || (dec.robot_mode_req != cmd.robot_mode_req || dec.controller_mode != cmd.controller_mode || dec.error_recovery_flag != cmd.error_recovery_flag || dec.rt_enforce_flag != cmd.rt_enforce_flag || dec.collision_torque_mnm != cmd.collision_torque_mnm)) __builtin_trap();
        if (uwrosv2::franka::FrankaModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::franka::FrankaModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.recover_and_set_collision(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::franka::FrankaArmMotionClient sub(client);
        uwrosv2::franka::FrankaJointMotionCmd cmd = uwrosv2::franka::FrankaJointMotionCmd::sample();
        uwrosv2::franka::FrankaJointMotionCmd bad = cmd; bad.motion_type_code = INT32_C(25);
        uwrosv2::franka::FrankaJointMotionCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_rt_joint_command(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::franka::FrankaJointMotionCmd::decode(w24, sizeof w24, dec) || (dec.motion_type_code != cmd.motion_type_code || dec.joint_index != cmd.joint_index || dec.pos_q_mrad != cmd.pos_q_mrad || dec.vel_dq_mrad_s != cmd.vel_dq_mrad_s || dec.torque_tau_mnm != cmd.torque_tau_mnm)) __builtin_trap();
        if (uwrosv2::franka::FrankaJointMotionCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::franka::FrankaJointMotionCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_rt_joint_command(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::franka::FrankaGripperClient sub(client);
        uwrosv2::franka::FrankaGripperGraspCmd cmd = uwrosv2::franka::FrankaGripperGraspCmd::sample();
        uwrosv2::franka::FrankaGripperGraspCmd bad = cmd; bad.gripper_op_code = INT32_C(16);
        uwrosv2::franka::FrankaGripperGraspCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.execute_grasp_action(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::franka::FrankaGripperGraspCmd::decode(w24, sizeof w24, dec) || (dec.gripper_op_code != cmd.gripper_op_code || dec.target_width_um != cmd.target_width_um || dec.speed_um_s != cmd.speed_um_s || dec.grasp_force_mn != cmd.grasp_force_mn || dec.eps_outer_um != cmd.eps_outer_um)) __builtin_trap();
        if (uwrosv2::franka::FrankaGripperGraspCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::franka::FrankaGripperGraspCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.execute_grasp_action(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::franka::FrankaModelTelemetryClient sub(client);
        uwrosv2::franka::FrankaModelTelemetry cmd = uwrosv2::franka::FrankaModelTelemetry::sample();
        uwrosv2::franka::FrankaModelTelemetry bad = cmd; bad.robot_mode_state = INT32_C(99);
        uwrosv2::franka::FrankaModelTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_robot_state_and_elbow(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::franka::FrankaModelTelemetry::decode(w24, sizeof w24, dec) || (dec.robot_mode_state != cmd.robot_mode_state || dec.control_rate_pct != cmd.control_rate_pct || dec.meas_q_mrad != cmd.meas_q_mrad || dec.ext_tau_mnm != cmd.ext_tau_mnm || dec.contact_flag_mask != cmd.contact_flag_mask)) __builtin_trap();
        if (uwrosv2::franka::FrankaModelTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::franka::FrankaModelTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_robot_state_and_elbow(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::franka::FrankaJointMotionCmd b1 = uwrosv2::franka::FrankaJointMotionCmd::sample();
        uwrosv2::franka::FrankaModelTelemetry b3 = uwrosv2::franka::FrankaModelTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::franka::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::franka::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::franka::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::franka::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::franka::AgpPage dp0, dp1;
        if (!uwrosv2::franka::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::franka::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::franka::FrankaJointMotionCmd d1; uwrosv2::franka::FrankaModelTelemetry d3;
        if (!uwrosv2::franka::FrankaJointMotionCmd::decode(reasm, 24u, d1) || !uwrosv2::franka::FrankaModelTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.motion_type_code != b1.motion_type_code || d3.robot_mode_state != b3.robot_mode_state) __builtin_trap();
        if (uwrosv2::franka::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::franka::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::franka::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::franka::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::franka::mujoco_admit_target_mrad(500) || uwrosv2::franka::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::franka::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::franka::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::franka::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::franka::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::franka::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
