/* C++98+ ros interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/ros/robot.h>
#include <uwrosv2/ros/observation.hpp>

namespace uwrosv2 { namespace ros {

using ::u2ros_ros_version;
using ::u2ros_ros_profile;
using ::u2ros_ros_encode;
using ::u2ros_ros_decode;
using ::u2ros_ros_feedback_submit;
using ::u2ros_ros_feedback_take;
using ::u2ros_ros_command_submit;
using ::u2ros_ros_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_ROS_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_ROS_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_ROS_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_ROS_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_ROS_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_ROS_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_ROS_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_ROS_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_ROS_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_ROS_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_ROS_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_ROS_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_ROS_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_ROS_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_ros_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_ros_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_ros_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_ros_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_ros_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ros_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_ros_agp_page_t raw_p;
        if (!uwrosv2_ros_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_ros_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_ros_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_ros_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_ros_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ros_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_ros_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_ros_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_ros_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_ros_client_version(); }
    inline uint32_t profile() const { return uwrosv2_ros_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ros_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ros_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[39];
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

static const size_t DOMAIN_DOF = UWROSV2_ROS_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_ROS_DOMAIN_CONTROL_HZ;
static const int32_t ROS_BRIDGE_INACTIVE = UWROSV2_ROS_ROS_BRIDGE_INACTIVE;
static const int32_t ROS_BRIDGE_ROS1_TO_ROS2 = UWROSV2_ROS_ROS_BRIDGE_ROS1_TO_ROS2;
static const int32_t ROS_BRIDGE_ROS2_TO_ROS1 = UWROSV2_ROS_ROS_BRIDGE_ROS2_TO_ROS1;
static const int32_t ROS_BRIDGE_BIDIRECTIONAL = UWROSV2_ROS_ROS_BRIDGE_BIDIRECTIONAL;
static const int32_t ROS_QOS_RELIABLE = UWROSV2_ROS_ROS_QOS_RELIABLE;
static const int32_t ROS_QOS_BEST_EFFORT = UWROSV2_ROS_ROS_QOS_BEST_EFFORT;
static const int32_t ROS_TF_STATIC = UWROSV2_ROS_ROS_TF_STATIC;
static const int32_t ROS_TF_DYNAMIC = UWROSV2_ROS_ROS_TF_DYNAMIC;

struct RosBridgeRouteModeCmd {
    static const int32_t MAGIC = INT32_C(1464998657);
    static const size_t WIRE_BYTES = 24u;
    int32_t bridge_dir_code;
    int32_t qos_reliability;
    int32_t latch_durability;
    int32_t queue_depth;
    int32_t bridge_channel_id;
    static inline RosBridgeRouteModeCmd sample() {
        RosBridgeRouteModeCmd v;
        v.bridge_dir_code = INT32_C(3);
        v.qos_reliability = INT32_C(1);
        v.latch_durability = INT32_C(1);
        v.queue_depth = INT32_C(16);
        v.bridge_channel_id = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros_ros_bridge_route_mode_cmd_t raw;
        raw.bridge_dir_code = bridge_dir_code;
        raw.qos_reliability = qos_reliability;
        raw.latch_durability = latch_durability;
        raw.queue_depth = queue_depth;
        raw.bridge_channel_id = bridge_channel_id;
        return uwrosv2_ros_ros_bridge_route_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros_ros_bridge_route_mode_cmd_t raw;
        raw.bridge_dir_code = bridge_dir_code;
        raw.qos_reliability = qos_reliability;
        raw.latch_durability = latch_durability;
        raw.queue_depth = queue_depth;
        raw.bridge_channel_id = bridge_channel_id;
        return uwrosv2_ros_ros_bridge_route_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, RosBridgeRouteModeCmd &out) {
        uwrosv2_ros_ros_bridge_route_mode_cmd_t raw;
        if (!uwrosv2_ros_ros_bridge_route_mode_cmd_decode(data, len, &raw)) return false;
        out.bridge_dir_code = raw.bridge_dir_code;
        out.qos_reliability = raw.qos_reliability;
        out.latch_durability = raw.latch_durability;
        out.queue_depth = raw.queue_depth;
        out.bridge_channel_id = raw.bridge_channel_id;
        return true;
    }
};

struct RosTf2TransformFrameCmd {
    static const int32_t MAGIC = INT32_C(1464998658);
    static const size_t WIRE_BYTES = 24u;
    int32_t tf_static_bit;
    int32_t quat_x_milli;
    int32_t quat_y_milli;
    int32_t quat_z_milli;
    int32_t quat_w_milli;
    static inline RosTf2TransformFrameCmd sample() {
        RosTf2TransformFrameCmd v;
        v.tf_static_bit = INT32_C(0);
        v.quat_x_milli = INT32_C(0);
        v.quat_y_milli = INT32_C(0);
        v.quat_z_milli = INT32_C(707);
        v.quat_w_milli = INT32_C(707);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros_ros_tf2_transform_frame_cmd_t raw;
        raw.tf_static_bit = tf_static_bit;
        raw.quat_x_milli = quat_x_milli;
        raw.quat_y_milli = quat_y_milli;
        raw.quat_z_milli = quat_z_milli;
        raw.quat_w_milli = quat_w_milli;
        return uwrosv2_ros_ros_tf2_transform_frame_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros_ros_tf2_transform_frame_cmd_t raw;
        raw.tf_static_bit = tf_static_bit;
        raw.quat_x_milli = quat_x_milli;
        raw.quat_y_milli = quat_y_milli;
        raw.quat_z_milli = quat_z_milli;
        raw.quat_w_milli = quat_w_milli;
        return uwrosv2_ros_ros_tf2_transform_frame_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, RosTf2TransformFrameCmd &out) {
        uwrosv2_ros_ros_tf2_transform_frame_cmd_t raw;
        if (!uwrosv2_ros_ros_tf2_transform_frame_cmd_decode(data, len, &raw)) return false;
        out.tf_static_bit = raw.tf_static_bit;
        out.quat_x_milli = raw.quat_x_milli;
        out.quat_y_milli = raw.quat_y_milli;
        out.quat_z_milli = raw.quat_z_milli;
        out.quat_w_milli = raw.quat_w_milli;
        return true;
    }
};

struct RosRelayTopicCmd {
    static const int32_t MAGIC = INT32_C(1464998659);
    static const size_t WIRE_BYTES = 24u;
    int32_t topic_hash_mod;
    int32_t payload_cap_bytes;
    int32_t big_endian_bit;
    int32_t rmw_wrap_bit;
    int32_t throttle_hz;
    static inline RosRelayTopicCmd sample() {
        RosRelayTopicCmd v;
        v.topic_hash_mod = INT32_C(1042);
        v.payload_cap_bytes = INT32_C(512);
        v.big_endian_bit = INT32_C(0);
        v.rmw_wrap_bit = INT32_C(1);
        v.throttle_hz = INT32_C(50);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros_ros_relay_topic_cmd_t raw;
        raw.topic_hash_mod = topic_hash_mod;
        raw.payload_cap_bytes = payload_cap_bytes;
        raw.big_endian_bit = big_endian_bit;
        raw.rmw_wrap_bit = rmw_wrap_bit;
        raw.throttle_hz = throttle_hz;
        return uwrosv2_ros_ros_relay_topic_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros_ros_relay_topic_cmd_t raw;
        raw.topic_hash_mod = topic_hash_mod;
        raw.payload_cap_bytes = payload_cap_bytes;
        raw.big_endian_bit = big_endian_bit;
        raw.rmw_wrap_bit = rmw_wrap_bit;
        raw.throttle_hz = throttle_hz;
        return uwrosv2_ros_ros_relay_topic_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, RosRelayTopicCmd &out) {
        uwrosv2_ros_ros_relay_topic_cmd_t raw;
        if (!uwrosv2_ros_ros_relay_topic_cmd_decode(data, len, &raw)) return false;
        out.topic_hash_mod = raw.topic_hash_mod;
        out.payload_cap_bytes = raw.payload_cap_bytes;
        out.big_endian_bit = raw.big_endian_bit;
        out.rmw_wrap_bit = raw.rmw_wrap_bit;
        out.throttle_hz = raw.throttle_hz;
        return true;
    }
};

struct RosBridgeTelemetry {
    static const int32_t MAGIC = INT32_C(1464998660);
    static const size_t WIRE_BYTES = 24u;
    int32_t bridge_dir_code;
    int32_t tx_msg_count;
    int32_t drop_count;
    int32_t transcode_lat_us;
    int32_t clock_skew_us;
    static inline RosBridgeTelemetry sample() {
        RosBridgeTelemetry v;
        v.bridge_dir_code = INT32_C(3);
        v.tx_msg_count = INT32_C(1024);
        v.drop_count = INT32_C(0);
        v.transcode_lat_us = INT32_C(18);
        v.clock_skew_us = INT32_C(4);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ros_ros_bridge_telemetry_t raw;
        raw.bridge_dir_code = bridge_dir_code;
        raw.tx_msg_count = tx_msg_count;
        raw.drop_count = drop_count;
        raw.transcode_lat_us = transcode_lat_us;
        raw.clock_skew_us = clock_skew_us;
        return uwrosv2_ros_ros_bridge_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ros_ros_bridge_telemetry_t raw;
        raw.bridge_dir_code = bridge_dir_code;
        raw.tx_msg_count = tx_msg_count;
        raw.drop_count = drop_count;
        raw.transcode_lat_us = transcode_lat_us;
        raw.clock_skew_us = clock_skew_us;
        return uwrosv2_ros_ros_bridge_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, RosBridgeTelemetry &out) {
        uwrosv2_ros_ros_bridge_telemetry_t raw;
        if (!uwrosv2_ros_ros_bridge_telemetry_decode(data, len, &raw)) return false;
        out.bridge_dir_code = raw.bridge_dir_code;
        out.tx_msg_count = raw.tx_msg_count;
        out.drop_count = raw.drop_count;
        out.transcode_lat_us = raw.transcode_lat_us;
        out.clock_skew_us = raw.clock_skew_us;
        return true;
    }
};

class RosBridgeLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit RosBridgeLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_bridge_direction(const RosBridgeRouteModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class RosTf2TransformClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit RosTf2TransformClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t broadcast_transform_quaternion(const RosTf2TransformFrameCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class RosRelayChannelClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit RosRelayChannelClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t transcode_and_relay_topic(const RosRelayTopicCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class RosBridgeTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit RosBridgeTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_bridge_health(const RosBridgeTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_ROS_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_ROS_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_ROS_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_ROS_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_ROS_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_ROS_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_ROS_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_ros_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_ros_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_ros_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_ros_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_ros_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_ros_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
