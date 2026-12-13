/*
 * Complete agibot C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/agibot/robot.h>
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

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_agibot_observation_t expected = uwrosv2_agibot_observation_sample();
    uwrosv2_agibot_observation_t actual;
    if (!uwrosv2_agibot_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_agibot_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.position != expected.position) __builtin_trap();
    if (actual.velocity != expected.velocity) __builtin_trap();
    if (actual.effort != expected.effort) __builtin_trap();
    if (actual.error_code != expected.error_code) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_agibot_observation_t sample = uwrosv2_agibot_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_agibot_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_agibot_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_agibot_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_agibot_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_agibot_client_t client = uwrosv2_agibot_client_init(0u, UINT64_C(0));
    if (uwrosv2_agibot_client_version() != UWROSV2_AGIBOT_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_agibot_client_profile() != 0u) __builtin_trap();
    uint8_t gbuf[89];
    uint8_t wbuf[96];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_agibot_client_decode_wire(&client, UINT32_C(29535449), 0, ws_wire, 32, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 25u || memcmp(gbuf, ws_guest, 25) != 0) __builtin_trap();
    if (uwrosv2_agibot_client_encode_wire(&client, UINT32_C(29535449), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 32u || memcmp(wbuf, ws_wire, 32) != 0) __builtin_trap();
    if (uwrosv2_agibot_client_decode_wire(&client, UINT32_C(29535449), 0, ws_bad, 31, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_AGIBOT_DOMAIN_DOF != 32u || UWROSV2_AGIBOT_DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (UWROSV2_AGIBOT_AIMDK_ACTION_IDLE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_AGIBOT_WIRE_TYPE_COUNT != 133u || UWROSV2_AGIBOT_OFFICIAL_RECORD_COUNT != 133u || UWROSV2_AGIBOT_ROUTE_COUNT != 358u) __builtin_trap();
    if (uwrosv2_agibot_has_official_record("__wros_nonexistent__") || uwrosv2_agibot_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_agibot_has_official_record("aimdk_msgs/msg/AgentProperties")) __builtin_trap();
    if (!uwrosv2_agibot_has_route("/agent/process_audio_output")) __builtin_trap();
    if (!uwrosv2_agibot_has_native_method("AimdkClient::GetMcAction") || uwrosv2_agibot_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_agibot_has_native_group("aimdk_msgs")) __builtin_trap();
    /* Phase 2: Subsystem AimdkLifecycleClient (aimdk_msgs::srv::SetMcAction) -> AimdkLifecycleCmd */
    {
        uwrosv2_agibot_aimdk_lifecycle_client_t sub = uwrosv2_agibot_aimdk_lifecycle_client_init(&client);
        uwrosv2_agibot_aimdk_lifecycle_cmd_t cmd = uwrosv2_agibot_aimdk_lifecycle_cmd_sample();
        uwrosv2_agibot_aimdk_lifecycle_cmd_t bad = cmd; bad.action_mode_code = INT32_C(99);
        uwrosv2_agibot_aimdk_lifecycle_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_agibot_aimdk_lifecycle_cmd_validate(&bad) != 0 || uwrosv2_agibot_aimdk_lifecycle_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_agibot_aimdk_lifecycle_client_transition_mc_action(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_lifecycle_cmd_validate(&cmd) == 0 || uwrosv2_agibot_aimdk_lifecycle_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_agibot_aimdk_lifecycle_cmd_decode(w24, sizeof w24, &dec) || (dec.action_mode_code != cmd.action_mode_code || dec.power_domain_idx != cmd.power_domain_idx || dec.enable_motion_bit != cmd.enable_motion_bit || dec.head_follow_bit != cmd.head_follow_bit || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_lifecycle_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_agibot_aimdk_lifecycle_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_lifecycle_client_transition_mc_action(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem AimdkWholeBodyMotionClient (aimdk_msgs::msg::JointCommand) -> AimdkWholeBodyJointCmd */
    {
        uwrosv2_agibot_aimdk_whole_body_motion_client_t sub = uwrosv2_agibot_aimdk_whole_body_motion_client_init(&client);
        uwrosv2_agibot_aimdk_whole_body_joint_cmd_t cmd = uwrosv2_agibot_aimdk_whole_body_joint_cmd_sample();
        uwrosv2_agibot_aimdk_whole_body_joint_cmd_t bad = cmd; bad.limb_group_idx = INT32_C(20);
        uwrosv2_agibot_aimdk_whole_body_joint_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_agibot_aimdk_whole_body_joint_cmd_validate(&bad) != 0 || uwrosv2_agibot_aimdk_whole_body_joint_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_agibot_aimdk_whole_body_motion_client_publish_whole_body_joints(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_whole_body_joint_cmd_validate(&cmd) == 0 || uwrosv2_agibot_aimdk_whole_body_joint_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_agibot_aimdk_whole_body_joint_cmd_decode(w24, sizeof w24, &dec) || (dec.limb_group_idx != cmd.limb_group_idx || dec.joint_slot_idx != cmd.joint_slot_idx || dec.pos_target_mrad != cmd.pos_target_mrad || dec.vel_limit_mrad_s != cmd.vel_limit_mrad_s || dec.effort_limit_mnm != cmd.effort_limit_mnm)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_whole_body_joint_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_agibot_aimdk_whole_body_joint_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_whole_body_motion_client_publish_whole_body_joints(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem AimdkDexHandEffectorClient (aimdk_msgs::msg::HandCommand) -> AimdkDexHandCmd */
    {
        uwrosv2_agibot_aimdk_dex_hand_effector_client_t sub = uwrosv2_agibot_aimdk_dex_hand_effector_client_init(&client);
        uwrosv2_agibot_aimdk_dex_hand_cmd_t cmd = uwrosv2_agibot_aimdk_dex_hand_cmd_sample();
        uwrosv2_agibot_aimdk_dex_hand_cmd_t bad = cmd; bad.hand_side_code = INT32_C(7);
        uwrosv2_agibot_aimdk_dex_hand_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_agibot_aimdk_dex_hand_cmd_validate(&bad) != 0 || uwrosv2_agibot_aimdk_dex_hand_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_agibot_aimdk_dex_hand_effector_client_set_dex_hand_grasp(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_dex_hand_cmd_validate(&cmd) == 0 || uwrosv2_agibot_aimdk_dex_hand_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_agibot_aimdk_dex_hand_cmd_decode(w24, sizeof w24, &dec) || (dec.hand_side_code != cmd.hand_side_code || dec.finger_mask != cmd.finger_mask || dec.closure_permille != cmd.closure_permille || dec.speed_permille != cmd.speed_permille || dec.tactile_cap_mn != cmd.tactile_cap_mn)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_dex_hand_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_agibot_aimdk_dex_hand_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_dex_hand_effector_client_set_dex_hand_grasp(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem AimdkSystemTelemetryClient (aimdk_msgs::msg::JointState) -> AimdkSystemTelemetry */
    {
        uwrosv2_agibot_aimdk_system_telemetry_client_t sub = uwrosv2_agibot_aimdk_system_telemetry_client_init(&client);
        uwrosv2_agibot_aimdk_system_telemetry_t cmd = uwrosv2_agibot_aimdk_system_telemetry_sample();
        uwrosv2_agibot_aimdk_system_telemetry_t bad = cmd; bad.system_state_code = INT32_C(77);
        uwrosv2_agibot_aimdk_system_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_agibot_aimdk_system_telemetry_validate(&bad) != 0 || uwrosv2_agibot_aimdk_system_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_agibot_aimdk_system_telemetry_client_decode_system_telemetry(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_system_telemetry_validate(&cmd) == 0 || uwrosv2_agibot_aimdk_system_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_agibot_aimdk_system_telemetry_decode(w24, sizeof w24, &dec) || (dec.system_state_code != cmd.system_state_code || dec.active_dof_cnt != cmd.active_dof_cnt || dec.pack_voltage_mv != cmd.pack_voltage_mv || dec.joint_pos_mrad != cmd.joint_pos_mrad || dec.safety_fault_mask != cmd.safety_fault_mask)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_system_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_agibot_aimdk_system_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_agibot_aimdk_system_telemetry_client_decode_system_telemetry(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_agibot_aimdk_whole_body_joint_cmd_t b1 = uwrosv2_agibot_aimdk_whole_body_joint_cmd_sample();
        uwrosv2_agibot_aimdk_system_telemetry_t b3 = uwrosv2_agibot_aimdk_system_telemetry_sample();
        if (uwrosv2_agibot_aimdk_whole_body_joint_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_agibot_aimdk_system_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_agibot_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_agibot_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_agibot_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_agibot_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_agibot_agp_page_t dp0, dp1;
        if (!uwrosv2_agibot_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_agibot_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_agibot_aimdk_whole_body_joint_cmd_t d1; uwrosv2_agibot_aimdk_system_telemetry_t d3;
        if (!uwrosv2_agibot_aimdk_whole_body_joint_cmd_decode(reasm, 24u, &d1) || !uwrosv2_agibot_aimdk_system_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.limb_group_idx != b1.limb_group_idx || d3.system_state_code != b3.system_state_code) __builtin_trap();
        if (uwrosv2_agibot_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_agibot_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_AGIBOT_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_AGIBOT_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_agibot_mujoco_admit_target_mrad(500) || uwrosv2_agibot_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_agibot_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_agibot_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_agibot_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_agibot_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_agibot_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_agibot_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
