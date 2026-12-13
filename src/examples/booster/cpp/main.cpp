/*
 * Complete booster C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/booster/robot.hpp>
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

using uwrosv2::booster::ObservationRecord;
using uwrosv2::booster::DriverEnvelope;
using uwrosv2::booster::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.rpy != expected.raw.rpy) __builtin_trap();
    if (actual.raw.gyro != expected.raw.gyro) __builtin_trap();
    if (actual.raw.acc != expected.raw.acc) __builtin_trap();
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
    if (client.version() != uwrosv2::booster::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::booster::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[76];
    uint8_t wbuf[80];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(133884411), false, ws_wire, 16, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 12u || memcmp(gbuf, ws_guest, 12) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(133884411), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 16u || memcmp(wbuf, ws_wire, 16) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(133884411), false, ws_bad, 15, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::booster::DOMAIN_DOF != 23u || uwrosv2::booster::DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (uwrosv2::booster::BOOSTER_MODE_DAMPING != INT32_C(0)) __builtin_trap();
    if (uwrosv2::booster::WIRE_TYPE_COUNT != 44u || uwrosv2::booster::OFFICIAL_RECORD_COUNT != 44u || uwrosv2::booster::ROUTE_COUNT != 256u) __builtin_trap();
    if (uwrosv2::booster::has_official_record("__wros_nonexistent__") || uwrosv2::booster::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::booster::has_official_record("booster_interface/msg/BoosterApiReqMsg")) __builtin_trap();
    if (!uwrosv2::booster::has_route("/ai_subtitle")) __builtin_trap();
    if (!uwrosv2::booster::has_native_method("B1LocoClient::Init") || uwrosv2::booster::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::booster::has_native_group("booster_interface")) __builtin_trap();
    {
        uwrosv2::booster::BoosterLocoModeClient sub(client);
        uwrosv2::booster::BoosterLocoModeCmd cmd = uwrosv2::booster::BoosterLocoModeCmd::sample();
        uwrosv2::booster::BoosterLocoModeCmd bad = cmd; bad.loco_mode_code = INT32_C(77);
        uwrosv2::booster::BoosterLocoModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.change_locomotion_mode(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::booster::BoosterLocoModeCmd::decode(w24, sizeof w24, dec) || (dec.loco_mode_code != cmd.loco_mode_code || dec.prepare_height_mm != cmd.prepare_height_mm || dec.gait_enable_bit != cmd.gait_enable_bit || dec.recover_trigger_bit != cmd.recover_trigger_bit || dec.api_token_id != cmd.api_token_id)) __builtin_trap();
        if (uwrosv2::booster::BoosterLocoModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::booster::BoosterLocoModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.change_locomotion_mode(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::booster::BoosterLowMotorClient sub(client);
        uwrosv2::booster::BoosterLowMotorCmd cmd = uwrosv2::booster::BoosterLowMotorCmd::sample();
        uwrosv2::booster::BoosterLowMotorCmd bad = cmd; bad.motor_slot_idx = INT32_C(48);
        uwrosv2::booster::BoosterLowMotorCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.publish_low_level_motor_cmd(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::booster::BoosterLowMotorCmd::decode(w24, sizeof w24, dec) || (dec.motor_slot_idx != cmd.motor_slot_idx || dec.pos_q_mrad != cmd.pos_q_mrad || dec.vel_dq_mrad_s != cmd.vel_dq_mrad_s || dec.kp_gain_milli != cmd.kp_gain_milli || dec.kd_gain_milli != cmd.kd_gain_milli)) __builtin_trap();
        if (uwrosv2::booster::BoosterLowMotorCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::booster::BoosterLowMotorCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.publish_low_level_motor_cmd(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::booster::BoosterHeadHandAuxClient sub(client);
        uwrosv2::booster::BoosterHeadHandAuxCmd cmd = uwrosv2::booster::BoosterHeadHandAuxCmd::sample();
        uwrosv2::booster::BoosterHeadHandAuxCmd bad = cmd; bad.hand_side_code = INT32_C(4);
        uwrosv2::booster::BoosterHeadHandAuxCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.rotate_head_and_control_hand(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::booster::BoosterHeadHandAuxCmd::decode(w24, sizeof w24, dec) || (dec.hand_side_code != cmd.hand_side_code || dec.head_pitch_mrad != cmd.head_pitch_mrad || dec.head_yaw_mrad != cmd.head_yaw_mrad || dec.hand_close_permille != cmd.hand_close_permille || dec.led_pattern_code != cmd.led_pattern_code)) __builtin_trap();
        if (uwrosv2::booster::BoosterHeadHandAuxCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::booster::BoosterHeadHandAuxCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.rotate_head_and_control_hand(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::booster::BoosterDiagTelemetryClient sub(client);
        uwrosv2::booster::BoosterDiagTelemetry cmd = uwrosv2::booster::BoosterDiagTelemetry::sample();
        uwrosv2::booster::BoosterDiagTelemetry bad = cmd; bad.loco_mode_code = INT32_C(88);
        uwrosv2::booster::BoosterDiagTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_imu_and_motor_diag(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::booster::BoosterDiagTelemetry::decode(w24, sizeof w24, dec) || (dec.loco_mode_code != cmd.loco_mode_code || dec.imu_pitch_mrad != cmd.imu_pitch_mrad || dec.body_vx_mm_s != cmd.body_vx_mm_s || dec.batt_soc_pct != cmd.batt_soc_pct || dec.temp_max_mc != cmd.temp_max_mc)) __builtin_trap();
        if (uwrosv2::booster::BoosterDiagTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::booster::BoosterDiagTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_imu_and_motor_diag(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::booster::BoosterLowMotorCmd b1 = uwrosv2::booster::BoosterLowMotorCmd::sample();
        uwrosv2::booster::BoosterDiagTelemetry b3 = uwrosv2::booster::BoosterDiagTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::booster::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::booster::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::booster::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::booster::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::booster::AgpPage dp0, dp1;
        if (!uwrosv2::booster::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::booster::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::booster::BoosterLowMotorCmd d1; uwrosv2::booster::BoosterDiagTelemetry d3;
        if (!uwrosv2::booster::BoosterLowMotorCmd::decode(reasm, 24u, d1) || !uwrosv2::booster::BoosterDiagTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.motor_slot_idx != b1.motor_slot_idx || d3.loco_mode_code != b3.loco_mode_code) __builtin_trap();
        if (uwrosv2::booster::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::booster::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::booster::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::booster::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::booster::mujoco_admit_target_mrad(500) || uwrosv2::booster::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::booster::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::booster::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::booster::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::booster::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::booster::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
