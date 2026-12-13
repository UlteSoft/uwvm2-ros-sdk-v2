/*
 * Complete ros C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ros/robot.hpp>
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

using uwrosv2::ros::ObservationRecord;
using uwrosv2::ros::DriverEnvelope;
using uwrosv2::ros::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.x != expected.raw.x) __builtin_trap();
    if (actual.raw.y != expected.raw.y) __builtin_trap();
    if (actual.raw.z != expected.raw.z) __builtin_trap();
    if (actual.raw.w != expected.raw.w) __builtin_trap();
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
    if (client.version() != uwrosv2::ros::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::ros::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[96];
    uint8_t wbuf[100];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 36, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 32u || memcmp(gbuf, ws_guest, 32) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 36u || memcmp(wbuf, ws_wire, 36) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 35, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::ros::DOMAIN_DOF != 8u || uwrosv2::ros::DOMAIN_CONTROL_HZ != 200u) __builtin_trap();
    if (uwrosv2::ros::ROS_BRIDGE_INACTIVE != INT32_C(0)) __builtin_trap();
    if (uwrosv2::ros::WIRE_TYPE_COUNT != 1u || uwrosv2::ros::OFFICIAL_RECORD_COUNT != 16u || uwrosv2::ros::ROUTE_COUNT != 6u) __builtin_trap();
    if (uwrosv2::ros::has_official_record("__wros_nonexistent__") || uwrosv2::ros::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::ros::has_official_record("geometry_msgs/Quaternion")) __builtin_trap();
    if (!uwrosv2::ros::has_route("/ros/read")) __builtin_trap();
    if (!uwrosv2::ros::has_native_method("BridgeFactory::create_bridge") || uwrosv2::ros::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::ros::has_native_group("geometry_msgs")) __builtin_trap();
    {
        uwrosv2::ros::RosBridgeLifecycleClient sub(client);
        uwrosv2::ros::RosBridgeRouteModeCmd cmd = uwrosv2::ros::RosBridgeRouteModeCmd::sample();
        uwrosv2::ros::RosBridgeRouteModeCmd bad = cmd; bad.bridge_dir_code = INT32_C(25);
        uwrosv2::ros::RosBridgeRouteModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.configure_bridge_direction(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros::RosBridgeRouteModeCmd::decode(w24, sizeof w24, dec) || (dec.bridge_dir_code != cmd.bridge_dir_code || dec.qos_reliability != cmd.qos_reliability || dec.latch_durability != cmd.latch_durability || dec.queue_depth != cmd.queue_depth || dec.bridge_channel_id != cmd.bridge_channel_id)) __builtin_trap();
        if (uwrosv2::ros::RosBridgeRouteModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros::RosBridgeRouteModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.configure_bridge_direction(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros::RosTf2TransformClient sub(client);
        uwrosv2::ros::RosTf2TransformFrameCmd cmd = uwrosv2::ros::RosTf2TransformFrameCmd::sample();
        uwrosv2::ros::RosTf2TransformFrameCmd bad = cmd; bad.tf_static_bit = INT32_C(9);
        uwrosv2::ros::RosTf2TransformFrameCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.broadcast_transform_quaternion(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros::RosTf2TransformFrameCmd::decode(w24, sizeof w24, dec) || (dec.tf_static_bit != cmd.tf_static_bit || dec.quat_x_milli != cmd.quat_x_milli || dec.quat_y_milli != cmd.quat_y_milli || dec.quat_z_milli != cmd.quat_z_milli || dec.quat_w_milli != cmd.quat_w_milli)) __builtin_trap();
        if (uwrosv2::ros::RosTf2TransformFrameCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros::RosTf2TransformFrameCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.broadcast_transform_quaternion(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros::RosRelayChannelClient sub(client);
        uwrosv2::ros::RosRelayTopicCmd cmd = uwrosv2::ros::RosRelayTopicCmd::sample();
        uwrosv2::ros::RosRelayTopicCmd bad = cmd; bad.topic_hash_mod = INT32_C(-5);
        uwrosv2::ros::RosRelayTopicCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.transcode_and_relay_topic(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros::RosRelayTopicCmd::decode(w24, sizeof w24, dec) || (dec.topic_hash_mod != cmd.topic_hash_mod || dec.payload_cap_bytes != cmd.payload_cap_bytes || dec.big_endian_bit != cmd.big_endian_bit || dec.rmw_wrap_bit != cmd.rmw_wrap_bit || dec.throttle_hz != cmd.throttle_hz)) __builtin_trap();
        if (uwrosv2::ros::RosRelayTopicCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros::RosRelayTopicCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.transcode_and_relay_topic(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros::RosBridgeTelemetryClient sub(client);
        uwrosv2::ros::RosBridgeTelemetry cmd = uwrosv2::ros::RosBridgeTelemetry::sample();
        uwrosv2::ros::RosBridgeTelemetry bad = cmd; bad.bridge_dir_code = INT32_C(44);
        uwrosv2::ros::RosBridgeTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_bridge_health(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros::RosBridgeTelemetry::decode(w24, sizeof w24, dec) || (dec.bridge_dir_code != cmd.bridge_dir_code || dec.tx_msg_count != cmd.tx_msg_count || dec.drop_count != cmd.drop_count || dec.transcode_lat_us != cmd.transcode_lat_us || dec.clock_skew_us != cmd.clock_skew_us)) __builtin_trap();
        if (uwrosv2::ros::RosBridgeTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros::RosBridgeTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_bridge_health(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::ros::RosTf2TransformFrameCmd b1 = uwrosv2::ros::RosTf2TransformFrameCmd::sample();
        uwrosv2::ros::RosBridgeTelemetry b3 = uwrosv2::ros::RosBridgeTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::ros::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::ros::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::ros::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::ros::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::ros::AgpPage dp0, dp1;
        if (!uwrosv2::ros::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::ros::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::ros::RosTf2TransformFrameCmd d1; uwrosv2::ros::RosBridgeTelemetry d3;
        if (!uwrosv2::ros::RosTf2TransformFrameCmd::decode(reasm, 24u, d1) || !uwrosv2::ros::RosBridgeTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.tf_static_bit != b1.tf_static_bit || d3.bridge_dir_code != b3.bridge_dir_code) __builtin_trap();
        if (uwrosv2::ros::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::ros::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::ros::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::ros::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::ros::mujoco_admit_target_mrad(500) || uwrosv2::ros::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::ros::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::ros::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::ros::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::ros::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::ros::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
