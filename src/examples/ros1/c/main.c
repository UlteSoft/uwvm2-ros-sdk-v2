/*
 * Complete ros1 C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ros1/robot.h>
#include <string.h>

static const uint8_t sample_frame[8] = {
    0x2d, 0x01, 0x00, 0x00, 0x80, 0x17, 0xb4, 0x2c
};
static const uint8_t ws_guest[8] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[8] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[7] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_ros1_observation_t expected = uwrosv2_ros1_observation_sample();
    uwrosv2_ros1_observation_t actual;
    if (!uwrosv2_ros1_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_ros1_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.data_sec != expected.data_sec) __builtin_trap();
    if (actual.data_nsec != expected.data_nsec) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    uwrosv2_ros1_observation_t sample = uwrosv2_ros1_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_ros1_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_ros1_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_ros1_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_ros1_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_ros1_client_t client = uwrosv2_ros1_client_init(0u, UINT64_C(0));
    if (uwrosv2_ros1_client_version() != UWROSV2_ROS1_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_ros1_client_profile() != UWROSV2_ROS1_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[72];
    uint8_t wbuf[72];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_ros1_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 8, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 8u || memcmp(gbuf, ws_guest, 8) != 0) __builtin_trap();
    if (uwrosv2_ros1_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 8u || memcmp(wbuf, ws_wire, 8) != 0) __builtin_trap();
    if (uwrosv2_ros1_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 7, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_ROS1_DOMAIN_DOF != 8u || UWROSV2_ROS1_DOMAIN_CONTROL_HZ != 200u) __builtin_trap();
    if (UWROSV2_ROS1_ROS1_NODE_STOPPED != INT32_C(0)) __builtin_trap();
    if (UWROSV2_ROS1_WIRE_TYPE_COUNT != 1u || UWROSV2_ROS1_OFFICIAL_RECORD_COUNT != 20u || UWROSV2_ROS1_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_ros1_has_official_record("__wros_nonexistent__") || uwrosv2_ros1_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ros1_has_official_record("std_msgs/Time")) __builtin_trap();
    if (!uwrosv2_ros1_has_route("/ros1/read")) __builtin_trap();
    if (!uwrosv2_ros1_has_native_method("ros::init") || uwrosv2_ros1_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ros1_has_native_group("roscpp")) __builtin_trap();
    /* Phase 2: Subsystem Ros1NodeHandleClient (ros::NodeHandle / ros::Rate) -> Ros1NodeLifecycleCmd */
    {
        uwrosv2_ros1_ros1_node_handle_client_t sub = uwrosv2_ros1_ros1_node_handle_client_init(&client);
        uwrosv2_ros1_ros1_node_lifecycle_cmd_t cmd = uwrosv2_ros1_ros1_node_lifecycle_cmd_sample();
        uwrosv2_ros1_ros1_node_lifecycle_cmd_t bad = cmd; bad.spin_mode_code = INT32_C(18);
        uwrosv2_ros1_ros1_node_lifecycle_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros1_ros1_node_lifecycle_cmd_validate(&bad) != 0 || uwrosv2_ros1_ros1_node_lifecycle_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros1_ros1_node_handle_client_init_node_handle_and_rate(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros1_ros1_node_lifecycle_cmd_validate(&cmd) == 0 || uwrosv2_ros1_ros1_node_lifecycle_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros1_ros1_node_lifecycle_cmd_decode(w24, sizeof w24, &dec) || (dec.spin_mode_code != cmd.spin_mode_code || dec.spin_rate_hz != cmd.spin_rate_hz || dec.tcp_nodelay_bit != cmd.tcp_nodelay_bit || dec.param_cache_kb != cmd.param_cache_kb || dec.master_poll_ms != cmd.master_poll_ms)) __builtin_trap();
        if (uwrosv2_ros1_ros1_node_lifecycle_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros1_ros1_node_lifecycle_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros1_ros1_node_handle_client_init_node_handle_and_rate(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem Ros1TopicPublisherClient (ros::Publisher::publish) -> Ros1TopicPublishCmd */
    {
        uwrosv2_ros1_ros1_topic_publisher_client_t sub = uwrosv2_ros1_ros1_topic_publisher_client_init(&client);
        uwrosv2_ros1_ros1_topic_publish_cmd_t cmd = uwrosv2_ros1_ros1_topic_publish_cmd_sample();
        uwrosv2_ros1_ros1_topic_publish_cmd_t bad = cmd; bad.queue_size_msgs = INT32_C(20000);
        uwrosv2_ros1_ros1_topic_publish_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros1_ros1_topic_publish_cmd_validate(&bad) != 0 || uwrosv2_ros1_ros1_topic_publish_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros1_ros1_topic_publisher_client_publish_ros1_message(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros1_ros1_topic_publish_cmd_validate(&cmd) == 0 || uwrosv2_ros1_ros1_topic_publish_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros1_ros1_topic_publish_cmd_decode(w24, sizeof w24, &dec) || (dec.queue_size_msgs != cmd.queue_size_msgs || dec.latch_flag_bit != cmd.latch_flag_bit || dec.header_seq_num != cmd.header_seq_num || dec.stamp_sec != cmd.stamp_sec || dec.stamp_subsec_us != cmd.stamp_subsec_us)) __builtin_trap();
        if (uwrosv2_ros1_ros1_topic_publish_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros1_ros1_topic_publish_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros1_ros1_topic_publisher_client_publish_ros1_message(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem Ros1ServiceActionClient (ros::ServiceClient::call / actionlib::SimpleActionClient) -> Ros1ServiceGoalCmd */
    {
        uwrosv2_ros1_ros1_service_action_client_t sub = uwrosv2_ros1_ros1_service_action_client_init(&client);
        uwrosv2_ros1_ros1_service_goal_cmd_t cmd = uwrosv2_ros1_ros1_service_goal_cmd_sample();
        uwrosv2_ros1_ros1_service_goal_cmd_t bad = cmd; bad.rpc_kind_code = INT32_C(25);
        uwrosv2_ros1_ros1_service_goal_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros1_ros1_service_goal_cmd_validate(&bad) != 0 || uwrosv2_ros1_ros1_service_goal_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros1_ros1_service_action_client_call_service_or_action_goal(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros1_ros1_service_goal_cmd_validate(&cmd) == 0 || uwrosv2_ros1_ros1_service_goal_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros1_ros1_service_goal_cmd_decode(w24, sizeof w24, &dec) || (dec.rpc_kind_code != cmd.rpc_kind_code || dec.goal_id_num != cmd.goal_id_num || dec.wait_timeout_ms != cmd.wait_timeout_ms || dec.persistent_bit != cmd.persistent_bit || dec.preempt_req_bit != cmd.preempt_req_bit)) __builtin_trap();
        if (uwrosv2_ros1_ros1_service_goal_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros1_ros1_service_goal_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros1_ros1_service_action_client_call_service_or_action_goal(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem Ros1GraphTelemetryClient (std_msgs/Time / ros::master) -> Ros1MasterGraphTelemetry */
    {
        uwrosv2_ros1_ros1_graph_telemetry_client_t sub = uwrosv2_ros1_ros1_graph_telemetry_client_init(&client);
        uwrosv2_ros1_ros1_master_graph_telemetry_t cmd = uwrosv2_ros1_ros1_master_graph_telemetry_sample();
        uwrosv2_ros1_ros1_master_graph_telemetry_t bad = cmd; bad.node_state_code = INT32_C(77);
        uwrosv2_ros1_ros1_master_graph_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros1_ros1_master_graph_telemetry_validate(&bad) != 0 || uwrosv2_ros1_ros1_master_graph_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros1_ros1_graph_telemetry_client_decode_ros1_time_and_stats(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros1_ros1_master_graph_telemetry_validate(&cmd) == 0 || uwrosv2_ros1_ros1_master_graph_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros1_ros1_master_graph_telemetry_decode(w24, sizeof w24, &dec) || (dec.node_state_code != cmd.node_state_code || dec.time_sec != cmd.time_sec || dec.time_subsec_us != cmd.time_subsec_us || dec.sub_count != cmd.sub_count || dec.dropped_msgs != cmd.dropped_msgs)) __builtin_trap();
        if (uwrosv2_ros1_ros1_master_graph_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros1_ros1_master_graph_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros1_ros1_graph_telemetry_client_decode_ros1_time_and_stats(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_ros1_ros1_topic_publish_cmd_t b1 = uwrosv2_ros1_ros1_topic_publish_cmd_sample();
        uwrosv2_ros1_ros1_master_graph_telemetry_t b3 = uwrosv2_ros1_ros1_master_graph_telemetry_sample();
        if (uwrosv2_ros1_ros1_topic_publish_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ros1_ros1_master_graph_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ros1_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_ros1_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_ros1_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_ros1_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_ros1_agp_page_t dp0, dp1;
        if (!uwrosv2_ros1_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_ros1_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_ros1_ros1_topic_publish_cmd_t d1; uwrosv2_ros1_ros1_master_graph_telemetry_t d3;
        if (!uwrosv2_ros1_ros1_topic_publish_cmd_decode(reasm, 24u, &d1) || !uwrosv2_ros1_ros1_master_graph_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.queue_size_msgs != b1.queue_size_msgs || d3.node_state_code != b3.node_state_code) __builtin_trap();
        if (uwrosv2_ros1_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_ros1_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_ROS1_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_ROS1_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_ros1_mujoco_admit_target_mrad(500) || uwrosv2_ros1_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_ros1_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_ros1_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_ros1_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_ros1_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_ros1_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_ros1_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
