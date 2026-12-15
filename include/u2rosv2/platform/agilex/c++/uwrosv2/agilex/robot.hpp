/* C++98+ agilex interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/agilex/robot.h>
#include <uwrosv2/agilex/observation.hpp>

namespace uwrosv2 { namespace agilex {

using ::u2ros_agilex_version;
using ::u2ros_agilex_profile;
using ::u2ros_agilex_encode;
using ::u2ros_agilex_decode;
using ::u2ros_agilex_feedback_submit;
using ::u2ros_agilex_feedback_take;
using ::u2ros_agilex_command_submit;
using ::u2ros_agilex_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_AGILEX_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_AGILEX_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_AGILEX_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_AGILEX_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_AGILEX_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_AGILEX_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_AGILEX_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_AGILEX_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_AGILEX_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_AGILEX_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_AGILEX_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_AGILEX_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_AGILEX_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_AGILEX_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_agilex_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_agilex_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_agilex_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_agilex_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_agilex_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_agilex_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_agilex_agp_page_t raw_p;
        if (!uwrosv2_agilex_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_agilex_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_agilex_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_agilex_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_agilex_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_agilex_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_agilex_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_agilex_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_agilex_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_agilex_client_version(); }
    inline uint32_t profile() const { return uwrosv2_agilex_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agilex_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agilex_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agilex_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agilex_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agilex_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agilex_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agilex_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agilex_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agilex_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agilex_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agilex_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agilex_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agilex_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agilex_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[44];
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

static const size_t DOMAIN_DOF = UWROSV2_AGILEX_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_AGILEX_DOMAIN_CONTROL_HZ;
static const int32_t AGILEX_CTRL_IDLE = UWROSV2_AGILEX_AGILEX_CTRL_IDLE;
static const int32_t AGILEX_CTRL_CAN = UWROSV2_AGILEX_AGILEX_CTRL_CAN;
static const int32_t AGILEX_CTRL_RC = UWROSV2_AGILEX_AGILEX_CTRL_RC;
static const int32_t AGILEX_LIGHT_CONST_ON = UWROSV2_AGILEX_AGILEX_LIGHT_CONST_ON;
static const int32_t AGILEX_LIGHT_BREATH = UWROSV2_AGILEX_AGILEX_LIGHT_BREATH;
static const int32_t AGILEX_PARK_OFF = UWROSV2_AGILEX_AGILEX_PARK_OFF;
static const int32_t AGILEX_PARK_ON = UWROSV2_AGILEX_AGILEX_PARK_ON;
static const int32_t AGILEX_GRIPPER_ENABLE = UWROSV2_AGILEX_AGILEX_GRIPPER_ENABLE;

struct AgilexChassisModeCmd {
    static const int32_t MAGIC = INT32_C(1464992513);
    static const size_t WIRE_BYTES = 24u;
    int32_t ctrl_mode_code;
    int32_t park_brake_flag;
    int32_t can_bus_idx;
    int32_t base_state_req;
    int32_t watchdog_ms;
    static inline AgilexChassisModeCmd sample() {
        AgilexChassisModeCmd v;
        v.ctrl_mode_code = INT32_C(1);
        v.park_brake_flag = INT32_C(0);
        v.can_bus_idx = INT32_C(0);
        v.base_state_req = INT32_C(1);
        v.watchdog_ms = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_agilex_agilex_chassis_mode_cmd_t raw;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.park_brake_flag = park_brake_flag;
        raw.can_bus_idx = can_bus_idx;
        raw.base_state_req = base_state_req;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_agilex_agilex_chassis_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_agilex_agilex_chassis_mode_cmd_t raw;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.park_brake_flag = park_brake_flag;
        raw.can_bus_idx = can_bus_idx;
        raw.base_state_req = base_state_req;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_agilex_agilex_chassis_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AgilexChassisModeCmd &out) {
        uwrosv2_agilex_agilex_chassis_mode_cmd_t raw;
        if (!uwrosv2_agilex_agilex_chassis_mode_cmd_decode(data, len, &raw)) return false;
        out.ctrl_mode_code = raw.ctrl_mode_code;
        out.park_brake_flag = raw.park_brake_flag;
        out.can_bus_idx = raw.can_bus_idx;
        out.base_state_req = raw.base_state_req;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct AgilexTwistArmCmd {
    static const int32_t MAGIC = INT32_C(1464992514);
    static const size_t WIRE_BYTES = 24u;
    int32_t drive_mode_code;
    int32_t arm_joint_idx;
    int32_t linear_x_mm_s;
    int32_t angular_z_mrad_s;
    int32_t joint_pos_mrad;
    static inline AgilexTwistArmCmd sample() {
        AgilexTwistArmCmd v;
        v.drive_mode_code = INT32_C(1);
        v.arm_joint_idx = INT32_C(0);
        v.linear_x_mm_s = INT32_C(600);
        v.angular_z_mrad_s = INT32_C(300);
        v.joint_pos_mrad = INT32_C(420);
        return v;
    }
    inline bool validate() const {
        uwrosv2_agilex_agilex_twist_arm_cmd_t raw;
        raw.drive_mode_code = drive_mode_code;
        raw.arm_joint_idx = arm_joint_idx;
        raw.linear_x_mm_s = linear_x_mm_s;
        raw.angular_z_mrad_s = angular_z_mrad_s;
        raw.joint_pos_mrad = joint_pos_mrad;
        return uwrosv2_agilex_agilex_twist_arm_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_agilex_agilex_twist_arm_cmd_t raw;
        raw.drive_mode_code = drive_mode_code;
        raw.arm_joint_idx = arm_joint_idx;
        raw.linear_x_mm_s = linear_x_mm_s;
        raw.angular_z_mrad_s = angular_z_mrad_s;
        raw.joint_pos_mrad = joint_pos_mrad;
        return uwrosv2_agilex_agilex_twist_arm_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AgilexTwistArmCmd &out) {
        uwrosv2_agilex_agilex_twist_arm_cmd_t raw;
        if (!uwrosv2_agilex_agilex_twist_arm_cmd_decode(data, len, &raw)) return false;
        out.drive_mode_code = raw.drive_mode_code;
        out.arm_joint_idx = raw.arm_joint_idx;
        out.linear_x_mm_s = raw.linear_x_mm_s;
        out.angular_z_mrad_s = raw.angular_z_mrad_s;
        out.joint_pos_mrad = raw.joint_pos_mrad;
        return true;
    }
};

struct AgilexPiperGripperCmd {
    static const int32_t MAGIC = INT32_C(1464992515);
    static const size_t WIRE_BYTES = 24u;
    int32_t gripper_enable_flag;
    int32_t stroke_um;
    int32_t effort_mn;
    int32_t light_mode_code;
    int32_t light_pct;
    static inline AgilexPiperGripperCmd sample() {
        AgilexPiperGripperCmd v;
        v.gripper_enable_flag = INT32_C(1);
        v.stroke_um = INT32_C(35000);
        v.effort_mn = INT32_C(15000);
        v.light_mode_code = INT32_C(1);
        v.light_pct = INT32_C(80);
        return v;
    }
    inline bool validate() const {
        uwrosv2_agilex_agilex_piper_gripper_cmd_t raw;
        raw.gripper_enable_flag = gripper_enable_flag;
        raw.stroke_um = stroke_um;
        raw.effort_mn = effort_mn;
        raw.light_mode_code = light_mode_code;
        raw.light_pct = light_pct;
        return uwrosv2_agilex_agilex_piper_gripper_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_agilex_agilex_piper_gripper_cmd_t raw;
        raw.gripper_enable_flag = gripper_enable_flag;
        raw.stroke_um = stroke_um;
        raw.effort_mn = effort_mn;
        raw.light_mode_code = light_mode_code;
        raw.light_pct = light_pct;
        return uwrosv2_agilex_agilex_piper_gripper_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AgilexPiperGripperCmd &out) {
        uwrosv2_agilex_agilex_piper_gripper_cmd_t raw;
        if (!uwrosv2_agilex_agilex_piper_gripper_cmd_decode(data, len, &raw)) return false;
        out.gripper_enable_flag = raw.gripper_enable_flag;
        out.stroke_um = raw.stroke_um;
        out.effort_mn = raw.effort_mn;
        out.light_mode_code = raw.light_mode_code;
        out.light_pct = raw.light_pct;
        return true;
    }
};

struct AgilexPlatformTelemetry {
    static const int32_t MAGIC = INT32_C(1464992516);
    static const size_t WIRE_BYTES = 24u;
    int32_t ctrl_mode_code;
    int32_t bms_voltage_mv;
    int32_t bms_current_ma;
    int32_t meas_vel_mm_s;
    int32_t fault_code_word;
    static inline AgilexPlatformTelemetry sample() {
        AgilexPlatformTelemetry v;
        v.ctrl_mode_code = INT32_C(1);
        v.bms_voltage_mv = INT32_C(26400);
        v.bms_current_ma = INT32_C(3200);
        v.meas_vel_mm_s = INT32_C(595);
        v.fault_code_word = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_agilex_agilex_platform_telemetry_t raw;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.bms_voltage_mv = bms_voltage_mv;
        raw.bms_current_ma = bms_current_ma;
        raw.meas_vel_mm_s = meas_vel_mm_s;
        raw.fault_code_word = fault_code_word;
        return uwrosv2_agilex_agilex_platform_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_agilex_agilex_platform_telemetry_t raw;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.bms_voltage_mv = bms_voltage_mv;
        raw.bms_current_ma = bms_current_ma;
        raw.meas_vel_mm_s = meas_vel_mm_s;
        raw.fault_code_word = fault_code_word;
        return uwrosv2_agilex_agilex_platform_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AgilexPlatformTelemetry &out) {
        uwrosv2_agilex_agilex_platform_telemetry_t raw;
        if (!uwrosv2_agilex_agilex_platform_telemetry_decode(data, len, &raw)) return false;
        out.ctrl_mode_code = raw.ctrl_mode_code;
        out.bms_voltage_mv = raw.bms_voltage_mv;
        out.bms_current_ma = raw.bms_current_ma;
        out.meas_vel_mm_s = raw.meas_vel_mm_s;
        out.fault_code_word = raw.fault_code_word;
        return true;
    }
};

class AgilexChassisModeClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AgilexChassisModeClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t enable_can_control_mode(const AgilexChassisModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AgilexMobilityArmClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AgilexMobilityArmClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_motion_twist_or_joint(const AgilexTwistArmCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AgilexPiperGripperClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AgilexPiperGripperClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_gripper_and_lights(const AgilexPiperGripperCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AgilexPlatformTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AgilexPlatformTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_bms_and_motion(const AgilexPlatformTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_AGILEX_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_AGILEX_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_AGILEX_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_AGILEX_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_AGILEX_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_AGILEX_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_AGILEX_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_agilex_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_agilex_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_agilex_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_agilex_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_agilex_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_agilex_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
