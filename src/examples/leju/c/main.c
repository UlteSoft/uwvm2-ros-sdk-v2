/*
 * Complete leju C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/leju/robot.h>
#include <string.h>

static const uint8_t sample_frame[44] = {
    0x00, 0x6e, 0xbe, 0x00, 0x00, 0xcc, 0xf7, 0xff, 0xff, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xfd, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[44] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[44] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[43] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_leju_observation_t expected = uwrosv2_leju_observation_sample();
    uwrosv2_leju_observation_t actual;
    if (!uwrosv2_leju_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_leju_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.voltage != expected.voltage) __builtin_trap();
    if (actual.current != expected.current) __builtin_trap();
    if (actual.percentage != expected.percentage) __builtin_trap();
    if (actual.temperatures != expected.temperatures) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_leju_observation_t sample = uwrosv2_leju_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_leju_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_leju_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_leju_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_leju_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_leju_client_t client = uwrosv2_leju_client_init(0u, UINT64_C(0));
    if (uwrosv2_leju_client_version() != UWROSV2_LEJU_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_leju_client_profile() != UWROSV2_LEJU_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[108];
    uint8_t wbuf[108];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_leju_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 44, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 44u || memcmp(gbuf, ws_guest, 44) != 0) __builtin_trap();
    if (uwrosv2_leju_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 44u || memcmp(wbuf, ws_wire, 44) != 0) __builtin_trap();
    if (uwrosv2_leju_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 43, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_LEJU_DOMAIN_DOF != 28u || UWROSV2_LEJU_DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (UWROSV2_LEJU_KUAVO_PHASE_PASSIVE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_LEJU_WIRE_TYPE_COUNT != 1u || UWROSV2_LEJU_OFFICIAL_RECORD_COUNT != 17u || UWROSV2_LEJU_ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2_leju_has_official_record("__wros_nonexistent__") || uwrosv2_leju_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_leju_has_official_record("kuavo_msgs/BatteryInfo")) __builtin_trap();
    if (!uwrosv2_leju_has_route("/leju/read")) __builtin_trap();
    if (!uwrosv2_leju_has_native_method("KuavoRobot::init") || uwrosv2_leju_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_leju_has_native_group("kuavo_msgs")) __builtin_trap();
    /* Phase 2: Subsystem KuavoPhaseLifecycleClient (kuavo_msgs::srv::changeArmCtrlMode / GaitPhaseSwitch) -> KuavoPhaseModeCmd */
    {
        uwrosv2_leju_kuavo_phase_lifecycle_client_t sub = uwrosv2_leju_kuavo_phase_lifecycle_client_init(&client);
        uwrosv2_leju_kuavo_phase_mode_cmd_t cmd = uwrosv2_leju_kuavo_phase_mode_cmd_sample();
        uwrosv2_leju_kuavo_phase_mode_cmd_t bad = cmd; bad.gait_phase_code = INT32_C(77);
        uwrosv2_leju_kuavo_phase_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_leju_kuavo_phase_mode_cmd_validate(&bad) != 0 || uwrosv2_leju_kuavo_phase_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_leju_kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_leju_kuavo_phase_mode_cmd_validate(&cmd) == 0 || uwrosv2_leju_kuavo_phase_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_leju_kuavo_phase_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.gait_phase_code != cmd.gait_phase_code || dec.arm_ctrl_mode != cmd.arm_ctrl_mode || dec.chassis_enable_bit != cmd.chassis_enable_bit || dec.calib_zero_bit != cmd.calib_zero_bit || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_leju_kuavo_phase_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_leju_kuavo_phase_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_leju_kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem KuavoWholeBodyMotionClient (kuavo_msgs::msg::jointCmd / sensorsData) -> KuavoWholeBodyJointCmd */
    {
        uwrosv2_leju_kuavo_whole_body_motion_client_t sub = uwrosv2_leju_kuavo_whole_body_motion_client_init(&client);
        uwrosv2_leju_kuavo_whole_body_joint_cmd_t cmd = uwrosv2_leju_kuavo_whole_body_joint_cmd_sample();
        uwrosv2_leju_kuavo_whole_body_joint_cmd_t bad = cmd; bad.joint_slot_idx = INT32_C(64);
        uwrosv2_leju_kuavo_whole_body_joint_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_leju_kuavo_whole_body_joint_cmd_validate(&bad) != 0 || uwrosv2_leju_kuavo_whole_body_joint_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_leju_kuavo_whole_body_motion_client_publish_whole_body_cmd(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_leju_kuavo_whole_body_joint_cmd_validate(&cmd) == 0 || uwrosv2_leju_kuavo_whole_body_joint_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_leju_kuavo_whole_body_joint_cmd_decode(w24, sizeof w24, &dec) || (dec.joint_slot_idx != cmd.joint_slot_idx || dec.q_des_mrad != cmd.q_des_mrad || dec.dq_des_mrad_s != cmd.dq_des_mrad_s || dec.cmd_vx_mm_s != cmd.cmd_vx_mm_s || dec.cmd_wz_mrad_s != cmd.cmd_wz_mrad_s)) __builtin_trap();
        if (uwrosv2_leju_kuavo_whole_body_joint_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_leju_kuavo_whole_body_joint_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_leju_kuavo_whole_body_motion_client_publish_whole_body_cmd(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem KuavoDexHandHeadClient (kuavo_msgs::msg::robotHandPosition / headMotion) -> KuavoDexHandHeadCmd */
    {
        uwrosv2_leju_kuavo_dex_hand_head_client_t sub = uwrosv2_leju_kuavo_dex_hand_head_client_init(&client);
        uwrosv2_leju_kuavo_dex_hand_head_cmd_t cmd = uwrosv2_leju_kuavo_dex_hand_head_cmd_sample();
        uwrosv2_leju_kuavo_dex_hand_head_cmd_t bad = cmd; bad.hand_side_code = INT32_C(6);
        uwrosv2_leju_kuavo_dex_hand_head_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_leju_kuavo_dex_hand_head_cmd_validate(&bad) != 0 || uwrosv2_leju_kuavo_dex_hand_head_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_leju_kuavo_dex_hand_head_client_control_dex_hand_and_head(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_leju_kuavo_dex_hand_head_cmd_validate(&cmd) == 0 || uwrosv2_leju_kuavo_dex_hand_head_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_leju_kuavo_dex_hand_head_cmd_decode(w24, sizeof w24, &dec) || (dec.hand_side_code != cmd.hand_side_code || dec.finger_mask != cmd.finger_mask || dec.grasp_permille != cmd.grasp_permille || dec.head_yaw_mrad != cmd.head_yaw_mrad || dec.head_pitch_mrad != cmd.head_pitch_mrad)) __builtin_trap();
        if (uwrosv2_leju_kuavo_dex_hand_head_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_leju_kuavo_dex_hand_head_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_leju_kuavo_dex_hand_head_client_control_dex_hand_and_head(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem KuavoHumanoidTelemetryClient (kuavo_msgs::msg::BatteryInfo / sensorsData) -> KuavoHumanoidTelemetry */
    {
        uwrosv2_leju_kuavo_humanoid_telemetry_client_t sub = uwrosv2_leju_kuavo_humanoid_telemetry_client_init(&client);
        uwrosv2_leju_kuavo_humanoid_telemetry_t cmd = uwrosv2_leju_kuavo_humanoid_telemetry_sample();
        uwrosv2_leju_kuavo_humanoid_telemetry_t bad = cmd; bad.gait_phase_code = INT32_C(99);
        uwrosv2_leju_kuavo_humanoid_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_leju_kuavo_humanoid_telemetry_validate(&bad) != 0 || uwrosv2_leju_kuavo_humanoid_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_leju_kuavo_humanoid_telemetry_client_read_battery_and_sensors(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_leju_kuavo_humanoid_telemetry_validate(&cmd) == 0 || uwrosv2_leju_kuavo_humanoid_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_leju_kuavo_humanoid_telemetry_decode(w24, sizeof w24, &dec) || (dec.gait_phase_code != cmd.gait_phase_code || dec.pack_voltage_mv != cmd.pack_voltage_mv || dec.batt_soc_pct != cmd.batt_soc_pct || dec.joint_q_mrad != cmd.joint_q_mrad || dec.temp_max_mc != cmd.temp_max_mc)) __builtin_trap();
        if (uwrosv2_leju_kuavo_humanoid_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_leju_kuavo_humanoid_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_leju_kuavo_humanoid_telemetry_client_read_battery_and_sensors(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_leju_kuavo_whole_body_joint_cmd_t b1 = uwrosv2_leju_kuavo_whole_body_joint_cmd_sample();
        uwrosv2_leju_kuavo_humanoid_telemetry_t b3 = uwrosv2_leju_kuavo_humanoid_telemetry_sample();
        if (uwrosv2_leju_kuavo_whole_body_joint_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_leju_kuavo_humanoid_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_leju_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_leju_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_leju_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_leju_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_leju_agp_page_t dp0, dp1;
        if (!uwrosv2_leju_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_leju_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_leju_kuavo_whole_body_joint_cmd_t d1; uwrosv2_leju_kuavo_humanoid_telemetry_t d3;
        if (!uwrosv2_leju_kuavo_whole_body_joint_cmd_decode(reasm, 24u, &d1) || !uwrosv2_leju_kuavo_humanoid_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.joint_slot_idx != b1.joint_slot_idx || d3.gait_phase_code != b3.gait_phase_code) __builtin_trap();
        if (uwrosv2_leju_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_leju_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_LEJU_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_LEJU_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_leju_mujoco_admit_target_mrad(500) || uwrosv2_leju_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_leju_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_leju_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_leju_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_leju_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_leju_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_leju_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
