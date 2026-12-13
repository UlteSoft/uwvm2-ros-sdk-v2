/*
 * Complete fourier C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/fourier/robot.h>
#include <string.h>

static const uint8_t sample_frame[196] = {
    0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01,
    0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[244] = {
    0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f,
    0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[254] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00
};
static const uint8_t ws_bad[253] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00,
    0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_fourier_observation_t expected = uwrosv2_fourier_observation_sample();
    uwrosv2_fourier_observation_t actual;
    if (!uwrosv2_fourier_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_fourier_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.timestamp != expected.timestamp) __builtin_trap();
    if (actual.q != expected.q) __builtin_trap();
    if (actual.q_dot != expected.q_dot) __builtin_trap();
    if (actual.lf_touch != expected.lf_touch) __builtin_trap();
    if (actual.rf_touch != expected.rf_touch) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_fourier_observation_t sample = uwrosv2_fourier_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_fourier_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_fourier_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_fourier_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_fourier_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_fourier_client_t client = uwrosv2_fourier_client_init(0u, UINT64_C(0));
    if (uwrosv2_fourier_client_version() != UWROSV2_FOURIER_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_fourier_client_profile() != UWROSV2_FOURIER_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[308];
    uint8_t wbuf[318];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_fourier_client_decode_wire(&client, UINT32_C(55612778), 0, ws_wire, 254, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 244u || memcmp(gbuf, ws_guest, 244) != 0) __builtin_trap();
    if (uwrosv2_fourier_client_encode_wire(&client, UINT32_C(55612778), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 254u || memcmp(wbuf, ws_wire, 254) != 0) __builtin_trap();
    if (uwrosv2_fourier_client_decode_wire(&client, UINT32_C(55612778), 0, ws_bad, 253, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_FOURIER_DOMAIN_DOF != 32u || UWROSV2_FOURIER_DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (UWROSV2_FOURIER_FOURIER_FSM_PASSIVE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_FOURIER_WIRE_TYPE_COUNT != 45u || UWROSV2_FOURIER_OFFICIAL_RECORD_COUNT != 45u || UWROSV2_FOURIER_ROUTE_COUNT != 7172u) __builtin_trap();
    if (uwrosv2_fourier_has_official_record("__wros_nonexistent__") || uwrosv2_fourier_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_fourier_has_official_record("fourier_aurora/msg/AuroraState")) __builtin_trap();
    if (!uwrosv2_fourier_has_route("/aurora_state")) __builtin_trap();
    if (!uwrosv2_fourier_has_native_method("AuroraClient::Init") || uwrosv2_fourier_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_fourier_has_native_group("fourier_aurora")) __builtin_trap();
    /* Phase 2: Subsystem FourierFsmLifecycleClient (fourier_aurora::AuroraClient::SetFsmState) -> FourierFsmStateCmd */
    {
        uwrosv2_fourier_fourier_fsm_lifecycle_client_t sub = uwrosv2_fourier_fourier_fsm_lifecycle_client_init(&client);
        uwrosv2_fourier_fourier_fsm_state_cmd_t cmd = uwrosv2_fourier_fourier_fsm_state_cmd_sample();
        uwrosv2_fourier_fourier_fsm_state_cmd_t bad = cmd; bad.fsm_state_code = INT32_C(99);
        uwrosv2_fourier_fourier_fsm_state_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_fourier_fourier_fsm_state_cmd_validate(&bad) != 0 || uwrosv2_fourier_fourier_fsm_state_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_fourier_fourier_fsm_lifecycle_client_set_aurora_fsm_state(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_fourier_fourier_fsm_state_cmd_validate(&cmd) == 0 || uwrosv2_fourier_fourier_fsm_state_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_fourier_fourier_fsm_state_cmd_decode(w24, sizeof w24, &dec) || (dec.fsm_state_code != cmd.fsm_state_code || dec.upper_mode_code != cmd.upper_mode_code || dec.vx_cmd_mm_s != cmd.vx_cmd_mm_s || dec.vyaw_mrad_s != cmd.vyaw_mrad_s || dec.safety_stand_bit != cmd.safety_stand_bit)) __builtin_trap();
        if (uwrosv2_fourier_fourier_fsm_state_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_fourier_fourier_fsm_state_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_fourier_fourier_fsm_lifecycle_client_set_aurora_fsm_state(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem FourierWholeBodyPdClient (fourier_aurora::AuroraClient::SetJointCmd) -> FourierWholeBodyPdCmd */
    {
        uwrosv2_fourier_fourier_whole_body_pd_client_t sub = uwrosv2_fourier_fourier_whole_body_pd_client_init(&client);
        uwrosv2_fourier_fourier_whole_body_pd_cmd_t cmd = uwrosv2_fourier_fourier_whole_body_pd_cmd_sample();
        uwrosv2_fourier_fourier_whole_body_pd_cmd_t bad = cmd; bad.body_segment_code = INT32_C(18);
        uwrosv2_fourier_fourier_whole_body_pd_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_fourier_fourier_whole_body_pd_cmd_validate(&bad) != 0 || uwrosv2_fourier_fourier_whole_body_pd_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_fourier_fourier_whole_body_pd_client_set_joint_pd_command(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_fourier_fourier_whole_body_pd_cmd_validate(&cmd) == 0 || uwrosv2_fourier_fourier_whole_body_pd_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_fourier_fourier_whole_body_pd_cmd_decode(w24, sizeof w24, &dec) || (dec.body_segment_code != cmd.body_segment_code || dec.joint_index != cmd.joint_index || dec.q_des_mrad != cmd.q_des_mrad || dec.dq_des_mrad_s != cmd.dq_des_mrad_s || dec.kp_gain_milli != cmd.kp_gain_milli)) __builtin_trap();
        if (uwrosv2_fourier_fourier_whole_body_pd_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_fourier_fourier_whole_body_pd_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_fourier_fourier_whole_body_pd_client_set_joint_pd_command(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem FourierDexHandClient (fourier_aurora::AuroraClient::SetDexHand) -> FourierDexHandCmd */
    {
        uwrosv2_fourier_fourier_dex_hand_client_t sub = uwrosv2_fourier_fourier_dex_hand_client_init(&client);
        uwrosv2_fourier_fourier_dex_hand_cmd_t cmd = uwrosv2_fourier_fourier_dex_hand_cmd_sample();
        uwrosv2_fourier_fourier_dex_hand_cmd_t bad = cmd; bad.hand_side_code = INT32_C(6);
        uwrosv2_fourier_fourier_dex_hand_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_fourier_fourier_dex_hand_cmd_validate(&bad) != 0 || uwrosv2_fourier_fourier_dex_hand_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_fourier_fourier_dex_hand_client_set_dex_hand_fingers(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_fourier_fourier_dex_hand_cmd_validate(&cmd) == 0 || uwrosv2_fourier_fourier_dex_hand_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_fourier_fourier_dex_hand_cmd_decode(w24, sizeof w24, &dec) || (dec.hand_side_code != cmd.hand_side_code || dec.finger_idx != cmd.finger_idx || dec.angle_permille != cmd.angle_permille || dec.force_cap_mn != cmd.force_cap_mn || dec.speed_permille != cmd.speed_permille)) __builtin_trap();
        if (uwrosv2_fourier_fourier_dex_hand_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_fourier_fourier_dex_hand_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_fourier_fourier_dex_hand_client_set_dex_hand_fingers(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem FourierAuroraTelemetryClient (fourier::simulator_pub_msg) -> FourierAuroraTelemetry */
    {
        uwrosv2_fourier_fourier_aurora_telemetry_client_t sub = uwrosv2_fourier_fourier_aurora_telemetry_client_init(&client);
        uwrosv2_fourier_fourier_aurora_telemetry_t cmd = uwrosv2_fourier_fourier_aurora_telemetry_sample();
        uwrosv2_fourier_fourier_aurora_telemetry_t bad = cmd; bad.fsm_state_code = INT32_C(88);
        uwrosv2_fourier_fourier_aurora_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_fourier_fourier_aurora_telemetry_validate(&bad) != 0 || uwrosv2_fourier_fourier_aurora_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_fourier_fourier_aurora_telemetry_client_decode_aurora_state(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_fourier_fourier_aurora_telemetry_validate(&cmd) == 0 || uwrosv2_fourier_fourier_aurora_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_fourier_fourier_aurora_telemetry_decode(w24, sizeof w24, &dec) || (dec.fsm_state_code != cmd.fsm_state_code || dec.base_vx_mm_s != cmd.base_vx_mm_s || dec.joint_q_mrad != cmd.joint_q_mrad || dec.imu_pitch_mrad != cmd.imu_pitch_mrad || dec.batt_soc_pct != cmd.batt_soc_pct)) __builtin_trap();
        if (uwrosv2_fourier_fourier_aurora_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_fourier_fourier_aurora_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_fourier_fourier_aurora_telemetry_client_decode_aurora_state(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_fourier_fourier_whole_body_pd_cmd_t b1 = uwrosv2_fourier_fourier_whole_body_pd_cmd_sample();
        uwrosv2_fourier_fourier_aurora_telemetry_t b3 = uwrosv2_fourier_fourier_aurora_telemetry_sample();
        if (uwrosv2_fourier_fourier_whole_body_pd_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_fourier_fourier_aurora_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_fourier_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_fourier_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_fourier_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_fourier_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_fourier_agp_page_t dp0, dp1;
        if (!uwrosv2_fourier_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_fourier_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_fourier_fourier_whole_body_pd_cmd_t d1; uwrosv2_fourier_fourier_aurora_telemetry_t d3;
        if (!uwrosv2_fourier_fourier_whole_body_pd_cmd_decode(reasm, 24u, &d1) || !uwrosv2_fourier_fourier_aurora_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.body_segment_code != b1.body_segment_code || d3.fsm_state_code != b3.fsm_state_code) __builtin_trap();
        if (uwrosv2_fourier_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_fourier_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_FOURIER_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_FOURIER_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_fourier_mujoco_admit_target_mrad(500) || uwrosv2_fourier_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_fourier_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_fourier_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_fourier_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_fourier_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_fourier_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_fourier_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
