/* C++98+ fourier interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/fourier/robot.h>
#include <uwrosv2/fourier/observation.hpp>

namespace uwrosv2 { namespace fourier {

using ::u2ros_fourier_version;
using ::u2ros_fourier_profile;
using ::u2ros_fourier_encode;
using ::u2ros_fourier_decode;
using ::u2ros_fourier_feedback_submit;
using ::u2ros_fourier_feedback_take;
using ::u2ros_fourier_command_submit;
using ::u2ros_fourier_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_FOURIER_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_FOURIER_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_FOURIER_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_FOURIER_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_FOURIER_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_FOURIER_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_FOURIER_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_FOURIER_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_FOURIER_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_FOURIER_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_FOURIER_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_FOURIER_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_FOURIER_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_FOURIER_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_fourier_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_fourier_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_fourier_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_fourier_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_fourier_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_fourier_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_fourier_agp_page_t raw_p;
        if (!uwrosv2_fourier_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_fourier_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_fourier_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_fourier_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_fourier_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_fourier_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_fourier_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_fourier_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_fourier_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_fourier_client_version(); }
    inline uint32_t profile() const { return uwrosv2_fourier_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fourier_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fourier_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fourier_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fourier_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fourier_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fourier_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fourier_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fourier_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fourier_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fourier_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fourier_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_fourier_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fourier_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_fourier_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_FOURIER_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_FOURIER_DOMAIN_CONTROL_HZ;
static const int32_t FOURIER_FSM_PASSIVE = UWROSV2_FOURIER_FOURIER_FSM_PASSIVE;
static const int32_t FOURIER_FSM_STAND_UP = UWROSV2_FOURIER_FOURIER_FSM_STAND_UP;
static const int32_t FOURIER_FSM_WALK = UWROSV2_FOURIER_FOURIER_FSM_WALK;
static const int32_t FOURIER_FSM_RL_CONTROL = UWROSV2_FOURIER_FOURIER_FSM_RL_CONTROL;
static const int32_t FOURIER_PD_LOW_LEVEL = UWROSV2_FOURIER_FOURIER_PD_LOW_LEVEL;
static const int32_t FOURIER_HAND_LEFT = UWROSV2_FOURIER_FOURIER_HAND_LEFT;
static const int32_t FOURIER_HAND_RIGHT = UWROSV2_FOURIER_FOURIER_HAND_RIGHT;
static const int32_t FOURIER_UPPER_ACTIVE = UWROSV2_FOURIER_FOURIER_UPPER_ACTIVE;

struct FourierFsmStateCmd {
    static const int32_t MAGIC = INT32_C(1464995073);
    static const size_t WIRE_BYTES = 24u;
    int32_t fsm_state_code;
    int32_t upper_mode_code;
    int32_t vx_cmd_mm_s;
    int32_t vyaw_mrad_s;
    int32_t safety_stand_bit;
    static inline FourierFsmStateCmd sample() {
        FourierFsmStateCmd v;
        v.fsm_state_code = INT32_C(2);
        v.upper_mode_code = INT32_C(1);
        v.vx_cmd_mm_s = INT32_C(500);
        v.vyaw_mrad_s = INT32_C(0);
        v.safety_stand_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_fourier_fourier_fsm_state_cmd_t raw;
        raw.fsm_state_code = fsm_state_code;
        raw.upper_mode_code = upper_mode_code;
        raw.vx_cmd_mm_s = vx_cmd_mm_s;
        raw.vyaw_mrad_s = vyaw_mrad_s;
        raw.safety_stand_bit = safety_stand_bit;
        return uwrosv2_fourier_fourier_fsm_state_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_fourier_fourier_fsm_state_cmd_t raw;
        raw.fsm_state_code = fsm_state_code;
        raw.upper_mode_code = upper_mode_code;
        raw.vx_cmd_mm_s = vx_cmd_mm_s;
        raw.vyaw_mrad_s = vyaw_mrad_s;
        raw.safety_stand_bit = safety_stand_bit;
        return uwrosv2_fourier_fourier_fsm_state_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FourierFsmStateCmd &out) {
        uwrosv2_fourier_fourier_fsm_state_cmd_t raw;
        if (!uwrosv2_fourier_fourier_fsm_state_cmd_decode(data, len, &raw)) return false;
        out.fsm_state_code = raw.fsm_state_code;
        out.upper_mode_code = raw.upper_mode_code;
        out.vx_cmd_mm_s = raw.vx_cmd_mm_s;
        out.vyaw_mrad_s = raw.vyaw_mrad_s;
        out.safety_stand_bit = raw.safety_stand_bit;
        return true;
    }
};

struct FourierWholeBodyPdCmd {
    static const int32_t MAGIC = INT32_C(1464995074);
    static const size_t WIRE_BYTES = 24u;
    int32_t body_segment_code;
    int32_t joint_index;
    int32_t q_des_mrad;
    int32_t dq_des_mrad_s;
    int32_t kp_gain_milli;
    static inline FourierWholeBodyPdCmd sample() {
        FourierWholeBodyPdCmd v;
        v.body_segment_code = INT32_C(0);
        v.joint_index = INT32_C(5);
        v.q_des_mrad = INT32_C(250);
        v.dq_des_mrad_s = INT32_C(400);
        v.kp_gain_milli = INT32_C(120000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_fourier_fourier_whole_body_pd_cmd_t raw;
        raw.body_segment_code = body_segment_code;
        raw.joint_index = joint_index;
        raw.q_des_mrad = q_des_mrad;
        raw.dq_des_mrad_s = dq_des_mrad_s;
        raw.kp_gain_milli = kp_gain_milli;
        return uwrosv2_fourier_fourier_whole_body_pd_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_fourier_fourier_whole_body_pd_cmd_t raw;
        raw.body_segment_code = body_segment_code;
        raw.joint_index = joint_index;
        raw.q_des_mrad = q_des_mrad;
        raw.dq_des_mrad_s = dq_des_mrad_s;
        raw.kp_gain_milli = kp_gain_milli;
        return uwrosv2_fourier_fourier_whole_body_pd_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FourierWholeBodyPdCmd &out) {
        uwrosv2_fourier_fourier_whole_body_pd_cmd_t raw;
        if (!uwrosv2_fourier_fourier_whole_body_pd_cmd_decode(data, len, &raw)) return false;
        out.body_segment_code = raw.body_segment_code;
        out.joint_index = raw.joint_index;
        out.q_des_mrad = raw.q_des_mrad;
        out.dq_des_mrad_s = raw.dq_des_mrad_s;
        out.kp_gain_milli = raw.kp_gain_milli;
        return true;
    }
};

struct FourierDexHandCmd {
    static const int32_t MAGIC = INT32_C(1464995075);
    static const size_t WIRE_BYTES = 24u;
    int32_t hand_side_code;
    int32_t finger_idx;
    int32_t angle_permille;
    int32_t force_cap_mn;
    int32_t speed_permille;
    static inline FourierDexHandCmd sample() {
        FourierDexHandCmd v;
        v.hand_side_code = INT32_C(1);
        v.finger_idx = INT32_C(0);
        v.angle_permille = INT32_C(650);
        v.force_cap_mn = INT32_C(6000);
        v.speed_permille = INT32_C(500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_fourier_fourier_dex_hand_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.finger_idx = finger_idx;
        raw.angle_permille = angle_permille;
        raw.force_cap_mn = force_cap_mn;
        raw.speed_permille = speed_permille;
        return uwrosv2_fourier_fourier_dex_hand_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_fourier_fourier_dex_hand_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.finger_idx = finger_idx;
        raw.angle_permille = angle_permille;
        raw.force_cap_mn = force_cap_mn;
        raw.speed_permille = speed_permille;
        return uwrosv2_fourier_fourier_dex_hand_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FourierDexHandCmd &out) {
        uwrosv2_fourier_fourier_dex_hand_cmd_t raw;
        if (!uwrosv2_fourier_fourier_dex_hand_cmd_decode(data, len, &raw)) return false;
        out.hand_side_code = raw.hand_side_code;
        out.finger_idx = raw.finger_idx;
        out.angle_permille = raw.angle_permille;
        out.force_cap_mn = raw.force_cap_mn;
        out.speed_permille = raw.speed_permille;
        return true;
    }
};

struct FourierAuroraTelemetry {
    static const int32_t MAGIC = INT32_C(1464995076);
    static const size_t WIRE_BYTES = 24u;
    int32_t fsm_state_code;
    int32_t base_vx_mm_s;
    int32_t joint_q_mrad;
    int32_t imu_pitch_mrad;
    int32_t batt_soc_pct;
    static inline FourierAuroraTelemetry sample() {
        FourierAuroraTelemetry v;
        v.fsm_state_code = INT32_C(2);
        v.base_vx_mm_s = INT32_C(495);
        v.joint_q_mrad = INT32_C(248);
        v.imu_pitch_mrad = INT32_C(15);
        v.batt_soc_pct = INT32_C(91);
        return v;
    }
    inline bool validate() const {
        uwrosv2_fourier_fourier_aurora_telemetry_t raw;
        raw.fsm_state_code = fsm_state_code;
        raw.base_vx_mm_s = base_vx_mm_s;
        raw.joint_q_mrad = joint_q_mrad;
        raw.imu_pitch_mrad = imu_pitch_mrad;
        raw.batt_soc_pct = batt_soc_pct;
        return uwrosv2_fourier_fourier_aurora_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_fourier_fourier_aurora_telemetry_t raw;
        raw.fsm_state_code = fsm_state_code;
        raw.base_vx_mm_s = base_vx_mm_s;
        raw.joint_q_mrad = joint_q_mrad;
        raw.imu_pitch_mrad = imu_pitch_mrad;
        raw.batt_soc_pct = batt_soc_pct;
        return uwrosv2_fourier_fourier_aurora_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, FourierAuroraTelemetry &out) {
        uwrosv2_fourier_fourier_aurora_telemetry_t raw;
        if (!uwrosv2_fourier_fourier_aurora_telemetry_decode(data, len, &raw)) return false;
        out.fsm_state_code = raw.fsm_state_code;
        out.base_vx_mm_s = raw.base_vx_mm_s;
        out.joint_q_mrad = raw.joint_q_mrad;
        out.imu_pitch_mrad = raw.imu_pitch_mrad;
        out.batt_soc_pct = raw.batt_soc_pct;
        return true;
    }
};

class FourierFsmLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FourierFsmLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_aurora_fsm_state(const FourierFsmStateCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FourierWholeBodyPdClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FourierWholeBodyPdClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_joint_pd_command(const FourierWholeBodyPdCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FourierDexHandClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FourierDexHandClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_dex_hand_fingers(const FourierDexHandCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class FourierAuroraTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit FourierAuroraTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_aurora_state(const FourierAuroraTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_FOURIER_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_FOURIER_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_FOURIER_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_FOURIER_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_FOURIER_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_FOURIER_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_FOURIER_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_fourier_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_fourier_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_fourier_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_fourier_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_fourier_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_fourier_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
