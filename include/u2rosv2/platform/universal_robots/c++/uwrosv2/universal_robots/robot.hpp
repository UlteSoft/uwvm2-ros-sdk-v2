/* C++98+ universal_robots interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/universal_robots/robot.h>
#include <uwrosv2/universal_robots/observation.hpp>

namespace uwrosv2 { namespace universal_robots {

using ::u2ros_universal_robots_version;
using ::u2ros_universal_robots_profile;
using ::u2ros_universal_robots_encode;
using ::u2ros_universal_robots_decode;
using ::u2ros_universal_robots_feedback_submit;
using ::u2ros_universal_robots_feedback_take;
using ::u2ros_universal_robots_command_submit;
using ::u2ros_universal_robots_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_UNIVERSAL_ROBOTS_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_UNIVERSAL_ROBOTS_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_UNIVERSAL_ROBOTS_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_UNIVERSAL_ROBOTS_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_UNIVERSAL_ROBOTS_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_UNIVERSAL_ROBOTS_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_UNIVERSAL_ROBOTS_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_UNIVERSAL_ROBOTS_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_UNIVERSAL_ROBOTS_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_UNIVERSAL_ROBOTS_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_UNIVERSAL_ROBOTS_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_UNIVERSAL_ROBOTS_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_UNIVERSAL_ROBOTS_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_UNIVERSAL_ROBOTS_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_universal_robots_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_universal_robots_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_universal_robots_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_universal_robots_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_universal_robots_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_universal_robots_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_universal_robots_agp_page_t raw_p;
        if (!uwrosv2_universal_robots_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_universal_robots_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_universal_robots_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_universal_robots_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_universal_robots_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_universal_robots_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_universal_robots_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_universal_robots_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_universal_robots_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_universal_robots_client_version(); }
    inline uint32_t profile() const { return uwrosv2_universal_robots_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_universal_robots_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_universal_robots_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_universal_robots_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_universal_robots_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_universal_robots_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_universal_robots_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_universal_robots_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_universal_robots_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_universal_robots_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_universal_robots_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_universal_robots_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_universal_robots_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_universal_robots_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_universal_robots_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[8];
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

static const size_t DOMAIN_DOF = UWROSV2_UNIVERSAL_ROBOTS_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_UNIVERSAL_ROBOTS_DOMAIN_CONTROL_HZ;
static const int32_t UR_MODE_POWER_OFF = UWROSV2_UNIVERSAL_ROBOTS_UR_MODE_POWER_OFF;
static const int32_t UR_MODE_IDLE = UWROSV2_UNIVERSAL_ROBOTS_UR_MODE_IDLE;
static const int32_t UR_MODE_RUNNING = UWROSV2_UNIVERSAL_ROBOTS_UR_MODE_RUNNING;
static const int32_t UR_SAFETY_NORMAL = UWROSV2_UNIVERSAL_ROBOTS_UR_SAFETY_NORMAL;
static const int32_t UR_SAFETY_PROTECTIVE_STOP = UWROSV2_UNIVERSAL_ROBOTS_UR_SAFETY_PROTECTIVE_STOP;
static const int32_t UR_PROG_STOPPED = UWROSV2_UNIVERSAL_ROBOTS_UR_PROG_STOPPED;
static const int32_t UR_PROG_PLAYING = UWROSV2_UNIVERSAL_ROBOTS_UR_PROG_PLAYING;
static const int32_t UR_TOOL_VOLTAGE_24V = UWROSV2_UNIVERSAL_ROBOTS_UR_TOOL_VOLTAGE_24V;

struct UrDashboardModeCmd {
    static const int32_t MAGIC = INT32_C(1465000449);
    static const size_t WIRE_BYTES = 24u;
    int32_t dashboard_op_code;
    int32_t robot_mode_target;
    int32_t safety_reset_bit;
    int32_t program_slot_id;
    int32_t speed_slider_pct;
    static inline UrDashboardModeCmd sample() {
        UrDashboardModeCmd v;
        v.dashboard_op_code = INT32_C(1);
        v.robot_mode_target = INT32_C(7);
        v.safety_reset_bit = INT32_C(1);
        v.program_slot_id = INT32_C(12);
        v.speed_slider_pct = INT32_C(80);
        return v;
    }
    inline bool validate() const {
        uwrosv2_universal_robots_ur_dashboard_mode_cmd_t raw;
        raw.dashboard_op_code = dashboard_op_code;
        raw.robot_mode_target = robot_mode_target;
        raw.safety_reset_bit = safety_reset_bit;
        raw.program_slot_id = program_slot_id;
        raw.speed_slider_pct = speed_slider_pct;
        return uwrosv2_universal_robots_ur_dashboard_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_universal_robots_ur_dashboard_mode_cmd_t raw;
        raw.dashboard_op_code = dashboard_op_code;
        raw.robot_mode_target = robot_mode_target;
        raw.safety_reset_bit = safety_reset_bit;
        raw.program_slot_id = program_slot_id;
        raw.speed_slider_pct = speed_slider_pct;
        return uwrosv2_universal_robots_ur_dashboard_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, UrDashboardModeCmd &out) {
        uwrosv2_universal_robots_ur_dashboard_mode_cmd_t raw;
        if (!uwrosv2_universal_robots_ur_dashboard_mode_cmd_decode(data, len, &raw)) return false;
        out.dashboard_op_code = raw.dashboard_op_code;
        out.robot_mode_target = raw.robot_mode_target;
        out.safety_reset_bit = raw.safety_reset_bit;
        out.program_slot_id = raw.program_slot_id;
        out.speed_slider_pct = raw.speed_slider_pct;
        return true;
    }
};

struct UrRtdeServoJCmd {
    static const int32_t MAGIC = INT32_C(1465000450);
    static const size_t WIRE_BYTES = 24u;
    int32_t axis_index;
    int32_t q_des_mrad;
    int32_t dq_des_mrad_s;
    int32_t lookahead_ms;
    int32_t gain_p;
    static inline UrRtdeServoJCmd sample() {
        UrRtdeServoJCmd v;
        v.axis_index = INT32_C(2);
        v.q_des_mrad = INT32_C(1570);
        v.dq_des_mrad_s = INT32_C(900);
        v.lookahead_ms = INT32_C(100);
        v.gain_p = INT32_C(300);
        return v;
    }
    inline bool validate() const {
        uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t raw;
        raw.axis_index = axis_index;
        raw.q_des_mrad = q_des_mrad;
        raw.dq_des_mrad_s = dq_des_mrad_s;
        raw.lookahead_ms = lookahead_ms;
        raw.gain_p = gain_p;
        return uwrosv2_universal_robots_ur_rtde_servo_j_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t raw;
        raw.axis_index = axis_index;
        raw.q_des_mrad = q_des_mrad;
        raw.dq_des_mrad_s = dq_des_mrad_s;
        raw.lookahead_ms = lookahead_ms;
        raw.gain_p = gain_p;
        return uwrosv2_universal_robots_ur_rtde_servo_j_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, UrRtdeServoJCmd &out) {
        uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t raw;
        if (!uwrosv2_universal_robots_ur_rtde_servo_j_cmd_decode(data, len, &raw)) return false;
        out.axis_index = raw.axis_index;
        out.q_des_mrad = raw.q_des_mrad;
        out.dq_des_mrad_s = raw.dq_des_mrad_s;
        out.lookahead_ms = raw.lookahead_ms;
        out.gain_p = raw.gain_p;
        return true;
    }
};

struct UrToolIoPayloadCmd {
    static const int32_t MAGIC = INT32_C(1465000451);
    static const size_t WIRE_BYTES = 24u;
    int32_t tool_voltage_v;
    int32_t dout_pin_idx;
    int32_t dout_level_bit;
    int32_t payload_mass_g;
    int32_t aout_permille;
    static inline UrToolIoPayloadCmd sample() {
        UrToolIoPayloadCmd v;
        v.tool_voltage_v = INT32_C(24);
        v.dout_pin_idx = INT32_C(2);
        v.dout_level_bit = INT32_C(1);
        v.payload_mass_g = INT32_C(1250);
        v.aout_permille = INT32_C(500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_universal_robots_ur_tool_io_payload_cmd_t raw;
        raw.tool_voltage_v = tool_voltage_v;
        raw.dout_pin_idx = dout_pin_idx;
        raw.dout_level_bit = dout_level_bit;
        raw.payload_mass_g = payload_mass_g;
        raw.aout_permille = aout_permille;
        return uwrosv2_universal_robots_ur_tool_io_payload_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_universal_robots_ur_tool_io_payload_cmd_t raw;
        raw.tool_voltage_v = tool_voltage_v;
        raw.dout_pin_idx = dout_pin_idx;
        raw.dout_level_bit = dout_level_bit;
        raw.payload_mass_g = payload_mass_g;
        raw.aout_permille = aout_permille;
        return uwrosv2_universal_robots_ur_tool_io_payload_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, UrToolIoPayloadCmd &out) {
        uwrosv2_universal_robots_ur_tool_io_payload_cmd_t raw;
        if (!uwrosv2_universal_robots_ur_tool_io_payload_cmd_decode(data, len, &raw)) return false;
        out.tool_voltage_v = raw.tool_voltage_v;
        out.dout_pin_idx = raw.dout_pin_idx;
        out.dout_level_bit = raw.dout_level_bit;
        out.payload_mass_g = raw.payload_mass_g;
        out.aout_permille = raw.aout_permille;
        return true;
    }
};

struct UrRtdeReceiveTelemetry {
    static const int32_t MAGIC = INT32_C(1465000452);
    static const size_t WIRE_BYTES = 24u;
    int32_t robot_mode_code;
    int32_t safety_mode_code;
    int32_t program_running;
    int32_t actual_q_mrad;
    int32_t speed_scaling_pct;
    static inline UrRtdeReceiveTelemetry sample() {
        UrRtdeReceiveTelemetry v;
        v.robot_mode_code = INT32_C(7);
        v.safety_mode_code = INT32_C(1);
        v.program_running = INT32_C(1);
        v.actual_q_mrad = INT32_C(1569);
        v.speed_scaling_pct = INT32_C(80);
        return v;
    }
    inline bool validate() const {
        uwrosv2_universal_robots_ur_rtde_receive_telemetry_t raw;
        raw.robot_mode_code = robot_mode_code;
        raw.safety_mode_code = safety_mode_code;
        raw.program_running = program_running;
        raw.actual_q_mrad = actual_q_mrad;
        raw.speed_scaling_pct = speed_scaling_pct;
        return uwrosv2_universal_robots_ur_rtde_receive_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_universal_robots_ur_rtde_receive_telemetry_t raw;
        raw.robot_mode_code = robot_mode_code;
        raw.safety_mode_code = safety_mode_code;
        raw.program_running = program_running;
        raw.actual_q_mrad = actual_q_mrad;
        raw.speed_scaling_pct = speed_scaling_pct;
        return uwrosv2_universal_robots_ur_rtde_receive_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, UrRtdeReceiveTelemetry &out) {
        uwrosv2_universal_robots_ur_rtde_receive_telemetry_t raw;
        if (!uwrosv2_universal_robots_ur_rtde_receive_telemetry_decode(data, len, &raw)) return false;
        out.robot_mode_code = raw.robot_mode_code;
        out.safety_mode_code = raw.safety_mode_code;
        out.program_running = raw.program_running;
        out.actual_q_mrad = raw.actual_q_mrad;
        out.speed_scaling_pct = raw.speed_scaling_pct;
        return true;
    }
};

class UrDashboardClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit UrDashboardClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t power_on_and_release_brakes(const UrDashboardModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class UrRtdeControlClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit UrRtdeControlClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_rtde_servo_j(const UrRtdeServoJCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class UrToolIoClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit UrToolIoClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_tool_voltage_and_payload(const UrToolIoPayloadCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class UrRtdeReceiveClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit UrRtdeReceiveClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t read_rtde_and_safety_status(const UrRtdeReceiveTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_universal_robots_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_universal_robots_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_universal_robots_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_universal_robots_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_universal_robots_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_universal_robots_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
