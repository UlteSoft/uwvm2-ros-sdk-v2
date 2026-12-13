/*
 * Complete boston_dynamics C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/boston_dynamics/robot.h>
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

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_boston_dynamics_observation_t expected = uwrosv2_boston_dynamics_observation_sample();
    uwrosv2_boston_dynamics_observation_t actual;
    if (!uwrosv2_boston_dynamics_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_boston_dynamics_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.x != expected.x) __builtin_trap();
    if (actual.y != expected.y) __builtin_trap();
    if (actual.z != expected.z) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_boston_dynamics_observation_t sample = uwrosv2_boston_dynamics_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_boston_dynamics_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_boston_dynamics_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_boston_dynamics_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_boston_dynamics_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_boston_dynamics_client_t client = uwrosv2_boston_dynamics_client_init(0u, UINT64_C(0));
    if (uwrosv2_boston_dynamics_client_version() != UWROSV2_BOSTON_DYNAMICS_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_boston_dynamics_client_profile() != UWROSV2_BOSTON_DYNAMICS_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[66];
    uint8_t wbuf[66];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_boston_dynamics_client_decode_wire(&client, UINT32_C(4709267), 0, ws_wire, 2, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 2u || memcmp(gbuf, ws_guest, 2) != 0) __builtin_trap();
    if (uwrosv2_boston_dynamics_client_encode_wire(&client, UINT32_C(4709267), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 2u || memcmp(wbuf, ws_wire, 2) != 0) __builtin_trap();
    if (uwrosv2_boston_dynamics_client_decode_wire(&client, UINT32_C(4709267), 0, ws_bad, 1, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_BOSTON_DYNAMICS_DOMAIN_DOF != 12u || UWROSV2_BOSTON_DYNAMICS_DOMAIN_CONTROL_HZ != 100u) __builtin_trap();
    if (UWROSV2_BOSTON_DYNAMICS_SPOT_LEASE_BODY != INT32_C(1)) __builtin_trap();
    if (UWROSV2_BOSTON_DYNAMICS_WIRE_TYPE_COUNT != 1319u || UWROSV2_BOSTON_DYNAMICS_OFFICIAL_RECORD_COUNT != 1319u || UWROSV2_BOSTON_DYNAMICS_ROUTE_COUNT != 599u) __builtin_trap();
    if (uwrosv2_boston_dynamics_has_official_record("__wros_nonexistent__") || uwrosv2_boston_dynamics_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_boston_dynamics_has_official_record("bosdyn.api.AcquireDataRequest")) __builtin_trap();
    if (!uwrosv2_boston_dynamics_has_route("/body_pose/feedback")) __builtin_trap();
    if (!uwrosv2_boston_dynamics_has_native_method("LeaseClient::AcquireLease") || uwrosv2_boston_dynamics_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_boston_dynamics_has_native_group("bosdyn.api")) __builtin_trap();
    /* Phase 2: Subsystem SpotLeasePowerClient (bosdyn.client.lease.LeaseClient / PowerClient) -> SpotLeasePowerCmd */
    {
        uwrosv2_boston_dynamics_spot_lease_power_client_t sub = uwrosv2_boston_dynamics_spot_lease_power_client_init(&client);
        uwrosv2_boston_dynamics_spot_lease_power_cmd_t cmd = uwrosv2_boston_dynamics_spot_lease_power_cmd_sample();
        uwrosv2_boston_dynamics_spot_lease_power_cmd_t bad = cmd; bad.lease_resource_code = INT32_C(99);
        uwrosv2_boston_dynamics_spot_lease_power_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_boston_dynamics_spot_lease_power_cmd_validate(&bad) != 0 || uwrosv2_boston_dynamics_spot_lease_power_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_lease_power_client_acquire_lease_and_power_on(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_lease_power_cmd_validate(&cmd) == 0 || uwrosv2_boston_dynamics_spot_lease_power_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_boston_dynamics_spot_lease_power_cmd_decode(w24, sizeof w24, &dec) || (dec.lease_resource_code != cmd.lease_resource_code || dec.estop_state_code != cmd.estop_state_code || dec.motor_power_code != cmd.motor_power_code || dec.stand_height_mm != cmd.stand_height_mm || dec.lease_epoch_id != cmd.lease_epoch_id)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_lease_power_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_boston_dynamics_spot_lease_power_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_lease_power_client_acquire_lease_and_power_on(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem SpotMobilityCommandClient (bosdyn.client.robot_command.RobotCommandClient) -> SpotSe2VelocityCmd */
    {
        uwrosv2_boston_dynamics_spot_mobility_command_client_t sub = uwrosv2_boston_dynamics_spot_mobility_command_client_init(&client);
        uwrosv2_boston_dynamics_spot_se2_velocity_cmd_t cmd = uwrosv2_boston_dynamics_spot_se2_velocity_cmd_sample();
        uwrosv2_boston_dynamics_spot_se2_velocity_cmd_t bad = cmd; bad.gait_mode_code = INT32_C(55);
        uwrosv2_boston_dynamics_spot_se2_velocity_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_boston_dynamics_spot_se2_velocity_cmd_validate(&bad) != 0 || uwrosv2_boston_dynamics_spot_se2_velocity_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_mobility_command_client_send_se2_velocity_command(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_se2_velocity_cmd_validate(&cmd) == 0 || uwrosv2_boston_dynamics_spot_se2_velocity_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_boston_dynamics_spot_se2_velocity_cmd_decode(w24, sizeof w24, &dec) || (dec.gait_mode_code != cmd.gait_mode_code || dec.locomotion_hint != cmd.locomotion_hint || dec.vx_mm_s != cmd.vx_mm_s || dec.vy_mm_s != cmd.vy_mm_s || dec.vyaw_mrad_s != cmd.vyaw_mrad_s)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_se2_velocity_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_boston_dynamics_spot_se2_velocity_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_mobility_command_client_send_se2_velocity_command(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem SpotArmGripperClient (bosdyn.client.robot_command.arm_cartesian_command) -> SpotArmClawCmd */
    {
        uwrosv2_boston_dynamics_spot_arm_gripper_client_t sub = uwrosv2_boston_dynamics_spot_arm_gripper_client_init(&client);
        uwrosv2_boston_dynamics_spot_arm_claw_cmd_t cmd = uwrosv2_boston_dynamics_spot_arm_claw_cmd_sample();
        uwrosv2_boston_dynamics_spot_arm_claw_cmd_t bad = cmd; bad.arm_stow_mode = INT32_C(20);
        uwrosv2_boston_dynamics_spot_arm_claw_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_boston_dynamics_spot_arm_claw_cmd_validate(&bad) != 0 || uwrosv2_boston_dynamics_spot_arm_claw_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_arm_gripper_client_command_arm_claw_gripper(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_arm_claw_cmd_validate(&cmd) == 0 || uwrosv2_boston_dynamics_spot_arm_claw_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_boston_dynamics_spot_arm_claw_cmd_decode(w24, sizeof w24, &dec) || (dec.arm_stow_mode != cmd.arm_stow_mode || dec.claw_open_permille != cmd.claw_open_permille || dec.max_vel_permille != cmd.max_vel_permille || dec.max_torque_mnm != cmd.max_torque_mnm || dec.force_open_flag != cmd.force_open_flag)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_arm_claw_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_boston_dynamics_spot_arm_claw_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_arm_gripper_client_command_arm_claw_gripper(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem SpotStateMetricsClient (bosdyn.client.robot_state.RobotStateClient) -> SpotMetricsTelemetry */
    {
        uwrosv2_boston_dynamics_spot_state_metrics_client_t sub = uwrosv2_boston_dynamics_spot_state_metrics_client_init(&client);
        uwrosv2_boston_dynamics_spot_metrics_telemetry_t cmd = uwrosv2_boston_dynamics_spot_metrics_telemetry_sample();
        uwrosv2_boston_dynamics_spot_metrics_telemetry_t bad = cmd; bad.power_state_code = INT32_C(44);
        uwrosv2_boston_dynamics_spot_metrics_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_boston_dynamics_spot_metrics_telemetry_validate(&bad) != 0 || uwrosv2_boston_dynamics_spot_metrics_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_state_metrics_client_poll_robot_state_and_cloud(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_metrics_telemetry_validate(&cmd) == 0 || uwrosv2_boston_dynamics_spot_metrics_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_boston_dynamics_spot_metrics_telemetry_decode(w24, sizeof w24, &dec) || (dec.power_state_code != cmd.power_state_code || dec.estop_cut_flag != cmd.estop_cut_flag || dec.charge_pct != cmd.charge_pct || dec.body_vx_mm_s != cmd.body_vx_mm_s || dec.point_cnt != cmd.point_cnt)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_metrics_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_boston_dynamics_spot_metrics_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_state_metrics_client_poll_robot_state_and_cloud(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_boston_dynamics_spot_se2_velocity_cmd_t b1 = uwrosv2_boston_dynamics_spot_se2_velocity_cmd_sample();
        uwrosv2_boston_dynamics_spot_metrics_telemetry_t b3 = uwrosv2_boston_dynamics_spot_metrics_telemetry_sample();
        if (uwrosv2_boston_dynamics_spot_se2_velocity_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_boston_dynamics_spot_metrics_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_boston_dynamics_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_boston_dynamics_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_boston_dynamics_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_boston_dynamics_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_boston_dynamics_agp_page_t dp0, dp1;
        if (!uwrosv2_boston_dynamics_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_boston_dynamics_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_boston_dynamics_spot_se2_velocity_cmd_t d1; uwrosv2_boston_dynamics_spot_metrics_telemetry_t d3;
        if (!uwrosv2_boston_dynamics_spot_se2_velocity_cmd_decode(reasm, 24u, &d1) || !uwrosv2_boston_dynamics_spot_metrics_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.gait_mode_code != b1.gait_mode_code || d3.power_state_code != b3.power_state_code) __builtin_trap();
        if (uwrosv2_boston_dynamics_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_boston_dynamics_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_BOSTON_DYNAMICS_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_BOSTON_DYNAMICS_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_boston_dynamics_mujoco_admit_target_mrad(500) || uwrosv2_boston_dynamics_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_boston_dynamics_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_boston_dynamics_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_boston_dynamics_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_boston_dynamics_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_boston_dynamics_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_boston_dynamics_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
