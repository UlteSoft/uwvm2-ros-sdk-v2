/*
 * Complete agibot C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/agibot/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[46] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xd0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xfc, 0x3f, 0x01, 0x01
};
static const uint8_t sample_be[46] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01
};
static const uint8_t ws_guest[25] = {
    0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x01, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00
};
static const uint8_t ws_wire[32] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[31] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::agibot::ObservationRecord;
using uwrosv2::agibot::DriverEnvelope;
using uwrosv2::agibot::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.position != expected.raw.position) __builtin_trap();
    if (actual.raw.velocity != expected.raw.velocity) __builtin_trap();
    if (actual.raw.effort != expected.raw.effort) __builtin_trap();
    if (actual.raw.error_code != expected.raw.error_code) __builtin_trap();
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
    if (client.version() != uwrosv2::agibot::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != 0u) __builtin_trap();
    uint8_t gbuf[89];
    uint8_t wbuf[96];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(29535449), false, ws_wire, 32, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 25u || memcmp(gbuf, ws_guest, 25) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(29535449), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 32u || memcmp(wbuf, ws_wire, 32) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(29535449), false, ws_bad, 31, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::agibot::DOMAIN_DOF != 32u || uwrosv2::agibot::DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (uwrosv2::agibot::AIMDK_ACTION_IDLE != INT32_C(0)) __builtin_trap();
    if (uwrosv2::agibot::WIRE_TYPE_COUNT != 133u || uwrosv2::agibot::OFFICIAL_RECORD_COUNT != 133u || uwrosv2::agibot::ROUTE_COUNT != 358u) __builtin_trap();
    if (uwrosv2::agibot::has_official_record("__wros_nonexistent__") || uwrosv2::agibot::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::agibot::has_official_record("aimdk_msgs/msg/AgentProperties")) __builtin_trap();
    if (!uwrosv2::agibot::has_route("/agent/process_audio_output")) __builtin_trap();
    if (!uwrosv2::agibot::has_native_method("AimdkClient::GetMcAction") || uwrosv2::agibot::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::agibot::has_native_group("aimdk_msgs")) __builtin_trap();
    {
        uwrosv2::agibot::AimdkLifecycleClient sub(client);
        uwrosv2::agibot::AimdkLifecycleCmd cmd = uwrosv2::agibot::AimdkLifecycleCmd::sample();
        uwrosv2::agibot::AimdkLifecycleCmd bad = cmd; bad.action_mode_code = INT32_C(99);
        uwrosv2::agibot::AimdkLifecycleCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.transition_mc_action(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::agibot::AimdkLifecycleCmd::decode(w24, sizeof w24, dec) || (dec.action_mode_code != cmd.action_mode_code || dec.power_domain_idx != cmd.power_domain_idx || dec.enable_motion_bit != cmd.enable_motion_bit || dec.head_follow_bit != cmd.head_follow_bit || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::agibot::AimdkLifecycleCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::agibot::AimdkLifecycleCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.transition_mc_action(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::agibot::AimdkWholeBodyMotionClient sub(client);
        uwrosv2::agibot::AimdkWholeBodyJointCmd cmd = uwrosv2::agibot::AimdkWholeBodyJointCmd::sample();
        uwrosv2::agibot::AimdkWholeBodyJointCmd bad = cmd; bad.limb_group_idx = INT32_C(20);
        uwrosv2::agibot::AimdkWholeBodyJointCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.publish_whole_body_joints(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::agibot::AimdkWholeBodyJointCmd::decode(w24, sizeof w24, dec) || (dec.limb_group_idx != cmd.limb_group_idx || dec.joint_slot_idx != cmd.joint_slot_idx || dec.pos_target_mrad != cmd.pos_target_mrad || dec.vel_limit_mrad_s != cmd.vel_limit_mrad_s || dec.effort_limit_mnm != cmd.effort_limit_mnm)) __builtin_trap();
        if (uwrosv2::agibot::AimdkWholeBodyJointCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::agibot::AimdkWholeBodyJointCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.publish_whole_body_joints(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::agibot::AimdkDexHandEffectorClient sub(client);
        uwrosv2::agibot::AimdkDexHandCmd cmd = uwrosv2::agibot::AimdkDexHandCmd::sample();
        uwrosv2::agibot::AimdkDexHandCmd bad = cmd; bad.hand_side_code = INT32_C(7);
        uwrosv2::agibot::AimdkDexHandCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_dex_hand_grasp(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::agibot::AimdkDexHandCmd::decode(w24, sizeof w24, dec) || (dec.hand_side_code != cmd.hand_side_code || dec.finger_mask != cmd.finger_mask || dec.closure_permille != cmd.closure_permille || dec.speed_permille != cmd.speed_permille || dec.tactile_cap_mn != cmd.tactile_cap_mn)) __builtin_trap();
        if (uwrosv2::agibot::AimdkDexHandCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::agibot::AimdkDexHandCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_dex_hand_grasp(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::agibot::AimdkSystemTelemetryClient sub(client);
        uwrosv2::agibot::AimdkSystemTelemetry cmd = uwrosv2::agibot::AimdkSystemTelemetry::sample();
        uwrosv2::agibot::AimdkSystemTelemetry bad = cmd; bad.system_state_code = INT32_C(77);
        uwrosv2::agibot::AimdkSystemTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_system_telemetry(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::agibot::AimdkSystemTelemetry::decode(w24, sizeof w24, dec) || (dec.system_state_code != cmd.system_state_code || dec.active_dof_cnt != cmd.active_dof_cnt || dec.pack_voltage_mv != cmd.pack_voltage_mv || dec.joint_pos_mrad != cmd.joint_pos_mrad || dec.safety_fault_mask != cmd.safety_fault_mask)) __builtin_trap();
        if (uwrosv2::agibot::AimdkSystemTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::agibot::AimdkSystemTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_system_telemetry(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::agibot::AimdkWholeBodyJointCmd b1 = uwrosv2::agibot::AimdkWholeBodyJointCmd::sample();
        uwrosv2::agibot::AimdkSystemTelemetry b3 = uwrosv2::agibot::AimdkSystemTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::agibot::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::agibot::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::agibot::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::agibot::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::agibot::AgpPage dp0, dp1;
        if (!uwrosv2::agibot::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::agibot::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::agibot::AimdkWholeBodyJointCmd d1; uwrosv2::agibot::AimdkSystemTelemetry d3;
        if (!uwrosv2::agibot::AimdkWholeBodyJointCmd::decode(reasm, 24u, d1) || !uwrosv2::agibot::AimdkSystemTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.limb_group_idx != b1.limb_group_idx || d3.system_state_code != b3.system_state_code) __builtin_trap();
        if (uwrosv2::agibot::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::agibot::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::agibot::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::agibot::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::agibot::mujoco_admit_target_mrad(500) || uwrosv2::agibot::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::agibot::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::agibot::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::agibot::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::agibot::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::agibot::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
