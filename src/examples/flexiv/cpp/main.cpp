/*
 * Complete flexiv C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/flexiv/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[6] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x01
};
static const uint8_t sample_be[6] = {
    0x00, 0x00, 0x00, 0x00, 0x06, 0x01
};
static const uint8_t ws_guest[25] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00
};
static const uint8_t ws_wire[29] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[28] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};

using uwrosv2::flexiv::ObservationRecord;
using uwrosv2::flexiv::DriverEnvelope;
using uwrosv2::flexiv::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.pin != expected.raw.pin) __builtin_trap();
    if (actual.raw.state != expected.raw.state) __builtin_trap();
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
    if (client.version() != uwrosv2::flexiv::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::flexiv::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[89];
    uint8_t wbuf[93];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(120001644), false, ws_wire, 29, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 25u || memcmp(gbuf, ws_guest, 25) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(120001644), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 29u || memcmp(wbuf, ws_wire, 29) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(120001644), false, ws_bad, 28, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::flexiv::DOMAIN_DOF != 7u || uwrosv2::flexiv::DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (uwrosv2::flexiv::FLEXIV_MODE_IDLE != INT32_C(0)) __builtin_trap();
    if (uwrosv2::flexiv::WIRE_TYPE_COUNT != 80u || uwrosv2::flexiv::OFFICIAL_RECORD_COUNT != 80u || uwrosv2::flexiv::ROUTE_COUNT != 4915u) __builtin_trap();
    if (uwrosv2::flexiv::has_official_record("__wros_nonexistent__") || uwrosv2::flexiv::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::flexiv::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::flexiv::has_route("/dynamic_joint_states")) __builtin_trap();
    if (!uwrosv2::flexiv::has_native_method("Gripper.getGripperStates") || uwrosv2::flexiv::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::flexiv::has_native_group("flexiv_rdk")) __builtin_trap();
    {
        uwrosv2::flexiv::FlexivModeLifecycleClient sub(client);
        uwrosv2::flexiv::FlexivOperationalModeCmd cmd = uwrosv2::flexiv::FlexivOperationalModeCmd::sample();
        uwrosv2::flexiv::FlexivOperationalModeCmd bad = cmd; bad.rdk_mode_code = INT32_C(99);
        uwrosv2::flexiv::FlexivOperationalModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.enable_and_set_rdk_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::flexiv::FlexivOperationalModeCmd::decode(w24, sizeof w24, dec) || (dec.rdk_mode_code != cmd.rdk_mode_code || dec.enable_drive_bit != cmd.enable_drive_bit || dec.clear_fault_bit != cmd.clear_fault_bit || dec.plan_index_id != cmd.plan_index_id || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::flexiv::FlexivOperationalModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::flexiv::FlexivOperationalModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.enable_and_set_rdk_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::flexiv::FlexivRtTorqueMotionClient sub(client);
        uwrosv2::flexiv::FlexivRtJointTorqueCmd cmd = uwrosv2::flexiv::FlexivRtJointTorqueCmd::sample();
        uwrosv2::flexiv::FlexivRtJointTorqueCmd bad = cmd; bad.control_mode_code = INT32_C(18);
        uwrosv2::flexiv::FlexivRtJointTorqueCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.stream_joint_torque_command(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::flexiv::FlexivRtJointTorqueCmd::decode(w24, sizeof w24, dec) || (dec.control_mode_code != cmd.control_mode_code || dec.axis_index != cmd.axis_index || dec.pos_q_mrad != cmd.pos_q_mrad || dec.torque_mnm != cmd.torque_mnm || dec.max_vel_mrad_s != cmd.max_vel_mrad_s)) __builtin_trap();
        if (uwrosv2::flexiv::FlexivRtJointTorqueCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::flexiv::FlexivRtJointTorqueCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.stream_joint_torque_command(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::flexiv::FlexivCartesianGripperClient sub(client);
        uwrosv2::flexiv::FlexivCartesianImpedanceCmd cmd = uwrosv2::flexiv::FlexivCartesianImpedanceCmd::sample();
        uwrosv2::flexiv::FlexivCartesianImpedanceCmd bad = cmd; bad.gripper_op_code = INT32_C(19);
        uwrosv2::flexiv::FlexivCartesianImpedanceCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_cartesian_stiffness_and_gripper(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::flexiv::FlexivCartesianImpedanceCmd::decode(w24, sizeof w24, dec) || (dec.gripper_op_code != cmd.gripper_op_code || dec.width_um != cmd.width_um || dec.force_limit_mn != cmd.force_limit_mn || dec.trans_stiff_n_m != cmd.trans_stiff_n_m || dec.do_port_mask != cmd.do_port_mask)) __builtin_trap();
        if (uwrosv2::flexiv::FlexivCartesianImpedanceCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::flexiv::FlexivCartesianImpedanceCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_cartesian_stiffness_and_gripper(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::flexiv::FlexivRobotStatesClient sub(client);
        uwrosv2::flexiv::FlexivRobotStatesTelemetry cmd = uwrosv2::flexiv::FlexivRobotStatesTelemetry::sample();
        uwrosv2::flexiv::FlexivRobotStatesTelemetry bad = cmd; bad.rdk_mode_code = INT32_C(99);
        uwrosv2::flexiv::FlexivRobotStatesTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_robot_states_and_digital_io(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::flexiv::FlexivRobotStatesTelemetry::decode(w24, sizeof w24, dec) || (dec.rdk_mode_code != cmd.rdk_mode_code || dec.fault_state_bit != cmd.fault_state_bit || dec.joint_q_mrad != cmd.joint_q_mrad || dec.ext_force_mn != cmd.ext_force_mn || dec.digital_in_mask != cmd.digital_in_mask)) __builtin_trap();
        if (uwrosv2::flexiv::FlexivRobotStatesTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::flexiv::FlexivRobotStatesTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_robot_states_and_digital_io(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::flexiv::FlexivRtJointTorqueCmd b1 = uwrosv2::flexiv::FlexivRtJointTorqueCmd::sample();
        uwrosv2::flexiv::FlexivRobotStatesTelemetry b3 = uwrosv2::flexiv::FlexivRobotStatesTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::flexiv::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::flexiv::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::flexiv::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::flexiv::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::flexiv::AgpPage dp0, dp1;
        if (!uwrosv2::flexiv::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::flexiv::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::flexiv::FlexivRtJointTorqueCmd d1; uwrosv2::flexiv::FlexivRobotStatesTelemetry d3;
        if (!uwrosv2::flexiv::FlexivRtJointTorqueCmd::decode(reasm, 24u, d1) || !uwrosv2::flexiv::FlexivRobotStatesTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.control_mode_code != b1.control_mode_code || d3.rdk_mode_code != b3.rdk_mode_code) __builtin_trap();
        if (uwrosv2::flexiv::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::flexiv::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::flexiv::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::flexiv::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::flexiv::mujoco_admit_target_mrad(500) || uwrosv2::flexiv::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::flexiv::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::flexiv::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::flexiv::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::flexiv::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::flexiv::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
