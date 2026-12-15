/* C++98+ deep_robotics interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/deep_robotics/robot.h>
#include <uwrosv2/deep_robotics/observation.hpp>

namespace uwrosv2 { namespace deep_robotics {

using ::u2ros_deep_robotics_version;
using ::u2ros_deep_robotics_profile;
using ::u2ros_deep_robotics_encode;
using ::u2ros_deep_robotics_decode;
using ::u2ros_deep_robotics_feedback_submit;
using ::u2ros_deep_robotics_feedback_take;
using ::u2ros_deep_robotics_command_submit;
using ::u2ros_deep_robotics_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_DEEP_ROBOTICS_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_DEEP_ROBOTICS_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_DEEP_ROBOTICS_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_DEEP_ROBOTICS_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_DEEP_ROBOTICS_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_DEEP_ROBOTICS_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_DEEP_ROBOTICS_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_DEEP_ROBOTICS_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_DEEP_ROBOTICS_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_DEEP_ROBOTICS_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_DEEP_ROBOTICS_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_DEEP_ROBOTICS_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_DEEP_ROBOTICS_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_deep_robotics_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_deep_robotics_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_deep_robotics_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_deep_robotics_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_deep_robotics_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_deep_robotics_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_deep_robotics_agp_page_t raw_p;
        if (!uwrosv2_deep_robotics_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_deep_robotics_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_deep_robotics_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_deep_robotics_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_deep_robotics_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_deep_robotics_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_deep_robotics_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_deep_robotics_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_deep_robotics_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_deep_robotics_client_version(); }
    inline uint32_t profile() const { return uwrosv2_deep_robotics_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_deep_robotics_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_deep_robotics_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_deep_robotics_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_deep_robotics_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_deep_robotics_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_deep_robotics_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_deep_robotics_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_deep_robotics_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_deep_robotics_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_deep_robotics_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_deep_robotics_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_deep_robotics_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_deep_robotics_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_deep_robotics_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[43];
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

static const size_t DOMAIN_DOF = UWROSV2_DEEP_ROBOTICS_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_DEEP_ROBOTICS_DOMAIN_CONTROL_HZ;
static const int32_t DR_MODE_PASSIVE = UWROSV2_DEEP_ROBOTICS_DR_MODE_PASSIVE;
static const int32_t DR_MODE_STAND_UP = UWROSV2_DEEP_ROBOTICS_DR_MODE_STAND_UP;
static const int32_t DR_MODE_TROT = UWROSV2_DEEP_ROBOTICS_DR_MODE_TROT;
static const int32_t DR_MODE_JOINT_RT = UWROSV2_DEEP_ROBOTICS_DR_MODE_JOINT_RT;
static const int32_t DR_GAIT_NORMAL = UWROSV2_DEEP_ROBOTICS_DR_GAIT_NORMAL;
static const int32_t DR_GAIT_STAIRS = UWROSV2_DEEP_ROBOTICS_DR_GAIT_STAIRS;
static const int32_t DR_PAYLOAD_POWER_ON = UWROSV2_DEEP_ROBOTICS_DR_PAYLOAD_POWER_ON;
static const int32_t DR_IMU_NOMINAL = UWROSV2_DEEP_ROBOTICS_DR_IMU_NOMINAL;

struct DeepRoboticsGaitModeCmd {
    static const int32_t MAGIC = INT32_C(1464993537);
    static const size_t WIRE_BYTES = 24u;
    int32_t robot_mode_code;
    int32_t gait_type_code;
    int32_t body_height_mm;
    int32_t stand_enable_bit;
    int32_t watchdog_ms;
    static inline DeepRoboticsGaitModeCmd sample() {
        DeepRoboticsGaitModeCmd v;
        v.robot_mode_code = INT32_C(2);
        v.gait_type_code = INT32_C(1);
        v.body_height_mm = INT32_C(320);
        v.stand_enable_bit = INT32_C(1);
        v.watchdog_ms = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t raw;
        raw.robot_mode_code = robot_mode_code;
        raw.gait_type_code = gait_type_code;
        raw.body_height_mm = body_height_mm;
        raw.stand_enable_bit = stand_enable_bit;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t raw;
        raw.robot_mode_code = robot_mode_code;
        raw.gait_type_code = gait_type_code;
        raw.body_height_mm = body_height_mm;
        raw.stand_enable_bit = stand_enable_bit;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DeepRoboticsGaitModeCmd &out) {
        uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t raw;
        if (!uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_decode(data, len, &raw)) return false;
        out.robot_mode_code = raw.robot_mode_code;
        out.gait_type_code = raw.gait_type_code;
        out.body_height_mm = raw.body_height_mm;
        out.stand_enable_bit = raw.stand_enable_bit;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct DeepRoboticsJointTorqueCmd {
    static const int32_t MAGIC = INT32_C(1464993538);
    static const size_t WIRE_BYTES = 24u;
    int32_t leg_index;
    int32_t joint_index;
    int32_t pos_q_mrad;
    int32_t vel_dq_mrad_s;
    int32_t torque_ff_mnm;
    static inline DeepRoboticsJointTorqueCmd sample() {
        DeepRoboticsJointTorqueCmd v;
        v.leg_index = INT32_C(0);
        v.joint_index = INT32_C(2);
        v.pos_q_mrad = INT32_C(-780);
        v.vel_dq_mrad_s = INT32_C(1500);
        v.torque_ff_mnm = INT32_C(12000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t raw;
        raw.leg_index = leg_index;
        raw.joint_index = joint_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.vel_dq_mrad_s = vel_dq_mrad_s;
        raw.torque_ff_mnm = torque_ff_mnm;
        return uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t raw;
        raw.leg_index = leg_index;
        raw.joint_index = joint_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.vel_dq_mrad_s = vel_dq_mrad_s;
        raw.torque_ff_mnm = torque_ff_mnm;
        return uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DeepRoboticsJointTorqueCmd &out) {
        uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t raw;
        if (!uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_decode(data, len, &raw)) return false;
        out.leg_index = raw.leg_index;
        out.joint_index = raw.joint_index;
        out.pos_q_mrad = raw.pos_q_mrad;
        out.vel_dq_mrad_s = raw.vel_dq_mrad_s;
        out.torque_ff_mnm = raw.torque_ff_mnm;
        return true;
    }
};

struct DeepRoboticsPayloadIoCmd {
    static const int32_t MAGIC = INT32_C(1464993539);
    static const size_t WIRE_BYTES = 24u;
    int32_t payload_rail_bit;
    int32_t lidar_power_bit;
    int32_t headlight_pct;
    int32_t gait_step_height_mm;
    int32_t aux_port_idx;
    static inline DeepRoboticsPayloadIoCmd sample() {
        DeepRoboticsPayloadIoCmd v;
        v.payload_rail_bit = INT32_C(1);
        v.lidar_power_bit = INT32_C(1);
        v.headlight_pct = INT32_C(75);
        v.gait_step_height_mm = INT32_C(90);
        v.aux_port_idx = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t raw;
        raw.payload_rail_bit = payload_rail_bit;
        raw.lidar_power_bit = lidar_power_bit;
        raw.headlight_pct = headlight_pct;
        raw.gait_step_height_mm = gait_step_height_mm;
        raw.aux_port_idx = aux_port_idx;
        return uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t raw;
        raw.payload_rail_bit = payload_rail_bit;
        raw.lidar_power_bit = lidar_power_bit;
        raw.headlight_pct = headlight_pct;
        raw.gait_step_height_mm = gait_step_height_mm;
        raw.aux_port_idx = aux_port_idx;
        return uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DeepRoboticsPayloadIoCmd &out) {
        uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t raw;
        if (!uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_decode(data, len, &raw)) return false;
        out.payload_rail_bit = raw.payload_rail_bit;
        out.lidar_power_bit = raw.lidar_power_bit;
        out.headlight_pct = raw.headlight_pct;
        out.gait_step_height_mm = raw.gait_step_height_mm;
        out.aux_port_idx = raw.aux_port_idx;
        return true;
    }
};

struct DeepRoboticsStateTelemetry {
    static const int32_t MAGIC = INT32_C(1464993540);
    static const size_t WIRE_BYTES = 24u;
    int32_t robot_mode_code;
    int32_t imu_roll_mrad;
    int32_t foot_contact_mask;
    int32_t batt_voltage_mv;
    int32_t joint_temp_mc;
    static inline DeepRoboticsStateTelemetry sample() {
        DeepRoboticsStateTelemetry v;
        v.robot_mode_code = INT32_C(2);
        v.imu_roll_mrad = INT32_C(8);
        v.foot_contact_mask = INT32_C(10);
        v.batt_voltage_mv = INT32_C(49500);
        v.joint_temp_mc = INT32_C(43000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_deep_robotics_deep_robotics_state_telemetry_t raw;
        raw.robot_mode_code = robot_mode_code;
        raw.imu_roll_mrad = imu_roll_mrad;
        raw.foot_contact_mask = foot_contact_mask;
        raw.batt_voltage_mv = batt_voltage_mv;
        raw.joint_temp_mc = joint_temp_mc;
        return uwrosv2_deep_robotics_deep_robotics_state_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_deep_robotics_deep_robotics_state_telemetry_t raw;
        raw.robot_mode_code = robot_mode_code;
        raw.imu_roll_mrad = imu_roll_mrad;
        raw.foot_contact_mask = foot_contact_mask;
        raw.batt_voltage_mv = batt_voltage_mv;
        raw.joint_temp_mc = joint_temp_mc;
        return uwrosv2_deep_robotics_deep_robotics_state_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DeepRoboticsStateTelemetry &out) {
        uwrosv2_deep_robotics_deep_robotics_state_telemetry_t raw;
        if (!uwrosv2_deep_robotics_deep_robotics_state_telemetry_decode(data, len, &raw)) return false;
        out.robot_mode_code = raw.robot_mode_code;
        out.imu_roll_mrad = raw.imu_roll_mrad;
        out.foot_contact_mask = raw.foot_contact_mask;
        out.batt_voltage_mv = raw.batt_voltage_mv;
        out.joint_temp_mc = raw.joint_temp_mc;
        return true;
    }
};

class DeepRoboticsGaitModeClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DeepRoboticsGaitModeClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_locomotion_gait(const DeepRoboticsGaitModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DeepRoboticsJointTorqueClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DeepRoboticsJointTorqueClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_leg_joint_command(const DeepRoboticsJointTorqueCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DeepRoboticsPayloadIoClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DeepRoboticsPayloadIoClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_payload_rails(const DeepRoboticsPayloadIoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DeepRoboticsStateTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DeepRoboticsStateTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_imu_and_contact(const DeepRoboticsStateTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_DEEP_ROBOTICS_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_DEEP_ROBOTICS_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_DEEP_ROBOTICS_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_DEEP_ROBOTICS_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_DEEP_ROBOTICS_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_DEEP_ROBOTICS_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_DEEP_ROBOTICS_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_deep_robotics_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_deep_robotics_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_deep_robotics_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_deep_robotics_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_deep_robotics_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_deep_robotics_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
