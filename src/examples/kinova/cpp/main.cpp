/*
 * Complete kinova C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/kinova/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[56] = {
    0xd2, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x96, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x42, 0x00, 0x00, 0x29, 0x42,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[1] = {
    0x00
};
static const uint8_t ws_wire[5] = {
    0x00, 0x01, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[4] = {
    0x00, 0x01, 0x00, 0x00
};

using uwrosv2::kinova::ObservationRecord;
using uwrosv2::kinova::DriverEnvelope;
using uwrosv2::kinova::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.feedback_id_identifier != expected.raw.feedback_id_identifier) __builtin_trap();
    if (actual.raw.jitter_comm != expected.raw.jitter_comm) __builtin_trap();
    if (actual.raw.voltage != expected.raw.voltage) __builtin_trap();
    if (actual.raw.temperature_motor != expected.raw.temperature_motor) __builtin_trap();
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
    if (client.version() != uwrosv2::kinova::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::kinova::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[65];
    uint8_t wbuf[69];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(73513993), false, ws_wire, 5, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 1u || memcmp(gbuf, ws_guest, 1) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(73513993), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 5u || memcmp(wbuf, ws_wire, 5) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(73513993), false, ws_bad, 4, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::kinova::DOMAIN_DOF != 7u || uwrosv2::kinova::DOMAIN_CONTROL_HZ != 1000u) __builtin_trap();
    if (uwrosv2::kinova::KORTEX_SERVO_SINGLE_LEVEL != INT32_C(2)) __builtin_trap();
    if (uwrosv2::kinova::WIRE_TYPE_COUNT != 55u || uwrosv2::kinova::OFFICIAL_RECORD_COUNT != 55u || uwrosv2::kinova::ROUTE_COUNT != 11489u) __builtin_trap();
    if (uwrosv2::kinova::has_official_record("__wros_nonexistent__") || uwrosv2::kinova::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::kinova::has_official_record("action_msgs/msg/GoalInfo")) __builtin_trap();
    if (!uwrosv2::kinova::has_route("/arm_joint_angles/feedback")) __builtin_trap();
    if (!uwrosv2::kinova::has_native_method("ethcomm.Ethernet_Communication_BroadcastSendPacket") || uwrosv2::kinova::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::kinova::has_native_group("kinova_classic")) __builtin_trap();
    {
        uwrosv2::kinova::KortexBaseConfigClient sub(client);
        uwrosv2::kinova::KortexServoingModeCmd cmd = uwrosv2::kinova::KortexServoingModeCmd::sample();
        uwrosv2::kinova::KortexServoingModeCmd bad = cmd; bad.servoing_mode_code = INT32_C(25);
        uwrosv2::kinova::KortexServoingModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.configure_servoing_and_faults(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::kinova::KortexServoingModeCmd::decode(w24, sizeof w24, dec) || (dec.servoing_mode_code != cmd.servoing_mode_code || dec.ctrl_mode_code != cmd.ctrl_mode_code || dec.clear_faults_bit != cmd.clear_faults_bit || dec.brake_engage_bit != cmd.brake_engage_bit || dec.session_id != cmd.session_id)) __builtin_trap();
        if (uwrosv2::kinova::KortexServoingModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::kinova::KortexServoingModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.configure_servoing_and_faults(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::kinova::KortexBaseCyclicClient sub(client);
        uwrosv2::kinova::KortexCyclicActuatorCmd cmd = uwrosv2::kinova::KortexCyclicActuatorCmd::sample();
        uwrosv2::kinova::KortexCyclicActuatorCmd bad = cmd; bad.actuator_idx = INT32_C(16);
        uwrosv2::kinova::KortexCyclicActuatorCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.refresh_cyclic_actuator_cmd(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::kinova::KortexCyclicActuatorCmd::decode(w24, sizeof w24, dec) || (dec.actuator_idx != cmd.actuator_idx || dec.cmd_flags != cmd.cmd_flags || dec.position_mdeg != cmd.position_mdeg || dec.velocity_mdeg_s != cmd.velocity_mdeg_s || dec.torque_mnm != cmd.torque_mnm)) __builtin_trap();
        if (uwrosv2::kinova::KortexCyclicActuatorCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::kinova::KortexCyclicActuatorCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.refresh_cyclic_actuator_cmd(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::kinova::KortexGripperClient sub(client);
        uwrosv2::kinova::KortexGripperFingerCmd cmd = uwrosv2::kinova::KortexGripperFingerCmd::sample();
        uwrosv2::kinova::KortexGripperFingerCmd bad = cmd; bad.gripper_mode_code = INT32_C(18);
        uwrosv2::kinova::KortexGripperFingerCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_gripper_command(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::kinova::KortexGripperFingerCmd::decode(w24, sizeof w24, dec) || (dec.gripper_mode_code != cmd.gripper_mode_code || dec.finger_id != cmd.finger_id || dec.position_permille != cmd.position_permille || dec.speed_permille != cmd.speed_permille || dec.force_permille != cmd.force_permille)) __builtin_trap();
        if (uwrosv2::kinova::KortexGripperFingerCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::kinova::KortexGripperFingerCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_gripper_command(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::kinova::KortexFeedbackTelemetryClient sub(client);
        uwrosv2::kinova::KortexCyclicTelemetry cmd = uwrosv2::kinova::KortexCyclicTelemetry::sample();
        uwrosv2::kinova::KortexCyclicTelemetry bad = cmd; bad.arm_state_code = INT32_C(66);
        uwrosv2::kinova::KortexCyclicTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_actuator_cyclic_feedback(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::kinova::KortexCyclicTelemetry::decode(w24, sizeof w24, dec) || (dec.arm_state_code != cmd.arm_state_code || dec.bus_voltage_mv != cmd.bus_voltage_mv || dec.actuator_pos_mdeg != cmd.actuator_pos_mdeg || dec.motor_current_ma != cmd.motor_current_ma || dec.fault_bank_a != cmd.fault_bank_a)) __builtin_trap();
        if (uwrosv2::kinova::KortexCyclicTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::kinova::KortexCyclicTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_actuator_cyclic_feedback(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::kinova::KortexCyclicActuatorCmd b1 = uwrosv2::kinova::KortexCyclicActuatorCmd::sample();
        uwrosv2::kinova::KortexCyclicTelemetry b3 = uwrosv2::kinova::KortexCyclicTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::kinova::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::kinova::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::kinova::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::kinova::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::kinova::AgpPage dp0, dp1;
        if (!uwrosv2::kinova::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::kinova::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::kinova::KortexCyclicActuatorCmd d1; uwrosv2::kinova::KortexCyclicTelemetry d3;
        if (!uwrosv2::kinova::KortexCyclicActuatorCmd::decode(reasm, 24u, d1) || !uwrosv2::kinova::KortexCyclicTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.actuator_idx != b1.actuator_idx || d3.arm_state_code != b3.arm_state_code) __builtin_trap();
        if (uwrosv2::kinova::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::kinova::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::kinova::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::kinova::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::kinova::mujoco_admit_target_mrad(500) || uwrosv2::kinova::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::kinova::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::kinova::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::kinova::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::kinova::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::kinova::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
