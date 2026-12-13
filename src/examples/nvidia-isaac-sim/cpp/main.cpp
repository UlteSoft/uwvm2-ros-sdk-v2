/*
 * Complete nvidia-isaac-sim C++ guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/nvidia_isaac_sim/robot.hpp>
#include <string.h>

static const uint8_t sample_frame[12] = {
    0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0xa0, 0xac, 0xb9, 0x03
};
static const uint8_t sample_be[12] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x03, 0xb9, 0xac, 0xa0
};
static const uint8_t ws_guest[8] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_wire[12] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
static const uint8_t ws_bad[11] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

using uwrosv2::nvidia_isaac_sim::ObservationRecord;
using uwrosv2::nvidia_isaac_sim::DriverEnvelope;
using uwrosv2::nvidia_isaac_sim::RobotClient;

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    ObservationRecord expected = ObservationRecord::sample();
    ObservationRecord actual;
    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();
    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();
    if (actual.raw.clock_sec != expected.raw.clock_sec) __builtin_trap();
    if (actual.raw.clock_nanosec != expected.raw.clock_nanosec) __builtin_trap();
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
    if (client.version() != uwrosv2::nvidia_isaac_sim::DEFAULT_VERSION) __builtin_trap();
    if (client.profile() != uwrosv2::nvidia_isaac_sim::DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[72];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (client.decode_wire(UINT32_C(1), false, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 8u || memcmp(gbuf, ws_guest, 8) != 0) __builtin_trap();
    if (client.encode_wire(UINT32_C(1), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (client.decode_wire(UINT32_C(1), false, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();
    if (uwrosv2::nvidia_isaac_sim::DOMAIN_DOF != 8u || uwrosv2::nvidia_isaac_sim::DOMAIN_CONTROL_HZ != 240u) __builtin_trap();
    if (uwrosv2::nvidia_isaac_sim::ISAAC_SIM_TIMELINE_STOP != INT32_C(0)) __builtin_trap();
    if (uwrosv2::nvidia_isaac_sim::WIRE_TYPE_COUNT != 1u || uwrosv2::nvidia_isaac_sim::OFFICIAL_RECORD_COUNT != 19u || uwrosv2::nvidia_isaac_sim::ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2::nvidia_isaac_sim::has_official_record("__wros_nonexistent__") || uwrosv2::nvidia_isaac_sim::has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::nvidia_isaac_sim::has_official_record("rosgraph_msgs/Clock")) __builtin_trap();
    if (!uwrosv2::nvidia_isaac_sim::has_route("/nvidia_isaac_sim/read")) __builtin_trap();
    if (!uwrosv2::nvidia_isaac_sim::has_native_method("SimulationContext::play") || uwrosv2::nvidia_isaac_sim::has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2::nvidia_isaac_sim::has_native_group("simulation_interfaces")) __builtin_trap();
    {
        uwrosv2::nvidia_isaac_sim::IsaacSimTimelineClient sub(client);
        uwrosv2::nvidia_isaac_sim::IsaacSimStepModeCmd cmd = uwrosv2::nvidia_isaac_sim::IsaacSimStepModeCmd::sample();
        uwrosv2::nvidia_isaac_sim::IsaacSimStepModeCmd bad = cmd; bad.timeline_state_code = INT32_C(44);
        uwrosv2::nvidia_isaac_sim::IsaacSimStepModeCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.set_simulation_timeline(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_sim::IsaacSimStepModeCmd::decode(w24, sizeof w24, dec) || (dec.timeline_state_code != cmd.timeline_state_code || dec.physx_gpu_bit != cmd.physx_gpu_bit || dec.physics_dt_us != cmd.physics_dt_us || dec.substeps_cnt != cmd.substeps_cnt || dec.step_frames_cnt != cmd.step_frames_cnt)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::IsaacSimStepModeCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia_isaac_sim::IsaacSimStepModeCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.set_simulation_timeline(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia_isaac_sim::IsaacSimArticulationClient sub(client);
        uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd cmd = uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd::sample();
        uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd bad = cmd; bad.drive_mode_code = INT32_C(22);
        uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.command_articulation_joints(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd::decode(w24, sizeof w24, dec) || (dec.drive_mode_code != cmd.drive_mode_code || dec.joint_index != cmd.joint_index || dec.target_pos_mrad != cmd.target_pos_mrad || dec.target_vel_mrad_s != cmd.target_vel_mrad_s || dec.max_effort_mnm != cmd.max_effort_mnm)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.command_articulation_joints(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia_isaac_sim::IsaacSimSensorCaptureClient sub(client);
        uwrosv2::nvidia_isaac_sim::IsaacSimSensorRigCmd cmd = uwrosv2::nvidia_isaac_sim::IsaacSimSensorRigCmd::sample();
        uwrosv2::nvidia_isaac_sim::IsaacSimSensorRigCmd bad = cmd; bad.rtx_lidar_enable = INT32_C(7);
        uwrosv2::nvidia_isaac_sim::IsaacSimSensorRigCmd dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.configure_rtx_sensor_rig(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_sim::IsaacSimSensorRigCmd::decode(w24, sizeof w24, dec) || (dec.rtx_lidar_enable != cmd.rtx_lidar_enable || dec.rgbd_camera_enable != cmd.rgbd_camera_enable || dec.render_width_px != cmd.render_width_px || dec.render_height_px != cmd.render_height_px || dec.publish_fps_hz != cmd.publish_fps_hz)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::IsaacSimSensorRigCmd::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia_isaac_sim::IsaacSimSensorRigCmd::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.configure_rtx_sensor_rig(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetryClient sub(client);
        uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry cmd = uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry::sample();
        uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry bad = cmd; bad.timeline_state_code = INT32_C(66);
        uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();
        if (sub.decode_sim_clock_telemetry(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();
        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry::decode(w24, sizeof w24, dec) || (dec.timeline_state_code != cmd.timeline_state_code || dec.sim_sec != cmd.sim_sec || dec.sim_subsec_us != cmd.sim_subsec_us || dec.physx_step_us != cmd.physx_step_us || dec.active_contacts != cmd.active_contacts)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry::decode(w24, 23u, dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry::decode(w24, sizeof w24, dec)) __builtin_trap();
        if (sub.decode_sim_clock_telemetry(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();
    }
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd b1 = uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd::sample();
        uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry b3 = uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry::sample();
        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2::nvidia_isaac_sim::AgpPage dp0, dp1;
        if (!uwrosv2::nvidia_isaac_sim::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::nvidia_isaac_sim::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd d1; uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry d3;
        if (!uwrosv2::nvidia_isaac_sim::IsaacSimArticulationCmd::decode(reasm, 24u, d1) || !uwrosv2::nvidia_isaac_sim::IsaacSimPhysicsTelemetry::decode(reasm + 24u, 24u, d3)) __builtin_trap();
        if (d1.drive_mode_code != b1.drive_mode_code || d3.timeline_state_code != b3.timeline_state_code) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2::nvidia_isaac_sim::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();
    }
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (uwrosv2::nvidia_isaac_sim::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::nvidia_isaac_sim::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2::nvidia_isaac_sim::mujoco_admit_target_mrad(500) || uwrosv2::nvidia_isaac_sim::mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2::nvidia_isaac_sim::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2::nvidia_isaac_sim::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();
    }
}
