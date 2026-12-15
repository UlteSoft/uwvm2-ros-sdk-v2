/* C++98+ fanuc interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/fanuc/robot.h>
#include <uwrosv2/fanuc/observation.hpp>

namespace uwrosv2 { namespace fanuc {

using ::u2ros_fanuc_version;
using ::u2ros_fanuc_profile;
using ::u2ros_fanuc_encode;
using ::u2ros_fanuc_decode;
using ::u2ros_fanuc_feedback_submit;
using ::u2ros_fanuc_feedback_take;
using ::u2ros_fanuc_command_submit;
using ::u2ros_fanuc_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_FANUC_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_FANUC_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_FANUC_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_FANUC_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_FANUC_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_FANUC_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_FANUC_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_FANUC_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_FANUC_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_FANUC_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_FANUC_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_FANUC_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_FANUC_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_FANUC_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_fanuc_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_fanuc_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_fanuc_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_fanuc_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_fanuc_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_fanuc_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_fanuc_agp_page_t raw_p;
        if (!uwrosv2_fanuc_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_fanuc_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_fanuc_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_fanuc_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_fanuc_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_fanuc_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_fanuc_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_fanuc_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_fanuc_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_fanuc_client_version(); }
    inline uint32_t profile() const { return uwrosv2_fanuc_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fanuc_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fanuc_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fanuc_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fanuc_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fanuc_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fanuc_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fanuc_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fanuc_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fanuc_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fanuc_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fanuc_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fanuc_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fanuc_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fanuc_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[35];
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

static const size_t DOMAIN_DOF = UWROSV2_FANUC_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_FANUC_DOMAIN_CONTROL_HZ;
static const int32_t FANUC_RMI_CONNECT = UWROSV2_FANUC_FANUC_RMI_CONNECT;
static const int32_t FANUC_RMI_INIT = UWROSV2_FANUC_FANUC_RMI_INIT;
static const int32_t FANUC_STREAM_START = UWROSV2_FANUC_FANUC_STREAM_START;
static const int32_t FANUC_STREAM_STOP = UWROSV2_FANUC_FANUC_STREAM_STOP;
static const int32_t FANUC_MOTION_JOINT = UWROSV2_FANUC_FANUC_MOTION_JOINT;
static const int32_t FANUC_MOTION_CARTESIAN = UWROSV2_FANUC_FANUC_MOTION_CARTESIAN;
static const int32_t FANUC_DO_ON = UWROSV2_FANUC_FANUC_DO_ON;
static const int32_t FANUC_SAFETY_NORMAL = UWROSV2_FANUC_FANUC_SAFETY_NORMAL;

struct FanucRmiModeCmd {
    static const int32_t MAGIC = INT32_C(1464994561);
    static const size_t WIRE_BYTES = 24u;
    int32_t rmi_op_code;
    int32_t stream_mode_bit;
    int32_t motion_group_idx;
    int32_t speed_override_pct;
    int32_t seq_sync_id;
    static inline FanucRmiModeCmd sample() {
        FanucRmiModeCmd v;
        v.rmi_op_code = INT32_C(2);
        v.stream_mode_bit = INT32_C(1);
        v.motion_group_idx = INT32_C(1);
        v.speed_override_pct = INT32_C(60);
        v.seq_sync_id = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_fanuc_fanuc_rmi_mode_cmd_t raw;
        raw.rmi_op_code = rmi_op_code;
        raw.stream_mode_bit = stream_mode_bit;
        raw.motion_group_idx = motion_group_idx;
        raw.speed_override_pct = speed_override_pct;
        raw.seq_sync_id = seq_sync_id;
        return uwrosv2_fanuc_fanuc_rmi_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_fanuc_fanuc_rmi_mode_cmd_t raw;
        raw.rmi_op_code = rmi_op_code;
        raw.stream_mode_bit = stream_mode_bit;
        raw.motion_group_idx = motion_group_idx;
        raw.speed_override_pct = speed_override_pct;
        raw.seq_sync_id = seq_sync_id;
        return uwrosv2_fanuc_fanuc_rmi_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FanucRmiModeCmd &out) {
        uwrosv2_fanuc_fanuc_rmi_mode_cmd_t raw;
        if (!uwrosv2_fanuc_fanuc_rmi_mode_cmd_decode(data, len, &raw)) return false;
        out.rmi_op_code = raw.rmi_op_code;
        out.stream_mode_bit = raw.stream_mode_bit;
        out.motion_group_idx = raw.motion_group_idx;
        out.speed_override_pct = raw.speed_override_pct;
        out.seq_sync_id = raw.seq_sync_id;
        return true;
    }
};

struct FanucStreamJointCmd {
    static const int32_t MAGIC = INT32_C(1464994562);
    static const size_t WIRE_BYTES = 24u;
    int32_t coord_select_code;
    int32_t axis_index;
    int32_t joint_cmd_mdeg;
    int32_t io_type_code;
    int32_t last_packet_flag;
    static inline FanucStreamJointCmd sample() {
        FanucStreamJointCmd v;
        v.coord_select_code = INT32_C(0);
        v.axis_index = INT32_C(1);
        v.joint_cmd_mdeg = INT32_C(25000);
        v.io_type_code = INT32_C(0);
        v.last_packet_flag = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_fanuc_fanuc_stream_joint_cmd_t raw;
        raw.coord_select_code = coord_select_code;
        raw.axis_index = axis_index;
        raw.joint_cmd_mdeg = joint_cmd_mdeg;
        raw.io_type_code = io_type_code;
        raw.last_packet_flag = last_packet_flag;
        return uwrosv2_fanuc_fanuc_stream_joint_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_fanuc_fanuc_stream_joint_cmd_t raw;
        raw.coord_select_code = coord_select_code;
        raw.axis_index = axis_index;
        raw.joint_cmd_mdeg = joint_cmd_mdeg;
        raw.io_type_code = io_type_code;
        raw.last_packet_flag = last_packet_flag;
        return uwrosv2_fanuc_fanuc_stream_joint_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FanucStreamJointCmd &out) {
        uwrosv2_fanuc_fanuc_stream_joint_cmd_t raw;
        if (!uwrosv2_fanuc_fanuc_stream_joint_cmd_decode(data, len, &raw)) return false;
        out.coord_select_code = raw.coord_select_code;
        out.axis_index = raw.axis_index;
        out.joint_cmd_mdeg = raw.joint_cmd_mdeg;
        out.io_type_code = raw.io_type_code;
        out.last_packet_flag = raw.last_packet_flag;
        return true;
    }
};

struct FanucToolIoRegCmd {
    static const int32_t MAGIC = INT32_C(1464994563);
    static const size_t WIRE_BYTES = 24u;
    int32_t reg_kind_code;
    int32_t port_index;
    int32_t reg_int_val;
    int32_t do_bit_val;
    int32_t group_mask;
    static inline FanucToolIoRegCmd sample() {
        FanucToolIoRegCmd v;
        v.reg_kind_code = INT32_C(1);
        v.port_index = INT32_C(10);
        v.reg_int_val = INT32_C(250);
        v.do_bit_val = INT32_C(1);
        v.group_mask = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t raw;
        raw.reg_kind_code = reg_kind_code;
        raw.port_index = port_index;
        raw.reg_int_val = reg_int_val;
        raw.do_bit_val = do_bit_val;
        raw.group_mask = group_mask;
        return uwrosv2_fanuc_fanuc_tool_io_reg_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t raw;
        raw.reg_kind_code = reg_kind_code;
        raw.port_index = port_index;
        raw.reg_int_val = reg_int_val;
        raw.do_bit_val = do_bit_val;
        raw.group_mask = group_mask;
        return uwrosv2_fanuc_fanuc_tool_io_reg_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FanucToolIoRegCmd &out) {
        uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t raw;
        if (!uwrosv2_fanuc_fanuc_tool_io_reg_cmd_decode(data, len, &raw)) return false;
        out.reg_kind_code = raw.reg_kind_code;
        out.port_index = raw.port_index;
        out.reg_int_val = raw.reg_int_val;
        out.do_bit_val = raw.do_bit_val;
        out.group_mask = raw.group_mask;
        return true;
    }
};

struct FanucStreamStatusTelemetry {
    static const int32_t MAGIC = INT32_C(1464994564);
    static const size_t WIRE_BYTES = 24u;
    int32_t stream_status_code;
    int32_t servo_ready_bit;
    int32_t meas_force_mn;
    int32_t meas_joint_mdeg;
    int32_t fault_code;
    static inline FanucStreamStatusTelemetry sample() {
        FanucStreamStatusTelemetry v;
        v.stream_status_code = INT32_C(1);
        v.servo_ready_bit = INT32_C(1);
        v.meas_force_mn = INT32_C(4200);
        v.meas_joint_mdeg = INT32_C(24980);
        v.fault_code = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_fanuc_fanuc_stream_status_telemetry_t raw;
        raw.stream_status_code = stream_status_code;
        raw.servo_ready_bit = servo_ready_bit;
        raw.meas_force_mn = meas_force_mn;
        raw.meas_joint_mdeg = meas_joint_mdeg;
        raw.fault_code = fault_code;
        return uwrosv2_fanuc_fanuc_stream_status_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_fanuc_fanuc_stream_status_telemetry_t raw;
        raw.stream_status_code = stream_status_code;
        raw.servo_ready_bit = servo_ready_bit;
        raw.meas_force_mn = meas_force_mn;
        raw.meas_joint_mdeg = meas_joint_mdeg;
        raw.fault_code = fault_code;
        return uwrosv2_fanuc_fanuc_stream_status_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FanucStreamStatusTelemetry &out) {
        uwrosv2_fanuc_fanuc_stream_status_telemetry_t raw;
        if (!uwrosv2_fanuc_fanuc_stream_status_telemetry_decode(data, len, &raw)) return false;
        out.stream_status_code = raw.stream_status_code;
        out.servo_ready_bit = raw.servo_ready_bit;
        out.meas_force_mn = raw.meas_force_mn;
        out.meas_joint_mdeg = raw.meas_joint_mdeg;
        out.fault_code = raw.fault_code;
        return true;
    }
};

class FanucRmiControllerClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FanucRmiControllerClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t initialize_rmi_and_start_stream(const FanucRmiModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FanucStreamMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FanucStreamMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_stream_joint_command(const FanucStreamJointCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FanucToolIoRegisterClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FanucToolIoRegisterClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t write_register_or_dout(const FanucToolIoRegCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FanucStreamStatusClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FanucStreamStatusClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t read_force_and_stream_status(const FanucStreamStatusTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_FANUC_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_FANUC_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_FANUC_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_FANUC_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_FANUC_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_FANUC_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_FANUC_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_fanuc_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_fanuc_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_fanuc_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_fanuc_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_fanuc_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_fanuc_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
