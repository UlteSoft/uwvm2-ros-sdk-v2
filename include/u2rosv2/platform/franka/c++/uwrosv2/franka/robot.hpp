/* C++98+ franka interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/franka/robot.h>
#include <uwrosv2/franka/observation.hpp>

namespace uwrosv2 { namespace franka {

using ::u2ros_franka_version;
using ::u2ros_franka_profile;
using ::u2ros_franka_encode;
using ::u2ros_franka_decode;
using ::u2ros_franka_feedback_submit;
using ::u2ros_franka_feedback_take;
using ::u2ros_franka_command_submit;
using ::u2ros_franka_command_result;
using ::u2ros_franka_rt_compute;
using ::u2ros_franka_rt_validate;

static const uint32_t DEFAULT_VERSION = UWROSV2_FRANKA_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_FRANKA_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_FRANKA_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_FRANKA_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_FRANKA_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_FRANKA_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_FRANKA_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_FRANKA_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_FRANKA_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_FRANKA_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_FRANKA_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_FRANKA_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_FRANKA_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_FRANKA_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_franka_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_franka_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_franka_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_franka_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_franka_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_franka_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_franka_agp_page_t raw_p;
        if (!uwrosv2_franka_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_franka_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_franka_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_franka_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_franka_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_franka_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_franka_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_franka_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_franka_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_franka_client_version(); }
    inline uint32_t profile() const { return uwrosv2_franka_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t rt_compute(uint64_t selector, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_rt_compute(&inner_, selector, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t rt_validate(uint64_t selector, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_rt_validate(&inner_, selector, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_franka_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_franka_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t rt_compute_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_franka_client_rt_compute_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t rt_validate_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_franka_client_rt_validate_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_franka_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_franka_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_franka_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_franka_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_franka_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[87];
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

static const size_t DOMAIN_DOF = UWROSV2_FRANKA_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_FRANKA_DOMAIN_CONTROL_HZ;
static const int32_t FRANKA_MODE_OTHER = UWROSV2_FRANKA_FRANKA_MODE_OTHER;
static const int32_t FRANKA_MODE_IDLE = UWROSV2_FRANKA_FRANKA_MODE_IDLE;
static const int32_t FRANKA_MODE_MOVE = UWROSV2_FRANKA_FRANKA_MODE_MOVE;
static const int32_t FRANKA_MODE_GUIDING = UWROSV2_FRANKA_FRANKA_MODE_GUIDING;
static const int32_t FRANKA_MODE_REFLEX = UWROSV2_FRANKA_FRANKA_MODE_REFLEX;
static const int32_t FRANKA_MODE_RECOVERY = UWROSV2_FRANKA_FRANKA_MODE_RECOVERY;
static const int32_t FRANKA_CTRL_JOINT_IMPEDANCE = UWROSV2_FRANKA_FRANKA_CTRL_JOINT_IMPEDANCE;
static const int32_t FRANKA_CTRL_CARTESIAN_IMPEDANCE = UWROSV2_FRANKA_FRANKA_CTRL_CARTESIAN_IMPEDANCE;

struct FrankaModeCmd {
    static const int32_t MAGIC = INT32_C(1464995329);
    static const size_t WIRE_BYTES = 24u;
    int32_t robot_mode_req;
    int32_t controller_mode;
    int32_t error_recovery_flag;
    int32_t rt_enforce_flag;
    int32_t collision_torque_mnm;
    static inline FrankaModeCmd sample() {
        FrankaModeCmd v;
        v.robot_mode_req = INT32_C(2);
        v.controller_mode = INT32_C(0);
        v.error_recovery_flag = INT32_C(1);
        v.rt_enforce_flag = INT32_C(1);
        v.collision_torque_mnm = INT32_C(20000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_franka_franka_mode_cmd_t raw;
        raw.robot_mode_req = robot_mode_req;
        raw.controller_mode = controller_mode;
        raw.error_recovery_flag = error_recovery_flag;
        raw.rt_enforce_flag = rt_enforce_flag;
        raw.collision_torque_mnm = collision_torque_mnm;
        return uwrosv2_franka_franka_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_franka_franka_mode_cmd_t raw;
        raw.robot_mode_req = robot_mode_req;
        raw.controller_mode = controller_mode;
        raw.error_recovery_flag = error_recovery_flag;
        raw.rt_enforce_flag = rt_enforce_flag;
        raw.collision_torque_mnm = collision_torque_mnm;
        return uwrosv2_franka_franka_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FrankaModeCmd &out) {
        uwrosv2_franka_franka_mode_cmd_t raw;
        if (!uwrosv2_franka_franka_mode_cmd_decode(data, len, &raw)) return false;
        out.robot_mode_req = raw.robot_mode_req;
        out.controller_mode = raw.controller_mode;
        out.error_recovery_flag = raw.error_recovery_flag;
        out.rt_enforce_flag = raw.rt_enforce_flag;
        out.collision_torque_mnm = raw.collision_torque_mnm;
        return true;
    }
};

struct FrankaJointMotionCmd {
    static const int32_t MAGIC = INT32_C(1464995330);
    static const size_t WIRE_BYTES = 24u;
    int32_t motion_type_code;
    int32_t joint_index;
    int32_t pos_q_mrad;
    int32_t vel_dq_mrad_s;
    int32_t torque_tau_mnm;
    static inline FrankaJointMotionCmd sample() {
        FrankaJointMotionCmd v;
        v.motion_type_code = INT32_C(1);
        v.joint_index = INT32_C(2);
        v.pos_q_mrad = INT32_C(450);
        v.vel_dq_mrad_s = INT32_C(600);
        v.torque_tau_mnm = INT32_C(12000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_franka_franka_joint_motion_cmd_t raw;
        raw.motion_type_code = motion_type_code;
        raw.joint_index = joint_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.vel_dq_mrad_s = vel_dq_mrad_s;
        raw.torque_tau_mnm = torque_tau_mnm;
        return uwrosv2_franka_franka_joint_motion_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_franka_franka_joint_motion_cmd_t raw;
        raw.motion_type_code = motion_type_code;
        raw.joint_index = joint_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.vel_dq_mrad_s = vel_dq_mrad_s;
        raw.torque_tau_mnm = torque_tau_mnm;
        return uwrosv2_franka_franka_joint_motion_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FrankaJointMotionCmd &out) {
        uwrosv2_franka_franka_joint_motion_cmd_t raw;
        if (!uwrosv2_franka_franka_joint_motion_cmd_decode(data, len, &raw)) return false;
        out.motion_type_code = raw.motion_type_code;
        out.joint_index = raw.joint_index;
        out.pos_q_mrad = raw.pos_q_mrad;
        out.vel_dq_mrad_s = raw.vel_dq_mrad_s;
        out.torque_tau_mnm = raw.torque_tau_mnm;
        return true;
    }
};

struct FrankaGripperGraspCmd {
    static const int32_t MAGIC = INT32_C(1464995331);
    static const size_t WIRE_BYTES = 24u;
    int32_t gripper_op_code;
    int32_t target_width_um;
    int32_t speed_um_s;
    int32_t grasp_force_mn;
    int32_t eps_outer_um;
    static inline FrankaGripperGraspCmd sample() {
        FrankaGripperGraspCmd v;
        v.gripper_op_code = INT32_C(2);
        v.target_width_um = INT32_C(40000);
        v.speed_um_s = INT32_C(35000);
        v.grasp_force_mn = INT32_C(25000);
        v.eps_outer_um = INT32_C(2000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_franka_franka_gripper_grasp_cmd_t raw;
        raw.gripper_op_code = gripper_op_code;
        raw.target_width_um = target_width_um;
        raw.speed_um_s = speed_um_s;
        raw.grasp_force_mn = grasp_force_mn;
        raw.eps_outer_um = eps_outer_um;
        return uwrosv2_franka_franka_gripper_grasp_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_franka_franka_gripper_grasp_cmd_t raw;
        raw.gripper_op_code = gripper_op_code;
        raw.target_width_um = target_width_um;
        raw.speed_um_s = speed_um_s;
        raw.grasp_force_mn = grasp_force_mn;
        raw.eps_outer_um = eps_outer_um;
        return uwrosv2_franka_franka_gripper_grasp_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FrankaGripperGraspCmd &out) {
        uwrosv2_franka_franka_gripper_grasp_cmd_t raw;
        if (!uwrosv2_franka_franka_gripper_grasp_cmd_decode(data, len, &raw)) return false;
        out.gripper_op_code = raw.gripper_op_code;
        out.target_width_um = raw.target_width_um;
        out.speed_um_s = raw.speed_um_s;
        out.grasp_force_mn = raw.grasp_force_mn;
        out.eps_outer_um = raw.eps_outer_um;
        return true;
    }
};

struct FrankaModelTelemetry {
    static const int32_t MAGIC = INT32_C(1464995332);
    static const size_t WIRE_BYTES = 24u;
    int32_t robot_mode_state;
    int32_t control_rate_pct;
    int32_t meas_q_mrad;
    int32_t ext_tau_mnm;
    int32_t contact_flag_mask;
    static inline FrankaModelTelemetry sample() {
        FrankaModelTelemetry v;
        v.robot_mode_state = INT32_C(2);
        v.control_rate_pct = INT32_C(99);
        v.meas_q_mrad = INT32_C(448);
        v.ext_tau_mnm = INT32_C(850);
        v.contact_flag_mask = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_franka_franka_model_telemetry_t raw;
        raw.robot_mode_state = robot_mode_state;
        raw.control_rate_pct = control_rate_pct;
        raw.meas_q_mrad = meas_q_mrad;
        raw.ext_tau_mnm = ext_tau_mnm;
        raw.contact_flag_mask = contact_flag_mask;
        return uwrosv2_franka_franka_model_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_franka_franka_model_telemetry_t raw;
        raw.robot_mode_state = robot_mode_state;
        raw.control_rate_pct = control_rate_pct;
        raw.meas_q_mrad = meas_q_mrad;
        raw.ext_tau_mnm = ext_tau_mnm;
        raw.contact_flag_mask = contact_flag_mask;
        return uwrosv2_franka_franka_model_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FrankaModelTelemetry &out) {
        uwrosv2_franka_franka_model_telemetry_t raw;
        if (!uwrosv2_franka_franka_model_telemetry_decode(data, len, &raw)) return false;
        out.robot_mode_state = raw.robot_mode_state;
        out.control_rate_pct = raw.control_rate_pct;
        out.meas_q_mrad = raw.meas_q_mrad;
        out.ext_tau_mnm = raw.ext_tau_mnm;
        out.contact_flag_mask = raw.contact_flag_mask;
        return true;
    }
};

class FrankaModeRecoveryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FrankaModeRecoveryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t recover_and_set_collision(const FrankaModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FrankaArmMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FrankaArmMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_rt_joint_command(const FrankaJointMotionCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FrankaGripperClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FrankaGripperClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t execute_grasp_action(const FrankaGripperGraspCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FrankaModelTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FrankaModelTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_robot_state_and_elbow(const FrankaModelTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_FRANKA_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_FRANKA_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_FRANKA_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_FRANKA_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_FRANKA_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_FRANKA_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_FRANKA_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_franka_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_franka_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_franka_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_franka_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_franka_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_franka_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
