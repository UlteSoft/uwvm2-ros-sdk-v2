/* C++98+ ufactory interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/ufactory/robot.h>
#include <uwrosv2/ufactory/observation.hpp>

namespace uwrosv2 { namespace ufactory {

using ::u2ros_ufactory_version;
using ::u2ros_ufactory_profile;
using ::u2ros_ufactory_encode;
using ::u2ros_ufactory_decode;
using ::u2ros_ufactory_feedback_submit;
using ::u2ros_ufactory_feedback_take;
using ::u2ros_ufactory_command_submit;
using ::u2ros_ufactory_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_UFACTORY_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_UFACTORY_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_UFACTORY_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_UFACTORY_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_UFACTORY_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_UFACTORY_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_UFACTORY_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_UFACTORY_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_UFACTORY_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_UFACTORY_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_UFACTORY_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_UFACTORY_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_UFACTORY_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_UFACTORY_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_ufactory_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_ufactory_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_ufactory_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_ufactory_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_ufactory_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ufactory_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_ufactory_agp_page_t raw_p;
        if (!uwrosv2_ufactory_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_ufactory_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_ufactory_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_ufactory_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_ufactory_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ufactory_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_ufactory_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_ufactory_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_ufactory_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_ufactory_client_version(); }
    inline uint32_t profile() const { return uwrosv2_ufactory_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ufactory_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ufactory_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ufactory_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ufactory_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ufactory_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ufactory_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ufactory_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ufactory_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ufactory_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ufactory_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ufactory_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ufactory_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ufactory_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ufactory_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[16];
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

static const size_t DOMAIN_DOF = UWROSV2_UFACTORY_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_UFACTORY_DOMAIN_CONTROL_HZ;
static const int32_t XARM_MODE_POS_TRAJ = UWROSV2_UFACTORY_XARM_MODE_POS_TRAJ;
static const int32_t XARM_MODE_SERVO_J = UWROSV2_UFACTORY_XARM_MODE_SERVO_J;
static const int32_t XARM_MODE_JOINT_TEACH = UWROSV2_UFACTORY_XARM_MODE_JOINT_TEACH;
static const int32_t XARM_MODE_CART_VEL = UWROSV2_UFACTORY_XARM_MODE_CART_VEL;
static const int32_t XARM_STATE_SPORT = UWROSV2_UFACTORY_XARM_STATE_SPORT;
static const int32_t XARM_STATE_READY = UWROSV2_UFACTORY_XARM_STATE_READY;
static const int32_t XARM_STATE_STOP = UWROSV2_UFACTORY_XARM_STATE_STOP;
static const int32_t XARM_ERR_NONE = UWROSV2_UFACTORY_XARM_ERR_NONE;

struct XArmAxisStateModeCmd {
    static const int32_t MAGIC = INT32_C(1464999937);
    static const size_t WIRE_BYTES = 24u;
    int32_t motion_enable_bit;
    int32_t ctrl_mode_code;
    int32_t robot_state_req;
    int32_t clean_error_bit;
    int32_t axis_dof_cnt;
    static inline XArmAxisStateModeCmd sample() {
        XArmAxisStateModeCmd v;
        v.motion_enable_bit = INT32_C(1);
        v.ctrl_mode_code = INT32_C(1);
        v.robot_state_req = INT32_C(0);
        v.clean_error_bit = INT32_C(1);
        v.axis_dof_cnt = INT32_C(7);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ufactory_x_arm_axis_state_mode_cmd_t raw;
        raw.motion_enable_bit = motion_enable_bit;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.robot_state_req = robot_state_req;
        raw.clean_error_bit = clean_error_bit;
        raw.axis_dof_cnt = axis_dof_cnt;
        return uwrosv2_ufactory_x_arm_axis_state_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ufactory_x_arm_axis_state_mode_cmd_t raw;
        raw.motion_enable_bit = motion_enable_bit;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.robot_state_req = robot_state_req;
        raw.clean_error_bit = clean_error_bit;
        raw.axis_dof_cnt = axis_dof_cnt;
        return uwrosv2_ufactory_x_arm_axis_state_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, XArmAxisStateModeCmd &out) {
        uwrosv2_ufactory_x_arm_axis_state_mode_cmd_t raw;
        if (!uwrosv2_ufactory_x_arm_axis_state_mode_cmd_decode(data, len, &raw)) return false;
        out.motion_enable_bit = raw.motion_enable_bit;
        out.ctrl_mode_code = raw.ctrl_mode_code;
        out.robot_state_req = raw.robot_state_req;
        out.clean_error_bit = raw.clean_error_bit;
        out.axis_dof_cnt = raw.axis_dof_cnt;
        return true;
    }
};

struct XArmServoJointCmd {
    static const int32_t MAGIC = INT32_C(1464999938);
    static const size_t WIRE_BYTES = 24u;
    int32_t servo_stream_bit;
    int32_t axis_index;
    int32_t angle_mdeg;
    int32_t speed_mdeg_s;
    int32_t acc_mdeg_s2;
    static inline XArmServoJointCmd sample() {
        XArmServoJointCmd v;
        v.servo_stream_bit = INT32_C(1);
        v.axis_index = INT32_C(2);
        v.angle_mdeg = INT32_C(45000);
        v.speed_mdeg_s = INT32_C(30000);
        v.acc_mdeg_s2 = INT32_C(60000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ufactory_x_arm_servo_joint_cmd_t raw;
        raw.servo_stream_bit = servo_stream_bit;
        raw.axis_index = axis_index;
        raw.angle_mdeg = angle_mdeg;
        raw.speed_mdeg_s = speed_mdeg_s;
        raw.acc_mdeg_s2 = acc_mdeg_s2;
        return uwrosv2_ufactory_x_arm_servo_joint_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ufactory_x_arm_servo_joint_cmd_t raw;
        raw.servo_stream_bit = servo_stream_bit;
        raw.axis_index = axis_index;
        raw.angle_mdeg = angle_mdeg;
        raw.speed_mdeg_s = speed_mdeg_s;
        raw.acc_mdeg_s2 = acc_mdeg_s2;
        return uwrosv2_ufactory_x_arm_servo_joint_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, XArmServoJointCmd &out) {
        uwrosv2_ufactory_x_arm_servo_joint_cmd_t raw;
        if (!uwrosv2_ufactory_x_arm_servo_joint_cmd_decode(data, len, &raw)) return false;
        out.servo_stream_bit = raw.servo_stream_bit;
        out.axis_index = raw.axis_index;
        out.angle_mdeg = raw.angle_mdeg;
        out.speed_mdeg_s = raw.speed_mdeg_s;
        out.acc_mdeg_s2 = raw.acc_mdeg_s2;
        return true;
    }
};

struct XArmGripperIoCmd {
    static const int32_t MAGIC = INT32_C(1464999939);
    static const size_t WIRE_BYTES = 24u;
    int32_t gripper_enable_bit;
    int32_t gripper_pos_ticks;
    int32_t gripper_speed_ticks;
    int32_t tgpio_do_mask;
    int32_t cgpio_do_mask;
    static inline XArmGripperIoCmd sample() {
        XArmGripperIoCmd v;
        v.gripper_enable_bit = INT32_C(1);
        v.gripper_pos_ticks = INT32_C(450);
        v.gripper_speed_ticks = INT32_C(1500);
        v.tgpio_do_mask = INT32_C(1);
        v.cgpio_do_mask = INT32_C(2);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ufactory_x_arm_gripper_io_cmd_t raw;
        raw.gripper_enable_bit = gripper_enable_bit;
        raw.gripper_pos_ticks = gripper_pos_ticks;
        raw.gripper_speed_ticks = gripper_speed_ticks;
        raw.tgpio_do_mask = tgpio_do_mask;
        raw.cgpio_do_mask = cgpio_do_mask;
        return uwrosv2_ufactory_x_arm_gripper_io_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ufactory_x_arm_gripper_io_cmd_t raw;
        raw.gripper_enable_bit = gripper_enable_bit;
        raw.gripper_pos_ticks = gripper_pos_ticks;
        raw.gripper_speed_ticks = gripper_speed_ticks;
        raw.tgpio_do_mask = tgpio_do_mask;
        raw.cgpio_do_mask = cgpio_do_mask;
        return uwrosv2_ufactory_x_arm_gripper_io_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, XArmGripperIoCmd &out) {
        uwrosv2_ufactory_x_arm_gripper_io_cmd_t raw;
        if (!uwrosv2_ufactory_x_arm_gripper_io_cmd_decode(data, len, &raw)) return false;
        out.gripper_enable_bit = raw.gripper_enable_bit;
        out.gripper_pos_ticks = raw.gripper_pos_ticks;
        out.gripper_speed_ticks = raw.gripper_speed_ticks;
        out.tgpio_do_mask = raw.tgpio_do_mask;
        out.cgpio_do_mask = raw.cgpio_do_mask;
        return true;
    }
};

struct XArmRealtimeTelemetry {
    static const int32_t MAGIC = INT32_C(1464999940);
    static const size_t WIRE_BYTES = 24u;
    int32_t err_code;
    int32_t warn_code;
    int32_t digital_io_word;
    int32_t meas_q_mdeg;
    int32_t collision_sens;
    static inline XArmRealtimeTelemetry sample() {
        XArmRealtimeTelemetry v;
        v.err_code = INT32_C(0);
        v.warn_code = INT32_C(0);
        v.digital_io_word = INT32_C(1);
        v.meas_q_mdeg = INT32_C(44990);
        v.collision_sens = INT32_C(3);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ufactory_x_arm_realtime_telemetry_t raw;
        raw.err_code = err_code;
        raw.warn_code = warn_code;
        raw.digital_io_word = digital_io_word;
        raw.meas_q_mdeg = meas_q_mdeg;
        raw.collision_sens = collision_sens;
        return uwrosv2_ufactory_x_arm_realtime_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ufactory_x_arm_realtime_telemetry_t raw;
        raw.err_code = err_code;
        raw.warn_code = warn_code;
        raw.digital_io_word = digital_io_word;
        raw.meas_q_mdeg = meas_q_mdeg;
        raw.collision_sens = collision_sens;
        return uwrosv2_ufactory_x_arm_realtime_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, XArmRealtimeTelemetry &out) {
        uwrosv2_ufactory_x_arm_realtime_telemetry_t raw;
        if (!uwrosv2_ufactory_x_arm_realtime_telemetry_decode(data, len, &raw)) return false;
        out.err_code = raw.err_code;
        out.warn_code = raw.warn_code;
        out.digital_io_word = raw.digital_io_word;
        out.meas_q_mdeg = raw.meas_q_mdeg;
        out.collision_sens = raw.collision_sens;
        return true;
    }
};

class XArmMotionStateClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit XArmMotionStateClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t enable_and_configure_mode(const XArmAxisStateModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class XArmServoMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit XArmServoMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_servo_joint_setpoint(const XArmServoJointCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class XArmGripperCioClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit XArmGripperCioClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t control_gripper_and_gpio(const XArmGripperIoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class XArmRealtimeTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit XArmRealtimeTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_io_and_error_state(const XArmRealtimeTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_UFACTORY_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_UFACTORY_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_UFACTORY_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_UFACTORY_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_UFACTORY_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_UFACTORY_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_UFACTORY_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_ufactory_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_ufactory_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_ufactory_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_ufactory_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_ufactory_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_ufactory_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
