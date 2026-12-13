/*
 * Complete boston_dynamics C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/boston_dynamics/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[24] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbf, 0x00, 0x00, 0xa0, 0x3f, 0x00, 0x00, 0x40, 0x3f
};
static const uint8_t ws_guest[2] = {
    0x0a, 0x00
};
static const uint8_t ws_wire[2] = {
    0x0a, 0x00
};
static const uint8_t ws_bad[1] = {
    0x80
};

using uwrosv2::boston_dynamics::ObservationRecord;
using uwrosv2::boston_dynamics::DriverEnvelope;
using uwrosv2::boston_dynamics::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.x != expected.raw.x) __builtin_trap();
    if (actual.raw.y != expected.raw.y) __builtin_trap();
    if (actual.raw.z != expected.raw.z) __builtin_trap();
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
    if (client.version() != uwrosv2::boston_dynamics::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::boston_dynamics::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[66];
    uint8_t wbuf[66];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(4709267), false, ws_wire, 2, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 2u || memcmp(gbuf, ws_guest, 2) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(4709267), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 2u || memcmp(wbuf, ws_wire, 2) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(4709267), false, ws_bad, 1, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::boston_dynamics::DOMAIN_DOF != 12u || uwrosv2::boston_dynamics::DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (uwrosv2::boston_dynamics::SPOT_LEASE_BODY != INT32_C(1)) __builtin_trap();
    if (uwrosv2::boston_dynamics::WIRE_TYPE_COUNT != 1319u || uwrosv2::boston_dynamics::OFFICIAL_RECORD_COUNT != 1319u || uwrosv2::boston_dynamics::ROUTE_COUNT != 599u) __builtin_trap();
    if (uwrosv2::boston_dynamics::has_official_record("__wros_nonexistent__") || uwrosv2::boston_dynamics::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::boston_dynamics::has_official_record("bosdyn.api.AcquireDataRequest")) __builtin_trap();
    if (!uwrosv2::boston_dynamics::has_route("/body_pose/feedback")) __builtin_trap();
    if (!uwrosv2::boston_dynamics::has_native_method("LeaseClient::AcquireLease") || uwrosv2::boston_dynamics::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::boston_dynamics::has_native_group("bosdyn.api")) __builtin_trap();
    {
        uwrosv2::boston_dynamics::SpotLeasePowerClient sub(client);
        uwrosv2::boston_dynamics::SpotLeasePowerCmd cmd = uwrosv2::boston_dynamics::SpotLeasePowerCmd::sample();
        uwrosv2::boston_dynamics::SpotLeasePowerCmd bad = cmd; bad.lease_resource_code = INT32_C(99);
        uwrosv2::boston_dynamics::SpotLeasePowerCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.acquire_lease_and_power_on(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::boston_dynamics::SpotLeasePowerCmd::decode(w24, sizeof w24, dec) || (dec.lease_resource_code != cmd.lease_resource_code || dec.estop_state_code != cmd.estop_state_code || dec.motor_power_code != cmd.motor_power_code || dec.stand_height_mm != cmd.stand_height_mm || dec.lease_epoch_id != cmd.lease_epoch_id)) __builtin_trap();
        if (uwrosv2::boston_dynamics::SpotLeasePowerCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::boston_dynamics::SpotLeasePowerCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.acquire_lease_and_power_on(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::boston_dynamics::SpotMobilityCommandClient sub(client);
        uwrosv2::boston_dynamics::SpotSe2VelocityCmd cmd = uwrosv2::boston_dynamics::SpotSe2VelocityCmd::sample();
        uwrosv2::boston_dynamics::SpotSe2VelocityCmd bad = cmd; bad.gait_mode_code = INT32_C(55);
        uwrosv2::boston_dynamics::SpotSe2VelocityCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_se2_velocity_command(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::boston_dynamics::SpotSe2VelocityCmd::decode(w24, sizeof w24, dec) || (dec.gait_mode_code != cmd.gait_mode_code || dec.locomotion_hint != cmd.locomotion_hint || dec.vx_mm_s != cmd.vx_mm_s || dec.vy_mm_s != cmd.vy_mm_s || dec.vyaw_mrad_s != cmd.vyaw_mrad_s)) __builtin_trap();
        if (uwrosv2::boston_dynamics::SpotSe2VelocityCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::boston_dynamics::SpotSe2VelocityCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_se2_velocity_command(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::boston_dynamics::SpotArmGripperClient sub(client);
        uwrosv2::boston_dynamics::SpotArmClawCmd cmd = uwrosv2::boston_dynamics::SpotArmClawCmd::sample();
        uwrosv2::boston_dynamics::SpotArmClawCmd bad = cmd; bad.arm_stow_mode = INT32_C(20);
        uwrosv2::boston_dynamics::SpotArmClawCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.command_arm_claw_gripper(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::boston_dynamics::SpotArmClawCmd::decode(w24, sizeof w24, dec) || (dec.arm_stow_mode != cmd.arm_stow_mode || dec.claw_open_permille != cmd.claw_open_permille || dec.max_vel_permille != cmd.max_vel_permille || dec.max_torque_mnm != cmd.max_torque_mnm || dec.force_open_flag != cmd.force_open_flag)) __builtin_trap();
        if (uwrosv2::boston_dynamics::SpotArmClawCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::boston_dynamics::SpotArmClawCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.command_arm_claw_gripper(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::boston_dynamics::SpotStateMetricsClient sub(client);
        uwrosv2::boston_dynamics::SpotMetricsTelemetry cmd = uwrosv2::boston_dynamics::SpotMetricsTelemetry::sample();
        uwrosv2::boston_dynamics::SpotMetricsTelemetry bad = cmd; bad.power_state_code = INT32_C(44);
        uwrosv2::boston_dynamics::SpotMetricsTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.poll_robot_state_and_cloud(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::boston_dynamics::SpotMetricsTelemetry::decode(w24, sizeof w24, dec) || (dec.power_state_code != cmd.power_state_code || dec.estop_cut_flag != cmd.estop_cut_flag || dec.charge_pct != cmd.charge_pct || dec.body_vx_mm_s != cmd.body_vx_mm_s || dec.point_cnt != cmd.point_cnt)) __builtin_trap();
        if (uwrosv2::boston_dynamics::SpotMetricsTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::boston_dynamics::SpotMetricsTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.poll_robot_state_and_cloud(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::boston_dynamics::SpotSe2VelocityCmd b1 = uwrosv2::boston_dynamics::SpotSe2VelocityCmd::sample();
        uwrosv2::boston_dynamics::SpotMetricsTelemetry b3 = uwrosv2::boston_dynamics::SpotMetricsTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::boston_dynamics::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::boston_dynamics::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::boston_dynamics::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::boston_dynamics::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::boston_dynamics::AgpPage dp0, dp1;
        if (!uwrosv2::boston_dynamics::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::boston_dynamics::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::boston_dynamics::SpotSe2VelocityCmd d1; uwrosv2::boston_dynamics::SpotMetricsTelemetry d3;
        if (!uwrosv2::boston_dynamics::SpotSe2VelocityCmd::decode(reasm, 24u, d1) || !uwrosv2::boston_dynamics::SpotMetricsTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.gait_mode_code != b1.gait_mode_code || d3.power_state_code != b3.power_state_code) __builtin_trap();
        if (uwrosv2::boston_dynamics::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::boston_dynamics::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::boston_dynamics::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::boston_dynamics::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::boston_dynamics::mujoco_admit_target_mrad(500) || uwrosv2::boston_dynamics::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::boston_dynamics::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::boston_dynamics::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::boston_dynamics::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::boston_dynamics::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::boston_dynamics::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
