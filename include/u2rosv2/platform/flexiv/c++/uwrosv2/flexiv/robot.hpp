/* C++98+ flexiv interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/flexiv/robot.h>
#include <uwrosv2/flexiv/observation.hpp>

namespace uwrosv2 { namespace flexiv {

using ::u2ros_flexiv_version;
using ::u2ros_flexiv_profile;
using ::u2ros_flexiv_encode;
using ::u2ros_flexiv_decode;
using ::u2ros_flexiv_feedback_submit;
using ::u2ros_flexiv_feedback_take;
using ::u2ros_flexiv_command_submit;
using ::u2ros_flexiv_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_FLEXIV_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_FLEXIV_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_FLEXIV_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_FLEXIV_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_FLEXIV_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_FLEXIV_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_FLEXIV_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_FLEXIV_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_FLEXIV_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_FLEXIV_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_FLEXIV_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_FLEXIV_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_FLEXIV_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_FLEXIV_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_flexiv_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_flexiv_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_flexiv_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_flexiv_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_flexiv_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_flexiv_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_flexiv_agp_page_t raw_p;
        if (!uwrosv2_flexiv_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_flexiv_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_flexiv_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_flexiv_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_flexiv_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_flexiv_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_flexiv_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_flexiv_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_flexiv_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_flexiv_client_version(); }
    inline uint32_t profile() const { return uwrosv2_flexiv_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_flexiv_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_flexiv_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_flexiv_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_flexiv_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_flexiv_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_flexiv_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_flexiv_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_flexiv_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_flexiv_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_flexiv_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_flexiv_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_flexiv_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_flexiv_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_flexiv_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[9];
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

static const size_t DOMAIN_DOF = UWROSV2_FLEXIV_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_FLEXIV_DOMAIN_CONTROL_HZ;
static const int32_t FLEXIV_MODE_IDLE = UWROSV2_FLEXIV_FLEXIV_MODE_IDLE;
static const int32_t FLEXIV_MODE_RT_JOINT_POSITION = UWROSV2_FLEXIV_FLEXIV_MODE_RT_JOINT_POSITION;
static const int32_t FLEXIV_MODE_RT_JOINT_TORQUE = UWROSV2_FLEXIV_FLEXIV_MODE_RT_JOINT_TORQUE;
static const int32_t FLEXIV_MODE_NRT_CARTESIAN = UWROSV2_FLEXIV_FLEXIV_MODE_NRT_CARTESIAN;
static const int32_t FLEXIV_MODE_NRT_PLAN_EXEC = UWROSV2_FLEXIV_FLEXIV_MODE_NRT_PLAN_EXEC;
static const int32_t FLEXIV_GRIPPER_MOVE = UWROSV2_FLEXIV_FLEXIV_GRIPPER_MOVE;
static const int32_t FLEXIV_GRIPPER_GRASP = UWROSV2_FLEXIV_FLEXIV_GRIPPER_GRASP;
static const int32_t FLEXIV_FAULT_NONE = UWROSV2_FLEXIV_FLEXIV_FAULT_NONE;

struct FlexivOperationalModeCmd {
    static const int32_t MAGIC = INT32_C(1464994817);
    static const size_t WIRE_BYTES = 24u;
    int32_t rdk_mode_code;
    int32_t enable_drive_bit;
    int32_t clear_fault_bit;
    int32_t plan_index_id;
    int32_t watchdog_ms;
    static inline FlexivOperationalModeCmd sample() {
        FlexivOperationalModeCmd v;
        v.rdk_mode_code = INT32_C(2);
        v.enable_drive_bit = INT32_C(1);
        v.clear_fault_bit = INT32_C(1);
        v.plan_index_id = INT32_C(0);
        v.watchdog_ms = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_flexiv_flexiv_operational_mode_cmd_t raw;
        raw.rdk_mode_code = rdk_mode_code;
        raw.enable_drive_bit = enable_drive_bit;
        raw.clear_fault_bit = clear_fault_bit;
        raw.plan_index_id = plan_index_id;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_flexiv_flexiv_operational_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_flexiv_flexiv_operational_mode_cmd_t raw;
        raw.rdk_mode_code = rdk_mode_code;
        raw.enable_drive_bit = enable_drive_bit;
        raw.clear_fault_bit = clear_fault_bit;
        raw.plan_index_id = plan_index_id;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_flexiv_flexiv_operational_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FlexivOperationalModeCmd &out) {
        uwrosv2_flexiv_flexiv_operational_mode_cmd_t raw;
        if (!uwrosv2_flexiv_flexiv_operational_mode_cmd_decode(data, len, &raw)) return false;
        out.rdk_mode_code = raw.rdk_mode_code;
        out.enable_drive_bit = raw.enable_drive_bit;
        out.clear_fault_bit = raw.clear_fault_bit;
        out.plan_index_id = raw.plan_index_id;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct FlexivRtJointTorqueCmd {
    static const int32_t MAGIC = INT32_C(1464994818);
    static const size_t WIRE_BYTES = 24u;
    int32_t control_mode_code;
    int32_t axis_index;
    int32_t pos_q_mrad;
    int32_t torque_mnm;
    int32_t max_vel_mrad_s;
    static inline FlexivRtJointTorqueCmd sample() {
        FlexivRtJointTorqueCmd v;
        v.control_mode_code = INT32_C(2);
        v.axis_index = INT32_C(3);
        v.pos_q_mrad = INT32_C(400);
        v.torque_mnm = INT32_C(6500);
        v.max_vel_mrad_s = INT32_C(1500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t raw;
        raw.control_mode_code = control_mode_code;
        raw.axis_index = axis_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.torque_mnm = torque_mnm;
        raw.max_vel_mrad_s = max_vel_mrad_s;
        return uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t raw;
        raw.control_mode_code = control_mode_code;
        raw.axis_index = axis_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.torque_mnm = torque_mnm;
        raw.max_vel_mrad_s = max_vel_mrad_s;
        return uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FlexivRtJointTorqueCmd &out) {
        uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t raw;
        if (!uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_decode(data, len, &raw)) return false;
        out.control_mode_code = raw.control_mode_code;
        out.axis_index = raw.axis_index;
        out.pos_q_mrad = raw.pos_q_mrad;
        out.torque_mnm = raw.torque_mnm;
        out.max_vel_mrad_s = raw.max_vel_mrad_s;
        return true;
    }
};

struct FlexivCartesianImpedanceCmd {
    static const int32_t MAGIC = INT32_C(1464994819);
    static const size_t WIRE_BYTES = 24u;
    int32_t gripper_op_code;
    int32_t width_um;
    int32_t force_limit_mn;
    int32_t trans_stiff_n_m;
    int32_t do_port_mask;
    static inline FlexivCartesianImpedanceCmd sample() {
        FlexivCartesianImpedanceCmd v;
        v.gripper_op_code = INT32_C(2);
        v.width_um = INT32_C(42000);
        v.force_limit_mn = INT32_C(25000);
        v.trans_stiff_n_m = INT32_C(2500);
        v.do_port_mask = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t raw;
        raw.gripper_op_code = gripper_op_code;
        raw.width_um = width_um;
        raw.force_limit_mn = force_limit_mn;
        raw.trans_stiff_n_m = trans_stiff_n_m;
        raw.do_port_mask = do_port_mask;
        return uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t raw;
        raw.gripper_op_code = gripper_op_code;
        raw.width_um = width_um;
        raw.force_limit_mn = force_limit_mn;
        raw.trans_stiff_n_m = trans_stiff_n_m;
        raw.do_port_mask = do_port_mask;
        return uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FlexivCartesianImpedanceCmd &out) {
        uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t raw;
        if (!uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_decode(data, len, &raw)) return false;
        out.gripper_op_code = raw.gripper_op_code;
        out.width_um = raw.width_um;
        out.force_limit_mn = raw.force_limit_mn;
        out.trans_stiff_n_m = raw.trans_stiff_n_m;
        out.do_port_mask = raw.do_port_mask;
        return true;
    }
};

struct FlexivRobotStatesTelemetry {
    static const int32_t MAGIC = INT32_C(1464994820);
    static const size_t WIRE_BYTES = 24u;
    int32_t rdk_mode_code;
    int32_t fault_state_bit;
    int32_t joint_q_mrad;
    int32_t ext_force_mn;
    int32_t digital_in_mask;
    static inline FlexivRobotStatesTelemetry sample() {
        FlexivRobotStatesTelemetry v;
        v.rdk_mode_code = INT32_C(2);
        v.fault_state_bit = INT32_C(0);
        v.joint_q_mrad = INT32_C(398);
        v.ext_force_mn = INT32_C(1250);
        v.digital_in_mask = INT32_C(5);
        return v;
    }
    inline bool validate() const {
        uwrosv2_flexiv_flexiv_robot_states_telemetry_t raw;
        raw.rdk_mode_code = rdk_mode_code;
        raw.fault_state_bit = fault_state_bit;
        raw.joint_q_mrad = joint_q_mrad;
        raw.ext_force_mn = ext_force_mn;
        raw.digital_in_mask = digital_in_mask;
        return uwrosv2_flexiv_flexiv_robot_states_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_flexiv_flexiv_robot_states_telemetry_t raw;
        raw.rdk_mode_code = rdk_mode_code;
        raw.fault_state_bit = fault_state_bit;
        raw.joint_q_mrad = joint_q_mrad;
        raw.ext_force_mn = ext_force_mn;
        raw.digital_in_mask = digital_in_mask;
        return uwrosv2_flexiv_flexiv_robot_states_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FlexivRobotStatesTelemetry &out) {
        uwrosv2_flexiv_flexiv_robot_states_telemetry_t raw;
        if (!uwrosv2_flexiv_flexiv_robot_states_telemetry_decode(data, len, &raw)) return false;
        out.rdk_mode_code = raw.rdk_mode_code;
        out.fault_state_bit = raw.fault_state_bit;
        out.joint_q_mrad = raw.joint_q_mrad;
        out.ext_force_mn = raw.ext_force_mn;
        out.digital_in_mask = raw.digital_in_mask;
        return true;
    }
};

class FlexivModeLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FlexivModeLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t enable_and_set_rdk_mode(const FlexivOperationalModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FlexivRtTorqueMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FlexivRtTorqueMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t stream_joint_torque_command(const FlexivRtJointTorqueCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FlexivCartesianGripperClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FlexivCartesianGripperClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_cartesian_stiffness_and_gripper(const FlexivCartesianImpedanceCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FlexivRobotStatesClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FlexivRobotStatesClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_robot_states_and_digital_io(const FlexivRobotStatesTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_FLEXIV_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_FLEXIV_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_FLEXIV_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_FLEXIV_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_FLEXIV_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_FLEXIV_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_FLEXIV_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_flexiv_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_flexiv_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_flexiv_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_flexiv_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_flexiv_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_flexiv_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
