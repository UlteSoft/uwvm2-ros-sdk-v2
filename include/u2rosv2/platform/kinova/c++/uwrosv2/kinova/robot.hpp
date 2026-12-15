/* C++98+ kinova interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/kinova/robot.h>
#include <uwrosv2/kinova/observation.hpp>

namespace uwrosv2 { namespace kinova {

using ::u2ros_kinova_version;
using ::u2ros_kinova_profile;
using ::u2ros_kinova_encode;
using ::u2ros_kinova_decode;
using ::u2ros_kinova_feedback_submit;
using ::u2ros_kinova_feedback_take;
using ::u2ros_kinova_command_submit;
using ::u2ros_kinova_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_KINOVA_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_KINOVA_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_KINOVA_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_KINOVA_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_KINOVA_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_KINOVA_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_KINOVA_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_KINOVA_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_KINOVA_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_KINOVA_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_KINOVA_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_KINOVA_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_KINOVA_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_KINOVA_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_kinova_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_kinova_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_kinova_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_kinova_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_kinova_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_kinova_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_kinova_agp_page_t raw_p;
        if (!uwrosv2_kinova_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_kinova_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_kinova_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_kinova_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_kinova_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_kinova_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_kinova_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_kinova_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_kinova_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_kinova_client_version(); }
    inline uint32_t profile() const { return uwrosv2_kinova_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kinova_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kinova_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kinova_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kinova_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kinova_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kinova_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kinova_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kinova_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kinova_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kinova_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kinova_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_kinova_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kinova_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_kinova_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[56];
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

static const size_t DOMAIN_DOF = UWROSV2_KINOVA_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_KINOVA_DOMAIN_CONTROL_HZ;
static const int32_t KORTEX_SERVO_SINGLE_LEVEL = UWROSV2_KINOVA_KORTEX_SERVO_SINGLE_LEVEL;
static const int32_t KORTEX_SERVO_LOW_LEVEL = UWROSV2_KINOVA_KORTEX_SERVO_LOW_LEVEL;
static const int32_t KORTEX_ARM_READY = UWROSV2_KINOVA_KORTEX_ARM_READY;
static const int32_t KORTEX_FAULT_CLEAR = UWROSV2_KINOVA_KORTEX_FAULT_CLEAR;
static const int32_t KORTEX_CTRL_POSITION = UWROSV2_KINOVA_KORTEX_CTRL_POSITION;
static const int32_t KORTEX_CTRL_TORQUE = UWROSV2_KINOVA_KORTEX_CTRL_TORQUE;
static const int32_t KORTEX_GRIPPER_POSITION = UWROSV2_KINOVA_KORTEX_GRIPPER_POSITION;
static const int32_t KORTEX_TOOL_TWIST = UWROSV2_KINOVA_KORTEX_TOOL_TWIST;

struct KortexServoingModeCmd {
    static const int32_t MAGIC = INT32_C(1464995841);
    static const size_t WIRE_BYTES = 24u;
    int32_t servoing_mode_code;
    int32_t ctrl_mode_code;
    int32_t clear_faults_bit;
    int32_t brake_engage_bit;
    int32_t session_id;
    static inline KortexServoingModeCmd sample() {
        KortexServoingModeCmd v;
        v.servoing_mode_code = INT32_C(3);
        v.ctrl_mode_code = INT32_C(1);
        v.clear_faults_bit = INT32_C(1);
        v.brake_engage_bit = INT32_C(0);
        v.session_id = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_kinova_kortex_servoing_mode_cmd_t raw;
        raw.servoing_mode_code = servoing_mode_code;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.clear_faults_bit = clear_faults_bit;
        raw.brake_engage_bit = brake_engage_bit;
        raw.session_id = session_id;
        return uwrosv2_kinova_kortex_servoing_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_kinova_kortex_servoing_mode_cmd_t raw;
        raw.servoing_mode_code = servoing_mode_code;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.clear_faults_bit = clear_faults_bit;
        raw.brake_engage_bit = brake_engage_bit;
        raw.session_id = session_id;
        return uwrosv2_kinova_kortex_servoing_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KortexServoingModeCmd &out) {
        uwrosv2_kinova_kortex_servoing_mode_cmd_t raw;
        if (!uwrosv2_kinova_kortex_servoing_mode_cmd_decode(data, len, &raw)) return false;
        out.servoing_mode_code = raw.servoing_mode_code;
        out.ctrl_mode_code = raw.ctrl_mode_code;
        out.clear_faults_bit = raw.clear_faults_bit;
        out.brake_engage_bit = raw.brake_engage_bit;
        out.session_id = raw.session_id;
        return true;
    }
};

struct KortexCyclicActuatorCmd {
    static const int32_t MAGIC = INT32_C(1464995842);
    static const size_t WIRE_BYTES = 24u;
    int32_t actuator_idx;
    int32_t cmd_flags;
    int32_t position_mdeg;
    int32_t velocity_mdeg_s;
    int32_t torque_mnm;
    static inline KortexCyclicActuatorCmd sample() {
        KortexCyclicActuatorCmd v;
        v.actuator_idx = INT32_C(2);
        v.cmd_flags = INT32_C(1);
        v.position_mdeg = INT32_C(90000);
        v.velocity_mdeg_s = INT32_C(12000);
        v.torque_mnm = INT32_C(4200);
        return v;
    }
    inline bool validate() const {
        uwrosv2_kinova_kortex_cyclic_actuator_cmd_t raw;
        raw.actuator_idx = actuator_idx;
        raw.cmd_flags = cmd_flags;
        raw.position_mdeg = position_mdeg;
        raw.velocity_mdeg_s = velocity_mdeg_s;
        raw.torque_mnm = torque_mnm;
        return uwrosv2_kinova_kortex_cyclic_actuator_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_kinova_kortex_cyclic_actuator_cmd_t raw;
        raw.actuator_idx = actuator_idx;
        raw.cmd_flags = cmd_flags;
        raw.position_mdeg = position_mdeg;
        raw.velocity_mdeg_s = velocity_mdeg_s;
        raw.torque_mnm = torque_mnm;
        return uwrosv2_kinova_kortex_cyclic_actuator_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KortexCyclicActuatorCmd &out) {
        uwrosv2_kinova_kortex_cyclic_actuator_cmd_t raw;
        if (!uwrosv2_kinova_kortex_cyclic_actuator_cmd_decode(data, len, &raw)) return false;
        out.actuator_idx = raw.actuator_idx;
        out.cmd_flags = raw.cmd_flags;
        out.position_mdeg = raw.position_mdeg;
        out.velocity_mdeg_s = raw.velocity_mdeg_s;
        out.torque_mnm = raw.torque_mnm;
        return true;
    }
};

struct KortexGripperFingerCmd {
    static const int32_t MAGIC = INT32_C(1464995843);
    static const size_t WIRE_BYTES = 24u;
    int32_t gripper_mode_code;
    int32_t finger_id;
    int32_t position_permille;
    int32_t speed_permille;
    int32_t force_permille;
    static inline KortexGripperFingerCmd sample() {
        KortexGripperFingerCmd v;
        v.gripper_mode_code = INT32_C(3);
        v.finger_id = INT32_C(0);
        v.position_permille = INT32_C(480);
        v.speed_permille = INT32_C(500);
        v.force_permille = INT32_C(350);
        return v;
    }
    inline bool validate() const {
        uwrosv2_kinova_kortex_gripper_finger_cmd_t raw;
        raw.gripper_mode_code = gripper_mode_code;
        raw.finger_id = finger_id;
        raw.position_permille = position_permille;
        raw.speed_permille = speed_permille;
        raw.force_permille = force_permille;
        return uwrosv2_kinova_kortex_gripper_finger_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_kinova_kortex_gripper_finger_cmd_t raw;
        raw.gripper_mode_code = gripper_mode_code;
        raw.finger_id = finger_id;
        raw.position_permille = position_permille;
        raw.speed_permille = speed_permille;
        raw.force_permille = force_permille;
        return uwrosv2_kinova_kortex_gripper_finger_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KortexGripperFingerCmd &out) {
        uwrosv2_kinova_kortex_gripper_finger_cmd_t raw;
        if (!uwrosv2_kinova_kortex_gripper_finger_cmd_decode(data, len, &raw)) return false;
        out.gripper_mode_code = raw.gripper_mode_code;
        out.finger_id = raw.finger_id;
        out.position_permille = raw.position_permille;
        out.speed_permille = raw.speed_permille;
        out.force_permille = raw.force_permille;
        return true;
    }
};

struct KortexCyclicTelemetry {
    static const int32_t MAGIC = INT32_C(1464995844);
    static const size_t WIRE_BYTES = 24u;
    int32_t arm_state_code;
    int32_t bus_voltage_mv;
    int32_t actuator_pos_mdeg;
    int32_t motor_current_ma;
    int32_t fault_bank_a;
    static inline KortexCyclicTelemetry sample() {
        KortexCyclicTelemetry v;
        v.arm_state_code = INT32_C(3);
        v.bus_voltage_mv = INT32_C(24100);
        v.actuator_pos_mdeg = INT32_C(89980);
        v.motor_current_ma = INT32_C(1450);
        v.fault_bank_a = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_kinova_kortex_cyclic_telemetry_t raw;
        raw.arm_state_code = arm_state_code;
        raw.bus_voltage_mv = bus_voltage_mv;
        raw.actuator_pos_mdeg = actuator_pos_mdeg;
        raw.motor_current_ma = motor_current_ma;
        raw.fault_bank_a = fault_bank_a;
        return uwrosv2_kinova_kortex_cyclic_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_kinova_kortex_cyclic_telemetry_t raw;
        raw.arm_state_code = arm_state_code;
        raw.bus_voltage_mv = bus_voltage_mv;
        raw.actuator_pos_mdeg = actuator_pos_mdeg;
        raw.motor_current_ma = motor_current_ma;
        raw.fault_bank_a = fault_bank_a;
        return uwrosv2_kinova_kortex_cyclic_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KortexCyclicTelemetry &out) {
        uwrosv2_kinova_kortex_cyclic_telemetry_t raw;
        if (!uwrosv2_kinova_kortex_cyclic_telemetry_decode(data, len, &raw)) return false;
        out.arm_state_code = raw.arm_state_code;
        out.bus_voltage_mv = raw.bus_voltage_mv;
        out.actuator_pos_mdeg = raw.actuator_pos_mdeg;
        out.motor_current_ma = raw.motor_current_ma;
        out.fault_bank_a = raw.fault_bank_a;
        return true;
    }
};

class KortexBaseConfigClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KortexBaseConfigClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_servoing_and_faults(const KortexServoingModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KortexBaseCyclicClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KortexBaseCyclicClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t refresh_cyclic_actuator_cmd(const KortexCyclicActuatorCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KortexGripperClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KortexGripperClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_gripper_command(const KortexGripperFingerCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KortexFeedbackTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KortexFeedbackTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_actuator_cyclic_feedback(const KortexCyclicTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_KINOVA_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_KINOVA_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_KINOVA_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_KINOVA_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_KINOVA_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_KINOVA_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_KINOVA_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_kinova_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_kinova_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_kinova_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_kinova_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_kinova_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_kinova_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
