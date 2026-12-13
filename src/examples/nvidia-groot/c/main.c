/*
 * Complete nvidia-groot C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/nvidia_groot/robot.h>
#include <string.h>

static const uint8_t sample_frame[68] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x40, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xbe,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[68] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[68] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[67] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_nvidia_groot_observation_t expected = uwrosv2_nvidia_groot_observation_sample();
    uwrosv2_nvidia_groot_observation_t actual;
    if (!uwrosv2_nvidia_groot_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_nvidia_groot_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.eef_9d != expected.eef_9d) __builtin_trap();
    if (actual.gripper_position != expected.gripper_position) __builtin_trap();
    if (actual.joint_position != expected.joint_position) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_nvidia_groot_observation_t sample = uwrosv2_nvidia_groot_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_nvidia_groot_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_nvidia_groot_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_nvidia_groot_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_nvidia_groot_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_nvidia_groot_client_t client = uwrosv2_nvidia_groot_client_init(0u, UINT64_C(0));
    if (uwrosv2_nvidia_groot_client_version() != UWROSV2_NVIDIA_GROOT_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_nvidia_groot_client_profile() != UWROSV2_NVIDIA_GROOT_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[132];
    uint8_t wbuf[132];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_nvidia_groot_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 68, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 68u || memcmp(gbuf, ws_guest, 68) != 0) __builtin_trap();
    if (uwrosv2_nvidia_groot_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 68u || memcmp(wbuf, ws_wire, 68) != 0) __builtin_trap();
    if (uwrosv2_nvidia_groot_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 67, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_NVIDIA_GROOT_DOMAIN_DOF != 16u || UWROSV2_NVIDIA_GROOT_DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (UWROSV2_NVIDIA_GROOT_GROOT_POLICY_IDLE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_NVIDIA_GROOT_WIRE_TYPE_COUNT != 1u || UWROSV2_NVIDIA_GROOT_OFFICIAL_RECORD_COUNT != 18u || UWROSV2_NVIDIA_GROOT_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_nvidia_groot_has_official_record("__wros_nonexistent__") || uwrosv2_nvidia_groot_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_nvidia_groot_has_official_record("DROID observation.state")) __builtin_trap();
    if (!uwrosv2_nvidia_groot_has_route("/nvidia_groot/read")) __builtin_trap();
    if (!uwrosv2_nvidia_groot_has_native_method("Gr00tPolicy::load_from_pretrained") || uwrosv2_nvidia_groot_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_nvidia_groot_has_native_group("gr00t.model.policy")) __builtin_trap();
    /* Phase 2: Subsystem GrootPolicyLifecycleClient (gr00t.model.policy.Gr00tPolicy) -> GrootPolicyConfigCmd */
    {
        uwrosv2_nvidia_groot_groot_policy_lifecycle_client_t sub = uwrosv2_nvidia_groot_groot_policy_lifecycle_client_init(&client);
        uwrosv2_nvidia_groot_groot_policy_config_cmd_t cmd = uwrosv2_nvidia_groot_groot_policy_config_cmd_sample();
        uwrosv2_nvidia_groot_groot_policy_config_cmd_t bad = cmd; bad.policy_mode_code = INT32_C(77);
        uwrosv2_nvidia_groot_groot_policy_config_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_groot_groot_policy_config_cmd_validate(&bad) != 0 || uwrosv2_nvidia_groot_groot_policy_config_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_policy_lifecycle_client_load_and_warmup_policy(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_policy_config_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_groot_groot_policy_config_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_groot_groot_policy_config_cmd_decode(w24, sizeof w24, &dec) || (dec.policy_mode_code != cmd.policy_mode_code || dec.embodiment_id != cmd.embodiment_id || dec.denoising_steps != cmd.denoising_steps || dec.action_horizon != cmd.action_horizon || dec.safety_clamp_bit != cmd.safety_clamp_bit)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_policy_config_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_groot_groot_policy_config_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_policy_lifecycle_client_load_and_warmup_policy(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem GrootActionChunkClient (gr00t.model.policy.Gr00tPolicy.get_action) -> GrootActionChunkCmd */
    {
        uwrosv2_nvidia_groot_groot_action_chunk_client_t sub = uwrosv2_nvidia_groot_groot_action_chunk_client_init(&client);
        uwrosv2_nvidia_groot_groot_action_chunk_cmd_t cmd = uwrosv2_nvidia_groot_groot_action_chunk_cmd_sample();
        uwrosv2_nvidia_groot_groot_action_chunk_cmd_t bad = cmd; bad.horizon_step_idx = INT32_C(64);
        uwrosv2_nvidia_groot_groot_action_chunk_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_groot_groot_action_chunk_cmd_validate(&bad) != 0 || uwrosv2_nvidia_groot_groot_action_chunk_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_action_chunk_client_validate_and_dispatch_action_chunk(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_action_chunk_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_groot_groot_action_chunk_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_groot_groot_action_chunk_cmd_decode(w24, sizeof w24, &dec) || (dec.horizon_step_idx != cmd.horizon_step_idx || dec.dof_channel_idx != cmd.dof_channel_idx || dec.delta_q_mrad != cmd.delta_q_mrad || dec.eef_vel_mm_s != cmd.eef_vel_mm_s || dec.confidence_permille != cmd.confidence_permille)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_action_chunk_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_groot_groot_action_chunk_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_action_chunk_client_validate_and_dispatch_action_chunk(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem GrootObservationTokenClient (gr00t.data.embodiment_tags / observation.state) -> GrootObservationTokenCmd */
    {
        uwrosv2_nvidia_groot_groot_observation_token_client_t sub = uwrosv2_nvidia_groot_groot_observation_token_client_init(&client);
        uwrosv2_nvidia_groot_groot_observation_token_cmd_t cmd = uwrosv2_nvidia_groot_groot_observation_token_cmd_sample();
        uwrosv2_nvidia_groot_groot_observation_token_cmd_t bad = cmd; bad.camera_rig_mask = INT32_C(128);
        uwrosv2_nvidia_groot_groot_observation_token_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_groot_groot_observation_token_cmd_validate(&bad) != 0 || uwrosv2_nvidia_groot_groot_observation_token_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_observation_token_client_encode_multi_modal_observation(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_observation_token_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_groot_groot_observation_token_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_groot_groot_observation_token_cmd_decode(w24, sizeof w24, &dec) || (dec.camera_rig_mask != cmd.camera_rig_mask || dec.img_width_px != cmd.img_width_px || dec.img_height_px != cmd.img_height_px || dec.proprio_dim != cmd.proprio_dim || dec.prompt_hash_id != cmd.prompt_hash_id)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_observation_token_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_groot_groot_observation_token_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_observation_token_client_encode_multi_modal_observation(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem GrootInferenceTelemetryClient (gr00t.eval.service.RobotInferenceClient) -> GrootInferenceTelemetry */
    {
        uwrosv2_nvidia_groot_groot_inference_telemetry_client_t sub = uwrosv2_nvidia_groot_groot_inference_telemetry_client_init(&client);
        uwrosv2_nvidia_groot_groot_inference_telemetry_t cmd = uwrosv2_nvidia_groot_groot_inference_telemetry_sample();
        uwrosv2_nvidia_groot_groot_inference_telemetry_t bad = cmd; bad.policy_state_code = INT32_C(66);
        uwrosv2_nvidia_groot_groot_inference_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_groot_groot_inference_telemetry_validate(&bad) != 0 || uwrosv2_nvidia_groot_groot_inference_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_inference_telemetry_client_monitor_policy_latency(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_inference_telemetry_validate(&cmd) == 0 || uwrosv2_nvidia_groot_groot_inference_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_groot_groot_inference_telemetry_decode(w24, sizeof w24, &dec) || (dec.policy_state_code != cmd.policy_state_code || dec.infer_latency_us != cmd.infer_latency_us || dec.active_horizon_len != cmd.active_horizon_len || dec.proprio_q_mrad != cmd.proprio_q_mrad || dec.clamp_triggered_bit != cmd.clamp_triggered_bit)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_inference_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_groot_groot_inference_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_inference_telemetry_client_monitor_policy_latency(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_nvidia_groot_groot_action_chunk_cmd_t b1 = uwrosv2_nvidia_groot_groot_action_chunk_cmd_sample();
        uwrosv2_nvidia_groot_groot_inference_telemetry_t b3 = uwrosv2_nvidia_groot_groot_inference_telemetry_sample();
        if (uwrosv2_nvidia_groot_groot_action_chunk_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_nvidia_groot_groot_inference_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_nvidia_groot_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_nvidia_groot_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_nvidia_groot_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_nvidia_groot_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_nvidia_groot_agp_page_t dp0, dp1;
        if (!uwrosv2_nvidia_groot_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_nvidia_groot_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_nvidia_groot_groot_action_chunk_cmd_t d1; uwrosv2_nvidia_groot_groot_inference_telemetry_t d3;
        if (!uwrosv2_nvidia_groot_groot_action_chunk_cmd_decode(reasm, 24u, &d1) || !uwrosv2_nvidia_groot_groot_inference_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.horizon_step_idx != b1.horizon_step_idx || d3.policy_state_code != b3.policy_state_code) __builtin_trap();
        if (uwrosv2_nvidia_groot_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_nvidia_groot_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_NVIDIA_GROOT_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_NVIDIA_GROOT_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_nvidia_groot_mujoco_admit_target_mrad(500) || uwrosv2_nvidia_groot_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_nvidia_groot_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_nvidia_groot_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_nvidia_groot_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_groot_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_nvidia_groot_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_nvidia_groot_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
