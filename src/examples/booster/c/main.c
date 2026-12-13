/*
 * Complete booster C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/booster/robot.h>
#include <string.h>

static const uint8_t sample_frame[40] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0xbf,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x1c, 0x41,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t sample_be[40] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x1c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[12] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[16] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[15] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_booster_observation_t expected = uwrosv2_booster_observation_sample();
    uwrosv2_booster_observation_t actual;
    if (!uwrosv2_booster_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_booster_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.rpy != expected.rpy) __builtin_trap();
    if (actual.gyro != expected.gyro) __builtin_trap();
    if (actual.acc != expected.acc) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_booster_observation_t sample = uwrosv2_booster_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_booster_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_booster_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_booster_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_booster_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_booster_client_t client = uwrosv2_booster_client_init(0u, UINT64_C(0));
    if (uwrosv2_booster_client_version() != UWROSV2_BOOSTER_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_booster_client_profile() != UWROSV2_BOOSTER_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[76];
    uint8_t wbuf[80];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_booster_client_decode_wire(&client, UINT32_C(133884411), 0, ws_wire, 16, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 12u || memcmp(gbuf, ws_guest, 12) != 0) __builtin_trap();
    if (uwrosv2_booster_client_encode_wire(&client, UINT32_C(133884411), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 16u || memcmp(wbuf, ws_wire, 16) != 0) __builtin_trap();
    if (uwrosv2_booster_client_decode_wire(&client, UINT32_C(133884411), 0, ws_bad, 15, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_BOOSTER_DOMAIN_DOF != 23u || UWROSV2_BOOSTER_DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (UWROSV2_BOOSTER_BOOSTER_MODE_DAMPING != INT32_C(0)) __builtin_trap();
    if (UWROSV2_BOOSTER_WIRE_TYPE_COUNT != 44u || UWROSV2_BOOSTER_OFFICIAL_RECORD_COUNT != 44u || UWROSV2_BOOSTER_ROUTE_COUNT != 256u) __builtin_trap();
    if (uwrosv2_booster_has_official_record("__wros_nonexistent__") || uwrosv2_booster_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_booster_has_official_record("booster_interface/msg/BoosterApiReqMsg")) __builtin_trap();
    if (!uwrosv2_booster_has_route("/ai_subtitle")) __builtin_trap();
    if (!uwrosv2_booster_has_native_method("B1LocoClient::Init") || uwrosv2_booster_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_booster_has_native_group("booster_interface")) __builtin_trap();
    /* Phase 2: Subsystem BoosterLocoModeClient (booster::robot::b1::B1LocoClient::ChangeMode) -> BoosterLocoModeCmd */
    {
        uwrosv2_booster_booster_loco_mode_client_t sub = uwrosv2_booster_booster_loco_mode_client_init(&client);
        uwrosv2_booster_booster_loco_mode_cmd_t cmd = uwrosv2_booster_booster_loco_mode_cmd_sample();
        uwrosv2_booster_booster_loco_mode_cmd_t bad = cmd; bad.loco_mode_code = INT32_C(77);
        uwrosv2_booster_booster_loco_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_booster_booster_loco_mode_cmd_validate(&bad) != 0 || uwrosv2_booster_booster_loco_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_booster_booster_loco_mode_client_change_locomotion_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_booster_booster_loco_mode_cmd_validate(&cmd) == 0 || uwrosv2_booster_booster_loco_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_booster_booster_loco_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.loco_mode_code != cmd.loco_mode_code || dec.prepare_height_mm != cmd.prepare_height_mm || dec.gait_enable_bit != cmd.gait_enable_bit || dec.recover_trigger_bit != cmd.recover_trigger_bit || dec.api_token_id != cmd.api_token_id)) __builtin_trap();
        if (uwrosv2_booster_booster_loco_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_booster_booster_loco_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_booster_booster_loco_mode_client_change_locomotion_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem BoosterLowMotorClient (booster_interface::msg::LowCmd) -> BoosterLowMotorCmd */
    {
        uwrosv2_booster_booster_low_motor_client_t sub = uwrosv2_booster_booster_low_motor_client_init(&client);
        uwrosv2_booster_booster_low_motor_cmd_t cmd = uwrosv2_booster_booster_low_motor_cmd_sample();
        uwrosv2_booster_booster_low_motor_cmd_t bad = cmd; bad.motor_slot_idx = INT32_C(48);
        uwrosv2_booster_booster_low_motor_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_booster_booster_low_motor_cmd_validate(&bad) != 0 || uwrosv2_booster_booster_low_motor_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_booster_booster_low_motor_client_publish_low_level_motor_cmd(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_booster_booster_low_motor_cmd_validate(&cmd) == 0 || uwrosv2_booster_booster_low_motor_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_booster_booster_low_motor_cmd_decode(w24, sizeof w24, &dec) || (dec.motor_slot_idx != cmd.motor_slot_idx || dec.pos_q_mrad != cmd.pos_q_mrad || dec.vel_dq_mrad_s != cmd.vel_dq_mrad_s || dec.kp_gain_milli != cmd.kp_gain_milli || dec.kd_gain_milli != cmd.kd_gain_milli)) __builtin_trap();
        if (uwrosv2_booster_booster_low_motor_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_booster_booster_low_motor_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_booster_booster_low_motor_client_publish_low_level_motor_cmd(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem BoosterHeadHandAuxClient (booster::robot::b1::B1LocoClient::RotateHead / ControlDexterousHand) -> BoosterHeadHandAuxCmd */
    {
        uwrosv2_booster_booster_head_hand_aux_client_t sub = uwrosv2_booster_booster_head_hand_aux_client_init(&client);
        uwrosv2_booster_booster_head_hand_aux_cmd_t cmd = uwrosv2_booster_booster_head_hand_aux_cmd_sample();
        uwrosv2_booster_booster_head_hand_aux_cmd_t bad = cmd; bad.hand_side_code = INT32_C(4);
        uwrosv2_booster_booster_head_hand_aux_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_booster_booster_head_hand_aux_cmd_validate(&bad) != 0 || uwrosv2_booster_booster_head_hand_aux_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_booster_booster_head_hand_aux_client_rotate_head_and_control_hand(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_booster_booster_head_hand_aux_cmd_validate(&cmd) == 0 || uwrosv2_booster_booster_head_hand_aux_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_booster_booster_head_hand_aux_cmd_decode(w24, sizeof w24, &dec) || (dec.hand_side_code != cmd.hand_side_code || dec.head_pitch_mrad != cmd.head_pitch_mrad || dec.head_yaw_mrad != cmd.head_yaw_mrad || dec.hand_close_permille != cmd.hand_close_permille || dec.led_pattern_code != cmd.led_pattern_code)) __builtin_trap();
        if (uwrosv2_booster_booster_head_hand_aux_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_booster_booster_head_hand_aux_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_booster_booster_head_hand_aux_client_rotate_head_and_control_hand(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem BoosterDiagTelemetryClient (booster_interface::msg::ImuState / LowState) -> BoosterDiagTelemetry */
    {
        uwrosv2_booster_booster_diag_telemetry_client_t sub = uwrosv2_booster_booster_diag_telemetry_client_init(&client);
        uwrosv2_booster_booster_diag_telemetry_t cmd = uwrosv2_booster_booster_diag_telemetry_sample();
        uwrosv2_booster_booster_diag_telemetry_t bad = cmd; bad.loco_mode_code = INT32_C(88);
        uwrosv2_booster_booster_diag_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_booster_booster_diag_telemetry_validate(&bad) != 0 || uwrosv2_booster_booster_diag_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_booster_booster_diag_telemetry_client_decode_imu_and_motor_diag(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_booster_booster_diag_telemetry_validate(&cmd) == 0 || uwrosv2_booster_booster_diag_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_booster_booster_diag_telemetry_decode(w24, sizeof w24, &dec) || (dec.loco_mode_code != cmd.loco_mode_code || dec.imu_pitch_mrad != cmd.imu_pitch_mrad || dec.body_vx_mm_s != cmd.body_vx_mm_s || dec.batt_soc_pct != cmd.batt_soc_pct || dec.temp_max_mc != cmd.temp_max_mc)) __builtin_trap();
        if (uwrosv2_booster_booster_diag_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_booster_booster_diag_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_booster_booster_diag_telemetry_client_decode_imu_and_motor_diag(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_booster_booster_low_motor_cmd_t b1 = uwrosv2_booster_booster_low_motor_cmd_sample();
        uwrosv2_booster_booster_diag_telemetry_t b3 = uwrosv2_booster_booster_diag_telemetry_sample();
        if (uwrosv2_booster_booster_low_motor_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_booster_booster_diag_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_booster_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_booster_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_booster_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_booster_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_booster_agp_page_t dp0, dp1;
        if (!uwrosv2_booster_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_booster_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_booster_booster_low_motor_cmd_t d1; uwrosv2_booster_booster_diag_telemetry_t d3;
        if (!uwrosv2_booster_booster_low_motor_cmd_decode(reasm, 24u, &d1) || !uwrosv2_booster_booster_diag_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.motor_slot_idx != b1.motor_slot_idx || d3.loco_mode_code != b3.loco_mode_code) __builtin_trap();
        if (uwrosv2_booster_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_booster_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_BOOSTER_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_BOOSTER_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_booster_mujoco_admit_target_mrad(500) || uwrosv2_booster_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_booster_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_booster_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_booster_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_booster_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_booster_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_booster_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
