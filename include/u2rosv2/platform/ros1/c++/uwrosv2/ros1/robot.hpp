/* C++98+ ros1 interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/ros1/robot.h>
#include <uwrosv2/ros1/observation.hpp>

namespace uwrosv2 { namespace ros1 {

using ::u2ros_ros1_version;
using ::u2ros_ros1_profile;
using ::u2ros_ros1_encode;
using ::u2ros_ros1_decode;
using ::u2ros_ros1_feedback_submit;
using ::u2ros_ros1_feedback_take;
using ::u2ros_ros1_command_submit;
using ::u2ros_ros1_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_ROS1_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_ROS1_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_ROS1_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_ROS1_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_ROS1_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_ROS1_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_ROS1_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_ROS1_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_ROS1_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_ROS1_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_ROS1_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_ROS1_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_ROS1_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_ROS1_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_ros1_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_ros1_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_ros1_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_ros1_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_ros1_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ros1_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_ros1_agp_page_t raw_p;
        if (!uwrosv2_ros1_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_ros1_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_ros1_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_ros1_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_ros1_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ros1_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_ros1_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_ros1_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_ros1_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_ros1_client_version(); }
    inline uint32_t profile() const { return uwrosv2_ros1_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros1_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros1_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros1_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros1_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros1_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros1_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros1_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros1_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros1_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros1_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros1_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros1_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros1_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros1_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[8];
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

static const size_t DOMAIN_DOF = UWROSV2_ROS1_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_ROS1_DOMAIN_CONTROL_HZ;
static const int32_t ROS1_NODE_STOPPED = UWROSV2_ROS1_ROS1_NODE_STOPPED;
static const int32_t ROS1_NODE_SPINNING = UWROSV2_ROS1_ROS1_NODE_SPINNING;
static const int32_t ROS1_TCP_NODELAY = UWROSV2_ROS1_ROS1_TCP_NODELAY;
static const int32_t ROS1_LATCH_TRUE = UWROSV2_ROS1_ROS1_LATCH_TRUE;
static const int32_t ROS1_GOAL_PENDING = UWROSV2_ROS1_ROS1_GOAL_PENDING;
static const int32_t ROS1_GOAL_ACTIVE = UWROSV2_ROS1_ROS1_GOAL_ACTIVE;
static const int32_t ROS1_GOAL_SUCCEEDED = UWROSV2_ROS1_ROS1_GOAL_SUCCEEDED;
static const int32_t ROS1_PARAM_FOUND = UWROSV2_ROS1_ROS1_PARAM_FOUND;

struct Ros1NodeLifecycleCmd {
    static const int32_t MAGIC = INT32_C(1464998913);
    static const size_t WIRE_BYTES = 24u;
    int32_t spin_mode_code;
    int32_t spin_rate_hz;
    int32_t tcp_nodelay_bit;
    int32_t param_cache_kb;
    int32_t master_poll_ms;
    static inline Ros1NodeLifecycleCmd sample() {
        Ros1NodeLifecycleCmd v;
        v.spin_mode_code = INT32_C(1);
        v.spin_rate_hz = INT32_C(100);
        v.tcp_nodelay_bit = INT32_C(1);
        v.param_cache_kb = INT32_C(64);
        v.master_poll_ms = INT32_C(500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros1_ros1_node_lifecycle_cmd_t raw;
        raw.spin_mode_code = spin_mode_code;
        raw.spin_rate_hz = spin_rate_hz;
        raw.tcp_nodelay_bit = tcp_nodelay_bit;
        raw.param_cache_kb = param_cache_kb;
        raw.master_poll_ms = master_poll_ms;
        return uwrosv2_ros1_ros1_node_lifecycle_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros1_ros1_node_lifecycle_cmd_t raw;
        raw.spin_mode_code = spin_mode_code;
        raw.spin_rate_hz = spin_rate_hz;
        raw.tcp_nodelay_bit = tcp_nodelay_bit;
        raw.param_cache_kb = param_cache_kb;
        raw.master_poll_ms = master_poll_ms;
        return uwrosv2_ros1_ros1_node_lifecycle_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, Ros1NodeLifecycleCmd &out) {
        uwrosv2_ros1_ros1_node_lifecycle_cmd_t raw;
        if (!uwrosv2_ros1_ros1_node_lifecycle_cmd_decode(data, len, &raw)) return false;
        out.spin_mode_code = raw.spin_mode_code;
        out.spin_rate_hz = raw.spin_rate_hz;
        out.tcp_nodelay_bit = raw.tcp_nodelay_bit;
        out.param_cache_kb = raw.param_cache_kb;
        out.master_poll_ms = raw.master_poll_ms;
        return true;
    }
};

struct Ros1TopicPublishCmd {
    static const int32_t MAGIC = INT32_C(1464998914);
    static const size_t WIRE_BYTES = 24u;
    int32_t queue_size_msgs;
    int32_t latch_flag_bit;
    int32_t header_seq_num;
    int32_t stamp_sec;
    int32_t stamp_subsec_us;
    static inline Ros1TopicPublishCmd sample() {
        Ros1TopicPublishCmd v;
        v.queue_size_msgs = INT32_C(10);
        v.latch_flag_bit = INT32_C(0);
        v.header_seq_num = INT32_C(42);
        v.stamp_sec = INT32_C(1700000);
        v.stamp_subsec_us = INT32_C(25000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros1_ros1_topic_publish_cmd_t raw;
        raw.queue_size_msgs = queue_size_msgs;
        raw.latch_flag_bit = latch_flag_bit;
        raw.header_seq_num = header_seq_num;
        raw.stamp_sec = stamp_sec;
        raw.stamp_subsec_us = stamp_subsec_us;
        return uwrosv2_ros1_ros1_topic_publish_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros1_ros1_topic_publish_cmd_t raw;
        raw.queue_size_msgs = queue_size_msgs;
        raw.latch_flag_bit = latch_flag_bit;
        raw.header_seq_num = header_seq_num;
        raw.stamp_sec = stamp_sec;
        raw.stamp_subsec_us = stamp_subsec_us;
        return uwrosv2_ros1_ros1_topic_publish_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, Ros1TopicPublishCmd &out) {
        uwrosv2_ros1_ros1_topic_publish_cmd_t raw;
        if (!uwrosv2_ros1_ros1_topic_publish_cmd_decode(data, len, &raw)) return false;
        out.queue_size_msgs = raw.queue_size_msgs;
        out.latch_flag_bit = raw.latch_flag_bit;
        out.header_seq_num = raw.header_seq_num;
        out.stamp_sec = raw.stamp_sec;
        out.stamp_subsec_us = raw.stamp_subsec_us;
        return true;
    }
};

struct Ros1ServiceGoalCmd {
    static const int32_t MAGIC = INT32_C(1464998915);
    static const size_t WIRE_BYTES = 24u;
    int32_t rpc_kind_code;
    int32_t goal_id_num;
    int32_t wait_timeout_ms;
    int32_t persistent_bit;
    int32_t preempt_req_bit;
    static inline Ros1ServiceGoalCmd sample() {
        Ros1ServiceGoalCmd v;
        v.rpc_kind_code = INT32_C(1);
        v.goal_id_num = INT32_C(77);
        v.wait_timeout_ms = INT32_C(2000);
        v.persistent_bit = INT32_C(1);
        v.preempt_req_bit = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros1_ros1_service_goal_cmd_t raw;
        raw.rpc_kind_code = rpc_kind_code;
        raw.goal_id_num = goal_id_num;
        raw.wait_timeout_ms = wait_timeout_ms;
        raw.persistent_bit = persistent_bit;
        raw.preempt_req_bit = preempt_req_bit;
        return uwrosv2_ros1_ros1_service_goal_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros1_ros1_service_goal_cmd_t raw;
        raw.rpc_kind_code = rpc_kind_code;
        raw.goal_id_num = goal_id_num;
        raw.wait_timeout_ms = wait_timeout_ms;
        raw.persistent_bit = persistent_bit;
        raw.preempt_req_bit = preempt_req_bit;
        return uwrosv2_ros1_ros1_service_goal_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, Ros1ServiceGoalCmd &out) {
        uwrosv2_ros1_ros1_service_goal_cmd_t raw;
        if (!uwrosv2_ros1_ros1_service_goal_cmd_decode(data, len, &raw)) return false;
        out.rpc_kind_code = raw.rpc_kind_code;
        out.goal_id_num = raw.goal_id_num;
        out.wait_timeout_ms = raw.wait_timeout_ms;
        out.persistent_bit = raw.persistent_bit;
        out.preempt_req_bit = raw.preempt_req_bit;
        return true;
    }
};

struct Ros1MasterGraphTelemetry {
    static const int32_t MAGIC = INT32_C(1464998916);
    static const size_t WIRE_BYTES = 24u;
    int32_t node_state_code;
    int32_t time_sec;
    int32_t time_subsec_us;
    int32_t sub_count;
    int32_t dropped_msgs;
    static inline Ros1MasterGraphTelemetry sample() {
        Ros1MasterGraphTelemetry v;
        v.node_state_code = INT32_C(1);
        v.time_sec = INT32_C(1700000);
        v.time_subsec_us = INT32_C(50000);
        v.sub_count = INT32_C(4);
        v.dropped_msgs = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros1_ros1_master_graph_telemetry_t raw;
        raw.node_state_code = node_state_code;
        raw.time_sec = time_sec;
        raw.time_subsec_us = time_subsec_us;
        raw.sub_count = sub_count;
        raw.dropped_msgs = dropped_msgs;
        return uwrosv2_ros1_ros1_master_graph_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros1_ros1_master_graph_telemetry_t raw;
        raw.node_state_code = node_state_code;
        raw.time_sec = time_sec;
        raw.time_subsec_us = time_subsec_us;
        raw.sub_count = sub_count;
        raw.dropped_msgs = dropped_msgs;
        return uwrosv2_ros1_ros1_master_graph_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, Ros1MasterGraphTelemetry &out) {
        uwrosv2_ros1_ros1_master_graph_telemetry_t raw;
        if (!uwrosv2_ros1_ros1_master_graph_telemetry_decode(data, len, &raw)) return false;
        out.node_state_code = raw.node_state_code;
        out.time_sec = raw.time_sec;
        out.time_subsec_us = raw.time_subsec_us;
        out.sub_count = raw.sub_count;
        out.dropped_msgs = raw.dropped_msgs;
        return true;
    }
};

class Ros1NodeHandleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit Ros1NodeHandleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t init_node_handle_and_rate(const Ros1NodeLifecycleCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class Ros1TopicPublisherClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit Ros1TopicPublisherClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_ros1_message(const Ros1TopicPublishCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class Ros1ServiceActionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit Ros1ServiceActionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t call_service_or_action_goal(const Ros1ServiceGoalCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class Ros1GraphTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit Ros1GraphTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_ros1_time_and_stats(const Ros1MasterGraphTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_ROS1_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_ROS1_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_ROS1_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_ROS1_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_ROS1_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_ROS1_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_ROS1_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_ros1_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_ros1_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_ros1_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_ros1_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_ros1_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_ros1_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
