/*
 * Complete nvidia C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/nvidia/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[44] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x78, 0x56, 0x34, 0x12, 0xb1, 0xcb, 0x74, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};
static const uint8_t sample_be[44] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x12, 0x34, 0x56, 0x78, 0x00, 0x74, 0xcb, 0xb1, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x05
};
static const uint8_t ws_guest[33] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00,
    0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[44] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[43] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x62, 0x61, 0x73, 0x65, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::nvidia::ObservationRecord;
using uwrosv2::nvidia::DriverEnvelope;
using uwrosv2::nvidia::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.left_ticks != expected.raw.left_ticks) __builtin_trap();
    if (actual.raw.right_ticks != expected.raw.right_ticks) __builtin_trap();
    if (actual.raw.encoder_timestamp != expected.raw.encoder_timestamp) __builtin_trap();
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
    if (client.version() != uwrosv2::nvidia::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::nvidia::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[97];
    uint8_t wbuf[108];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 44, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 33u || memcmp(gbuf, ws_guest, 33) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 44u || memcmp(wbuf, ws_wire, 44) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 43, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::nvidia::DOMAIN_DOF != 4u || uwrosv2::nvidia::DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (uwrosv2::nvidia::NOVA_STATE_UNCONFIGURED != INT32_C(1)) __builtin_trap();
    if (uwrosv2::nvidia::WIRE_TYPE_COUNT != 1u || uwrosv2::nvidia::OFFICIAL_RECORD_COUNT != 19u || uwrosv2::nvidia::ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2::nvidia::has_official_record("__wros_nonexistent__") || uwrosv2::nvidia::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::nvidia::has_official_record("isaac_ros_nova_interfaces/EncoderTicks")) __builtin_trap();
    if (!uwrosv2::nvidia::has_route("/nvidia/read")) __builtin_trap();
    if (!uwrosv2::nvidia::has_native_method("NovaNode::OnConfigure") || uwrosv2::nvidia::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::nvidia::has_native_group("isaac_ros_nova_interfaces")) __builtin_trap();
    {
        uwrosv2::nvidia::NovaSystemLifecycleClient sub(client);
        uwrosv2::nvidia::NovaLifecycleModeCmd cmd = uwrosv2::nvidia::NovaLifecycleModeCmd::sample();
        uwrosv2::nvidia::NovaLifecycleModeCmd bad = cmd; bad.lifecycle_req_code = INT32_C(99);
        uwrosv2::nvidia::NovaLifecycleModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.activate_nova_manager(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia::NovaLifecycleModeCmd::decode(w24, sizeof w24, dec) || (dec.lifecycle_req_code != cmd.lifecycle_req_code || dec.nav_mode_code != cmd.nav_mode_code || dec.rmp_drive_enable != cmd.rmp_drive_enable || dec.sensor_rig_mask != cmd.sensor_rig_mask || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2::nvidia::NovaLifecycleModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia::NovaLifecycleModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.activate_nova_manager(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia::NovaOdometryNavClient sub(client);
        uwrosv2::nvidia::NovaChassisNavCmd cmd = uwrosv2::nvidia::NovaChassisNavCmd::sample();
        uwrosv2::nvidia::NovaChassisNavCmd bad = cmd; bad.cmd_priority_code = INT32_C(32);
        uwrosv2::nvidia::NovaChassisNavCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_carter_twist_command(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia::NovaChassisNavCmd::decode(w24, sizeof w24, dec) || (dec.cmd_priority_code != cmd.cmd_priority_code || dec.vx_mm_s != cmd.vx_mm_s || dec.vy_mm_s != cmd.vy_mm_s || dec.wz_mrad_s != cmd.wz_mrad_s || dec.wheel_limit_rpm != cmd.wheel_limit_rpm)) __builtin_trap();
        if (uwrosv2::nvidia::NovaChassisNavCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia::NovaChassisNavCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_carter_twist_command(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia::NovaHawkSensorSyncClient sub(client);
        uwrosv2::nvidia::NovaSensorSyncCmd cmd = uwrosv2::nvidia::NovaSensorSyncCmd::sample();
        uwrosv2::nvidia::NovaSensorSyncCmd bad = cmd; bad.sync_enable_bit = INT32_C(8);
        uwrosv2::nvidia::NovaSensorSyncCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.configure_hawk_ptp_sync(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia::NovaSensorSyncCmd::decode(w24, sizeof w24, dec) || (dec.sync_enable_bit != cmd.sync_enable_bit || dec.hawk_fps_hz != cmd.hawk_fps_hz || dec.lidar_hz != cmd.lidar_hz || dec.ptp_offset_us != cmd.ptp_offset_us || dec.exposure_us != cmd.exposure_us)) __builtin_trap();
        if (uwrosv2::nvidia::NovaSensorSyncCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia::NovaSensorSyncCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.configure_hawk_ptp_sync(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia::NovaHealthTelemetryClient sub(client);
        uwrosv2::nvidia::NovaHealthTelemetry cmd = uwrosv2::nvidia::NovaHealthTelemetry::sample();
        uwrosv2::nvidia::NovaHealthTelemetry bad = cmd; bad.platform_state_code = INT32_C(88);
        uwrosv2::nvidia::NovaHealthTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_encoder_ticks(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia::NovaHealthTelemetry::decode(w24, sizeof w24, dec) || (dec.platform_state_code != cmd.platform_state_code || dec.left_ticks_delta != cmd.left_ticks_delta || dec.right_ticks_delta != cmd.right_ticks_delta || dec.correlate_err_us != cmd.correlate_err_us || dec.orin_temp_mc != cmd.orin_temp_mc)) __builtin_trap();
        if (uwrosv2::nvidia::NovaHealthTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia::NovaHealthTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_encoder_ticks(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::nvidia::NovaChassisNavCmd b1 = uwrosv2::nvidia::NovaChassisNavCmd::sample();
        uwrosv2::nvidia::NovaHealthTelemetry b3 = uwrosv2::nvidia::NovaHealthTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::nvidia::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::nvidia::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::nvidia::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::nvidia::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::nvidia::AgpPage dp0, dp1;
        if (!uwrosv2::nvidia::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::nvidia::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::nvidia::NovaChassisNavCmd d1; uwrosv2::nvidia::NovaHealthTelemetry d3;
        if (!uwrosv2::nvidia::NovaChassisNavCmd::decode(reasm, 24u, d1) || !uwrosv2::nvidia::NovaHealthTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.cmd_priority_code != b1.cmd_priority_code || d3.platform_state_code != b3.platform_state_code) __builtin_trap();
        if (uwrosv2::nvidia::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::nvidia::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::nvidia::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::nvidia::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::nvidia::mujoco_admit_target_mrad(500) || uwrosv2::nvidia::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::nvidia::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::nvidia::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::nvidia::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::nvidia::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::nvidia::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
