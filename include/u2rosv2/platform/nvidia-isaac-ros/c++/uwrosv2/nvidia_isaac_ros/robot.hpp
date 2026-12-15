/* C++98+ nvidia-isaac-ros interface, ObservationRecord, DriverEnvelope, and RobotClient. */
#pragma once
#include <uwrosv2/nvidia_isaac_ros/robot.h>
#include <uwrosv2/nvidia_isaac_ros/observation.hpp>

namespace uwrosv2 { namespace nvidia_isaac_ros {

using ::u2ros_nvidia_isaac_ros_version;
using ::u2ros_nvidia_isaac_ros_profile;
using ::u2ros_nvidia_isaac_ros_encode;
using ::u2ros_nvidia_isaac_ros_decode;
using ::u2ros_nvidia_isaac_ros_feedback_submit;
using ::u2ros_nvidia_isaac_ros_feedback_take;
using ::u2ros_nvidia_isaac_ros_command_submit;
using ::u2ros_nvidia_isaac_ros_command_result;

static const uint32_t DEFAULT_VERSION = UWROSV2_NVIDIA_ISAAC_ROS_DEFAULT_VERSION;
static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_NVIDIA_ISAAC_ROS_DEFAULT_PROFILE_ID;
static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_NVIDIA_ISAAC_ROS_BIG_ENDIAN_CDR;
static const uint64_t RMW_BUFFER_FLAG = UWROSV2_NVIDIA_ISAAC_ROS_RMW_BUFFER;
static const size_t WIRE_TYPE_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_WIRE_TYPE_COUNT;
static const size_t PROFILE_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_PROFILE_COUNT;
static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_OFFICIAL_RECORD_COUNT;
static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_OFFICIAL_CONSTANT_COUNT;
static const size_t ROUTE_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_ROUTE_COUNT;
static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_ROUTE_SAMPLE_COUNT;
static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_FEEDBACK_ROUTE_COUNT;
static const size_t COMMAND_ROUTE_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_COMMAND_ROUTE_COUNT;
static const size_t RT_OP_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_RT_OP_COUNT;
static const size_t NATIVE_METHOD_COUNT = UWROSV2_NVIDIA_ISAAC_ROS_NATIVE_METHOD_COUNT;

static inline bool has_official_record(const char *name) { return uwrosv2_nvidia_isaac_ros_has_official_record(name) != 0; }
static inline bool has_route(const char *endpoint) { return uwrosv2_nvidia_isaac_ros_has_route(endpoint) != 0; }
static inline const char *route_role(const char *endpoint) { return uwrosv2_nvidia_isaac_ros_route_role(endpoint); }
static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) { return uwrosv2_nvidia_isaac_ros_agp_page_count(total_len, page_cap); }
static inline const char *rt_op_name(uint32_t type_id) { return uwrosv2_nvidia_isaac_ros_rt_op_name(type_id); }

struct AgpPage {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
        return uwrosv2_nvidia_isaac_ros_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);
    }
    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {
        uwrosv2_nvidia_isaac_ros_agp_page_t raw_p;
        if (!uwrosv2_nvidia_isaac_ros_agp_decode_page(frame, frame_len, &raw_p)) return false;
        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;
        out.page_len = raw_p.page_len; out.payload = raw_p.payload;
        return true;
    }
};

struct ObservationRecord {
    uwrosv2_nvidia_isaac_ros_observation_t raw;
    static inline ObservationRecord sample() {
        ObservationRecord r; uwrosv2_nvidia_isaac_ros_observation_init(&r.raw); return r;
    }
    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {
        return uwrosv2_nvidia_isaac_ros_observation_decode(data, size, &out.raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        return uwrosv2_nvidia_isaac_ros_observation_encode(&raw, out, capacity);
    }
};

struct DriverEnvelope {
    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
        return uwrosv2_nvidia_isaac_ros_driver_encode_command(sequence, payload, payload_len, out, capacity);
    }
    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
        return uwrosv2_nvidia_isaac_ros_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;
    }
};

class RobotClient {
    uwrosv2_nvidia_isaac_ros_client_t inner_;
public:
    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)
        : inner_(uwrosv2_nvidia_isaac_ros_client_init(memory_index, capability)) {}
    inline uint32_t version() const { return uwrosv2_nvidia_isaac_ros_client_version(); }
    inline uint32_t profile() const { return uwrosv2_nvidia_isaac_ros_client_profile(); }
    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_ros_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_ros_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_ros_client_feedback_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t feedback_take(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_ros_client_feedback_take(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_submit(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_ros_client_command_submit(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t command_result(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_ros_client_command_result(&inner_, req, req_len, dst, dst_cap, written_out);
    }
    inline uint32_t encode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_ros_client_encode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t decode_wire_at(uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_ros_client_decode_wire_at(&inner_, selector, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_ros_client_feedback_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t feedback_take_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_ros_client_feedback_take_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_submit_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_ros_client_command_submit_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t command_result_at(uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) const {
        return uwrosv2_nvidia_isaac_ros_client_command_result_at(&inner_, src, size, dst, capacity, written);
    }
    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_ros_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
    }
    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {
        return uwrosv2_nvidia_isaac_ros_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);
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

static const size_t DOMAIN_DOF = UWROSV2_NVIDIA_ISAAC_ROS_DOMAIN_DOF;
static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_NVIDIA_ISAAC_ROS_DOMAIN_CONTROL_HZ;
static const int32_t NITROS_GRAPH_UNCONFIGURED = UWROSV2_NVIDIA_ISAAC_ROS_NITROS_GRAPH_UNCONFIGURED;
static const int32_t NITROS_GRAPH_ACTIVE = UWROSV2_NVIDIA_ISAAC_ROS_NITROS_GRAPH_ACTIVE;
static const int32_t NITROS_GPU_ZERO_COPY = UWROSV2_NVIDIA_ISAAC_ROS_NITROS_GPU_ZERO_COPY;
static const int32_t VSLAM_TRACKING_OK = UWROSV2_NVIDIA_ISAAC_ROS_VSLAM_TRACKING_OK;
static const int32_t VSLAM_TRACKING_LOST = UWROSV2_NVIDIA_ISAAC_ROS_VSLAM_TRACKING_LOST;
static const int32_t NVBLOX_ESDF_READY = UWROSV2_NVIDIA_ISAAC_ROS_NVBLOX_ESDF_READY;
static const int32_t APRILTAG_DETECTOR_ON = UWROSV2_NVIDIA_ISAAC_ROS_APRILTAG_DETECTOR_ON;
static const int32_t ISAAC_ROS_SUCCESS = UWROSV2_NVIDIA_ISAAC_ROS_ISAAC_ROS_SUCCESS;

struct NitrosGraphConfigCmd {
    static const int32_t MAGIC = INT32_C(1464997377);
    static const size_t WIRE_BYTES = 24u;
    int32_t graph_state_req;
    int32_t zero_copy_gpu_bit;
    int32_t pool_slots_cnt;
    int32_t cuda_device_idx;
    int32_t fps_target_hz;
    static inline NitrosGraphConfigCmd sample() {
        NitrosGraphConfigCmd v;
        v.graph_state_req = INT32_C(3);
        v.zero_copy_gpu_bit = INT32_C(1);
        v.pool_slots_cnt = INT32_C(32);
        v.cuda_device_idx = INT32_C(0);
        v.fps_target_hz = INT32_C(60);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t raw;
        raw.graph_state_req = graph_state_req;
        raw.zero_copy_gpu_bit = zero_copy_gpu_bit;
        raw.pool_slots_cnt = pool_slots_cnt;
        raw.cuda_device_idx = cuda_device_idx;
        raw.fps_target_hz = fps_target_hz;
        return uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t raw;
        raw.graph_state_req = graph_state_req;
        raw.zero_copy_gpu_bit = zero_copy_gpu_bit;
        raw.pool_slots_cnt = pool_slots_cnt;
        raw.cuda_device_idx = cuda_device_idx;
        raw.fps_target_hz = fps_target_hz;
        return uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, NitrosGraphConfigCmd &out) {
        uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t raw;
        if (!uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_decode(data, len, &raw)) return false;
        out.graph_state_req = raw.graph_state_req;
        out.zero_copy_gpu_bit = raw.zero_copy_gpu_bit;
        out.pool_slots_cnt = raw.pool_slots_cnt;
        out.cuda_device_idx = raw.cuda_device_idx;
        out.fps_target_hz = raw.fps_target_hz;
        return true;
    }
};

struct VisualSlamPoseQueryCmd {
    static const int32_t MAGIC = INT32_C(1464997378);
    static const size_t WIRE_BYTES = 24u;
    int32_t tracking_op_code;
    int32_t imu_fusion_bit;
    int32_t init_x_mm;
    int32_t init_y_mm;
    int32_t init_yaw_mrad;
    static inline VisualSlamPoseQueryCmd sample() {
        VisualSlamPoseQueryCmd v;
        v.tracking_op_code = INT32_C(1);
        v.imu_fusion_bit = INT32_C(1);
        v.init_x_mm = INT32_C(0);
        v.init_y_mm = INT32_C(0);
        v.init_yaw_mrad = INT32_C(0);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t raw;
        raw.tracking_op_code = tracking_op_code;
        raw.imu_fusion_bit = imu_fusion_bit;
        raw.init_x_mm = init_x_mm;
        raw.init_y_mm = init_y_mm;
        raw.init_yaw_mrad = init_yaw_mrad;
        return uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t raw;
        raw.tracking_op_code = tracking_op_code;
        raw.imu_fusion_bit = imu_fusion_bit;
        raw.init_x_mm = init_x_mm;
        raw.init_y_mm = init_y_mm;
        raw.init_yaw_mrad = init_yaw_mrad;
        return uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, VisualSlamPoseQueryCmd &out) {
        uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t raw;
        if (!uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_decode(data, len, &raw)) return false;
        out.tracking_op_code = raw.tracking_op_code;
        out.imu_fusion_bit = raw.imu_fusion_bit;
        out.init_x_mm = raw.init_x_mm;
        out.init_y_mm = raw.init_y_mm;
        out.init_yaw_mrad = raw.init_yaw_mrad;
        return true;
    }
};

struct NvbloxMeshSliceCmd {
    static const int32_t MAGIC = INT32_C(1464997379);
    static const size_t WIRE_BYTES = 24u;
    int32_t esdf_slice_enable;
    int32_t voxel_size_mm;
    int32_t slice_height_mm;
    int32_t clear_radius_mm;
    int32_t mesh_rate_hz;
    static inline NvbloxMeshSliceCmd sample() {
        NvbloxMeshSliceCmd v;
        v.esdf_slice_enable = INT32_C(1);
        v.voxel_size_mm = INT32_C(50);
        v.slice_height_mm = INT32_C(450);
        v.clear_radius_mm = INT32_C(8000);
        v.mesh_rate_hz = INT32_C(10);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t raw;
        raw.esdf_slice_enable = esdf_slice_enable;
        raw.voxel_size_mm = voxel_size_mm;
        raw.slice_height_mm = slice_height_mm;
        raw.clear_radius_mm = clear_radius_mm;
        raw.mesh_rate_hz = mesh_rate_hz;
        return uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t raw;
        raw.esdf_slice_enable = esdf_slice_enable;
        raw.voxel_size_mm = voxel_size_mm;
        raw.slice_height_mm = slice_height_mm;
        raw.clear_radius_mm = clear_radius_mm;
        raw.mesh_rate_hz = mesh_rate_hz;
        return uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, NvbloxMeshSliceCmd &out) {
        uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t raw;
        if (!uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_decode(data, len, &raw)) return false;
        out.esdf_slice_enable = raw.esdf_slice_enable;
        out.voxel_size_mm = raw.voxel_size_mm;
        out.slice_height_mm = raw.slice_height_mm;
        out.clear_radius_mm = raw.clear_radius_mm;
        out.mesh_rate_hz = raw.mesh_rate_hz;
        return true;
    }
};

struct NitrosPerfTelemetry {
    static const int32_t MAGIC = INT32_C(1464997380);
    static const size_t WIRE_BYTES = 24u;
    int32_t vslam_state_code;
    int32_t tracked_features;
    int32_t tensor_height_px;
    int32_t tensor_width_px;
    int32_t pipeline_lat_us;
    static inline NitrosPerfTelemetry sample() {
        NitrosPerfTelemetry v;
        v.vslam_state_code = INT32_C(1);
        v.tracked_features = INT32_C(420);
        v.tensor_height_px = INT32_C(480);
        v.tensor_width_px = INT32_C(640);
        v.pipeline_lat_us = INT32_C(4800);
        return v;
    }
    inline bool validate() const {
        uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t raw;
        raw.vslam_state_code = vslam_state_code;
        raw.tracked_features = tracked_features;
        raw.tensor_height_px = tensor_height_px;
        raw.tensor_width_px = tensor_width_px;
        raw.pipeline_lat_us = pipeline_lat_us;
        return uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_validate(&raw) != 0;
    }
    inline size_t encode(uint8_t *out, size_t capacity) const {
        uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t raw;
        raw.vslam_state_code = vslam_state_code;
        raw.tracked_features = tracked_features;
        raw.tensor_height_px = tensor_height_px;
        raw.tensor_width_px = tensor_width_px;
        raw.pipeline_lat_us = pipeline_lat_us;
        return uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_encode(&raw, out, capacity);
    }
    static inline bool decode(const uint8_t *data, size_t len, NitrosPerfTelemetry &out) {
        uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t raw;
        if (!uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_decode(data, len, &raw)) return false;
        out.vslam_state_code = raw.vslam_state_code;
        out.tracked_features = raw.tracked_features;
        out.tensor_height_px = raw.tensor_height_px;
        out.tensor_width_px = raw.tensor_width_px;
        out.pipeline_lat_us = raw.pipeline_lat_us;
        return true;
    }
};

class NitrosGraphLifecycleClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit NitrosGraphLifecycleClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t activate_nitros_pipeline(const NitrosGraphConfigCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class VisualSlamTrackingClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit VisualSlamTrackingClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t run_visual_slam_reset(const VisualSlamPoseQueryCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class NvbloxReconstructionClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit NvbloxReconstructionClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t update_nvblox_esdf_slice(const NvbloxMeshSliceCmd &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_command_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

class NitrosPerfTelemetryClient {
    RobotClient *client_;
    uint64_t next_seq_;
public:
    inline explicit NitrosPerfTelemetryClient(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {}
    inline uint64_t next_sequence() const { return next_seq_; }
    inline uint32_t decode_tensor_and_slam_metrics(const NitrosPerfTelemetry &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
        if (written_out) *written_out = UINT64_C(0);
        if (!client_) return 22u;
        uint8_t wire24[24];
        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;
        return client_->submit_feedback_seq(next_seq_++, wire24, 24u, dst, dst_cap, written_out);
    }
};

static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_SUBMIT_BYTES;
static const size_t MUJOCO_RESULT_BYTES = UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_RESULT_BYTES;
static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_STATUS_OUT_OF_RANGE;
static const size_t MUJOCO_NQ = UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_NQ;
static const size_t MUJOCO_NV = UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_NV;
static const size_t MUJOCO_NU = UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_NU;
static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_DIRECT_STEPS;
static inline bool has_native_method(const char *name) { return uwrosv2_nvidia_isaac_ros_has_native_method(name) != 0; }
static inline bool has_native_group(const char *name) { return uwrosv2_nvidia_isaac_ros_has_native_group(name) != 0; }
static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) { return uwrosv2_nvidia_isaac_ros_mujoco_admit_target_mrad(angle_mrad) != 0; }
static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    return uwrosv2_nvidia_isaac_ros_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);
}
static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    return uwrosv2_nvidia_isaac_ros_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);
}
static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {
    return uwrosv2_nvidia_isaac_ros_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;
}

}}
