/* C++98+ nvidia-groot interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/nvidia_groot/robot.h>
#include <uwrosv2/nvidia_groot/observation.hpp>

namespace uwrosv2 { namespace nvidia_groot {

using ::u2ros_nvidia_groot_version;
using ::u2ros_nvidia_groot_profile;
using ::u2ros_nvidia_groot_encode;
using ::u2ros_nvidia_groot_decode;
using ::u2ros_nvidia_groot_feedback_submit;
using ::u2ros_nvidia_groot_feedback_take;
using ::u2ros_nvidia_groot_command_submit;
using ::u2ros_nvidia_groot_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_NVIDIA_GROOT_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_NVIDIA_GROOT_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_NVIDIA_GROOT_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_NVIDIA_GROOT_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_NVIDIA_GROOT_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_NVIDIA_GROOT_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_NVIDIA_GROOT_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_NVIDIA_GROOT_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_NVIDIA_GROOT_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_NVIDIA_GROOT_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_NVIDIA_GROOT_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_NVIDIA_GROOT_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_NVIDIA_GROOT_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_NVIDIA_GROOT_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_nvidia_groot_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_nvidia_groot_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_nvidia_groot_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_nvidia_groot_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_nvidia_groot_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_nvidia_groot_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_nvidia_groot_agp_page_t raw_p;
        if (!uwrosv2_nvidia_groot_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_nvidia_groot_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_nvidia_groot_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_nvidia_groot_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_nvidia_groot_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_nvidia_groot_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_nvidia_groot_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_nvidia_groot_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_nvidia_groot_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_nvidia_groot_client_version(); }
    inline uint32_t profile() const { return uwrosv2_nvidia_groot_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_groot_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_groot_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_groot_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_groot_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_groot_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_groot_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_groot_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_groot_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_groot_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_groot_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_groot_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_groot_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_groot_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_groot_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[68];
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

static const size_t DOMAIN_DOF = UWROSV2_NVIDIA_GROOT_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_NVIDIA_GROOT_DOMAIN_CONTROL_HZ;
static const int32_t GROOT_POLICY_IDLE = UWROSV2_NVIDIA_GROOT_GROOT_POLICY_IDLE;
static const int32_t GROOT_POLICY_WARMUP = UWROSV2_NVIDIA_GROOT_GROOT_POLICY_WARMUP;
static const int32_t GROOT_POLICY_INFER = UWROSV2_NVIDIA_GROOT_GROOT_POLICY_INFER;
static const int32_t GROOT_EMBODIMENT_GR1 = UWROSV2_NVIDIA_GROOT_GROOT_EMBODIMENT_GR1;
static const int32_t GROOT_EMBODIMENT_FRANKA = UWROSV2_NVIDIA_GROOT_GROOT_EMBODIMENT_FRANKA;
static const int32_t GROOT_DIFFUSION_STEPS_4 = UWROSV2_NVIDIA_GROOT_GROOT_DIFFUSION_STEPS_4;
static const int32_t GROOT_CHUNK_READY = UWROSV2_NVIDIA_GROOT_GROOT_CHUNK_READY;
static const int32_t GROOT_SAFETY_CLAMP_ON = UWROSV2_NVIDIA_GROOT_GROOT_SAFETY_CLAMP_ON;

struct GrootPolicyConfigCmd {
    static const int32_t MAGIC = INT32_C(1464997121);
    static const size_t WIRE_BYTES = 24u;
    int32_t policy_mode_code;
    int32_t embodiment_id;
    int32_t denoising_steps;
    int32_t action_horizon;
    int32_t safety_clamp_bit;
    static inline GrootPolicyConfigCmd sample() {
        GrootPolicyConfigCmd v;
        v.policy_mode_code = INT32_C(2);
        v.embodiment_id = INT32_C(1);
        v.denoising_steps = INT32_C(4);
        v.action_horizon = INT32_C(16);
        v.safety_clamp_bit = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_groot_groot_policy_config_cmd_t raw;
        raw.policy_mode_code = policy_mode_code;
        raw.embodiment_id = embodiment_id;
        raw.denoising_steps = denoising_steps;
        raw.action_horizon = action_horizon;
        raw.safety_clamp_bit = safety_clamp_bit;
        return uwrosv2_nvidia_groot_groot_policy_config_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_groot_groot_policy_config_cmd_t raw;
        raw.policy_mode_code = policy_mode_code;
        raw.embodiment_id = embodiment_id;
        raw.denoising_steps = denoising_steps;
        raw.action_horizon = action_horizon;
        raw.safety_clamp_bit = safety_clamp_bit;
        return uwrosv2_nvidia_groot_groot_policy_config_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, GrootPolicyConfigCmd &out) {
        uwrosv2_nvidia_groot_groot_policy_config_cmd_t raw;
        if (!uwrosv2_nvidia_groot_groot_policy_config_cmd_decode(data, len, &raw)) return false;
        out.policy_mode_code = raw.policy_mode_code;
        out.embodiment_id = raw.embodiment_id;
        out.denoising_steps = raw.denoising_steps;
        out.action_horizon = raw.action_horizon;
        out.safety_clamp_bit = raw.safety_clamp_bit;
        return true;
    }
};

struct GrootActionChunkCmd {
    static const int32_t MAGIC = INT32_C(1464997122);
    static const size_t WIRE_BYTES = 24u;
    int32_t horizon_step_idx;
    int32_t dof_channel_idx;
    int32_t delta_q_mrad;
    int32_t eef_vel_mm_s;
    int32_t confidence_permille;
    static inline GrootActionChunkCmd sample() {
        GrootActionChunkCmd v;
        v.horizon_step_idx = INT32_C(0);
        v.dof_channel_idx = INT32_C(2);
        v.delta_q_mrad = INT32_C(85);
        v.eef_vel_mm_s = INT32_C(220);
        v.confidence_permille = INT32_C(940);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_groot_groot_action_chunk_cmd_t raw;
        raw.horizon_step_idx = horizon_step_idx;
        raw.dof_channel_idx = dof_channel_idx;
        raw.delta_q_mrad = delta_q_mrad;
        raw.eef_vel_mm_s = eef_vel_mm_s;
        raw.confidence_permille = confidence_permille;
        return uwrosv2_nvidia_groot_groot_action_chunk_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_groot_groot_action_chunk_cmd_t raw;
        raw.horizon_step_idx = horizon_step_idx;
        raw.dof_channel_idx = dof_channel_idx;
        raw.delta_q_mrad = delta_q_mrad;
        raw.eef_vel_mm_s = eef_vel_mm_s;
        raw.confidence_permille = confidence_permille;
        return uwrosv2_nvidia_groot_groot_action_chunk_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, GrootActionChunkCmd &out) {
        uwrosv2_nvidia_groot_groot_action_chunk_cmd_t raw;
        if (!uwrosv2_nvidia_groot_groot_action_chunk_cmd_decode(data, len, &raw)) return false;
        out.horizon_step_idx = raw.horizon_step_idx;
        out.dof_channel_idx = raw.dof_channel_idx;
        out.delta_q_mrad = raw.delta_q_mrad;
        out.eef_vel_mm_s = raw.eef_vel_mm_s;
        out.confidence_permille = raw.confidence_permille;
        return true;
    }
};

struct GrootObservationTokenCmd {
    static const int32_t MAGIC = INT32_C(1464997123);
    static const size_t WIRE_BYTES = 24u;
    int32_t camera_rig_mask;
    int32_t img_width_px;
    int32_t img_height_px;
    int32_t proprio_dim;
    int32_t prompt_hash_id;
    static inline GrootObservationTokenCmd sample() {
        GrootObservationTokenCmd v;
        v.camera_rig_mask = INT32_C(3);
        v.img_width_px = INT32_C(224);
        v.img_height_px = INT32_C(224);
        v.proprio_dim = INT32_C(17);
        v.prompt_hash_id = INT32_C(4201);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_groot_groot_observation_token_cmd_t raw;
        raw.camera_rig_mask = camera_rig_mask;
        raw.img_width_px = img_width_px;
        raw.img_height_px = img_height_px;
        raw.proprio_dim = proprio_dim;
        raw.prompt_hash_id = prompt_hash_id;
        return uwrosv2_nvidia_groot_groot_observation_token_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_groot_groot_observation_token_cmd_t raw;
        raw.camera_rig_mask = camera_rig_mask;
        raw.img_width_px = img_width_px;
        raw.img_height_px = img_height_px;
        raw.proprio_dim = proprio_dim;
        raw.prompt_hash_id = prompt_hash_id;
        return uwrosv2_nvidia_groot_groot_observation_token_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, GrootObservationTokenCmd &out) {
        uwrosv2_nvidia_groot_groot_observation_token_cmd_t raw;
        if (!uwrosv2_nvidia_groot_groot_observation_token_cmd_decode(data, len, &raw)) return false;
        out.camera_rig_mask = raw.camera_rig_mask;
        out.img_width_px = raw.img_width_px;
        out.img_height_px = raw.img_height_px;
        out.proprio_dim = raw.proprio_dim;
        out.prompt_hash_id = raw.prompt_hash_id;
        return true;
    }
};

struct GrootInferenceTelemetry {
    static const int32_t MAGIC = INT32_C(1464997124);
    static const size_t WIRE_BYTES = 24u;
    int32_t policy_state_code;
    int32_t infer_latency_us;
    int32_t active_horizon_len;
    int32_t proprio_q_mrad;
    int32_t clamp_triggered_bit;
    static inline GrootInferenceTelemetry sample() {
        GrootInferenceTelemetry v;
        v.policy_state_code = INT32_C(2);
        v.infer_latency_us = INT32_C(14500);
        v.active_horizon_len = INT32_C(16);
        v.proprio_q_mrad = INT32_C(410);
        v.clamp_triggered_bit = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_groot_groot_inference_telemetry_t raw;
        raw.policy_state_code = policy_state_code;
        raw.infer_latency_us = infer_latency_us;
        raw.active_horizon_len = active_horizon_len;
        raw.proprio_q_mrad = proprio_q_mrad;
        raw.clamp_triggered_bit = clamp_triggered_bit;
        return uwrosv2_nvidia_groot_groot_inference_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_groot_groot_inference_telemetry_t raw;
        raw.policy_state_code = policy_state_code;
        raw.infer_latency_us = infer_latency_us;
        raw.active_horizon_len = active_horizon_len;
        raw.proprio_q_mrad = proprio_q_mrad;
        raw.clamp_triggered_bit = clamp_triggered_bit;
        return uwrosv2_nvidia_groot_groot_inference_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, GrootInferenceTelemetry &out) {
        uwrosv2_nvidia_groot_groot_inference_telemetry_t raw;
        if (!uwrosv2_nvidia_groot_groot_inference_telemetry_decode(data, len, &raw)) return false;
        out.policy_state_code = raw.policy_state_code;
        out.infer_latency_us = raw.infer_latency_us;
        out.active_horizon_len = raw.active_horizon_len;
        out.proprio_q_mrad = raw.proprio_q_mrad;
        out.clamp_triggered_bit = raw.clamp_triggered_bit;
        return true;
    }
};

class GrootPolicyLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit GrootPolicyLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t load_and_warmup_policy(const GrootPolicyConfigCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class GrootActionChunkClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit GrootActionChunkClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t validate_and_dispatch_action_chunk(const GrootActionChunkCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class GrootObservationTokenClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit GrootObservationTokenClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t encode_multi_modal_observation(const GrootObservationTokenCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class GrootInferenceTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit GrootInferenceTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t monitor_policy_latency(const GrootInferenceTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_NVIDIA_GROOT_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_NVIDIA_GROOT_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_NVIDIA_GROOT_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_NVIDIA_GROOT_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_NVIDIA_GROOT_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_NVIDIA_GROOT_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_NVIDIA_GROOT_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_nvidia_groot_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_nvidia_groot_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_nvidia_groot_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_nvidia_groot_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_nvidia_groot_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_nvidia_groot_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
