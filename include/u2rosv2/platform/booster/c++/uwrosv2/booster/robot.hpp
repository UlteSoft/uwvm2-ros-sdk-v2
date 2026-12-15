/* C++98+ booster interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/booster/robot.h>
#include <uwrosv2/booster/observation.hpp>

namespace uwrosv2 { namespace booster {

using ::u2ros_booster_version;
using ::u2ros_booster_profile;
using ::u2ros_booster_encode;
using ::u2ros_booster_decode;
using ::u2ros_booster_feedback_submit;
using ::u2ros_booster_feedback_take;
using ::u2ros_booster_command_submit;
using ::u2ros_booster_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_BOOSTER_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_BOOSTER_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_BOOSTER_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_BOOSTER_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_BOOSTER_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_BOOSTER_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_BOOSTER_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_BOOSTER_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_BOOSTER_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_BOOSTER_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_BOOSTER_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_BOOSTER_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_BOOSTER_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_BOOSTER_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_booster_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_booster_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_booster_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_booster_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_booster_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_booster_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_booster_agp_page_t raw_p;
        if (!uwrosv2_booster_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_booster_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_booster_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_booster_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_booster_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_booster_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_booster_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_booster_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_booster_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_booster_client_version(); }
    inline uint32_t profile() const { return uwrosv2_booster_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_booster_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_booster_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_booster_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_booster_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_booster_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_booster_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_booster_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_booster_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_booster_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_booster_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_booster_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_booster_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_booster_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_booster_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_BOOSTER_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_BOOSTER_DOMAIN_CONTROL_HZ;
static const int32_t BOOSTER_MODE_DAMPING = UWROSV2_BOOSTER_BOOSTER_MODE_DAMPING;
static const int32_t BOOSTER_MODE_PREPARE = UWROSV2_BOOSTER_BOOSTER_MODE_PREPARE;
static const int32_t BOOSTER_MODE_WALKING = UWROSV2_BOOSTER_BOOSTER_MODE_WALKING;
static const int32_t BOOSTER_MODE_CUSTOM = UWROSV2_BOOSTER_BOOSTER_MODE_CUSTOM;
static const int32_t BOOSTER_HAND_LEFT = UWROSV2_BOOSTER_BOOSTER_HAND_LEFT;
static const int32_t BOOSTER_HAND_RIGHT = UWROSV2_BOOSTER_BOOSTER_HAND_RIGHT;
static const int32_t BOOSTER_LED_READY = UWROSV2_BOOSTER_BOOSTER_LED_READY;
static const int32_t BOOSTER_SUBTITLE_EN = UWROSV2_BOOSTER_BOOSTER_SUBTITLE_EN;

struct BoosterLocoModeCmd {
    static const int32_t MAGIC = INT32_C(1464992769);
    static const size_t WIRE_BYTES = 24u;
    int32_t loco_mode_code;
    int32_t prepare_height_mm;
    int32_t gait_enable_bit;
    int32_t recover_trigger_bit;
    int32_t api_token_id;
    static inline BoosterLocoModeCmd sample() {
        BoosterLocoModeCmd v;
        v.loco_mode_code = INT32_C(2);
        v.prepare_height_mm = INT32_C(680);
        v.gait_enable_bit = INT32_C(1);
        v.recover_trigger_bit = INT32_C(0);
        v.api_token_id = INT32_C(2001);
        return v;
    }
    inline bool validate() const {
        uwrosv2_booster_booster_loco_mode_cmd_t raw;
        raw.loco_mode_code = loco_mode_code;
        raw.prepare_height_mm = prepare_height_mm;
        raw.gait_enable_bit = gait_enable_bit;
        raw.recover_trigger_bit = recover_trigger_bit;
        raw.api_token_id = api_token_id;
        return uwrosv2_booster_booster_loco_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_booster_booster_loco_mode_cmd_t raw;
        raw.loco_mode_code = loco_mode_code;
        raw.prepare_height_mm = prepare_height_mm;
        raw.gait_enable_bit = gait_enable_bit;
        raw.recover_trigger_bit = recover_trigger_bit;
        raw.api_token_id = api_token_id;
        return uwrosv2_booster_booster_loco_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, BoosterLocoModeCmd &out) {
        uwrosv2_booster_booster_loco_mode_cmd_t raw;
        if (!uwrosv2_booster_booster_loco_mode_cmd_decode(data, len, &raw)) return false;
        out.loco_mode_code = raw.loco_mode_code;
        out.prepare_height_mm = raw.prepare_height_mm;
        out.gait_enable_bit = raw.gait_enable_bit;
        out.recover_trigger_bit = raw.recover_trigger_bit;
        out.api_token_id = raw.api_token_id;
        return true;
    }
};

struct BoosterLowMotorCmd {
    static const int32_t MAGIC = INT32_C(1464992770);
    static const size_t WIRE_BYTES = 24u;
    int32_t motor_slot_idx;
    int32_t pos_q_mrad;
    int32_t vel_dq_mrad_s;
    int32_t kp_gain_milli;
    int32_t kd_gain_milli;
    static inline BoosterLowMotorCmd sample() {
        BoosterLowMotorCmd v;
        v.motor_slot_idx = INT32_C(4);
        v.pos_q_mrad = INT32_C(350);
        v.vel_dq_mrad_s = INT32_C(900);
        v.kp_gain_milli = INT32_C(45000);
        v.kd_gain_milli = INT32_C(2500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_booster_booster_low_motor_cmd_t raw;
        raw.motor_slot_idx = motor_slot_idx;
        raw.pos_q_mrad = pos_q_mrad;
        raw.vel_dq_mrad_s = vel_dq_mrad_s;
        raw.kp_gain_milli = kp_gain_milli;
        raw.kd_gain_milli = kd_gain_milli;
        return uwrosv2_booster_booster_low_motor_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_booster_booster_low_motor_cmd_t raw;
        raw.motor_slot_idx = motor_slot_idx;
        raw.pos_q_mrad = pos_q_mrad;
        raw.vel_dq_mrad_s = vel_dq_mrad_s;
        raw.kp_gain_milli = kp_gain_milli;
        raw.kd_gain_milli = kd_gain_milli;
        return uwrosv2_booster_booster_low_motor_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, BoosterLowMotorCmd &out) {
        uwrosv2_booster_booster_low_motor_cmd_t raw;
        if (!uwrosv2_booster_booster_low_motor_cmd_decode(data, len, &raw)) return false;
        out.motor_slot_idx = raw.motor_slot_idx;
        out.pos_q_mrad = raw.pos_q_mrad;
        out.vel_dq_mrad_s = raw.vel_dq_mrad_s;
        out.kp_gain_milli = raw.kp_gain_milli;
        out.kd_gain_milli = raw.kd_gain_milli;
        return true;
    }
};

struct BoosterHeadHandAuxCmd {
    static const int32_t MAGIC = INT32_C(1464992771);
    static const size_t WIRE_BYTES = 24u;
    int32_t hand_side_code;
    int32_t head_pitch_mrad;
    int32_t head_yaw_mrad;
    int32_t hand_close_permille;
    int32_t led_pattern_code;
    static inline BoosterHeadHandAuxCmd sample() {
        BoosterHeadHandAuxCmd v;
        v.hand_side_code = INT32_C(0);
        v.head_pitch_mrad = INT32_C(150);
        v.head_yaw_mrad = INT32_C(-100);
        v.hand_close_permille = INT32_C(500);
        v.led_pattern_code = INT32_C(2);
        return v;
    }
    inline bool validate() const {
        uwrosv2_booster_booster_head_hand_aux_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.head_pitch_mrad = head_pitch_mrad;
        raw.head_yaw_mrad = head_yaw_mrad;
        raw.hand_close_permille = hand_close_permille;
        raw.led_pattern_code = led_pattern_code;
        return uwrosv2_booster_booster_head_hand_aux_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_booster_booster_head_hand_aux_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.head_pitch_mrad = head_pitch_mrad;
        raw.head_yaw_mrad = head_yaw_mrad;
        raw.hand_close_permille = hand_close_permille;
        raw.led_pattern_code = led_pattern_code;
        return uwrosv2_booster_booster_head_hand_aux_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, BoosterHeadHandAuxCmd &out) {
        uwrosv2_booster_booster_head_hand_aux_cmd_t raw;
        if (!uwrosv2_booster_booster_head_hand_aux_cmd_decode(data, len, &raw)) return false;
        out.hand_side_code = raw.hand_side_code;
        out.head_pitch_mrad = raw.head_pitch_mrad;
        out.head_yaw_mrad = raw.head_yaw_mrad;
        out.hand_close_permille = raw.hand_close_permille;
        out.led_pattern_code = raw.led_pattern_code;
        return true;
    }
};

struct BoosterDiagTelemetry {
    static const int32_t MAGIC = INT32_C(1464992772);
    static const size_t WIRE_BYTES = 24u;
    int32_t loco_mode_code;
    int32_t imu_pitch_mrad;
    int32_t body_vx_mm_s;
    int32_t batt_soc_pct;
    int32_t temp_max_mc;
    static inline BoosterDiagTelemetry sample() {
        BoosterDiagTelemetry v;
        v.loco_mode_code = INT32_C(2);
        v.imu_pitch_mrad = INT32_C(12);
        v.body_vx_mm_s = INT32_C(800);
        v.batt_soc_pct = INT32_C(89);
        v.temp_max_mc = INT32_C(41200);
        return v;
    }
    inline bool validate() const {
        uwrosv2_booster_booster_diag_telemetry_t raw;
        raw.loco_mode_code = loco_mode_code;
        raw.imu_pitch_mrad = imu_pitch_mrad;
        raw.body_vx_mm_s = body_vx_mm_s;
        raw.batt_soc_pct = batt_soc_pct;
        raw.temp_max_mc = temp_max_mc;
        return uwrosv2_booster_booster_diag_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_booster_booster_diag_telemetry_t raw;
        raw.loco_mode_code = loco_mode_code;
        raw.imu_pitch_mrad = imu_pitch_mrad;
        raw.body_vx_mm_s = body_vx_mm_s;
        raw.batt_soc_pct = batt_soc_pct;
        raw.temp_max_mc = temp_max_mc;
        return uwrosv2_booster_booster_diag_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, BoosterDiagTelemetry &out) {
        uwrosv2_booster_booster_diag_telemetry_t raw;
        if (!uwrosv2_booster_booster_diag_telemetry_decode(data, len, &raw)) return false;
        out.loco_mode_code = raw.loco_mode_code;
        out.imu_pitch_mrad = raw.imu_pitch_mrad;
        out.body_vx_mm_s = raw.body_vx_mm_s;
        out.batt_soc_pct = raw.batt_soc_pct;
        out.temp_max_mc = raw.temp_max_mc;
        return true;
    }
};

class BoosterLocoModeClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit BoosterLocoModeClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t change_locomotion_mode(const BoosterLocoModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class BoosterLowMotorClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit BoosterLowMotorClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_low_level_motor_cmd(const BoosterLowMotorCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class BoosterHeadHandAuxClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit BoosterHeadHandAuxClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t rotate_head_and_control_hand(const BoosterHeadHandAuxCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class BoosterDiagTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit BoosterDiagTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_imu_and_motor_diag(const BoosterDiagTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_BOOSTER_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_BOOSTER_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_BOOSTER_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_BOOSTER_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_BOOSTER_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_BOOSTER_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_BOOSTER_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_booster_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_booster_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_booster_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_booster_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_booster_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_booster_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
