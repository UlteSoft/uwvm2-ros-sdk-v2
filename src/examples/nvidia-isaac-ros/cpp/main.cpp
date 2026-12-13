/*
 * Complete nvidia-isaac-ros C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/nvidia_isaac_ros/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[20] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00
};
static const uint8_t sample_be[20] = {
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x80
};
static const uint8_t ws_guest[13] = {
    0x02, 0x02, 0x00, 0x00, 0x00, 0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00,
    0x00
};
static const uint8_t ws_wire[20] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00,
    0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00
};
static const uint8_t ws_bad[19] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00,
    0xe0, 0x01, 0x00, 0x00, 0x80, 0x02, 0x00
};

using uwrosv2::nvidia_isaac_ros::ObservationRecord;
using uwrosv2::nvidia_isaac_ros::DriverEnvelope;
using uwrosv2::nvidia_isaac_ros::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.rank != expected.raw.rank) __builtin_trap();
    if (actual.raw.dims != expected.raw.dims) __builtin_trap();
}

extern "C" void _start(void) UWROSV2_OBS_NOEXCEPT {
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    ObservationRecord sample = ObservationRecord::sample();
    uint8_t reencoded[sizeof sample_frame];
    if (sample.encode(reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = DriverEnvelope::encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (DriverEnvelope::decode_feedback(env, 7u, seq, &back, &blen)) __builtin_trap();

    RobotClient client;
    if (client.version() != uwrosv2::nvidia_isaac_ros::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::nvidia_isaac_ros::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[77];
    uint8_t wbuf[84];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 20, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 13u || memcmp(gbuf, ws_guest, 13) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 20u || memcmp(wbuf, ws_wire, 20) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 19, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::nvidia_isaac_ros::DOMAIN_DOF != 8u || uwrosv2::nvidia_isaac_ros::DOMAIN_CONTROL_HZ != 120u) __builtin_trap();
    if (uwrosv2::nvidia_isaac_ros::NITROS_GRAPH_UNCONFIGURED != INT32_C(1)) __builtin_trap();
    if (uwrosv2::nvidia_isaac_ros::WIRE_TYPE_COUNT != 1u || uwrosv2::nvidia_isaac_ros::OFFICIAL_RECORD_COUNT != 18u || uwrosv2::nvidia_isaac_ros::ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2::nvidia_isaac_ros::has_official_record("__wros_nonexistent__") || uwrosv2::nvidia_isaac_ros::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::nvidia_isaac_ros::has_official_record("isaac_ros_tensor_list_interfaces/TensorShape")) __builtin_trap();
    if (!uwrosv2::nvidia_isaac_ros::has_route("/nvidia_isaac_ros/read")) __builtin_trap();
    if (!uwrosv2::nvidia_isaac_ros::has_native_method("NitrosNode::onConfigure") || uwrosv2::nvidia_isaac_ros::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::nvidia_isaac_ros::has_native_group("isaac_ros_nitros")) __builtin_trap();
    {
        uwrosv2::nvidia_isaac_ros::NitrosGraphLifecycleClient sub(client);
        uwrosv2::nvidia_isaac_ros::NitrosGraphConfigCmd cmd = uwrosv2::nvidia_isaac_ros::NitrosGraphConfigCmd::sample();
        uwrosv2::nvidia_isaac_ros::NitrosGraphConfigCmd bad = cmd; bad.graph_state_req = INT32_C(99);
        uwrosv2::nvidia_isaac_ros::NitrosGraphConfigCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.activate_nitros_pipeline(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_ros::NitrosGraphConfigCmd::decode(w24, sizeof w24, dec) || (dec.graph_state_req != cmd.graph_state_req || dec.zero_copy_gpu_bit != cmd.zero_copy_gpu_bit || dec.pool_slots_cnt != cmd.pool_slots_cnt || dec.cuda_device_idx != cmd.cuda_device_idx || dec.fps_target_hz != cmd.fps_target_hz)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::NitrosGraphConfigCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia_isaac_ros::NitrosGraphConfigCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.activate_nitros_pipeline(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia_isaac_ros::VisualSlamTrackingClient sub(client);
        uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd cmd = uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd::sample();
        uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd bad = cmd; bad.tracking_op_code = INT32_C(44);
        uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.run_visual_slam_reset(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd::decode(w24, sizeof w24, dec) || (dec.tracking_op_code != cmd.tracking_op_code || dec.imu_fusion_bit != cmd.imu_fusion_bit || dec.init_x_mm != cmd.init_x_mm || dec.init_y_mm != cmd.init_y_mm || dec.init_yaw_mrad != cmd.init_yaw_mrad)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.run_visual_slam_reset(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia_isaac_ros::NvbloxReconstructionClient sub(client);
        uwrosv2::nvidia_isaac_ros::NvbloxMeshSliceCmd cmd = uwrosv2::nvidia_isaac_ros::NvbloxMeshSliceCmd::sample();
        uwrosv2::nvidia_isaac_ros::NvbloxMeshSliceCmd bad = cmd; bad.esdf_slice_enable = INT32_C(6);
        uwrosv2::nvidia_isaac_ros::NvbloxMeshSliceCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.update_nvblox_esdf_slice(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_ros::NvbloxMeshSliceCmd::decode(w24, sizeof w24, dec) || (dec.esdf_slice_enable != cmd.esdf_slice_enable || dec.voxel_size_mm != cmd.voxel_size_mm || dec.slice_height_mm != cmd.slice_height_mm || dec.clear_radius_mm != cmd.clear_radius_mm || dec.mesh_rate_hz != cmd.mesh_rate_hz)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::NvbloxMeshSliceCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia_isaac_ros::NvbloxMeshSliceCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.update_nvblox_esdf_slice(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetryClient sub(client);
        uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry cmd = uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry::sample();
        uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry bad = cmd; bad.vslam_state_code = INT32_C(77);
        uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_tensor_and_slam_metrics(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry::decode(w24, sizeof w24, dec) || (dec.vslam_state_code != cmd.vslam_state_code || dec.tracked_features != cmd.tracked_features || dec.tensor_height_px != cmd.tensor_height_px || dec.tensor_width_px != cmd.tensor_width_px || dec.pipeline_lat_us != cmd.pipeline_lat_us)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_tensor_and_slam_metrics(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd b1 = uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd::sample();
        uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry b3 = uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::nvidia_isaac_ros::AgpPage dp0, dp1;
        if (!uwrosv2::nvidia_isaac_ros::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::nvidia_isaac_ros::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd d1; uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry d3;
        if (!uwrosv2::nvidia_isaac_ros::VisualSlamPoseQueryCmd::decode(reasm, 24u, d1) || !uwrosv2::nvidia_isaac_ros::NitrosPerfTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.tracking_op_code != b1.tracking_op_code || d3.vslam_state_code != b3.vslam_state_code) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::nvidia_isaac_ros::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::nvidia_isaac_ros::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::nvidia_isaac_ros::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_ros::mujoco_admit_target_mrad(500) || uwrosv2::nvidia_isaac_ros::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::nvidia_isaac_ros::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_ros::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
