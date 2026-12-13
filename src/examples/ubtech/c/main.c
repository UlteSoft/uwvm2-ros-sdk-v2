/*
 * Complete ubtech C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ubtech/robot.h>
#include <string.h>

static const uint8_t sample_frame[126] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x3f, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00
};
static const uint8_t sample_be[126] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x3f, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00
};
static const uint8_t ws_guest[108] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00,
    0x63, 0x61, 0x6d, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x04, 0x00, 0x00, 0x00, 0x6f, 0x62, 0x6a, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x61, 0x72, 0x6d, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x63, 0x75, 0x70, 0x00
};
static const uint8_t ws_wire[112] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x04, 0x00, 0x00, 0x00, 0x63, 0x61, 0x6d, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x6f, 0x62, 0x6a, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00,
    0x61, 0x72, 0x6d, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00,
    0x63, 0x75, 0x70, 0x00
};
static const uint8_t ws_bad[111] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x04, 0x00, 0x00, 0x00, 0x63, 0x61, 0x6d, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00, 0x6f, 0x62, 0x6a, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00,
    0x61, 0x72, 0x6d, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00,
    0x63, 0x75, 0x70
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_ubtech_observation_t expected = uwrosv2_ubtech_observation_sample();
    uwrosv2_ubtech_observation_t actual;
    if (!uwrosv2_ubtech_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_ubtech_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.confidence != expected.confidence) __builtin_trap();
    if (actual.pose_pose_position_z != expected.pose_pose_position_z) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_ubtech_observation_t sample = uwrosv2_ubtech_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_ubtech_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_ubtech_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_ubtech_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_ubtech_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_ubtech_client_t client = uwrosv2_ubtech_client_init(0u, UINT64_C(0));
    if (uwrosv2_ubtech_client_version() != UWROSV2_UBTECH_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_ubtech_client_profile() != UWROSV2_UBTECH_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[172];
    uint8_t wbuf[176];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_ubtech_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 112, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 108u || memcmp(gbuf, ws_guest, 108) != 0) __builtin_trap();
    if (uwrosv2_ubtech_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 112u || memcmp(wbuf, ws_wire, 112) != 0) __builtin_trap();
    if (uwrosv2_ubtech_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 111, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_UBTECH_DOMAIN_DOF != 32u || UWROSV2_UBTECH_DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (UWROSV2_UBTECH_WALKER_GAIT_STAND != INT32_C(0)) __builtin_trap();
    if (UWROSV2_UBTECH_WIRE_TYPE_COUNT != 1u || UWROSV2_UBTECH_OFFICIAL_RECORD_COUNT != 18u || UWROSV2_UBTECH_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_ubtech_has_official_record("__wros_nonexistent__") || uwrosv2_ubtech_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ubtech_has_official_record("grab_demo_msgs/GraspCandidate")) __builtin_trap();
    if (!uwrosv2_ubtech_has_route("/ubtech/read")) __builtin_trap();
    if (!uwrosv2_ubtech_has_native_method("WalkerSdk::Connect") || uwrosv2_ubtech_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ubtech_has_native_group("grab_demo_msgs")) __builtin_trap();
    /* Phase 2: Subsystem WalkerGaitLifecycleClient (walker_msgs::srv::TaskCall / GaitMode) -> WalkerGaitModeCmd */
    {
        uwrosv2_ubtech_walker_gait_lifecycle_client_t sub = uwrosv2_ubtech_walker_gait_lifecycle_client_init(&client);
        uwrosv2_ubtech_walker_gait_mode_cmd_t cmd = uwrosv2_ubtech_walker_gait_mode_cmd_sample();
        uwrosv2_ubtech_walker_gait_mode_cmd_t bad = cmd; bad.gait_mode_code = INT32_C(77);
        uwrosv2_ubtech_walker_gait_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ubtech_walker_gait_mode_cmd_validate(&bad) != 0 || uwrosv2_ubtech_walker_gait_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ubtech_walker_gait_lifecycle_client_switch_walker_gait_mode(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ubtech_walker_gait_mode_cmd_validate(&cmd) == 0 || uwrosv2_ubtech_walker_gait_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ubtech_walker_gait_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.gait_mode_code != cmd.gait_mode_code || dec.servo_power_bit != cmd.servo_power_bit || dec.walk_step_hz_x10 != cmd.walk_step_hz_x10 || dec.step_length_mm != cmd.step_length_mm || dec.watchdog_ms != cmd.watchdog_ms)) __builtin_trap();
        if (uwrosv2_ubtech_walker_gait_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ubtech_walker_gait_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ubtech_walker_gait_lifecycle_client_switch_walker_gait_mode(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem WalkerLimbMotionClient (walker_msgs::msg::JointCommand / MoveL) -> WalkerLimbJointCmd */
    {
        uwrosv2_ubtech_walker_limb_motion_client_t sub = uwrosv2_ubtech_walker_limb_motion_client_init(&client);
        uwrosv2_ubtech_walker_limb_joint_cmd_t cmd = uwrosv2_ubtech_walker_limb_joint_cmd_sample();
        uwrosv2_ubtech_walker_limb_joint_cmd_t bad = cmd; bad.limb_group_code = INT32_C(16);
        uwrosv2_ubtech_walker_limb_joint_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ubtech_walker_limb_joint_cmd_validate(&bad) != 0 || uwrosv2_ubtech_walker_limb_joint_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ubtech_walker_limb_motion_client_publish_limb_joint_target(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ubtech_walker_limb_joint_cmd_validate(&cmd) == 0 || uwrosv2_ubtech_walker_limb_joint_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ubtech_walker_limb_joint_cmd_decode(w24, sizeof w24, &dec) || (dec.limb_group_code != cmd.limb_group_code || dec.joint_index != cmd.joint_index || dec.pos_q_mrad != cmd.pos_q_mrad || dec.vel_dq_mrad_s != cmd.vel_dq_mrad_s || dec.stiffness_permille != cmd.stiffness_permille)) __builtin_trap();
        if (uwrosv2_ubtech_walker_limb_joint_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ubtech_walker_limb_joint_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ubtech_walker_limb_motion_client_publish_limb_joint_target(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem WalkerHandGraspClient (grab_demo_msgs::msg::GraspCandidate) -> WalkerHandGraspCmd */
    {
        uwrosv2_ubtech_walker_hand_grasp_client_t sub = uwrosv2_ubtech_walker_hand_grasp_client_init(&client);
        uwrosv2_ubtech_walker_hand_grasp_cmd_t cmd = uwrosv2_ubtech_walker_hand_grasp_cmd_sample();
        uwrosv2_ubtech_walker_hand_grasp_cmd_t bad = cmd; bad.hand_side_code = INT32_C(7);
        uwrosv2_ubtech_walker_hand_grasp_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ubtech_walker_hand_grasp_cmd_validate(&bad) != 0 || uwrosv2_ubtech_walker_hand_grasp_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ubtech_walker_hand_grasp_client_execute_grasp_candidate(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ubtech_walker_hand_grasp_cmd_validate(&cmd) == 0 || uwrosv2_ubtech_walker_hand_grasp_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ubtech_walker_hand_grasp_cmd_decode(w24, sizeof w24, &dec) || (dec.hand_side_code != cmd.hand_side_code || dec.candidate_score_permille != cmd.candidate_score_permille || dec.grasp_width_um != cmd.grasp_width_um || dec.grasp_force_mn != cmd.grasp_force_mn || dec.object_class_id != cmd.object_class_id)) __builtin_trap();
        if (uwrosv2_ubtech_walker_hand_grasp_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ubtech_walker_hand_grasp_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ubtech_walker_hand_grasp_client_execute_grasp_candidate(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem WalkerHumanoidTelemetryClient (grab_demo_msgs::msg::GraspCandidate / JointState) -> WalkerHumanoidTelemetry */
    {
        uwrosv2_ubtech_walker_humanoid_telemetry_client_t sub = uwrosv2_ubtech_walker_humanoid_telemetry_client_init(&client);
        uwrosv2_ubtech_walker_humanoid_telemetry_t cmd = uwrosv2_ubtech_walker_humanoid_telemetry_sample();
        uwrosv2_ubtech_walker_humanoid_telemetry_t bad = cmd; bad.gait_mode_code = INT32_C(99);
        uwrosv2_ubtech_walker_humanoid_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ubtech_walker_humanoid_telemetry_validate(&bad) != 0 || uwrosv2_ubtech_walker_humanoid_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ubtech_walker_humanoid_telemetry_client_decode_walker_telemetry(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ubtech_walker_humanoid_telemetry_validate(&cmd) == 0 || uwrosv2_ubtech_walker_humanoid_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ubtech_walker_humanoid_telemetry_decode(w24, sizeof w24, &dec) || (dec.gait_mode_code != cmd.gait_mode_code || dec.batt_soc_pct != cmd.batt_soc_pct || dec.joint_q_mrad != cmd.joint_q_mrad || dec.servo_temp_mc != cmd.servo_temp_mc || dec.grasp_contact_bit != cmd.grasp_contact_bit)) __builtin_trap();
        if (uwrosv2_ubtech_walker_humanoid_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ubtech_walker_humanoid_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ubtech_walker_humanoid_telemetry_client_decode_walker_telemetry(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_ubtech_walker_limb_joint_cmd_t b1 = uwrosv2_ubtech_walker_limb_joint_cmd_sample();
        uwrosv2_ubtech_walker_humanoid_telemetry_t b3 = uwrosv2_ubtech_walker_humanoid_telemetry_sample();
        if (uwrosv2_ubtech_walker_limb_joint_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ubtech_walker_humanoid_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ubtech_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_ubtech_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_ubtech_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_ubtech_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_ubtech_agp_page_t dp0, dp1;
        if (!uwrosv2_ubtech_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_ubtech_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_ubtech_walker_limb_joint_cmd_t d1; uwrosv2_ubtech_walker_humanoid_telemetry_t d3;
        if (!uwrosv2_ubtech_walker_limb_joint_cmd_decode(reasm, 24u, &d1) || !uwrosv2_ubtech_walker_humanoid_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.limb_group_code != b1.limb_group_code || d3.gait_mode_code != b3.gait_mode_code) __builtin_trap();
        if (uwrosv2_ubtech_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_ubtech_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_UBTECH_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_UBTECH_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_ubtech_mujoco_admit_target_mrad(500) || uwrosv2_ubtech_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_ubtech_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_ubtech_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_ubtech_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_ubtech_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_ubtech_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_ubtech_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
