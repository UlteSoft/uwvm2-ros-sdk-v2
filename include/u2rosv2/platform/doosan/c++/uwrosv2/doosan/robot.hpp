/* C++98+ doosan interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/doosan/robot.h>
#include <uwrosv2/doosan/observation.hpp>

namespace uwrosv2 { namespace doosan {

using ::u2ros_doosan_version;
using ::u2ros_doosan_profile;
using ::u2ros_doosan_encode;
using ::u2ros_doosan_decode;
using ::u2ros_doosan_feedback_submit;
using ::u2ros_doosan_feedback_take;
using ::u2ros_doosan_command_submit;
using ::u2ros_doosan_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_DOOSAN_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_DOOSAN_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_DOOSAN_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_DOOSAN_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_DOOSAN_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_DOOSAN_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_DOOSAN_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_DOOSAN_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_DOOSAN_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_DOOSAN_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_DOOSAN_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_DOOSAN_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_DOOSAN_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_DOOSAN_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_doosan_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_doosan_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_doosan_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_doosan_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_doosan_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_doosan_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_doosan_agp_page_t raw_p;
        if (!uwrosv2_doosan_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_doosan_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_doosan_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_doosan_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_doosan_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_doosan_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_doosan_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_doosan_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_doosan_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_doosan_client_version(); }
    inline uint32_t profile() const { return uwrosv2_doosan_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_doosan_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_doosan_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_doosan_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_doosan_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_doosan_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_doosan_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_doosan_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_doosan_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_doosan_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_doosan_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_doosan_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_doosan_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_doosan_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_doosan_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[2048];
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

static const size_t DOMAIN_DOF = UWROSV2_DOOSAN_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_DOOSAN_DOMAIN_CONTROL_HZ;
static const int32_t DR_STATE_INITIALIZING = UWROSV2_DOOSAN_DR_STATE_INITIALIZING;
static const int32_t DR_STATE_STANDBY = UWROSV2_DOOSAN_DR_STATE_STANDBY;
static const int32_t DR_STATE_MOVING = UWROSV2_DOOSAN_DR_STATE_MOVING;
static const int32_t DR_STATE_SAFE_STOP = UWROSV2_DOOSAN_DR_STATE_SAFE_STOP;
static const int32_t DR_CTRL_ACCESS_GRANTED = UWROSV2_DOOSAN_DR_CTRL_ACCESS_GRANTED;
static const int32_t DR_MOVE_MODE_JOINT = UWROSV2_DOOSAN_DR_MOVE_MODE_JOINT;
static const int32_t DR_COMPLIANCE_ON = UWROSV2_DOOSAN_DR_COMPLIANCE_ON;
static const int32_t DR_TOOL_OUTPUT_ON = UWROSV2_DOOSAN_DR_TOOL_OUTPUT_ON;

struct DoosanAccessModeCmd {
    static const int32_t MAGIC = INT32_C(1464994049);
    static const size_t WIRE_BYTES = 24u;
    int32_t access_ctrl_code;
    int32_t robot_mode_code;
    int32_t safety_mode_code;
    int32_t servo_power_bit;
    int32_t speed_mode_pct;
    static inline DoosanAccessModeCmd sample() {
        DoosanAccessModeCmd v;
        v.access_ctrl_code = INT32_C(1);
        v.robot_mode_code = INT32_C(1);
        v.safety_mode_code = INT32_C(0);
        v.servo_power_bit = INT32_C(1);
        v.speed_mode_pct = INT32_C(50);
        return v;
    }
    inline bool validate() const {
        uwrosv2_doosan_doosan_access_mode_cmd_t raw;
        raw.access_ctrl_code = access_ctrl_code;
        raw.robot_mode_code = robot_mode_code;
        raw.safety_mode_code = safety_mode_code;
        raw.servo_power_bit = servo_power_bit;
        raw.speed_mode_pct = speed_mode_pct;
        return uwrosv2_doosan_doosan_access_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_doosan_doosan_access_mode_cmd_t raw;
        raw.access_ctrl_code = access_ctrl_code;
        raw.robot_mode_code = robot_mode_code;
        raw.safety_mode_code = safety_mode_code;
        raw.servo_power_bit = servo_power_bit;
        raw.speed_mode_pct = speed_mode_pct;
        return uwrosv2_doosan_doosan_access_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DoosanAccessModeCmd &out) {
        uwrosv2_doosan_doosan_access_mode_cmd_t raw;
        if (!uwrosv2_doosan_doosan_access_mode_cmd_decode(data, len, &raw)) return false;
        out.access_ctrl_code = raw.access_ctrl_code;
        out.robot_mode_code = raw.robot_mode_code;
        out.safety_mode_code = raw.safety_mode_code;
        out.servo_power_bit = raw.servo_power_bit;
        out.speed_mode_pct = raw.speed_mode_pct;
        return true;
    }
};

struct DoosanMoveJRtCmd {
    static const int32_t MAGIC = INT32_C(1464994050);
    static const size_t WIRE_BYTES = 24u;
    int32_t traj_coord_mode;
    int32_t axis_index;
    int32_t pos_j_mdeg;
    int32_t vel_j_mdeg_s;
    int32_t acc_j_mdeg_s2;
    static inline DoosanMoveJRtCmd sample() {
        DoosanMoveJRtCmd v;
        v.traj_coord_mode = INT32_C(0);
        v.axis_index = INT32_C(2);
        v.pos_j_mdeg = INT32_C(45000);
        v.vel_j_mdeg_s = INT32_C(30000);
        v.acc_j_mdeg_s2 = INT32_C(60000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_doosan_doosan_move_j_rt_cmd_t raw;
        raw.traj_coord_mode = traj_coord_mode;
        raw.axis_index = axis_index;
        raw.pos_j_mdeg = pos_j_mdeg;
        raw.vel_j_mdeg_s = vel_j_mdeg_s;
        raw.acc_j_mdeg_s2 = acc_j_mdeg_s2;
        return uwrosv2_doosan_doosan_move_j_rt_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_doosan_doosan_move_j_rt_cmd_t raw;
        raw.traj_coord_mode = traj_coord_mode;
        raw.axis_index = axis_index;
        raw.pos_j_mdeg = pos_j_mdeg;
        raw.vel_j_mdeg_s = vel_j_mdeg_s;
        raw.acc_j_mdeg_s2 = acc_j_mdeg_s2;
        return uwrosv2_doosan_doosan_move_j_rt_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DoosanMoveJRtCmd &out) {
        uwrosv2_doosan_doosan_move_j_rt_cmd_t raw;
        if (!uwrosv2_doosan_doosan_move_j_rt_cmd_decode(data, len, &raw)) return false;
        out.traj_coord_mode = raw.traj_coord_mode;
        out.axis_index = raw.axis_index;
        out.pos_j_mdeg = raw.pos_j_mdeg;
        out.vel_j_mdeg_s = raw.vel_j_mdeg_s;
        out.acc_j_mdeg_s2 = raw.acc_j_mdeg_s2;
        return true;
    }
};

struct DoosanForceControlCmd {
    static const int32_t MAGIC = INT32_C(1464994051);
    static const size_t WIRE_BYTES = 24u;
    int32_t compliance_enable;
    int32_t force_axis_mask;
    int32_t target_force_mn;
    int32_t stiffness_n_m;
    int32_t tool_do_idx;
    static inline DoosanForceControlCmd sample() {
        DoosanForceControlCmd v;
        v.compliance_enable = INT32_C(1);
        v.force_axis_mask = INT32_C(4);
        v.target_force_mn = INT32_C(10000);
        v.stiffness_n_m = INT32_C(3000);
        v.tool_do_idx = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_doosan_doosan_force_control_cmd_t raw;
        raw.compliance_enable = compliance_enable;
        raw.force_axis_mask = force_axis_mask;
        raw.target_force_mn = target_force_mn;
        raw.stiffness_n_m = stiffness_n_m;
        raw.tool_do_idx = tool_do_idx;
        return uwrosv2_doosan_doosan_force_control_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_doosan_doosan_force_control_cmd_t raw;
        raw.compliance_enable = compliance_enable;
        raw.force_axis_mask = force_axis_mask;
        raw.target_force_mn = target_force_mn;
        raw.stiffness_n_m = stiffness_n_m;
        raw.tool_do_idx = tool_do_idx;
        return uwrosv2_doosan_doosan_force_control_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DoosanForceControlCmd &out) {
        uwrosv2_doosan_doosan_force_control_cmd_t raw;
        if (!uwrosv2_doosan_doosan_force_control_cmd_decode(data, len, &raw)) return false;
        out.compliance_enable = raw.compliance_enable;
        out.force_axis_mask = raw.force_axis_mask;
        out.target_force_mn = raw.target_force_mn;
        out.stiffness_n_m = raw.stiffness_n_m;
        out.tool_do_idx = raw.tool_do_idx;
        return true;
    }
};

struct DoosanMonitoringTelemetry {
    static const int32_t MAGIC = INT32_C(1464994052);
    static const size_t WIRE_BYTES = 24u;
    int32_t robot_state_code;
    int32_t alarm_level_code;
    int32_t joint_pos_mdeg;
    int32_t joint_torque_mnm;
    int32_t safety_stop_bit;
    static inline DoosanMonitoringTelemetry sample() {
        DoosanMonitoringTelemetry v;
        v.robot_state_code = INT32_C(1);
        v.alarm_level_code = INT32_C(0);
        v.joint_pos_mdeg = INT32_C(44990);
        v.joint_torque_mnm = INT32_C(18500);
        v.safety_stop_bit = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_doosan_doosan_monitoring_telemetry_t raw;
        raw.robot_state_code = robot_state_code;
        raw.alarm_level_code = alarm_level_code;
        raw.joint_pos_mdeg = joint_pos_mdeg;
        raw.joint_torque_mnm = joint_torque_mnm;
        raw.safety_stop_bit = safety_stop_bit;
        return uwrosv2_doosan_doosan_monitoring_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_doosan_doosan_monitoring_telemetry_t raw;
        raw.robot_state_code = robot_state_code;
        raw.alarm_level_code = alarm_level_code;
        raw.joint_pos_mdeg = joint_pos_mdeg;
        raw.joint_torque_mnm = joint_torque_mnm;
        raw.safety_stop_bit = safety_stop_bit;
        return uwrosv2_doosan_doosan_monitoring_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DoosanMonitoringTelemetry &out) {
        uwrosv2_doosan_doosan_monitoring_telemetry_t raw;
        if (!uwrosv2_doosan_doosan_monitoring_telemetry_decode(data, len, &raw)) return false;
        out.robot_state_code = raw.robot_state_code;
        out.alarm_level_code = raw.alarm_level_code;
        out.joint_pos_mdeg = raw.joint_pos_mdeg;
        out.joint_torque_mnm = raw.joint_torque_mnm;
        out.safety_stop_bit = raw.safety_stop_bit;
        return true;
    }
};

class DoosanAccessControlClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DoosanAccessControlClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t request_access_and_mode(const DoosanAccessModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DoosanRtMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DoosanRtMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_rt_servo_joint(const DoosanMoveJRtCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DoosanForceComplianceClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DoosanForceComplianceClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_task_compliance(const DoosanForceControlCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DoosanMonitoringTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DoosanMonitoringTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t poll_monitoring_and_alarm(const DoosanMonitoringTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_DOOSAN_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_DOOSAN_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_DOOSAN_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_DOOSAN_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_DOOSAN_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_DOOSAN_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_DOOSAN_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_doosan_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_doosan_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_doosan_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_doosan_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_doosan_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_doosan_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
