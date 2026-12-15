/* C++98+ ros2 interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/ros2/robot.h>
#include <uwrosv2/ros2/observation.hpp>

namespace uwrosv2 { namespace ros2 {

using ::u2ros_ros2_version;
using ::u2ros_ros2_profile;
using ::u2ros_ros2_encode;
using ::u2ros_ros2_decode;
using ::u2ros_ros2_feedback_submit;
using ::u2ros_ros2_feedback_take;
using ::u2ros_ros2_command_submit;
using ::u2ros_ros2_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_ROS2_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_ROS2_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_ROS2_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_ROS2_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_ROS2_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_ROS2_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_ROS2_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_ROS2_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_ROS2_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_ROS2_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_ROS2_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_ROS2_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_ROS2_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_ROS2_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_ros2_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_ros2_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_ros2_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_ros2_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_ros2_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ros2_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_ros2_agp_page_t raw_p;
        if (!uwrosv2_ros2_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_ros2_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_ros2_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_ros2_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_ros2_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ros2_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_ros2_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_ros2_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_ros2_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_ros2_client_version(); }
    inline uint32_t profile() const { return uwrosv2_ros2_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros2_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros2_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros2_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros2_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros2_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros2_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros2_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros2_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros2_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros2_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros2_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros2_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros2_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros2_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[15];
        size_t rlen = rec.encode(raw, sizeof raw);
        if (rlen == 0u) return 22u;
        return encode_wire(type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
    }
    inline bool decode_observation(const uint8_t *data, size_t size, ObservationRecord &out) const {
        return ObservationRecord::decode(data, size, out);
    }
    inline size_t encode_observation(const ObservationRecord &rec, uint8_t *out, size_t capacity) const {
        return rec.encode(out, capacity);
    }
};

static const size_t DOMAIN_DOF = UWROSV2_ROS2_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_ROS2_DOMAIN_CONTROL_HZ;
static const int32_t ROS2_LC_UNCONFIGURED = UWROSV2_ROS2_ROS2_LC_UNCONFIGURED;
static const int32_t ROS2_LC_INACTIVE = UWROSV2_ROS2_ROS2_LC_INACTIVE;
static const int32_t ROS2_LC_ACTIVE = UWROSV2_ROS2_ROS2_LC_ACTIVE;
static const int32_t ROS2_LC_FINALIZED = UWROSV2_ROS2_ROS2_LC_FINALIZED;
static const int32_t ROS2_QOS_SYSTEM_DEFAULT = UWROSV2_ROS2_ROS2_QOS_SYSTEM_DEFAULT;
static const int32_t ROS2_QOS_SENSOR_DATA = UWROSV2_ROS2_ROS2_QOS_SENSOR_DATA;
static const int32_t ROS2_QOS_RELIABLE = UWROSV2_ROS2_ROS2_QOS_RELIABLE;
static const int32_t ROS2_ACTION_EXECUTING = UWROSV2_ROS2_ROS2_ACTION_EXECUTING;

struct Ros2LifecycleTransitionCmd {
    static const int32_t MAGIC = INT32_C(1464999169);
    static const size_t WIRE_BYTES = 24u;
    int32_t transition_id;
    int32_t target_state_id;
    int32_t intra_process_bit;
    int32_t executor_threads;
    int32_t liveliness_ms;
    static inline Ros2LifecycleTransitionCmd sample() {
        Ros2LifecycleTransitionCmd v;
        v.transition_id = INT32_C(3);
        v.target_state_id = INT32_C(3);
        v.intra_process_bit = INT32_C(1);
        v.executor_threads = INT32_C(1);
        v.liveliness_ms = INT32_C(500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros2_ros2_lifecycle_transition_cmd_t raw;
        raw.transition_id = transition_id;
        raw.target_state_id = target_state_id;
        raw.intra_process_bit = intra_process_bit;
        raw.executor_threads = executor_threads;
        raw.liveliness_ms = liveliness_ms;
        return uwrosv2_ros2_ros2_lifecycle_transition_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros2_ros2_lifecycle_transition_cmd_t raw;
        raw.transition_id = transition_id;
        raw.target_state_id = target_state_id;
        raw.intra_process_bit = intra_process_bit;
        raw.executor_threads = executor_threads;
        raw.liveliness_ms = liveliness_ms;
        return uwrosv2_ros2_ros2_lifecycle_transition_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, Ros2LifecycleTransitionCmd &out) {
        uwrosv2_ros2_ros2_lifecycle_transition_cmd_t raw;
        if (!uwrosv2_ros2_ros2_lifecycle_transition_cmd_decode(data, len, &raw)) return false;
        out.transition_id = raw.transition_id;
        out.target_state_id = raw.target_state_id;
        out.intra_process_bit = raw.intra_process_bit;
        out.executor_threads = raw.executor_threads;
        out.liveliness_ms = raw.liveliness_ms;
        return true;
    }
};

struct Ros2QosPublishCmd {
    static const int32_t MAGIC = INT32_C(1464999170);
    static const size_t WIRE_BYTES = 24u;
    int32_t reliability_code;
    int32_t durability_code;
    int32_t history_depth;
    int32_t deadline_ms;
    int32_t duration_sec;
    static inline Ros2QosPublishCmd sample() {
        Ros2QosPublishCmd v;
        v.reliability_code = INT32_C(1);
        v.durability_code = INT32_C(1);
        v.history_depth = INT32_C(10);
        v.deadline_ms = INT32_C(20);
        v.duration_sec = INT32_C(2);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros2_ros2_qos_publish_cmd_t raw;
        raw.reliability_code = reliability_code;
        raw.durability_code = durability_code;
        raw.history_depth = history_depth;
        raw.deadline_ms = deadline_ms;
        raw.duration_sec = duration_sec;
        return uwrosv2_ros2_ros2_qos_publish_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros2_ros2_qos_publish_cmd_t raw;
        raw.reliability_code = reliability_code;
        raw.durability_code = durability_code;
        raw.history_depth = history_depth;
        raw.deadline_ms = deadline_ms;
        raw.duration_sec = duration_sec;
        return uwrosv2_ros2_ros2_qos_publish_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, Ros2QosPublishCmd &out) {
        uwrosv2_ros2_ros2_qos_publish_cmd_t raw;
        if (!uwrosv2_ros2_ros2_qos_publish_cmd_decode(data, len, &raw)) return false;
        out.reliability_code = raw.reliability_code;
        out.durability_code = raw.durability_code;
        out.history_depth = raw.history_depth;
        out.deadline_ms = raw.deadline_ms;
        out.duration_sec = raw.duration_sec;
        return true;
    }
};

struct Ros2ActionGoalCmd {
    static const int32_t MAGIC = INT32_C(1464999171);
    static const size_t WIRE_BYTES = 24u;
    int32_t goal_op_code;
    int32_t uuid_tag_hi;
    int32_t feedback_rate_hz;
    int32_t timeout_ms;
    int32_t cancel_all_bit;
    static inline Ros2ActionGoalCmd sample() {
        Ros2ActionGoalCmd v;
        v.goal_op_code = INT32_C(1);
        v.uuid_tag_hi = INT32_C(2048);
        v.feedback_rate_hz = INT32_C(50);
        v.timeout_ms = INT32_C(5000);
        v.cancel_all_bit = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros2_ros2_action_goal_cmd_t raw;
        raw.goal_op_code = goal_op_code;
        raw.uuid_tag_hi = uuid_tag_hi;
        raw.feedback_rate_hz = feedback_rate_hz;
        raw.timeout_ms = timeout_ms;
        raw.cancel_all_bit = cancel_all_bit;
        return uwrosv2_ros2_ros2_action_goal_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros2_ros2_action_goal_cmd_t raw;
        raw.goal_op_code = goal_op_code;
        raw.uuid_tag_hi = uuid_tag_hi;
        raw.feedback_rate_hz = feedback_rate_hz;
        raw.timeout_ms = timeout_ms;
        raw.cancel_all_bit = cancel_all_bit;
        return uwrosv2_ros2_ros2_action_goal_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, Ros2ActionGoalCmd &out) {
        uwrosv2_ros2_ros2_action_goal_cmd_t raw;
        if (!uwrosv2_ros2_ros2_action_goal_cmd_decode(data, len, &raw)) return false;
        out.goal_op_code = raw.goal_op_code;
        out.uuid_tag_hi = raw.uuid_tag_hi;
        out.feedback_rate_hz = raw.feedback_rate_hz;
        out.timeout_ms = raw.timeout_ms;
        out.cancel_all_bit = raw.cancel_all_bit;
        return true;
    }
};

struct Ros2ExecutorTelemetry {
    static const int32_t MAGIC = INT32_C(1464999172);
    static const size_t WIRE_BYTES = 24u;
    int32_t lifecycle_state_id;
    int32_t dur_sec;
    int32_t dur_subsec_us;
    int32_t qos_deadline_missed;
    int32_t executor_jitter_us;
    static inline Ros2ExecutorTelemetry sample() {
        Ros2ExecutorTelemetry v;
        v.lifecycle_state_id = INT32_C(3);
        v.dur_sec = INT32_C(4);
        v.dur_subsec_us = INT32_C(50000);
        v.qos_deadline_missed = INT32_C(0);
        v.executor_jitter_us = INT32_C(42);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros2_ros2_executor_telemetry_t raw;
        raw.lifecycle_state_id = lifecycle_state_id;
        raw.dur_sec = dur_sec;
        raw.dur_subsec_us = dur_subsec_us;
        raw.qos_deadline_missed = qos_deadline_missed;
        raw.executor_jitter_us = executor_jitter_us;
        return uwrosv2_ros2_ros2_executor_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros2_ros2_executor_telemetry_t raw;
        raw.lifecycle_state_id = lifecycle_state_id;
        raw.dur_sec = dur_sec;
        raw.dur_subsec_us = dur_subsec_us;
        raw.qos_deadline_missed = qos_deadline_missed;
        raw.executor_jitter_us = executor_jitter_us;
        return uwrosv2_ros2_ros2_executor_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, Ros2ExecutorTelemetry &out) {
        uwrosv2_ros2_ros2_executor_telemetry_t raw;
        if (!uwrosv2_ros2_ros2_executor_telemetry_decode(data, len, &raw)) return false;
        out.lifecycle_state_id = raw.lifecycle_state_id;
        out.dur_sec = raw.dur_sec;
        out.dur_subsec_us = raw.dur_subsec_us;
        out.qos_deadline_missed = raw.qos_deadline_missed;
        out.executor_jitter_us = raw.executor_jitter_us;
        return true;
    }
};

class Ros2LifecycleNodeClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit Ros2LifecycleNodeClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t trigger_lifecycle_transition(const Ros2LifecycleTransitionCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class Ros2QosPublisherClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit Ros2QosPublisherClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_with_qos_profile(const Ros2QosPublishCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class Ros2ActionServiceClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit Ros2ActionServiceClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_goal_or_cancel_action(const Ros2ActionGoalCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class Ros2ExecutorTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit Ros2ExecutorTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t read_duration_and_qos_metrics(const Ros2ExecutorTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_ROS2_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_ROS2_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_ROS2_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_ROS2_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_ROS2_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_ROS2_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_ROS2_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_ros2_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_ros2_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_ros2_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_ros2_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_ros2_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_ros2_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
