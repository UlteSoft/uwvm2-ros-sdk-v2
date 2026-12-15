/* C++98+ ubtech interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/ubtech/robot.h>
#include <uwrosv2/ubtech/observation.hpp>

namespace uwrosv2 { namespace ubtech {

using ::u2ros_ubtech_version;
using ::u2ros_ubtech_profile;
using ::u2ros_ubtech_encode;
using ::u2ros_ubtech_decode;
using ::u2ros_ubtech_feedback_submit;
using ::u2ros_ubtech_feedback_take;
using ::u2ros_ubtech_command_submit;
using ::u2ros_ubtech_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_UBTECH_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_UBTECH_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_UBTECH_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_UBTECH_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_UBTECH_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_UBTECH_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_UBTECH_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_UBTECH_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_UBTECH_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_UBTECH_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_UBTECH_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_UBTECH_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_UBTECH_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_UBTECH_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_ubtech_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_ubtech_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_ubtech_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_ubtech_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_ubtech_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ubtech_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_ubtech_agp_page_t raw_p;
        if (!uwrosv2_ubtech_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_ubtech_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_ubtech_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_ubtech_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_ubtech_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_ubtech_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_ubtech_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_ubtech_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_ubtech_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_ubtech_client_version(); }
    inline uint32_t profile() const { return uwrosv2_ubtech_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ubtech_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ubtech_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ubtech_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ubtech_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ubtech_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ubtech_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ubtech_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ubtech_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ubtech_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ubtech_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ubtech_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_ubtech_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ubtech_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_ubtech_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_UBTECH_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_UBTECH_DOMAIN_CONTROL_HZ;
static const int32_t WALKER_GAIT_STAND = UWROSV2_UBTECH_WALKER_GAIT_STAND;
static const int32_t WALKER_GAIT_WALK = UWROSV2_UBTECH_WALKER_GAIT_WALK;
static const int32_t WALKER_GAIT_CROUCH = UWROSV2_UBTECH_WALKER_GAIT_CROUCH;
static const int32_t WALKER_LIMB_UPPER = UWROSV2_UBTECH_WALKER_LIMB_UPPER;
static const int32_t WALKER_LIMB_LOWER = UWROSV2_UBTECH_WALKER_LIMB_LOWER;
static const int32_t WALKER_HAND_LEFT = UWROSV2_UBTECH_WALKER_HAND_LEFT;
static const int32_t WALKER_HAND_RIGHT = UWROSV2_UBTECH_WALKER_HAND_RIGHT;
static const int32_t WALKER_SERVO_ENABLED = UWROSV2_UBTECH_WALKER_SERVO_ENABLED;

struct WalkerGaitModeCmd {
    static const int32_t MAGIC = INT32_C(1464999681);
    static const size_t WIRE_BYTES = 24u;
    int32_t gait_mode_code;
    int32_t servo_power_bit;
    int32_t walk_step_hz_x10;
    int32_t step_length_mm;
    int32_t watchdog_ms;
    static inline WalkerGaitModeCmd sample() {
        WalkerGaitModeCmd v;
        v.gait_mode_code = INT32_C(1);
        v.servo_power_bit = INT32_C(1);
        v.walk_step_hz_x10 = INT32_C(15);
        v.step_length_mm = INT32_C(220);
        v.watchdog_ms = INT32_C(100);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ubtech_walker_gait_mode_cmd_t raw;
        raw.gait_mode_code = gait_mode_code;
        raw.servo_power_bit = servo_power_bit;
        raw.walk_step_hz_x10 = walk_step_hz_x10;
        raw.step_length_mm = step_length_mm;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_ubtech_walker_gait_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ubtech_walker_gait_mode_cmd_t raw;
        raw.gait_mode_code = gait_mode_code;
        raw.servo_power_bit = servo_power_bit;
        raw.walk_step_hz_x10 = walk_step_hz_x10;
        raw.step_length_mm = step_length_mm;
        raw.watchdog_ms = watchdog_ms;
        return uwrosv2_ubtech_walker_gait_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, WalkerGaitModeCmd &out) {
        uwrosv2_ubtech_walker_gait_mode_cmd_t raw;
        if (!uwrosv2_ubtech_walker_gait_mode_cmd_decode(data, len, &raw)) return false;
        out.gait_mode_code = raw.gait_mode_code;
        out.servo_power_bit = raw.servo_power_bit;
        out.walk_step_hz_x10 = raw.walk_step_hz_x10;
        out.step_length_mm = raw.step_length_mm;
        out.watchdog_ms = raw.watchdog_ms;
        return true;
    }
};

struct WalkerLimbJointCmd {
    static const int32_t MAGIC = INT32_C(1464999682);
    static const size_t WIRE_BYTES = 24u;
    int32_t limb_group_code;
    int32_t joint_index;
    int32_t pos_q_mrad;
    int32_t vel_dq_mrad_s;
    int32_t stiffness_permille;
    static inline WalkerLimbJointCmd sample() {
        WalkerLimbJointCmd v;
        v.limb_group_code = INT32_C(1);
        v.joint_index = INT32_C(6);
        v.pos_q_mrad = INT32_C(480);
        v.vel_dq_mrad_s = INT32_C(950);
        v.stiffness_permille = INT32_C(750);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ubtech_walker_limb_joint_cmd_t raw;
        raw.limb_group_code = limb_group_code;
        raw.joint_index = joint_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.vel_dq_mrad_s = vel_dq_mrad_s;
        raw.stiffness_permille = stiffness_permille;
        return uwrosv2_ubtech_walker_limb_joint_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ubtech_walker_limb_joint_cmd_t raw;
        raw.limb_group_code = limb_group_code;
        raw.joint_index = joint_index;
        raw.pos_q_mrad = pos_q_mrad;
        raw.vel_dq_mrad_s = vel_dq_mrad_s;
        raw.stiffness_permille = stiffness_permille;
        return uwrosv2_ubtech_walker_limb_joint_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, WalkerLimbJointCmd &out) {
        uwrosv2_ubtech_walker_limb_joint_cmd_t raw;
        if (!uwrosv2_ubtech_walker_limb_joint_cmd_decode(data, len, &raw)) return false;
        out.limb_group_code = raw.limb_group_code;
        out.joint_index = raw.joint_index;
        out.pos_q_mrad = raw.pos_q_mrad;
        out.vel_dq_mrad_s = raw.vel_dq_mrad_s;
        out.stiffness_permille = raw.stiffness_permille;
        return true;
    }
};

struct WalkerHandGraspCmd {
    static const int32_t MAGIC = INT32_C(1464999683);
    static const size_t WIRE_BYTES = 24u;
    int32_t hand_side_code;
    int32_t candidate_score_permille;
    int32_t grasp_width_um;
    int32_t grasp_force_mn;
    int32_t object_class_id;
    static inline WalkerHandGraspCmd sample() {
        WalkerHandGraspCmd v;
        v.hand_side_code = INT32_C(1);
        v.candidate_score_permille = INT32_C(880);
        v.grasp_width_um = INT32_C(48000);
        v.grasp_force_mn = INT32_C(12000);
        v.object_class_id = INT32_C(12);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ubtech_walker_hand_grasp_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.candidate_score_permille = candidate_score_permille;
        raw.grasp_width_um = grasp_width_um;
        raw.grasp_force_mn = grasp_force_mn;
        raw.object_class_id = object_class_id;
        return uwrosv2_ubtech_walker_hand_grasp_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ubtech_walker_hand_grasp_cmd_t raw;
        raw.hand_side_code = hand_side_code;
        raw.candidate_score_permille = candidate_score_permille;
        raw.grasp_width_um = grasp_width_um;
        raw.grasp_force_mn = grasp_force_mn;
        raw.object_class_id = object_class_id;
        return uwrosv2_ubtech_walker_hand_grasp_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, WalkerHandGraspCmd &out) {
        uwrosv2_ubtech_walker_hand_grasp_cmd_t raw;
        if (!uwrosv2_ubtech_walker_hand_grasp_cmd_decode(data, len, &raw)) return false;
        out.hand_side_code = raw.hand_side_code;
        out.candidate_score_permille = raw.candidate_score_permille;
        out.grasp_width_um = raw.grasp_width_um;
        out.grasp_force_mn = raw.grasp_force_mn;
        out.object_class_id = raw.object_class_id;
        return true;
    }
};

struct WalkerHumanoidTelemetry {
    static const int32_t MAGIC = INT32_C(1464999684);
    static const size_t WIRE_BYTES = 24u;
    int32_t gait_mode_code;
    int32_t batt_soc_pct;
    int32_t joint_q_mrad;
    int32_t servo_temp_mc;
    int32_t grasp_contact_bit;
    static inline WalkerHumanoidTelemetry sample() {
        WalkerHumanoidTelemetry v;
        v.gait_mode_code = INT32_C(1);
        v.batt_soc_pct = INT32_C(84);
        v.joint_q_mrad = INT32_C(479);
        v.servo_temp_mc = INT32_C(39500);
        v.grasp_contact_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_ubtech_walker_humanoid_telemetry_t raw;
        raw.gait_mode_code = gait_mode_code;
        raw.batt_soc_pct = batt_soc_pct;
        raw.joint_q_mrad = joint_q_mrad;
        raw.servo_temp_mc = servo_temp_mc;
        raw.grasp_contact_bit = grasp_contact_bit;
        return uwrosv2_ubtech_walker_humanoid_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_ubtech_walker_humanoid_telemetry_t raw;
        raw.gait_mode_code = gait_mode_code;
        raw.batt_soc_pct = batt_soc_pct;
        raw.joint_q_mrad = joint_q_mrad;
        raw.servo_temp_mc = servo_temp_mc;
        raw.grasp_contact_bit = grasp_contact_bit;
        return uwrosv2_ubtech_walker_humanoid_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, WalkerHumanoidTelemetry &out) {
        uwrosv2_ubtech_walker_humanoid_telemetry_t raw;
        if (!uwrosv2_ubtech_walker_humanoid_telemetry_decode(data, len, &raw)) return false;
        out.gait_mode_code = raw.gait_mode_code;
        out.batt_soc_pct = raw.batt_soc_pct;
        out.joint_q_mrad = raw.joint_q_mrad;
        out.servo_temp_mc = raw.servo_temp_mc;
        out.grasp_contact_bit = raw.grasp_contact_bit;
        return true;
    }
};

class WalkerGaitLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit WalkerGaitLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t switch_walker_gait_mode(const WalkerGaitModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class WalkerLimbMotionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit WalkerLimbMotionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t publish_limb_joint_target(const WalkerLimbJointCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class WalkerHandGraspClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit WalkerHandGraspClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t execute_grasp_candidate(const WalkerHandGraspCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class WalkerHumanoidTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit WalkerHumanoidTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_walker_telemetry(const WalkerHumanoidTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_UBTECH_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_UBTECH_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_UBTECH_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_UBTECH_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_UBTECH_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_UBTECH_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_UBTECH_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_ubtech_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_ubtech_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_ubtech_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_ubtech_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_ubtech_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_ubtech_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
