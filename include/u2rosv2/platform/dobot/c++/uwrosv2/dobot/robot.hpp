/* C++98+ dobot interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/dobot/robot.h>
#include <uwrosv2/dobot/observation.hpp>

namespace uwrosv2 { namespace dobot {

using ::u2ros_dobot_version;
using ::u2ros_dobot_profile;
using ::u2ros_dobot_encode;
using ::u2ros_dobot_decode;
using ::u2ros_dobot_feedback_submit;
using ::u2ros_dobot_feedback_take;
using ::u2ros_dobot_command_submit;
using ::u2ros_dobot_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_DOBOT_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_DOBOT_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_DOBOT_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_DOBOT_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_DOBOT_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_DOBOT_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_DOBOT_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_DOBOT_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_DOBOT_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_DOBOT_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_DOBOT_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_DOBOT_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_DOBOT_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_DOBOT_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_dobot_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_dobot_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_dobot_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_dobot_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_dobot_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_dobot_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_dobot_agp_page_t raw_p;
        if (!uwrosv2_dobot_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_dobot_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_dobot_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_dobot_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_dobot_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_dobot_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_dobot_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_dobot_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_dobot_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_dobot_client_version(); }
    inline uint32_t profile() const { return uwrosv2_dobot_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_dobot_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_dobot_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_dobot_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_dobot_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_dobot_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_dobot_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_dobot_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_dobot_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_dobot_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_dobot_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_dobot_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_dobot_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_dobot_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_dobot_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_DOBOT_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_DOBOT_DOMAIN_CONTROL_HZ;
static const int32_t DOBOT_MODE_INIT = UWROSV2_DOBOT_DOBOT_MODE_INIT;
static const int32_t DOBOT_MODE_BRAKE_OPEN = UWROSV2_DOBOT_DOBOT_MODE_BRAKE_OPEN;
static const int32_t DOBOT_MODE_POWEROFF = UWROSV2_DOBOT_DOBOT_MODE_POWEROFF;
static const int32_t DOBOT_MODE_DISABLED = UWROSV2_DOBOT_DOBOT_MODE_DISABLED;
static const int32_t DOBOT_MODE_ENABLE = UWROSV2_DOBOT_DOBOT_MODE_ENABLE;
static const int32_t DOBOT_MODE_RUNNING = UWROSV2_DOBOT_DOBOT_MODE_RUNNING;
static const int32_t DOBOT_MODE_ERROR = UWROSV2_DOBOT_DOBOT_MODE_ERROR;
static const int32_t DOBOT_SERVOJ_READY = UWROSV2_DOBOT_DOBOT_SERVOJ_READY;

struct DobotDashboardModeCmd {
    static const int32_t MAGIC = INT32_C(1464993793);
    static const size_t WIRE_BYTES = 24u;
    int32_t dashboard_op_code;
    int32_t speed_factor_pct;
    int32_t payload_g;
    int32_t user_frame_idx;
    int32_t clear_alarm_bit;
    static inline DobotDashboardModeCmd sample() {
        DobotDashboardModeCmd v;
        v.dashboard_op_code = INT32_C(5);
        v.speed_factor_pct = INT32_C(60);
        v.payload_g = INT32_C(1500);
        v.user_frame_idx = INT32_C(0);
        v.clear_alarm_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_dobot_dobot_dashboard_mode_cmd_t raw;
        raw.dashboard_op_code = dashboard_op_code;
        raw.speed_factor_pct = speed_factor_pct;
        raw.payload_g = payload_g;
        raw.user_frame_idx = user_frame_idx;
        raw.clear_alarm_bit = clear_alarm_bit;
        return uwrosv2_dobot_dobot_dashboard_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_dobot_dobot_dashboard_mode_cmd_t raw;
        raw.dashboard_op_code = dashboard_op_code;
        raw.speed_factor_pct = speed_factor_pct;
        raw.payload_g = payload_g;
        raw.user_frame_idx = user_frame_idx;
        raw.clear_alarm_bit = clear_alarm_bit;
        return uwrosv2_dobot_dobot_dashboard_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DobotDashboardModeCmd &out) {
        uwrosv2_dobot_dobot_dashboard_mode_cmd_t raw;
        if (!uwrosv2_dobot_dobot_dashboard_mode_cmd_decode(data, len, &raw)) return false;
        out.dashboard_op_code = raw.dashboard_op_code;
        out.speed_factor_pct = raw.speed_factor_pct;
        out.payload_g = raw.payload_g;
        out.user_frame_idx = raw.user_frame_idx;
        out.clear_alarm_bit = raw.clear_alarm_bit;
        return true;
    }
};

struct DobotMovJServoCmd {
    static const int32_t MAGIC = INT32_C(1464993794);
    static const size_t WIRE_BYTES = 24u;
    int32_t motion_cmd_code;
    int32_t axis_index;
    int32_t target_mdeg;
    int32_t vel_ratio_pct;
    int32_t acc_ratio_pct;
    static inline DobotMovJServoCmd sample() {
        DobotMovJServoCmd v;
        v.motion_cmd_code = INT32_C(1);
        v.axis_index = INT32_C(1);
        v.target_mdeg = INT32_C(30000);
        v.vel_ratio_pct = INT32_C(50);
        v.acc_ratio_pct = INT32_C(45);
        return v;
    }
    inline bool validate() const {
        uwrosv2_dobot_dobot_mov_j_servo_cmd_t raw;
        raw.motion_cmd_code = motion_cmd_code;
        raw.axis_index = axis_index;
        raw.target_mdeg = target_mdeg;
        raw.vel_ratio_pct = vel_ratio_pct;
        raw.acc_ratio_pct = acc_ratio_pct;
        return uwrosv2_dobot_dobot_mov_j_servo_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_dobot_dobot_mov_j_servo_cmd_t raw;
        raw.motion_cmd_code = motion_cmd_code;
        raw.axis_index = axis_index;
        raw.target_mdeg = target_mdeg;
        raw.vel_ratio_pct = vel_ratio_pct;
        raw.acc_ratio_pct = acc_ratio_pct;
        return uwrosv2_dobot_dobot_mov_j_servo_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DobotMovJServoCmd &out) {
        uwrosv2_dobot_dobot_mov_j_servo_cmd_t raw;
        if (!uwrosv2_dobot_dobot_mov_j_servo_cmd_decode(data, len, &raw)) return false;
        out.motion_cmd_code = raw.motion_cmd_code;
        out.axis_index = raw.axis_index;
        out.target_mdeg = raw.target_mdeg;
        out.vel_ratio_pct = raw.vel_ratio_pct;
        out.acc_ratio_pct = raw.acc_ratio_pct;
        return true;
    }
};

struct DobotToolIoCmd {
    static const int32_t MAGIC = INT32_C(1464993795);
    static const size_t WIRE_BYTES = 24u;
    int32_t tool_do_idx;
    int32_t tool_do_state;
    int32_t tool_ao_mv;
    int32_t collision_lvl;
    int32_t suction_enable_bit;
    static inline DobotToolIoCmd sample() {
        DobotToolIoCmd v;
        v.tool_do_idx = INT32_C(1);
        v.tool_do_state = INT32_C(1);
        v.tool_ao_mv = INT32_C(5000);
        v.collision_lvl = INT32_C(3);
        v.suction_enable_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_dobot_dobot_tool_io_cmd_t raw;
        raw.tool_do_idx = tool_do_idx;
        raw.tool_do_state = tool_do_state;
        raw.tool_ao_mv = tool_ao_mv;
        raw.collision_lvl = collision_lvl;
        raw.suction_enable_bit = suction_enable_bit;
        return uwrosv2_dobot_dobot_tool_io_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_dobot_dobot_tool_io_cmd_t raw;
        raw.tool_do_idx = tool_do_idx;
        raw.tool_do_state = tool_do_state;
        raw.tool_ao_mv = tool_ao_mv;
        raw.collision_lvl = collision_lvl;
        raw.suction_enable_bit = suction_enable_bit;
        return uwrosv2_dobot_dobot_tool_io_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DobotToolIoCmd &out) {
        uwrosv2_dobot_dobot_tool_io_cmd_t raw;
        if (!uwrosv2_dobot_dobot_tool_io_cmd_decode(data, len, &raw)) return false;
        out.tool_do_idx = raw.tool_do_idx;
        out.tool_do_state = raw.tool_do_state;
        out.tool_ao_mv = raw.tool_ao_mv;
        out.collision_lvl = raw.collision_lvl;
        out.suction_enable_bit = raw.suction_enable_bit;
        return true;
    }
};

struct DobotRealtimeTelemetry {
    static const int32_t MAGIC = INT32_C(1464993796);
    static const size_t WIRE_BYTES = 24u;
    int32_t robot_mode_code;
    int32_t error_status_flag;
    int32_t speed_scaling_pct;
    int32_t actual_q_mdeg;
    int32_t tool_di_mask;
    static inline DobotRealtimeTelemetry sample() {
        DobotRealtimeTelemetry v;
        v.robot_mode_code = INT32_C(5);
        v.error_status_flag = INT32_C(0);
        v.speed_scaling_pct = INT32_C(60);
        v.actual_q_mdeg = INT32_C(29980);
        v.tool_di_mask = INT32_C(3);
        return v;
    }
    inline bool validate() const {
        uwrosv2_dobot_dobot_realtime_telemetry_t raw;
        raw.robot_mode_code = robot_mode_code;
        raw.error_status_flag = error_status_flag;
        raw.speed_scaling_pct = speed_scaling_pct;
        raw.actual_q_mdeg = actual_q_mdeg;
        raw.tool_di_mask = tool_di_mask;
        return uwrosv2_dobot_dobot_realtime_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_dobot_dobot_realtime_telemetry_t raw;
        raw.robot_mode_code = robot_mode_code;
        raw.error_status_flag = error_status_flag;
        raw.speed_scaling_pct = speed_scaling_pct;
        raw.actual_q_mdeg = actual_q_mdeg;
        raw.tool_di_mask = tool_di_mask;
        return uwrosv2_dobot_dobot_realtime_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, DobotRealtimeTelemetry &out) {
        uwrosv2_dobot_dobot_realtime_telemetry_t raw;
        if (!uwrosv2_dobot_dobot_realtime_telemetry_decode(data, len, &raw)) return false;
        out.robot_mode_code = raw.robot_mode_code;
        out.error_status_flag = raw.error_status_flag;
        out.speed_scaling_pct = raw.speed_scaling_pct;
        out.actual_q_mdeg = raw.actual_q_mdeg;
        out.tool_di_mask = raw.tool_di_mask;
        return true;
    }
};

class DobotDashboardClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DobotDashboardClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t enable_and_clear_error(const DobotDashboardModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DobotMotionMoveClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DobotMotionMoveClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_mov_j_or_servo_j(const DobotMovJServoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DobotToolIoGripperClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DobotToolIoGripperClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_tool_digital_output(const DobotToolIoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class DobotRealtimeTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit DobotRealtimeTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t read_robot_status_packet(const DobotRealtimeTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_DOBOT_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_DOBOT_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_DOBOT_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_DOBOT_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_DOBOT_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_DOBOT_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_DOBOT_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_dobot_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_dobot_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_dobot_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_dobot_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_dobot_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_dobot_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
