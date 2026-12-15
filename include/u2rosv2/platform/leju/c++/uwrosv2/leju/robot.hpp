/* C++98+ leju interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/leju/robot.h>
#include <uwrosv2/leju/observation.hpp>

namespace uwrosv2 { namespace leju {

using ::u2ros_leju_version;
using ::u2ros_leju_profile;
using ::u2ros_leju_encode;
using ::u2ros_leju_decode;
using ::u2ros_leju_feedback_submit;
using ::u2ros_leju_feedback_take;
using ::u2ros_leju_command_submit;
using ::u2ros_leju_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_LEJU_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_LEJU_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_LEJU_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_LEJU_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_LEJU_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_LEJU_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_LEJU_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_LEJU_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_LEJU_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_LEJU_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_LEJU_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_LEJU_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_LEJU_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_LEJU_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_leju_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_leju_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_leju_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_leju_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_leju_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_leju_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_leju_agp_page_t raw_p;
        if (!uwrosv2_leju_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_leju_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_leju_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_leju_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_leju_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_leju_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_leju_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_leju_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_leju_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_leju_client_version(); }
    inline uint32_t profile() const { return uwrosv2_leju_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_leju_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_leju_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_leju_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_leju_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_leju_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_leju_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_leju_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_leju_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_leju_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_leju_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_leju_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_leju_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_leju_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_leju_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_LEJU_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_LEJU_DOMAIN_CONTROL_HZ;
static const int32_t KUAVO_PHASE_PASSIVE = UWROSV2_LEJU_KUAVO_PHASE_PASSIVE;
static const int32_t KUAVO_PHASE_STAND = UWROSV2_LEJU_KUAVO_PHASE_STAND;
static const int32_t KUAVO_PHASE_TROT_WALK = UWROSV2_LEJU_KUAVO_PHASE_TROT_WALK;
static const int32_t KUAVO_PHASE_ARM_TRAJ = UWROSV2_LEJU_KUAVO_PHASE_ARM_TRAJ;
static const int32_t KUAVO_ARM_MODE_AUTO = UWROSV2_LEJU_KUAVO_ARM_MODE_AUTO;
static const int32_t KUAVO_HAND_SIDE_LEFT = UWROSV2_LEJU_KUAVO_HAND_SIDE_LEFT;
static const int32_t KUAVO_HAND_SIDE_RIGHT = UWROSV2_LEJU_KUAVO_HAND_SIDE_RIGHT;
static const int32_t KUAVO_BMS_NORMAL = UWROSV2_LEJU_KUAVO_BMS_NORMAL;

struct KuavoPhaseModeCmd {
    static const int32_t MAGIC = INT32_C(1464996353);
    static const size_t WIRE_BYTES = 24u;
    int32_t gait_phase_code;
    int32_t arm_ctrl_mode;
    int32_t chassis_enable_bit;
    int32_t calib_zero_bit;
    int32_t watchdog_ms;
    static inline KuavoPhaseModeCmd sample() {
        KuavoPhaseModeCmd v;
        v.gait_phase_code = INT32_C(2);
        v.arm_ctrl_mode = INT32_C(2);
        v.chassis_enable_bit = INT32_C(1);
        v.calib_zero_bit = INT32_C(0);
        v.watchdog_ms = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_leju_kuavo_phase_mode_cmd_t raw;
        raw.gait_phase_code = gait_phase_code;
        raw.arm_ctrl_mode = arm_ctrl_mode;
        raw.chassis_enable_bit = chassis_enable_bit;
        raw.calib_zero_bit = calib_zero_bit;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_leju_kuavo_phase_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_leju_kuavo_phase_mode_cmd_t raw;
        raw.gait_phase_code = gait_phase_code;
        raw.arm_ctrl_mode = arm_ctrl_mode;
        raw.chassis_enable_bit = chassis_enable_bit;
        raw.calib_zero_bit = calib_zero_bit;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_leju_kuavo_phase_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KuavoPhaseModeCmd &out) {
        uwrosv2_leju_kuavo_phase_mode_cmd_t raw;
        if (!uwrosv2_leju_kuavo_phase_mode_cmd_decode(data, len, &raw)) return false;
        out.gait_phase_code = raw.gait_phase_code;
        out.arm_ctrl_mode = raw.arm_ctrl_mode;
        out.chassis_enable_bit = raw.chassis_enable_bit;
        out.calib_zero_bit = raw.calib_zero_bit;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct KuavoWholeBodyJointCmd {
    static const int32_t MAGIC = INT32_C(1464996354);
    static const size_t WIRE_BYTES = 24u;
    int32_t joint_slot_idx;
    int32_t q_des_mrad;
    int32_t dq_des_mrad_s;
    int32_t cmd_vx_mm_s;
    int32_t cmd_wz_mrad_s;
    static inline KuavoWholeBodyJointCmd sample() {
        KuavoWholeBodyJointCmd v;
        v.joint_slot_idx = INT32_C(4);
        v.q_des_mrad = INT32_C(320);
        v.dq_des_mrad_s = INT32_C(600);
        v.cmd_vx_mm_s = INT32_C(450);
        v.cmd_wz_mrad_s = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_leju_kuavo_whole_body_joint_cmd_t raw;
        raw.joint_slot_idx = joint_slot_idx;
        raw.q_des_mrad = q_des_mrad;
        raw.dq_des_mrad_s = dq_des_mrad_s;
        raw.cmd_vx_mm_s = cmd_vx_mm_s;
        raw.cmd_wz_mrad_s = cmd_wz_mrad_s;
        return uwrosv2_leju_kuavo_whole_body_joint_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_leju_kuavo_whole_body_joint_cmd_t raw;
        raw.joint_slot_idx = joint_slot_idx;
        raw.q_des_mrad = q_des_mrad;
        raw.dq_des_mrad_s = dq_des_mrad_s;
        raw.cmd_vx_mm_s = cmd_vx_mm_s;
        raw.cmd_wz_mrad_s = cmd_wz_mrad_s;
        return uwrosv2_leju_kuavo_whole_body_joint_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KuavoWholeBodyJointCmd &out) {
        uwrosv2_leju_kuavo_whole_body_joint_cmd_t raw;
        if (!uwrosv2_leju_kuavo_whole_body_joint_cmd_decode(data, len, &raw)) return false;
        out.joint_slot_idx = raw.joint_slot_idx;
        out.q_des_mrad = raw.q_des_mrad;
        out.dq_des_mrad_s = raw.dq_des_mrad_s;
        out.cmd_vx_mm_s = raw.cmd_vx_mm_s;
        out.cmd_wz_mrad_s = raw.cmd_wz_mrad_s;
        return true;
    }
};

struct KuavoDexHandHeadCmd {
    static const int32_t MAGIC = INT32_C(1464996355);
    static const size_t WIRE_BYTES = 24u;
    int32_t hand_side_code;
    int32_t finger_mask;
    int32_t grasp_permille;
    int32_t head_yaw_mrad;
    int32_t head_pitch_mrad;
    static inline KuavoDexHandHeadCmd sample() {
        KuavoDexHandHeadCmd v;
        v.hand_side_code = INT32_C(1);
        v.finger_mask = INT32_C(31);
        v.grasp_permille = INT32_C(700);
        v.head_yaw_mrad = INT32_C(100);
        v.head_pitch_mrad = INT32_C(-150);
        return v;
    }
    inline bool validate() const {
        uwrosv2_leju_kuavo_dex_hand_head_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.finger_mask = finger_mask;
        raw.grasp_permille = grasp_permille;
        raw.head_yaw_mrad = head_yaw_mrad;
        raw.head_pitch_mrad = head_pitch_mrad;
        return uwrosv2_leju_kuavo_dex_hand_head_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_leju_kuavo_dex_hand_head_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.finger_mask = finger_mask;
        raw.grasp_permille = grasp_permille;
        raw.head_yaw_mrad = head_yaw_mrad;
        raw.head_pitch_mrad = head_pitch_mrad;
        return uwrosv2_leju_kuavo_dex_hand_head_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KuavoDexHandHeadCmd &out) {
        uwrosv2_leju_kuavo_dex_hand_head_cmd_t raw;
        if (!uwrosv2_leju_kuavo_dex_hand_head_cmd_decode(data, len, &raw)) return false;
        out.hand_side_code = raw.hand_side_code;
        out.finger_mask = raw.finger_mask;
        out.grasp_permille = raw.grasp_permille;
        out.head_yaw_mrad = raw.head_yaw_mrad;
        out.head_pitch_mrad = raw.head_pitch_mrad;
        return true;
    }
};

struct KuavoHumanoidTelemetry {
    static const int32_t MAGIC = INT32_C(1464996356);
    static const size_t WIRE_BYTES = 24u;
    int32_t gait_phase_code;
    int32_t pack_voltage_mv;
    int32_t batt_soc_pct;
    int32_t joint_q_mrad;
    int32_t temp_max_mc;
    static inline KuavoHumanoidTelemetry sample() {
        KuavoHumanoidTelemetry v;
        v.gait_phase_code = INT32_C(2);
        v.pack_voltage_mv = INT32_C(51200);
        v.batt_soc_pct = INT32_C(86);
        v.joint_q_mrad = INT32_C(318);
        v.temp_max_mc = INT32_C(38500);
        return v;
    }
    inline bool validate() const {
        uwrosv2_leju_kuavo_humanoid_telemetry_t raw;
        raw.gait_phase_code = gait_phase_code;
        raw.pack_voltage_mv = pack_voltage_mv;
        raw.batt_soc_pct = batt_soc_pct;
        raw.joint_q_mrad = joint_q_mrad;
        raw.temp_max_mc = temp_max_mc;
        return uwrosv2_leju_kuavo_humanoid_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_leju_kuavo_humanoid_telemetry_t raw;
        raw.gait_phase_code = gait_phase_code;
        raw.pack_voltage_mv = pack_voltage_mv;
        raw.batt_soc_pct = batt_soc_pct;
        raw.joint_q_mrad = joint_q_mrad;
        raw.temp_max_mc = temp_max_mc;
        return uwrosv2_leju_kuavo_humanoid_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, KuavoHumanoidTelemetry &out) {
        uwrosv2_leju_kuavo_humanoid_telemetry_t raw;
        if (!uwrosv2_leju_kuavo_humanoid_telemetry_decode(data, len, &raw)) return false;
        out.gait_phase_code = raw.gait_phase_code;
        out.pack_voltage_mv = raw.pack_voltage_mv;
        out.batt_soc_pct = raw.batt_soc_pct;
        out.joint_q_mrad = raw.joint_q_mrad;
        out.temp_max_mc = raw.temp_max_mc;
        return true;
    }
};

class KuavoPhaseLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KuavoPhaseLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t change_gait_phase_and_arm_mode(const KuavoPhaseModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KuavoWholeBodyMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KuavoWholeBodyMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_whole_body_cmd(const KuavoWholeBodyJointCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KuavoDexHandHeadClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KuavoDexHandHeadClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t control_dex_hand_and_head(const KuavoDexHandHeadCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class KuavoHumanoidTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit KuavoHumanoidTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t read_battery_and_sensors(const KuavoHumanoidTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_LEJU_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_LEJU_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_LEJU_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_LEJU_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_LEJU_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_LEJU_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_LEJU_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_leju_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_leju_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_leju_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_leju_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_leju_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_leju_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
