/* C++98+ abb interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/abb/robot.h>
#include <uwrosv2/abb/observation.hpp>

namespace uwrosv2 { namespace abb {

using ::u2ros_abb_version;
using ::u2ros_abb_profile;
using ::u2ros_abb_encode;
using ::u2ros_abb_decode;
using ::u2ros_abb_feedback_submit;
using ::u2ros_abb_feedback_take;
using ::u2ros_abb_command_submit;
using ::u2ros_abb_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_ABB_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_ABB_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_ABB_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_ABB_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_ABB_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_ABB_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_ABB_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_ABB_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_ABB_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_ABB_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_ABB_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_ABB_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_ABB_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_ABB_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_abb_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_abb_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_abb_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_abb_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_abb_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_abb_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_abb_agp_page_t raw_p;
        if (!uwrosv2_abb_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_abb_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_abb_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_abb_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_abb_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_abb_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_abb_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_abb_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_abb_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_abb_client_version(); }
    inline uint32_t profile() const { return uwrosv2_abb_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_abb_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_abb_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_abb_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_abb_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_abb_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_abb_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_abb_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_abb_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_abb_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_abb_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_abb_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_abb_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_abb_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_abb_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[12];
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

static const size_t DOMAIN_DOF = UWROSV2_ABB_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_ABB_DOMAIN_CONTROL_HZ;
static const int32_t ABB_RWS_OPMODE_INIT = UWROSV2_ABB_ABB_RWS_OPMODE_INIT;
static const int32_t ABB_RWS_OPMODE_AUTO = UWROSV2_ABB_ABB_RWS_OPMODE_AUTO;
static const int32_t ABB_RWS_OPMODE_MANUAL_REDUCED = UWROSV2_ABB_ABB_RWS_OPMODE_MANUAL_REDUCED;
static const int32_t ABB_EGM_STATE_STOPPED = UWROSV2_ABB_ABB_EGM_STATE_STOPPED;
static const int32_t ABB_EGM_STATE_RUNNING = UWROSV2_ABB_ABB_EGM_STATE_RUNNING;
static const int32_t ABB_MOTORS_OFF = UWROSV2_ABB_ABB_MOTORS_OFF;
static const int32_t ABB_MOTORS_ON = UWROSV2_ABB_ABB_MOTORS_ON;
static const int32_t ABB_RAPID_EXEC_RUNNING = UWROSV2_ABB_ABB_RAPID_EXEC_RUNNING;

struct AbbRwsStateCmd {
    static const int32_t MAGIC = INT32_C(1464992001);
    static const size_t WIRE_BYTES = 24u;
    int32_t op_mode_code;
    int32_t motors_state;
    int32_t rapid_exec_flag;
    int32_t sm_addin_state;
    int32_t mech_unit_idx;
    static inline AbbRwsStateCmd sample() {
        AbbRwsStateCmd v;
        v.op_mode_code = INT32_C(1);
        v.motors_state = INT32_C(1);
        v.rapid_exec_flag = INT32_C(1);
        v.sm_addin_state = INT32_C(2);
        v.mech_unit_idx = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_abb_abb_rws_state_cmd_t raw;
        raw.op_mode_code = op_mode_code;
        raw.motors_state = motors_state;
        raw.rapid_exec_flag = rapid_exec_flag;
        raw.sm_addin_state = sm_addin_state;
        raw.mech_unit_idx = mech_unit_idx;
        return uwrosv2_abb_abb_rws_state_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_abb_abb_rws_state_cmd_t raw;
        raw.op_mode_code = op_mode_code;
        raw.motors_state = motors_state;
        raw.rapid_exec_flag = rapid_exec_flag;
        raw.sm_addin_state = sm_addin_state;
        raw.mech_unit_idx = mech_unit_idx;
        return uwrosv2_abb_abb_rws_state_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AbbRwsStateCmd &out) {
        uwrosv2_abb_abb_rws_state_cmd_t raw;
        if (!uwrosv2_abb_abb_rws_state_cmd_decode(data, len, &raw)) return false;
        out.op_mode_code = raw.op_mode_code;
        out.motors_state = raw.motors_state;
        out.rapid_exec_flag = raw.rapid_exec_flag;
        out.sm_addin_state = raw.sm_addin_state;
        out.mech_unit_idx = raw.mech_unit_idx;
        return true;
    }
};

struct AbbEgmJointCmd {
    static const int32_t MAGIC = INT32_C(1464992002);
    static const size_t WIRE_BYTES = 24u;
    int32_t egm_channel_idx;
    int32_t axis_index;
    int32_t joint_target_mdeg;
    int32_t speed_ref_mdeg_s;
    int32_t cond_min_ms;
    static inline AbbEgmJointCmd sample() {
        AbbEgmJointCmd v;
        v.egm_channel_idx = INT32_C(0);
        v.axis_index = INT32_C(2);
        v.joint_target_mdeg = INT32_C(45000);
        v.speed_ref_mdeg_s = INT32_C(25000);
        v.cond_min_ms = INT32_C(200);
        return v;
    }
    inline bool validate() const {
        uwrosv2_abb_abb_egm_joint_cmd_t raw;
        raw.egm_channel_idx = egm_channel_idx;
        raw.axis_index = axis_index;
        raw.joint_target_mdeg = joint_target_mdeg;
        raw.speed_ref_mdeg_s = speed_ref_mdeg_s;
        raw.cond_min_ms = cond_min_ms;
        return uwrosv2_abb_abb_egm_joint_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_abb_abb_egm_joint_cmd_t raw;
        raw.egm_channel_idx = egm_channel_idx;
        raw.axis_index = axis_index;
        raw.joint_target_mdeg = joint_target_mdeg;
        raw.speed_ref_mdeg_s = speed_ref_mdeg_s;
        raw.cond_min_ms = cond_min_ms;
        return uwrosv2_abb_abb_egm_joint_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AbbEgmJointCmd &out) {
        uwrosv2_abb_abb_egm_joint_cmd_t raw;
        if (!uwrosv2_abb_abb_egm_joint_cmd_decode(data, len, &raw)) return false;
        out.egm_channel_idx = raw.egm_channel_idx;
        out.axis_index = raw.axis_index;
        out.joint_target_mdeg = raw.joint_target_mdeg;
        out.speed_ref_mdeg_s = raw.speed_ref_mdeg_s;
        out.cond_min_ms = raw.cond_min_ms;
        return true;
    }
};

struct AbbRapidIoCmd {
    static const int32_t MAGIC = INT32_C(1464992003);
    static const size_t WIRE_BYTES = 24u;
    int32_t signal_port_idx;
    int32_t digital_out_val;
    int32_t analog_mv_out;
    int32_t rapid_task_idx;
    int32_t symbol_tag_id;
    static inline AbbRapidIoCmd sample() {
        AbbRapidIoCmd v;
        v.signal_port_idx = INT32_C(4);
        v.digital_out_val = INT32_C(1);
        v.analog_mv_out = INT32_C(5000);
        v.rapid_task_idx = INT32_C(0);
        v.symbol_tag_id = INT32_C(101);
        return v;
    }
    inline bool validate() const {
        uwrosv2_abb_abb_rapid_io_cmd_t raw;
        raw.signal_port_idx = signal_port_idx;
        raw.digital_out_val = digital_out_val;
        raw.analog_mv_out = analog_mv_out;
        raw.rapid_task_idx = rapid_task_idx;
        raw.symbol_tag_id = symbol_tag_id;
        return uwrosv2_abb_abb_rapid_io_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_abb_abb_rapid_io_cmd_t raw;
        raw.signal_port_idx = signal_port_idx;
        raw.digital_out_val = digital_out_val;
        raw.analog_mv_out = analog_mv_out;
        raw.rapid_task_idx = rapid_task_idx;
        raw.symbol_tag_id = symbol_tag_id;
        return uwrosv2_abb_abb_rapid_io_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AbbRapidIoCmd &out) {
        uwrosv2_abb_abb_rapid_io_cmd_t raw;
        if (!uwrosv2_abb_abb_rapid_io_cmd_decode(data, len, &raw)) return false;
        out.signal_port_idx = raw.signal_port_idx;
        out.digital_out_val = raw.digital_out_val;
        out.analog_mv_out = raw.analog_mv_out;
        out.rapid_task_idx = raw.rapid_task_idx;
        out.symbol_tag_id = raw.symbol_tag_id;
        return true;
    }
};

struct AbbEgmControllerTelemetry {
    static const int32_t MAGIC = INT32_C(1464992004);
    static const size_t WIRE_BYTES = 24u;
    int32_t ctrl_mode_code;
    int32_t egm_util_pct;
    int32_t axis_pos_mdeg;
    int32_t axis_vel_mdeg_s;
    int32_t motors_on_bit;
    static inline AbbEgmControllerTelemetry sample() {
        AbbEgmControllerTelemetry v;
        v.ctrl_mode_code = INT32_C(1);
        v.egm_util_pct = INT32_C(73);
        v.axis_pos_mdeg = INT32_C(44950);
        v.axis_vel_mdeg_s = INT32_C(12000);
        v.motors_on_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_abb_abb_egm_controller_telemetry_t raw;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.egm_util_pct = egm_util_pct;
        raw.axis_pos_mdeg = axis_pos_mdeg;
        raw.axis_vel_mdeg_s = axis_vel_mdeg_s;
        raw.motors_on_bit = motors_on_bit;
        return uwrosv2_abb_abb_egm_controller_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_abb_abb_egm_controller_telemetry_t raw;
        raw.ctrl_mode_code = ctrl_mode_code;
        raw.egm_util_pct = egm_util_pct;
        raw.axis_pos_mdeg = axis_pos_mdeg;
        raw.axis_vel_mdeg_s = axis_vel_mdeg_s;
        raw.motors_on_bit = motors_on_bit;
        return uwrosv2_abb_abb_egm_controller_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AbbEgmControllerTelemetry &out) {
        uwrosv2_abb_abb_egm_controller_telemetry_t raw;
        if (!uwrosv2_abb_abb_egm_controller_telemetry_decode(data, len, &raw)) return false;
        out.ctrl_mode_code = raw.ctrl_mode_code;
        out.egm_util_pct = raw.egm_util_pct;
        out.axis_pos_mdeg = raw.axis_pos_mdeg;
        out.axis_vel_mdeg_s = raw.axis_vel_mdeg_s;
        out.motors_on_bit = raw.motors_on_bit;
        return true;
    }
};

class AbbRwsStateMachineClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AbbRwsStateMachineClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_auto_motors_and_rapid(const AbbRwsStateCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AbbEgmGuidanceClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AbbEgmGuidanceClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t send_egm_joint_reference(const AbbEgmJointCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AbbRapidIoClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AbbRapidIoClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t write_signal_and_symbol(const AbbRapidIoCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AbbControllerMonitorClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AbbControllerMonitorClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t monitor_controller_state(const AbbEgmControllerTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_ABB_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_ABB_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_ABB_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_ABB_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_ABB_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_ABB_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_ABB_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_abb_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_abb_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_abb_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_abb_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_abb_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_abb_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
