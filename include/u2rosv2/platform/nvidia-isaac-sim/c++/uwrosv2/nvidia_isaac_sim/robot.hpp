/* C++98+ nvidia-isaac-sim interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/nvidia_isaac_sim/robot.h>
#include <uwrosv2/nvidia_isaac_sim/observation.hpp>

namespace uwrosv2 { namespace nvidia_isaac_sim {

using ::u2ros_nvidia_isaac_sim_version;
using ::u2ros_nvidia_isaac_sim_profile;
using ::u2ros_nvidia_isaac_sim_encode;
using ::u2ros_nvidia_isaac_sim_decode;
using ::u2ros_nvidia_isaac_sim_feedback_submit;
using ::u2ros_nvidia_isaac_sim_feedback_take;
using ::u2ros_nvidia_isaac_sim_command_submit;
using ::u2ros_nvidia_isaac_sim_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_NVIDIA_ISAAC_SIM_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_NVIDIA_ISAAC_SIM_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_NVIDIA_ISAAC_SIM_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_NVIDIA_ISAAC_SIM_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_NVIDIA_ISAAC_SIM_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_nvidia_isaac_sim_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_nvidia_isaac_sim_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_nvidia_isaac_sim_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_nvidia_isaac_sim_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_nvidia_isaac_sim_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_nvidia_isaac_sim_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_nvidia_isaac_sim_agp_page_t raw_p;
        if (!uwrosv2_nvidia_isaac_sim_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_nvidia_isaac_sim_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_nvidia_isaac_sim_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_nvidia_isaac_sim_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_nvidia_isaac_sim_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_nvidia_isaac_sim_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_nvidia_isaac_sim_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_nvidia_isaac_sim_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_nvidia_isaac_sim_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_nvidia_isaac_sim_client_version(); }
    inline uint32_t profile() const { return uwrosv2_nvidia_isaac_sim_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_sim_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_sim_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_sim_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_sim_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_sim_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_sim_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_sim_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_sim_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_sim_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_sim_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_sim_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_sim_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_sim_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_sim_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        uint8_t raw[15];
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

static const size_t DOMAIN_DOF = UWROSV2_NVIDIA_ISAAC_SIM_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_NVIDIA_ISAAC_SIM_DOMAIN_CONTROL_HZ;
static const int32_t ISAAC_SIM_TIMELINE_STOP = UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_TIMELINE_STOP;
static const int32_t ISAAC_SIM_TIMELINE_PLAY = UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_TIMELINE_PLAY;
static const int32_t ISAAC_SIM_TIMELINE_PAUSE = UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_TIMELINE_PAUSE;
static const int32_t ISAAC_SIM_CTRL_POSITION = UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_CTRL_POSITION;
static const int32_t ISAAC_SIM_CTRL_VELOCITY = UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_CTRL_VELOCITY;
static const int32_t ISAAC_SIM_SENSOR_RGBD = UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_SENSOR_RGBD;
static const int32_t ISAAC_SIM_PHYSX_GPU = UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_PHYSX_GPU;
static const int32_t ISAAC_SIM_STEP_OK = UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_STEP_OK;

struct IsaacSimStepModeCmd {
    static const int32_t MAGIC = INT32_C(1464997633);
    static const size_t WIRE_BYTES = 24u;
    int32_t timeline_state_code;
    int32_t physx_gpu_bit;
    int32_t physics_dt_us;
    int32_t substeps_cnt;
    int32_t step_frames_cnt;
    static inline IsaacSimStepModeCmd sample() {
        IsaacSimStepModeCmd v;
        v.timeline_state_code = INT32_C(1);
        v.physx_gpu_bit = INT32_C(1);
        v.physics_dt_us = INT32_C(4166);
        v.substeps_cnt = INT32_C(2);
        v.step_frames_cnt = INT32_C(1);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t raw;
        raw.timeline_state_code = timeline_state_code;
        raw.physx_gpu_bit = physx_gpu_bit;
        raw.physics_dt_us = physics_dt_us;
        raw.substeps_cnt = substeps_cnt;
        raw.step_frames_cnt = step_frames_cnt;
        return uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t raw;
        raw.timeline_state_code = timeline_state_code;
        raw.physx_gpu_bit = physx_gpu_bit;
        raw.physics_dt_us = physics_dt_us;
        raw.substeps_cnt = substeps_cnt;
        raw.step_frames_cnt = step_frames_cnt;
        return uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, IsaacSimStepModeCmd &out) {
        uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t raw;
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_decode(data, len, &raw)) return false;
        out.timeline_state_code = raw.timeline_state_code;
        out.physx_gpu_bit = raw.physx_gpu_bit;
        out.physics_dt_us = raw.physics_dt_us;
        out.substeps_cnt = raw.substeps_cnt;
        out.step_frames_cnt = raw.step_frames_cnt;
        return true;
    }
};

struct IsaacSimArticulationCmd {
    static const int32_t MAGIC = INT32_C(1464997634);
    static const size_t WIRE_BYTES = 24u;
    int32_t drive_mode_code;
    int32_t joint_index;
    int32_t target_pos_mrad;
    int32_t target_vel_mrad_s;
    int32_t max_effort_mnm;
    static inline IsaacSimArticulationCmd sample() {
        IsaacSimArticulationCmd v;
        v.drive_mode_code = INT32_C(1);
        v.joint_index = INT32_C(3);
        v.target_pos_mrad = INT32_C(785);
        v.target_vel_mrad_s = INT32_C(1200);
        v.max_effort_mnm = INT32_C(25000);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t raw;
        raw.drive_mode_code = drive_mode_code;
        raw.joint_index = joint_index;
        raw.target_pos_mrad = target_pos_mrad;
        raw.target_vel_mrad_s = target_vel_mrad_s;
        raw.max_effort_mnm = max_effort_mnm;
        return uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t raw;
        raw.drive_mode_code = drive_mode_code;
        raw.joint_index = joint_index;
        raw.target_pos_mrad = target_pos_mrad;
        raw.target_vel_mrad_s = target_vel_mrad_s;
        raw.max_effort_mnm = max_effort_mnm;
        return uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, IsaacSimArticulationCmd &out) {
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t raw;
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_decode(data, len, &raw)) return false;
        out.drive_mode_code = raw.drive_mode_code;
        out.joint_index = raw.joint_index;
        out.target_pos_mrad = raw.target_pos_mrad;
        out.target_vel_mrad_s = raw.target_vel_mrad_s;
        out.max_effort_mnm = raw.max_effort_mnm;
        return true;
    }
};

struct IsaacSimSensorRigCmd {
    static const int32_t MAGIC = INT32_C(1464997635);
    static const size_t WIRE_BYTES = 24u;
    int32_t rtx_lidar_enable;
    int32_t rgbd_camera_enable;
    int32_t render_width_px;
    int32_t render_height_px;
    int32_t publish_fps_hz;
    static inline IsaacSimSensorRigCmd sample() {
        IsaacSimSensorRigCmd v;
        v.rtx_lidar_enable = INT32_C(1);
        v.rgbd_camera_enable = INT32_C(1);
        v.render_width_px = INT32_C(640);
        v.render_height_px = INT32_C(480);
        v.publish_fps_hz = INT32_C(30);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t raw;
        raw.rtx_lidar_enable = rtx_lidar_enable;
        raw.rgbd_camera_enable = rgbd_camera_enable;
        raw.render_width_px = render_width_px;
        raw.render_height_px = render_height_px;
        raw.publish_fps_hz = publish_fps_hz;
        return uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t raw;
        raw.rtx_lidar_enable = rtx_lidar_enable;
        raw.rgbd_camera_enable = rgbd_camera_enable;
        raw.render_width_px = render_width_px;
        raw.render_height_px = render_height_px;
        raw.publish_fps_hz = publish_fps_hz;
        return uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, IsaacSimSensorRigCmd &out) {
        uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t raw;
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_decode(data, len, &raw)) return false;
        out.rtx_lidar_enable = raw.rtx_lidar_enable;
        out.rgbd_camera_enable = raw.rgbd_camera_enable;
        out.render_width_px = raw.render_width_px;
        out.render_height_px = raw.render_height_px;
        out.publish_fps_hz = raw.publish_fps_hz;
        return true;
    }
};

struct IsaacSimPhysicsTelemetry {
    static const int32_t MAGIC = INT32_C(1464997636);
    static const size_t WIRE_BYTES = 24u;
    int32_t timeline_state_code;
    int32_t sim_sec;
    int32_t sim_subsec_us;
    int32_t physx_step_us;
    int32_t active_contacts;
    static inline IsaacSimPhysicsTelemetry sample() {
        IsaacSimPhysicsTelemetry v;
        v.timeline_state_code = INT32_C(1);
        v.sim_sec = INT32_C(42);
        v.sim_subsec_us = INT32_C(50000);
        v.physx_step_us = INT32_C(1250);
        v.active_contacts = INT32_C(4);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t raw;
        raw.timeline_state_code = timeline_state_code;
        raw.sim_sec = sim_sec;
        raw.sim_subsec_us = sim_subsec_us;
        raw.physx_step_us = physx_step_us;
        raw.active_contacts = active_contacts;
        return uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t raw;
        raw.timeline_state_code = timeline_state_code;
        raw.sim_sec = sim_sec;
        raw.sim_subsec_us = sim_subsec_us;
        raw.physx_step_us = physx_step_us;
        raw.active_contacts = active_contacts;
        return uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, IsaacSimPhysicsTelemetry &out) {
        uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t raw;
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_decode(data, len, &raw)) return false;
        out.timeline_state_code = raw.timeline_state_code;
        out.sim_sec = raw.sim_sec;
        out.sim_subsec_us = raw.sim_subsec_us;
        out.physx_step_us = raw.physx_step_us;
        out.active_contacts = raw.active_contacts;
        return true;
    }
};

class IsaacSimTimelineClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit IsaacSimTimelineClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t set_simulation_timeline(const IsaacSimStepModeCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class IsaacSimArticulationClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit IsaacSimArticulationClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t command_articulation_joints(const IsaacSimArticulationCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class IsaacSimSensorCaptureClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit IsaacSimSensorCaptureClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t configure_rtx_sensor_rig(const IsaacSimSensorRigCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class IsaacSimPhysicsTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit IsaacSimPhysicsTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_sim_clock_telemetry(const IsaacSimPhysicsTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_nvidia_isaac_sim_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_nvidia_isaac_sim_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_nvidia_isaac_sim_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_nvidia_isaac_sim_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_nvidia_isaac_sim_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_nvidia_isaac_sim_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
