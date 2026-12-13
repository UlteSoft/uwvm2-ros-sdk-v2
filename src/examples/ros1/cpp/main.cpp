/*
 * Complete ros1 C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ros1/robot.hpp>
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

using uwrosv2::ros1::ObservationRecord;
using uwrosv2::ros1::DriverEnvelope;
using uwrosv2::ros1::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.data_sec != expected.raw.data_sec) __builtin_trap();
    if (actual.raw.data_nsec != expected.raw.data_nsec) __builtin_trap();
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
    if (client.version() != uwrosv2::ros1::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::ros1::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[72];
    uint8_t wbuf[72];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 8, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 8u || memcmp(gbuf, ws_guest, 8) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 8u || memcmp(wbuf, ws_wire, 8) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 7, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::ros1::DOMAIN_DOF != 8u || uwrosv2::ros1::DOMAIN_CONTROL_HZ != 200u) __builtin_trap();
    if (uwrosv2::ros1::ROS1_NODE_STOPPED != INT32_C(0)) __builtin_trap();
    if (uwrosv2::ros1::WIRE_TYPE_COUNT != 1u || uwrosv2::ros1::OFFICIAL_RECORD_COUNT != 20u || uwrosv2::ros1::ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2::ros1::has_official_record("__wros_nonexistent__") || uwrosv2::ros1::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::ros1::has_official_record("std_msgs/Time")) __builtin_trap();
    if (!uwrosv2::ros1::has_route("/ros1/read")) __builtin_trap();
    if (!uwrosv2::ros1::has_native_method("ros::init") || uwrosv2::ros1::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::ros1::has_native_group("roscpp")) __builtin_trap();
    {
        uwrosv2::ros1::Ros1NodeHandleClient sub(client);
        uwrosv2::ros1::Ros1NodeLifecycleCmd cmd = uwrosv2::ros1::Ros1NodeLifecycleCmd::sample();
        uwrosv2::ros1::Ros1NodeLifecycleCmd bad = cmd; bad.spin_mode_code = INT32_C(18);
        uwrosv2::ros1::Ros1NodeLifecycleCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.init_node_handle_and_rate(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros1::Ros1NodeLifecycleCmd::decode(w24, sizeof w24, dec) || (dec.spin_mode_code != cmd.spin_mode_code || dec.spin_rate_hz != cmd.spin_rate_hz || dec.tcp_nodelay_bit != cmd.tcp_nodelay_bit || dec.param_cache_kb != cmd.param_cache_kb || dec.master_poll_ms != cmd.master_poll_ms)) __builtin_trap();
        if (uwrosv2::ros1::Ros1NodeLifecycleCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros1::Ros1NodeLifecycleCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.init_node_handle_and_rate(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros1::Ros1TopicPublisherClient sub(client);
        uwrosv2::ros1::Ros1TopicPublishCmd cmd = uwrosv2::ros1::Ros1TopicPublishCmd::sample();
        uwrosv2::ros1::Ros1TopicPublishCmd bad = cmd; bad.queue_size_msgs = INT32_C(20000);
        uwrosv2::ros1::Ros1TopicPublishCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.publish_ros1_message(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros1::Ros1TopicPublishCmd::decode(w24, sizeof w24, dec) || (dec.queue_size_msgs != cmd.queue_size_msgs || dec.latch_flag_bit != cmd.latch_flag_bit || dec.header_seq_num != cmd.header_seq_num || dec.stamp_sec != cmd.stamp_sec || dec.stamp_subsec_us != cmd.stamp_subsec_us)) __builtin_trap();
        if (uwrosv2::ros1::Ros1TopicPublishCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros1::Ros1TopicPublishCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.publish_ros1_message(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros1::Ros1ServiceActionClient sub(client);
        uwrosv2::ros1::Ros1ServiceGoalCmd cmd = uwrosv2::ros1::Ros1ServiceGoalCmd::sample();
        uwrosv2::ros1::Ros1ServiceGoalCmd bad = cmd; bad.rpc_kind_code = INT32_C(25);
        uwrosv2::ros1::Ros1ServiceGoalCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.call_service_or_action_goal(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros1::Ros1ServiceGoalCmd::decode(w24, sizeof w24, dec) || (dec.rpc_kind_code != cmd.rpc_kind_code || dec.goal_id_num != cmd.goal_id_num || dec.wait_timeout_ms != cmd.wait_timeout_ms || dec.persistent_bit != cmd.persistent_bit || dec.preempt_req_bit != cmd.preempt_req_bit)) __builtin_trap();
        if (uwrosv2::ros1::Ros1ServiceGoalCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros1::Ros1ServiceGoalCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.call_service_or_action_goal(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros1::Ros1GraphTelemetryClient sub(client);
        uwrosv2::ros1::Ros1MasterGraphTelemetry cmd = uwrosv2::ros1::Ros1MasterGraphTelemetry::sample();
        uwrosv2::ros1::Ros1MasterGraphTelemetry bad = cmd; bad.node_state_code = INT32_C(77);
        uwrosv2::ros1::Ros1MasterGraphTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_ros1_time_and_stats(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros1::Ros1MasterGraphTelemetry::decode(w24, sizeof w24, dec) || (dec.node_state_code != cmd.node_state_code || dec.time_sec != cmd.time_sec || dec.time_subsec_us != cmd.time_subsec_us || dec.sub_count != cmd.sub_count || dec.dropped_msgs != cmd.dropped_msgs)) __builtin_trap();
        if (uwrosv2::ros1::Ros1MasterGraphTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros1::Ros1MasterGraphTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_ros1_time_and_stats(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::ros1::Ros1TopicPublishCmd b1 = uwrosv2::ros1::Ros1TopicPublishCmd::sample();
        uwrosv2::ros1::Ros1MasterGraphTelemetry b3 = uwrosv2::ros1::Ros1MasterGraphTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::ros1::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::ros1::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::ros1::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::ros1::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::ros1::AgpPage dp0, dp1;
        if (!uwrosv2::ros1::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::ros1::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::ros1::Ros1TopicPublishCmd d1; uwrosv2::ros1::Ros1MasterGraphTelemetry d3;
        if (!uwrosv2::ros1::Ros1TopicPublishCmd::decode(reasm, 24u, d1) || !uwrosv2::ros1::Ros1MasterGraphTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.queue_size_msgs != b1.queue_size_msgs || d3.node_state_code != b3.node_state_code) __builtin_trap();
        if (uwrosv2::ros1::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::ros1::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::ros1::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::ros1::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::ros1::mujoco_admit_target_mrad(500) || uwrosv2::ros1::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::ros1::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::ros1::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::ros1::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::ros1::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::ros1::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
