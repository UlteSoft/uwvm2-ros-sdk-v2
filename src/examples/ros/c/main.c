/*
 * Complete ros C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ros/robot.h>
#include <string.h>

static const uint8_t sample_frame[36] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0xbf, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xe0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xe0, 0x3f
};
static const uint8_t sample_be[36] = {
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_guest[32] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[36] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[35] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_ros_observation_t expected = uwrosv2_ros_observation_sample();
    uwrosv2_ros_observation_t actual;
    if (!uwrosv2_ros_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_ros_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.x != expected.x) __builtin_trap();
    if (actual.y != expected.y) __builtin_trap();
    if (actual.z != expected.z) __builtin_trap();
    if (actual.w != expected.w) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_ros_observation_t sample = uwrosv2_ros_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_ros_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_ros_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_ros_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_ros_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_ros_client_t client = uwrosv2_ros_client_init(0u, UINT64_C(0));
    if (uwrosv2_ros_client_version() != UWROSV2_ROS_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_ros_client_profile() != UWROSV2_ROS_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[96];
    uint8_t wbuf[100];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_ros_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 36, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 32u || memcmp(gbuf, ws_guest, 32) != 0) __builtin_trap();
    if (uwrosv2_ros_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 36u || memcmp(wbuf, ws_wire, 36) != 0) __builtin_trap();
    if (uwrosv2_ros_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 35, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_ROS_DOMAIN_DOF != 8u || UWROSV2_ROS_DOMAIN_CONTROL_HZ != 200u) __builtin_trap();
    if (UWROSV2_ROS_ROS_BRIDGE_INACTIVE != INT32_C(0)) __builtin_trap();
    if (UWROSV2_ROS_WIRE_TYPE_COUNT != 1u || UWROSV2_ROS_OFFICIAL_RECORD_COUNT != 16u || UWROSV2_ROS_ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2_ros_has_official_record("__wros_nonexistent__") || uwrosv2_ros_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ros_has_official_record("geometry_msgs/Quaternion")) __builtin_trap();
    if (!uwrosv2_ros_has_route("/ros/read")) __builtin_trap();
    if (!uwrosv2_ros_has_native_method("BridgeFactory::create_bridge") || uwrosv2_ros_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_ros_has_native_group("geometry_msgs")) __builtin_trap();
    /* Phase 2: Subsystem RosBridgeLifecycleClient (ros1_bridge::DynamicBridgeFactory) -> RosBridgeRouteModeCmd */
    {
        uwrosv2_ros_ros_bridge_lifecycle_client_t sub = uwrosv2_ros_ros_bridge_lifecycle_client_init(&client);
        uwrosv2_ros_ros_bridge_route_mode_cmd_t cmd = uwrosv2_ros_ros_bridge_route_mode_cmd_sample();
        uwrosv2_ros_ros_bridge_route_mode_cmd_t bad = cmd; bad.bridge_dir_code = INT32_C(25);
        uwrosv2_ros_ros_bridge_route_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros_ros_bridge_route_mode_cmd_validate(&bad) != 0 || uwrosv2_ros_ros_bridge_route_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_lifecycle_client_configure_bridge_direction(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_route_mode_cmd_validate(&cmd) == 0 || uwrosv2_ros_ros_bridge_route_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros_ros_bridge_route_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.bridge_dir_code != cmd.bridge_dir_code || dec.qos_reliability != cmd.qos_reliability || dec.latch_durability != cmd.latch_durability || dec.queue_depth != cmd.queue_depth || dec.bridge_channel_id != cmd.bridge_channel_id)) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_route_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros_ros_bridge_route_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_lifecycle_client_configure_bridge_direction(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem RosTf2TransformClient (tf2_ros::TransformBroadcaster / geometry_msgs::Quaternion) -> RosTf2TransformFrameCmd */
    {
        uwrosv2_ros_ros_tf2_transform_client_t sub = uwrosv2_ros_ros_tf2_transform_client_init(&client);
        uwrosv2_ros_ros_tf2_transform_frame_cmd_t cmd = uwrosv2_ros_ros_tf2_transform_frame_cmd_sample();
        uwrosv2_ros_ros_tf2_transform_frame_cmd_t bad = cmd; bad.tf_static_bit = INT32_C(9);
        uwrosv2_ros_ros_tf2_transform_frame_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros_ros_tf2_transform_frame_cmd_validate(&bad) != 0 || uwrosv2_ros_ros_tf2_transform_frame_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros_ros_tf2_transform_client_broadcast_transform_quaternion(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros_ros_tf2_transform_frame_cmd_validate(&cmd) == 0 || uwrosv2_ros_ros_tf2_transform_frame_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros_ros_tf2_transform_frame_cmd_decode(w24, sizeof w24, &dec) || (dec.tf_static_bit != cmd.tf_static_bit || dec.quat_x_milli != cmd.quat_x_milli || dec.quat_y_milli != cmd.quat_y_milli || dec.quat_z_milli != cmd.quat_z_milli || dec.quat_w_milli != cmd.quat_w_milli)) __builtin_trap();
        if (uwrosv2_ros_ros_tf2_transform_frame_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros_ros_tf2_transform_frame_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros_ros_tf2_transform_client_broadcast_transform_quaternion(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem RosRelayChannelClient (topic_tools::Relay / ros1_bridge::Convert) -> RosRelayTopicCmd */
    {
        uwrosv2_ros_ros_relay_channel_client_t sub = uwrosv2_ros_ros_relay_channel_client_init(&client);
        uwrosv2_ros_ros_relay_topic_cmd_t cmd = uwrosv2_ros_ros_relay_topic_cmd_sample();
        uwrosv2_ros_ros_relay_topic_cmd_t bad = cmd; bad.topic_hash_mod = INT32_C(-5);
        uwrosv2_ros_ros_relay_topic_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros_ros_relay_topic_cmd_validate(&bad) != 0 || uwrosv2_ros_ros_relay_topic_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros_ros_relay_channel_client_transcode_and_relay_topic(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros_ros_relay_topic_cmd_validate(&cmd) == 0 || uwrosv2_ros_ros_relay_topic_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros_ros_relay_topic_cmd_decode(w24, sizeof w24, &dec) || (dec.topic_hash_mod != cmd.topic_hash_mod || dec.payload_cap_bytes != cmd.payload_cap_bytes || dec.big_endian_bit != cmd.big_endian_bit || dec.rmw_wrap_bit != cmd.rmw_wrap_bit || dec.throttle_hz != cmd.throttle_hz)) __builtin_trap();
        if (uwrosv2_ros_ros_relay_topic_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros_ros_relay_topic_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros_ros_relay_channel_client_transcode_and_relay_topic(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem RosBridgeTelemetryClient (tf2_msgs::TFMessage / BridgeMetrics) -> RosBridgeTelemetry */
    {
        uwrosv2_ros_ros_bridge_telemetry_client_t sub = uwrosv2_ros_ros_bridge_telemetry_client_init(&client);
        uwrosv2_ros_ros_bridge_telemetry_t cmd = uwrosv2_ros_ros_bridge_telemetry_sample();
        uwrosv2_ros_ros_bridge_telemetry_t bad = cmd; bad.bridge_dir_code = INT32_C(44);
        uwrosv2_ros_ros_bridge_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_ros_ros_bridge_telemetry_validate(&bad) != 0 || uwrosv2_ros_ros_bridge_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_telemetry_client_decode_bridge_health(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_telemetry_validate(&cmd) == 0 || uwrosv2_ros_ros_bridge_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_ros_ros_bridge_telemetry_decode(w24, sizeof w24, &dec) || (dec.bridge_dir_code != cmd.bridge_dir_code || dec.tx_msg_count != cmd.tx_msg_count || dec.drop_count != cmd.drop_count || dec.transcode_lat_us != cmd.transcode_lat_us || dec.clock_skew_us != cmd.clock_skew_us)) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_ros_ros_bridge_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_telemetry_client_decode_bridge_health(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_ros_ros_tf2_transform_frame_cmd_t b1 = uwrosv2_ros_ros_tf2_transform_frame_cmd_sample();
        uwrosv2_ros_ros_bridge_telemetry_t b3 = uwrosv2_ros_ros_bridge_telemetry_sample();
        if (uwrosv2_ros_ros_tf2_transform_frame_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ros_ros_bridge_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_ros_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_ros_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_ros_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_ros_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_ros_agp_page_t dp0, dp1;
        if (!uwrosv2_ros_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_ros_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_ros_ros_tf2_transform_frame_cmd_t d1; uwrosv2_ros_ros_bridge_telemetry_t d3;
        if (!uwrosv2_ros_ros_tf2_transform_frame_cmd_decode(reasm, 24u, &d1) || !uwrosv2_ros_ros_bridge_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.tf_static_bit != b1.tf_static_bit || d3.bridge_dir_code != b3.bridge_dir_code) __builtin_trap();
        if (uwrosv2_ros_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_ros_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_ROS_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_ROS_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_ros_mujoco_admit_target_mrad(500) || uwrosv2_ros_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_ros_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_ros_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_ros_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_ros_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_ros_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_ros_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
