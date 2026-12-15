/*
 * Complete ros2 C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/ros2/robot.hpp>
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

using uwrosv2::ros2::ObservationRecord;
using uwrosv2::ros2::DriverEnvelope;
using uwrosv2::ros2::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.sec != expected.raw.sec) __builtin_trap();
    if (actual.raw.nanosec != expected.raw.nanosec) __builtin_trap();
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
    if (client.version() != uwrosv2::ros2::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::ros2::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[72];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 8u || memcmp(gbuf, ws_guest, 8) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::ros2::DOMAIN_DOF != 8u || uwrosv2::ros2::DOMAIN_CONTROL_HZ != 500u) __builtin_trap();
    if (uwrosv2::ros2::ROS2_LC_UNCONFIGURED != INT32_C(1)) __builtin_trap();
    if (uwrosv2::ros2::WIRE_TYPE_COUNT != 6u || uwrosv2::ros2::OFFICIAL_RECORD_COUNT != 21u || uwrosv2::ros2::ROUTE_COUNT != 17u) __builtin_trap();
    if (uwrosv2::ros2::has_official_record("__wros_nonexistent__") || uwrosv2::ros2::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::ros2::has_official_record("builtin_interfaces/Duration")) __builtin_trap();
    if (!uwrosv2::ros2::has_route("/ros2/read")) __builtin_trap();
    if (!uwrosv2::ros2::has_native_method("rclcpp::Node::create_publisher") || uwrosv2::ros2::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::ros2::has_native_group("rclcpp")) __builtin_trap();
    {
        uwrosv2::ros2::Ros2LifecycleNodeClient sub(client);
        uwrosv2::ros2::Ros2LifecycleTransitionCmd cmd = uwrosv2::ros2::Ros2LifecycleTransitionCmd::sample();
        uwrosv2::ros2::Ros2LifecycleTransitionCmd bad = cmd; bad.transition_id = INT32_C(99);
        uwrosv2::ros2::Ros2LifecycleTransitionCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.trigger_lifecycle_transition(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros2::Ros2LifecycleTransitionCmd::decode(w24, sizeof w24, dec) || (dec.transition_id != cmd.transition_id || dec.target_state_id != cmd.target_state_id || dec.intra_process_bit != cmd.intra_process_bit || dec.executor_threads != cmd.executor_threads || dec.liveliness_ms != cmd.liveliness_ms)) __builtin_trap();
        if (uwrosv2::ros2::Ros2LifecycleTransitionCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros2::Ros2LifecycleTransitionCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.trigger_lifecycle_transition(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros2::Ros2QosPublisherClient sub(client);
        uwrosv2::ros2::Ros2QosPublishCmd cmd = uwrosv2::ros2::Ros2QosPublishCmd::sample();
        uwrosv2::ros2::Ros2QosPublishCmd bad = cmd; bad.reliability_code = INT32_C(19);
        uwrosv2::ros2::Ros2QosPublishCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.publish_with_qos_profile(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros2::Ros2QosPublishCmd::decode(w24, sizeof w24, dec) || (dec.reliability_code != cmd.reliability_code || dec.durability_code != cmd.durability_code || dec.history_depth != cmd.history_depth || dec.deadline_ms != cmd.deadline_ms || dec.duration_sec != cmd.duration_sec)) __builtin_trap();
        if (uwrosv2::ros2::Ros2QosPublishCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros2::Ros2QosPublishCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.publish_with_qos_profile(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros2::Ros2ActionServiceClient sub(client);
        uwrosv2::ros2::Ros2ActionGoalCmd cmd = uwrosv2::ros2::Ros2ActionGoalCmd::sample();
        uwrosv2::ros2::Ros2ActionGoalCmd bad = cmd; bad.goal_op_code = INT32_C(28);
        uwrosv2::ros2::Ros2ActionGoalCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.send_goal_or_cancel_action(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros2::Ros2ActionGoalCmd::decode(w24, sizeof w24, dec) || (dec.goal_op_code != cmd.goal_op_code || dec.uuid_tag_hi != cmd.uuid_tag_hi || dec.feedback_rate_hz != cmd.feedback_rate_hz || dec.timeout_ms != cmd.timeout_ms || dec.cancel_all_bit != cmd.cancel_all_bit)) __builtin_trap();
        if (uwrosv2::ros2::Ros2ActionGoalCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros2::Ros2ActionGoalCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.send_goal_or_cancel_action(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::ros2::Ros2ExecutorTelemetryClient sub(client);
        uwrosv2::ros2::Ros2ExecutorTelemetry cmd = uwrosv2::ros2::Ros2ExecutorTelemetry::sample();
        uwrosv2::ros2::Ros2ExecutorTelemetry bad = cmd; bad.lifecycle_state_id = INT32_C(77);
        uwrosv2::ros2::Ros2ExecutorTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.read_duration_and_qos_metrics(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::ros2::Ros2ExecutorTelemetry::decode(w24, sizeof w24, dec) || (dec.lifecycle_state_id != cmd.lifecycle_state_id || dec.dur_sec != cmd.dur_sec || dec.dur_subsec_us != cmd.dur_subsec_us || dec.qos_deadline_missed != cmd.qos_deadline_missed || dec.executor_jitter_us != cmd.executor_jitter_us)) __builtin_trap();
        if (uwrosv2::ros2::Ros2ExecutorTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::ros2::Ros2ExecutorTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.read_duration_and_qos_metrics(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::ros2::Ros2QosPublishCmd b1 = uwrosv2::ros2::Ros2QosPublishCmd::sample();
        uwrosv2::ros2::Ros2ExecutorTelemetry b3 = uwrosv2::ros2::Ros2ExecutorTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::ros2::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::ros2::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::ros2::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::ros2::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::ros2::AgpPage dp0, dp1;
        if (!uwrosv2::ros2::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::ros2::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::ros2::Ros2QosPublishCmd d1; uwrosv2::ros2::Ros2ExecutorTelemetry d3;
        if (!uwrosv2::ros2::Ros2QosPublishCmd::decode(reasm, 24u, d1) || !uwrosv2::ros2::Ros2ExecutorTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.reliability_code != b1.reliability_code || d3.lifecycle_state_id != b3.lifecycle_state_id) __builtin_trap();
        if (uwrosv2::ros2::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::ros2::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::ros2::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::ros2::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::ros2::mujoco_admit_target_mrad(500) || uwrosv2::ros2::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::ros2::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::ros2::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::ros2::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::ros2::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::ros2::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
