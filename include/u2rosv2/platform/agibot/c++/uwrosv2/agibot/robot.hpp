/* C++98+ agibot interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/agibot/robot.h>
#include <uwrosv2/agibot/observation.hpp>

namespace uwrosv2 { namespace agibot {

using ::u2ros_agibot_version;
using ::u2ros_agibot_encode;
using ::u2ros_agibot_decode;
using ::u2ros_agibot_feedback_submit;
using ::u2ros_agibot_feedback_take;
using ::u2ros_agibot_command_submit;
using ::u2ros_agibot_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_AGIBOT_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_AGIBOT_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_AGIBOT_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_AGIBOT_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_AGIBOT_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_AGIBOT_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_AGIBOT_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_AGIBOT_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_AGIBOT_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_AGIBOT_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_AGIBOT_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_AGIBOT_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_AGIBOT_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_AGIBOT_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_agibot_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_agibot_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_agibot_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_agibot_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_agibot_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_agibot_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_agibot_agp_page_t raw_p;
        if (!uwrosv2_agibot_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_agibot_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_agibot_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_agibot_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_agibot_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_agibot_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_agibot_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_agibot_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_agibot_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_agibot_client_version(); }
    inline uint32_t profile() const { return uwrosv2_agibot_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agibot_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agibot_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agibot_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agibot_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agibot_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agibot_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agibot_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agibot_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agibot_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agibot_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agibot_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_agibot_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agibot_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_agibot_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_AGIBOT_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_AGIBOT_DOMAIN_CONTROL_HZ;
static const int32_t AIMDK_ACTION_IDLE = UWROSV2_AGIBOT_AIMDK_ACTION_IDLE;
static const int32_t AIMDK_ACTION_JOINT_CONTROL = UWROSV2_AGIBOT_AIMDK_ACTION_JOINT_CONTROL;
static const int32_t AIMDK_ACTION_WHOLE_BODY = UWROSV2_AGIBOT_AIMDK_ACTION_WHOLE_BODY;
static const int32_t AIMDK_HAND_OMNI = UWROSV2_AGIBOT_AIMDK_HAND_OMNI;
static const int32_t AIMDK_AUDIO_DUPLEX = UWROSV2_AGIBOT_AIMDK_AUDIO_DUPLEX;
static const int32_t AIMDK_POWER_ACTIVE = UWROSV2_AGIBOT_AIMDK_POWER_ACTIVE;
static const int32_t AIMDK_SAFETY_OK = UWROSV2_AGIBOT_AIMDK_SAFETY_OK;
static const int32_t AIMDK_SAFETY_ESTOP = UWROSV2_AGIBOT_AIMDK_SAFETY_ESTOP;

struct AimdkLifecycleCmd {
    static const int32_t MAGIC = INT32_C(1464992257);
    static const size_t WIRE_BYTES = 24u;
    int32_t action_mode_code;
    int32_t power_domain_idx;
    int32_t enable_motion_bit;
    int32_t head_follow_bit;
    int32_t watchdog_ms;
    static inline AimdkLifecycleCmd sample() {
        AimdkLifecycleCmd v;
        v.action_mode_code = INT32_C(2);
        v.power_domain_idx = INT32_C(1);
        v.enable_motion_bit = INT32_C(1);
        v.head_follow_bit = INT32_C(1);
        v.watchdog_ms = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_agibot_aimdk_lifecycle_cmd_t raw;
        raw.action_mode_code = action_mode_code;
        raw.power_domain_idx = power_domain_idx;
        raw.enable_motion_bit = enable_motion_bit;
        raw.head_follow_bit = head_follow_bit;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_agibot_aimdk_lifecycle_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_agibot_aimdk_lifecycle_cmd_t raw;
        raw.action_mode_code = action_mode_code;
        raw.power_domain_idx = power_domain_idx;
        raw.enable_motion_bit = enable_motion_bit;
        raw.head_follow_bit = head_follow_bit;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_agibot_aimdk_lifecycle_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AimdkLifecycleCmd &out) {
        uwrosv2_agibot_aimdk_lifecycle_cmd_t raw;
        if (!uwrosv2_agibot_aimdk_lifecycle_cmd_decode(data, len, &raw)) return false;
        out.action_mode_code = raw.action_mode_code;
        out.power_domain_idx = raw.power_domain_idx;
        out.enable_motion_bit = raw.enable_motion_bit;
        out.head_follow_bit = raw.head_follow_bit;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct AimdkWholeBodyJointCmd {
    static const int32_t MAGIC = INT32_C(1464992258);
    static const size_t WIRE_BYTES = 24u;
    int32_t limb_group_idx;
    int32_t joint_slot_idx;
    int32_t pos_target_mrad;
    int32_t vel_limit_mrad_s;
    int32_t effort_limit_mnm;
    static inline AimdkWholeBodyJointCmd sample() {
        AimdkWholeBodyJointCmd v;
        v.limb_group_idx = INT32_C(1);
        v.joint_slot_idx = INT32_C(6);
        v.pos_target_mrad = INT32_C(520);
        v.vel_limit_mrad_s = INT32_C(1200);
        v.effort_limit_mnm = INT32_C(22000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_agibot_aimdk_whole_body_joint_cmd_t raw;
        raw.limb_group_idx = limb_group_idx;
        raw.joint_slot_idx = joint_slot_idx;
        raw.pos_target_mrad = pos_target_mrad;
        raw.vel_limit_mrad_s = vel_limit_mrad_s;
        raw.effort_limit_mnm = effort_limit_mnm;
        return uwrosv2_agibot_aimdk_whole_body_joint_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_agibot_aimdk_whole_body_joint_cmd_t raw;
        raw.limb_group_idx = limb_group_idx;
        raw.joint_slot_idx = joint_slot_idx;
        raw.pos_target_mrad = pos_target_mrad;
        raw.vel_limit_mrad_s = vel_limit_mrad_s;
        raw.effort_limit_mnm = effort_limit_mnm;
        return uwrosv2_agibot_aimdk_whole_body_joint_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AimdkWholeBodyJointCmd &out) {
        uwrosv2_agibot_aimdk_whole_body_joint_cmd_t raw;
        if (!uwrosv2_agibot_aimdk_whole_body_joint_cmd_decode(data, len, &raw)) return false;
        out.limb_group_idx = raw.limb_group_idx;
        out.joint_slot_idx = raw.joint_slot_idx;
        out.pos_target_mrad = raw.pos_target_mrad;
        out.vel_limit_mrad_s = raw.vel_limit_mrad_s;
        out.effort_limit_mnm = raw.effort_limit_mnm;
        return true;
    }
};

struct AimdkDexHandCmd {
    static const int32_t MAGIC = INT32_C(1464992259);
    static const size_t WIRE_BYTES = 24u;
    int32_t hand_side_code;
    int32_t finger_mask;
    int32_t closure_permille;
    int32_t speed_permille;
    int32_t tactile_cap_mn;
    static inline AimdkDexHandCmd sample() {
        AimdkDexHandCmd v;
        v.hand_side_code = INT32_C(1);
        v.finger_mask = INT32_C(31);
        v.closure_permille = INT32_C(680);
        v.speed_permille = INT32_C(450);
        v.tactile_cap_mn = INT32_C(8000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_agibot_aimdk_dex_hand_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.finger_mask = finger_mask;
        raw.closure_permille = closure_permille;
        raw.speed_permille = speed_permille;
        raw.tactile_cap_mn = tactile_cap_mn;
        return uwrosv2_agibot_aimdk_dex_hand_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_agibot_aimdk_dex_hand_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.finger_mask = finger_mask;
        raw.closure_permille = closure_permille;
        raw.speed_permille = speed_permille;
        raw.tactile_cap_mn = tactile_cap_mn;
        return uwrosv2_agibot_aimdk_dex_hand_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AimdkDexHandCmd &out) {
        uwrosv2_agibot_aimdk_dex_hand_cmd_t raw;
        if (!uwrosv2_agibot_aimdk_dex_hand_cmd_decode(data, len, &raw)) return false;
        out.hand_side_code = raw.hand_side_code;
        out.finger_mask = raw.finger_mask;
        out.closure_permille = raw.closure_permille;
        out.speed_permille = raw.speed_permille;
        out.tactile_cap_mn = raw.tactile_cap_mn;
        return true;
    }
};

struct AimdkSystemTelemetry {
    static const int32_t MAGIC = INT32_C(1464992260);
    static const size_t WIRE_BYTES = 24u;
    int32_t system_state_code;
    int32_t active_dof_cnt;
    int32_t pack_voltage_mv;
    int32_t joint_pos_mrad;
    int32_t safety_fault_mask;
    static inline AimdkSystemTelemetry sample() {
        AimdkSystemTelemetry v;
        v.system_state_code = INT32_C(2);
        v.active_dof_cnt = INT32_C(32);
        v.pack_voltage_mv = INT32_C(48200);
        v.joint_pos_mrad = INT32_C(515);
        v.safety_fault_mask = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_agibot_aimdk_system_telemetry_t raw;
        raw.system_state_code = system_state_code;
        raw.active_dof_cnt = active_dof_cnt;
        raw.pack_voltage_mv = pack_voltage_mv;
        raw.joint_pos_mrad = joint_pos_mrad;
        raw.safety_fault_mask = safety_fault_mask;
        return uwrosv2_agibot_aimdk_system_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_agibot_aimdk_system_telemetry_t raw;
        raw.system_state_code = system_state_code;
        raw.active_dof_cnt = active_dof_cnt;
        raw.pack_voltage_mv = pack_voltage_mv;
        raw.joint_pos_mrad = joint_pos_mrad;
        raw.safety_fault_mask = safety_fault_mask;
        return uwrosv2_agibot_aimdk_system_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, AimdkSystemTelemetry &out) {
        uwrosv2_agibot_aimdk_system_telemetry_t raw;
        if (!uwrosv2_agibot_aimdk_system_telemetry_decode(data, len, &raw)) return false;
        out.system_state_code = raw.system_state_code;
        out.active_dof_cnt = raw.active_dof_cnt;
        out.pack_voltage_mv = raw.pack_voltage_mv;
        out.joint_pos_mrad = raw.joint_pos_mrad;
        out.safety_fault_mask = raw.safety_fault_mask;
        return true;
    }
};

class AimdkLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AimdkLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t transition_mc_action(const AimdkLifecycleCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AimdkWholeBodyMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AimdkWholeBodyMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_whole_body_joints(const AimdkWholeBodyJointCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AimdkDexHandEffectorClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AimdkDexHandEffectorClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_dex_hand_grasp(const AimdkDexHandCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class AimdkSystemTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit AimdkSystemTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_system_telemetry(const AimdkSystemTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_AGIBOT_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_AGIBOT_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_AGIBOT_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_AGIBOT_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_AGIBOT_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_AGIBOT_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_AGIBOT_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_agibot_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_agibot_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_agibot_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_agibot_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_agibot_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_agibot_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
