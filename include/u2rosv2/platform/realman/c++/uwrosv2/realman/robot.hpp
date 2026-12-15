/* C++98+ realman interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/realman/robot.h>
#include <uwrosv2/realman/observation.hpp>

namespace uwrosv2 { namespace realman {

using ::u2ros_realman_version;
using ::u2ros_realman_profile;
using ::u2ros_realman_encode;
using ::u2ros_realman_decode;
using ::u2ros_realman_feedback_submit;
using ::u2ros_realman_feedback_take;
using ::u2ros_realman_command_submit;
using ::u2ros_realman_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_REALMAN_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_REALMAN_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_REALMAN_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_REALMAN_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_REALMAN_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_REALMAN_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_REALMAN_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_REALMAN_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_REALMAN_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_REALMAN_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_REALMAN_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_REALMAN_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_REALMAN_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_REALMAN_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_realman_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_realman_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_realman_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_realman_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_realman_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_realman_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_realman_agp_page_t raw_p;
        if (!uwrosv2_realman_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_realman_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_realman_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_realman_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_realman_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_realman_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_realman_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_realman_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_realman_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_realman_client_version(); }
    inline uint32_t profile() const { return uwrosv2_realman_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_realman_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_realman_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_realman_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_realman_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_realman_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_realman_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_realman_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_realman_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_realman_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_realman_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_realman_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_realman_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_realman_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_realman_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_REALMAN_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_REALMAN_DOMAIN_CONTROL_HZ;
static const int32_t REALMAN_ARM_DISABLED = UWROSV2_REALMAN_REALMAN_ARM_DISABLED;
static const int32_t REALMAN_ARM_ENABLED = UWROSV2_REALMAN_REALMAN_ARM_ENABLED;
static const int32_t REALMAN_MOVE_JOINT = UWROSV2_REALMAN_REALMAN_MOVE_JOINT;
static const int32_t REALMAN_MOVE_CANFD = UWROSV2_REALMAN_REALMAN_MOVE_CANFD;
static const int32_t REALMAN_GRIPPER_RELEASE = UWROSV2_REALMAN_REALMAN_GRIPPER_RELEASE;
static const int32_t REALMAN_GRIPPER_PICK = UWROSV2_REALMAN_REALMAN_GRIPPER_PICK;
static const int32_t REALMAN_COLLISION_STAGE_2 = UWROSV2_REALMAN_REALMAN_COLLISION_STAGE_2;
static const int32_t REALMAN_ERR_NONE = UWROSV2_REALMAN_REALMAN_ERR_NONE;

struct RealmanArmEnableCmd {
    static const int32_t MAGIC = INT32_C(1464998145);
    static const size_t WIRE_BYTES = 24u;
    int32_t arm_enable_bit;
    int32_t clear_err_bit;
    int32_t collision_stage;
    int32_t work_frame_idx;
    int32_t tool_frame_idx;
    static inline RealmanArmEnableCmd sample() {
        RealmanArmEnableCmd v;
        v.arm_enable_bit = INT32_C(1);
        v.clear_err_bit = INT32_C(1);
        v.collision_stage = INT32_C(3);
        v.work_frame_idx = INT32_C(0);
        v.tool_frame_idx = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_realman_realman_arm_enable_cmd_t raw;
        raw.arm_enable_bit = arm_enable_bit;
        raw.clear_err_bit = clear_err_bit;
        raw.collision_stage = collision_stage;
        raw.work_frame_idx = work_frame_idx;
        raw.tool_frame_idx = tool_frame_idx;
        return uwrosv2_realman_realman_arm_enable_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_realman_realman_arm_enable_cmd_t raw;
        raw.arm_enable_bit = arm_enable_bit;
        raw.clear_err_bit = clear_err_bit;
        raw.collision_stage = collision_stage;
        raw.work_frame_idx = work_frame_idx;
        raw.tool_frame_idx = tool_frame_idx;
        return uwrosv2_realman_realman_arm_enable_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, RealmanArmEnableCmd &out) {
        uwrosv2_realman_realman_arm_enable_cmd_t raw;
        if (!uwrosv2_realman_realman_arm_enable_cmd_decode(data, len, &raw)) return false;
        out.arm_enable_bit = raw.arm_enable_bit;
        out.clear_err_bit = raw.clear_err_bit;
        out.collision_stage = raw.collision_stage;
        out.work_frame_idx = raw.work_frame_idx;
        out.tool_frame_idx = raw.tool_frame_idx;
        return true;
    }
};

struct RealmanMoveJServoCmd {
    static const int32_t MAGIC = INT32_C(1464998146);
    static const size_t WIRE_BYTES = 24u;
    int32_t cmd_kind_code;
    int32_t joint_idx;
    int32_t angle_mdeg;
    int32_t speed_pct;
    int32_t follow_flag_bit;
    static inline RealmanMoveJServoCmd sample() {
        RealmanMoveJServoCmd v;
        v.cmd_kind_code = INT32_C(2);
        v.joint_idx = INT32_C(2);
        v.angle_mdeg = INT32_C(45000);
        v.speed_pct = INT32_C(40);
        v.follow_flag_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_realman_realman_move_j_servo_cmd_t raw;
        raw.cmd_kind_code = cmd_kind_code;
        raw.joint_idx = joint_idx;
        raw.angle_mdeg = angle_mdeg;
        raw.speed_pct = speed_pct;
        raw.follow_flag_bit = follow_flag_bit;
        return uwrosv2_realman_realman_move_j_servo_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_realman_realman_move_j_servo_cmd_t raw;
        raw.cmd_kind_code = cmd_kind_code;
        raw.joint_idx = joint_idx;
        raw.angle_mdeg = angle_mdeg;
        raw.speed_pct = speed_pct;
        raw.follow_flag_bit = follow_flag_bit;
        return uwrosv2_realman_realman_move_j_servo_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, RealmanMoveJServoCmd &out) {
        uwrosv2_realman_realman_move_j_servo_cmd_t raw;
        if (!uwrosv2_realman_realman_move_j_servo_cmd_decode(data, len, &raw)) return false;
        out.cmd_kind_code = raw.cmd_kind_code;
        out.joint_idx = raw.joint_idx;
        out.angle_mdeg = raw.angle_mdeg;
        out.speed_pct = raw.speed_pct;
        out.follow_flag_bit = raw.follow_flag_bit;
        return true;
    }
};

struct RealmanForceGripperCmd {
    static const int32_t MAGIC = INT32_C(1464998147);
    static const size_t WIRE_BYTES = 24u;
    int32_t effector_op_code;
    int32_t gripper_speed_u16;
    int32_t gripper_force_u16;
    int32_t force_zero_bit;
    int32_t hand_posture_idx;
    static inline RealmanForceGripperCmd sample() {
        RealmanForceGripperCmd v;
        v.effector_op_code = INT32_C(1);
        v.gripper_speed_u16 = INT32_C(500);
        v.gripper_force_u16 = INT32_C(350);
        v.force_zero_bit = INT32_C(1);
        v.hand_posture_idx = INT32_C(2);
        return v;
    }
    inline bool validate() const {
        uwrosv2_realman_realman_force_gripper_cmd_t raw;
        raw.effector_op_code = effector_op_code;
        raw.gripper_speed_u16 = gripper_speed_u16;
        raw.gripper_force_u16 = gripper_force_u16;
        raw.force_zero_bit = force_zero_bit;
        raw.hand_posture_idx = hand_posture_idx;
        return uwrosv2_realman_realman_force_gripper_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_realman_realman_force_gripper_cmd_t raw;
        raw.effector_op_code = effector_op_code;
        raw.gripper_speed_u16 = gripper_speed_u16;
        raw.gripper_force_u16 = gripper_force_u16;
        raw.force_zero_bit = force_zero_bit;
        raw.hand_posture_idx = hand_posture_idx;
        return uwrosv2_realman_realman_force_gripper_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, RealmanForceGripperCmd &out) {
        uwrosv2_realman_realman_force_gripper_cmd_t raw;
        if (!uwrosv2_realman_realman_force_gripper_cmd_decode(data, len, &raw)) return false;
        out.effector_op_code = raw.effector_op_code;
        out.gripper_speed_u16 = raw.gripper_speed_u16;
        out.gripper_force_u16 = raw.gripper_force_u16;
        out.force_zero_bit = raw.force_zero_bit;
        out.hand_posture_idx = raw.hand_posture_idx;
        return true;
    }
};

struct RealmanArmTelemetry {
    static const int32_t MAGIC = INT32_C(1464998148);
    static const size_t WIRE_BYTES = 24u;
    int32_t arm_err_code;
    int32_t joint_err_mask;
    int32_t meas_angle_mdeg;
    int32_t joint_current_ma;
    int32_t force_fz_mn;
    static inline RealmanArmTelemetry sample() {
        RealmanArmTelemetry v;
        v.arm_err_code = INT32_C(0);
        v.joint_err_mask = INT32_C(0);
        v.meas_angle_mdeg = INT32_C(44990);
        v.joint_current_ma = INT32_C(1600);
        v.force_fz_mn = INT32_C(2400);
        return v;
    }
    inline bool validate() const {
        uwrosv2_realman_realman_arm_telemetry_t raw;
        raw.arm_err_code = arm_err_code;
        raw.joint_err_mask = joint_err_mask;
        raw.meas_angle_mdeg = meas_angle_mdeg;
        raw.joint_current_ma = joint_current_ma;
        raw.force_fz_mn = force_fz_mn;
        return uwrosv2_realman_realman_arm_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_realman_realman_arm_telemetry_t raw;
        raw.arm_err_code = arm_err_code;
        raw.joint_err_mask = joint_err_mask;
        raw.meas_angle_mdeg = meas_angle_mdeg;
        raw.joint_current_ma = joint_current_ma;
        raw.force_fz_mn = force_fz_mn;
        return uwrosv2_realman_realman_arm_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, RealmanArmTelemetry &out) {
        uwrosv2_realman_realman_arm_telemetry_t raw;
        if (!uwrosv2_realman_realman_arm_telemetry_decode(data, len, &raw)) return false;
        out.arm_err_code = raw.arm_err_code;
        out.joint_err_mask = raw.joint_err_mask;
        out.meas_angle_mdeg = raw.meas_angle_mdeg;
        out.joint_current_ma = raw.joint_current_ma;
        out.force_fz_mn = raw.force_fz_mn;
        return true;
    }
};

class RealmanArmStateClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit RealmanArmStateClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_arm_power_and_collision(const RealmanArmEnableCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class RealmanCanfdMoveClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit RealmanCanfdMoveClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_movej_canfd(const RealmanMoveJServoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class RealmanForceGripperClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit RealmanForceGripperClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t pick_gripper_and_zero_force(const RealmanForceGripperCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class RealmanRealtimeTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit RealmanRealtimeTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_joint_error_and_state(const RealmanArmTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_REALMAN_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_REALMAN_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_REALMAN_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_REALMAN_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_REALMAN_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_REALMAN_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_REALMAN_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_realman_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_realman_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_realman_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_realman_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_realman_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_realman_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
