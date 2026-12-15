/*
 * Complete ros2 C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ros2/robot.h>
#include <string.h>

static const uint8_t sample_frame[12] = {
    0x00, 0x01, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0x00, 0xa3, 0xe1, 0x11
};
static const uint8_t sample_be[12] = {
    0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0x11, 0xe1, 0xa3, 0x00
};
static const uint8_t ws_guest[8] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[12] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[11] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_ros2_observation_t expected = uwrosv2_ros2_observation_sample();
    uwrosv2_ros2_observation_t actual;
    if (!uwrosv2_ros2_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_ros2_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.sec != expected.sec) __builtin_trap();
    if (actual.nanosec != expected.nanosec) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_ros2_observation_t sample = uwrosv2_ros2_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_ros2_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_ros2_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_ros2_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_ros2_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_ros2_client_t client = uwrosv2_ros2_client_init(0u, UINT64_C(0));
    if (uwrosv2_ros2_client_version() != UWROSV2_ROS2_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_ros2_client_profile() != UWROSV2_ROS2_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[72];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_ros2_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 8u || memcmp(gbuf, ws_guest, 8) != 0) __builtin_trap();
    if (uwrosv2_ros2_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (uwrosv2_ros2_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_ROS2_DOMAIN_DOF != 8u || UWROSV2_ROS2_DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (UWROSV2_ROS2_ROS2_LC_UNCONFIGURED != INT32_C(1)) __builtin_trap();
    if (UWROSV2_ROS2_WIRE_TYPE_COUNT != 6u || UWROSV2_ROS2_OFFICIAL_RECORD_COUNT != 21u || UWROSV2_ROS2_ROUTE_COUNT != 17u) __builtin_trap();
    if (uwrosv2_ros2_has_official_record("__wros_nonexistent__") || uwrosv2_ros2_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ros2_has_official_record("builtin_interfaces/Duration")) __builtin_trap();
    if (!uwrosv2_ros2_has_route("/ros2/read")) __builtin_trap();
    if (!uwrosv2_ros2_has_native_method("rclcpp::Node::create_publisher") || uwrosv2_ros2_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ros2_has_native_group("rclcpp")) __builtin_trap();
    /* Phase 2: Subsystem Ros2LifecycleNodeClient (rclcpp_lifecycle::LifecycleNode::trigger_transition) -> Ros2LifecycleTransitionCmd */
    {
        uwrosv2_ros2_ros2_lifecycle_node_client_t sub = uwrosv2_ros2_ros2_lifecycle_node_client_init(&client);
        uwrosv2_ros2_ros2_lifecycle_transition_cmd_t cmd = uwrosv2_ros2_ros2_lifecycle_transition_cmd_sample();
        uwrosv2_ros2_ros2_lifecycle_transition_cmd_t bad = cmd; bad.transition_id = INT32_C(99);
        uwrosv2_ros2_ros2_lifecycle_transition_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros2_ros2_lifecycle_transition_cmd_validate(&bad) != 0 || uwrosv2_ros2_ros2_lifecycle_transition_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros2_ros2_lifecycle_node_client_trigger_lifecycle_transition(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros2_ros2_lifecycle_transition_cmd_validate(&cmd) == 0 || uwrosv2_ros2_ros2_lifecycle_transition_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros2_ros2_lifecycle_transition_cmd_decode(w24, sizeof w24, &dec) || (dec.transition_id != cmd.transition_id || dec.target_state_id != cmd.target_state_id || dec.intra_process_bit != cmd.intra_process_bit || dec.executor_threads != cmd.executor_threads || dec.liveliness_ms != cmd.liveliness_ms)) __builtin_trap();
        if (uwrosv2_ros2_ros2_lifecycle_transition_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros2_ros2_lifecycle_transition_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros2_ros2_lifecycle_node_client_trigger_lifecycle_transition(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem Ros2QosPublisherClient (rclcpp::Publisher::publish / rclcpp::QoS) -> Ros2QosPublishCmd */
    {
        uwrosv2_ros2_ros2_qos_publisher_client_t sub = uwrosv2_ros2_ros2_qos_publisher_client_init(&client);
        uwrosv2_ros2_ros2_qos_publish_cmd_t cmd = uwrosv2_ros2_ros2_qos_publish_cmd_sample();
        uwrosv2_ros2_ros2_qos_publish_cmd_t bad = cmd; bad.reliability_code = INT32_C(19);
        uwrosv2_ros2_ros2_qos_publish_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros2_ros2_qos_publish_cmd_validate(&bad) != 0 || uwrosv2_ros2_ros2_qos_publish_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros2_ros2_qos_publisher_client_publish_with_qos_profile(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros2_ros2_qos_publish_cmd_validate(&cmd) == 0 || uwrosv2_ros2_ros2_qos_publish_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros2_ros2_qos_publish_cmd_decode(w24, sizeof w24, &dec) || (dec.reliability_code != cmd.reliability_code || dec.durability_code != cmd.durability_code || dec.history_depth != cmd.history_depth || dec.deadline_ms != cmd.deadline_ms || dec.duration_sec != cmd.duration_sec)) __builtin_trap();
        if (uwrosv2_ros2_ros2_qos_publish_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros2_ros2_qos_publish_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros2_ros2_qos_publisher_client_publish_with_qos_profile(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem Ros2ActionServiceClient (rclcpp_action::Client::async_send_goal) -> Ros2ActionGoalCmd */
    {
        uwrosv2_ros2_ros2_action_service_client_t sub = uwrosv2_ros2_ros2_action_service_client_init(&client);
        uwrosv2_ros2_ros2_action_goal_cmd_t cmd = uwrosv2_ros2_ros2_action_goal_cmd_sample();
        uwrosv2_ros2_ros2_action_goal_cmd_t bad = cmd; bad.goal_op_code = INT32_C(28);
        uwrosv2_ros2_ros2_action_goal_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros2_ros2_action_goal_cmd_validate(&bad) != 0 || uwrosv2_ros2_ros2_action_goal_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros2_ros2_action_service_client_send_goal_or_cancel_action(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros2_ros2_action_goal_cmd_validate(&cmd) == 0 || uwrosv2_ros2_ros2_action_goal_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros2_ros2_action_goal_cmd_decode(w24, sizeof w24, &dec) || (dec.goal_op_code != cmd.goal_op_code || dec.uuid_tag_hi != cmd.uuid_tag_hi || dec.feedback_rate_hz != cmd.feedback_rate_hz || dec.timeout_ms != cmd.timeout_ms || dec.cancel_all_bit != cmd.cancel_all_bit)) __builtin_trap();
        if (uwrosv2_ros2_ros2_action_goal_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros2_ros2_action_goal_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros2_ros2_action_service_client_send_goal_or_cancel_action(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem Ros2ExecutorTelemetryClient (builtin_interfaces::msg::Duration / rclcpp::Executor) -> Ros2ExecutorTelemetry */
    {
        uwrosv2_ros2_ros2_executor_telemetry_client_t sub = uwrosv2_ros2_ros2_executor_telemetry_client_init(&client);
        uwrosv2_ros2_ros2_executor_telemetry_t cmd = uwrosv2_ros2_ros2_executor_telemetry_sample();
        uwrosv2_ros2_ros2_executor_telemetry_t bad = cmd; bad.lifecycle_state_id = INT32_C(77);
        uwrosv2_ros2_ros2_executor_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros2_ros2_executor_telemetry_validate(&bad) != 0 || uwrosv2_ros2_ros2_executor_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros2_ros2_executor_telemetry_client_read_duration_and_qos_metrics(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros2_ros2_executor_telemetry_validate(&cmd) == 0 || uwrosv2_ros2_ros2_executor_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros2_ros2_executor_telemetry_decode(w24, sizeof w24, &dec) || (dec.lifecycle_state_id != cmd.lifecycle_state_id || dec.dur_sec != cmd.dur_sec || dec.dur_subsec_us != cmd.dur_subsec_us || dec.qos_deadline_missed != cmd.qos_deadline_missed || dec.executor_jitter_us != cmd.executor_jitter_us)) __builtin_trap();
        if (uwrosv2_ros2_ros2_executor_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros2_ros2_executor_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros2_ros2_executor_telemetry_client_read_duration_and_qos_metrics(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_ros2_ros2_qos_publish_cmd_t b1 = uwrosv2_ros2_ros2_qos_publish_cmd_sample();
        uwrosv2_ros2_ros2_executor_telemetry_t b3 = uwrosv2_ros2_ros2_executor_telemetry_sample();
        if (uwrosv2_ros2_ros2_qos_publish_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ros2_ros2_executor_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ros2_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_ros2_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_ros2_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_ros2_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_ros2_agp_page_t dp0, dp1;
        if (!uwrosv2_ros2_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_ros2_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_ros2_ros2_qos_publish_cmd_t d1; uwrosv2_ros2_ros2_executor_telemetry_t d3;
        if (!uwrosv2_ros2_ros2_qos_publish_cmd_decode(reasm, 24u, &d1) || !uwrosv2_ros2_ros2_executor_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.reliability_code != b1.reliability_code || d3.lifecycle_state_id != b3.lifecycle_state_id) __builtin_trap();
        if (uwrosv2_ros2_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_ros2_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_ROS2_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_ROS2_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_ros2_mujoco_admit_target_mrad(500) || uwrosv2_ros2_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_ros2_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_ros2_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_ros2_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_ros2_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_ros2_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_ros2_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
