/*
 * Complete nvidia-isaac-sim C guest example exercising ObservationRecord, DriverEnvelope,
 * and live WasmMTE-safe RobotClient host imports.
 */
#include <uwrosv2/nvidia_isaac_sim/robot.h>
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

static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {
    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */
    uwrosv2_nvidia_isaac_sim_observation_t expected = uwrosv2_nvidia_isaac_sim_observation_sample();
    uwrosv2_nvidia_isaac_sim_observation_t actual;
    if (!uwrosv2_nvidia_isaac_sim_observation_decode(frame, n, &actual)) __builtin_trap();
    if (uwrosv2_nvidia_isaac_sim_observation_decode(frame, n - 1u, &actual)) __builtin_trap();
    if (actual.clock_sec != expected.clock_sec) __builtin_trap();
    if (actual.clock_nanosec != expected.clock_nanosec) __builtin_trap();
}

void _start(void) UWROSV2_OBS_NOEXCEPT {
    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */
    check_obs(sample_frame, sizeof sample_frame);
    check_obs(sample_be, sizeof sample_be);
    uwrosv2_nvidia_isaac_sim_observation_t sample = uwrosv2_nvidia_isaac_sim_observation_sample();
    uint8_t reencoded[sizeof sample_frame];
    if (uwrosv2_nvidia_isaac_sim_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();
    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();

    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */
    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};
    uint8_t env[12];
    size_t elen = uwrosv2_nvidia_isaac_sim_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);
    if (elen != sizeof env) __builtin_trap();
    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;
    if (!uwrosv2_nvidia_isaac_sim_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();
    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();
    if (uwrosv2_nvidia_isaac_sim_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();

    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */
    uwrosv2_nvidia_isaac_sim_client_t client = uwrosv2_nvidia_isaac_sim_client_init(0u, UINT64_C(0));
    if (uwrosv2_nvidia_isaac_sim_client_version() != UWROSV2_NVIDIA_ISAAC_SIM_DEFAULT_VERSION) __builtin_trap();
    if (uwrosv2_nvidia_isaac_sim_client_profile() != UWROSV2_NVIDIA_ISAAC_SIM_DEFAULT_PROFILE_ID) __builtin_trap();
    uint8_t gbuf[72];
    uint8_t wbuf[76];
    uint64_t gw = 0u, ww = 0u;
    if (uwrosv2_nvidia_isaac_sim_client_decode_wire(&client, UINT32_C(1), 0, ws_wire, 12, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();
    if (gw != 8u || memcmp(gbuf, ws_guest, 8) != 0) __builtin_trap();
    if (uwrosv2_nvidia_isaac_sim_client_encode_wire(&client, UINT32_C(1), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();
    if (ww != 12u || memcmp(wbuf, ws_wire, 12) != 0) __builtin_trap();
    if (uwrosv2_nvidia_isaac_sim_client_decode_wire(&client, UINT32_C(1), 0, ws_bad, 11, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();

    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */
    if (UWROSV2_NVIDIA_ISAAC_SIM_DOMAIN_DOF != 8u || UWROSV2_NVIDIA_ISAAC_SIM_DOMAIN_CONTROL_HZ != 240u) __builtin_trap();
    if (UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_TIMELINE_STOP != INT32_C(0)) __builtin_trap();
    if (UWROSV2_NVIDIA_ISAAC_SIM_WIRE_TYPE_COUNT != 1u || UWROSV2_NVIDIA_ISAAC_SIM_OFFICIAL_RECORD_COUNT != 19u || UWROSV2_NVIDIA_ISAAC_SIM_ROUTE_COUNT != 3u) __builtin_trap();
    if (uwrosv2_nvidia_isaac_sim_has_official_record("__wros_nonexistent__") || uwrosv2_nvidia_isaac_sim_has_route("/__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_nvidia_isaac_sim_has_official_record("rosgraph_msgs/Clock")) __builtin_trap();
    if (!uwrosv2_nvidia_isaac_sim_has_route("/nvidia_isaac_sim/read")) __builtin_trap();
    if (!uwrosv2_nvidia_isaac_sim_has_native_method("SimulationContext::play") || uwrosv2_nvidia_isaac_sim_has_native_method("__wros_nonexistent__")) __builtin_trap();
    if (!uwrosv2_nvidia_isaac_sim_has_native_group("simulation_interfaces")) __builtin_trap();
    /* Phase 2: Subsystem IsaacSimTimelineClient (simulation_interfaces::srv::SetSimulationState / StepSimulation) -> IsaacSimStepModeCmd */
    {
        uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_t sub = uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_init(&client);
        uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t cmd = uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_sample();
        uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t bad = cmd; bad.timeline_state_code = INT32_C(44);
        uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_validate(&bad) != 0 || uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_set_simulation_timeline(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_decode(w24, sizeof w24, &dec) || (dec.timeline_state_code != cmd.timeline_state_code || dec.physx_gpu_bit != cmd.physx_gpu_bit || dec.physics_dt_us != cmd.physics_dt_us || dec.substeps_cnt != cmd.substeps_cnt || dec.step_frames_cnt != cmd.step_frames_cnt)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_set_simulation_timeline(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 3: Subsystem IsaacSimArticulationClient (omni.isaac.ros2_bridge / JointStateCmd) -> IsaacSimArticulationCmd */
    {
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_t sub = uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_init(&client);
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t cmd = uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_sample();
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t bad = cmd; bad.drive_mode_code = INT32_C(22);
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_validate(&bad) != 0 || uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_command_articulation_joints(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_decode(w24, sizeof w24, &dec) || (dec.drive_mode_code != cmd.drive_mode_code || dec.joint_index != cmd.joint_index || dec.target_pos_mrad != cmd.target_pos_mrad || dec.target_vel_mrad_s != cmd.target_vel_mrad_s || dec.max_effort_mnm != cmd.max_effort_mnm)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_command_articulation_joints(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 4: Subsystem IsaacSimSensorCaptureClient (omni.isaac.sensor.RtxLidar / Camera) -> IsaacSimSensorRigCmd */
    {
        uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_t sub = uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_init(&client);
        uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t cmd = uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_sample();
        uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t bad = cmd; bad.rtx_lidar_enable = INT32_C(7);
        uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_validate(&bad) != 0 || uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_configure_rtx_sensor_rig(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_validate(&cmd) == 0 || uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_decode(w24, sizeof w24, &dec) || (dec.rtx_lidar_enable != cmd.rtx_lidar_enable || dec.rgbd_camera_enable != cmd.rgbd_camera_enable || dec.render_width_px != cmd.render_width_px || dec.render_height_px != cmd.render_height_px || dec.publish_fps_hz != cmd.publish_fps_hz)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_configure_rtx_sensor_rig(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5: Subsystem IsaacSimPhysicsTelemetryClient (rosgraph_msgs::msg::Clock) -> IsaacSimPhysicsTelemetry */
    {
        uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_t sub = uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_init(&client);
        uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t cmd = uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_sample();
        uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t bad = cmd; bad.timeline_state_code = INT32_C(66);
        uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t dec;
        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_validate(&bad) != 0 || uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_validate(&cmd) == 0 || uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_decode(w24, sizeof w24, &dec) || (dec.timeline_state_code != cmd.timeline_state_code || dec.sim_sec != cmd.sim_sec || dec.sim_subsec_us != cmd.sim_subsec_us || dec.physx_step_us != cmd.physx_step_us || dec.active_contacts != cmd.active_contacts)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_decode(w24, 23u, &dec)) __builtin_trap();
        w24[0] ^= 0xffu;
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_decode(w24, sizeof w24, &dec)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();
    }
    /* Phase 5b: Multi-page 48-byte AGP\1 batch split, reassembly, and corruption rejection. */
    {
        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t b1 = uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_sample();
        uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t b3 = uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_sample();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_encode(&b1, batch48, 24u) != 24u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();
        uwrosv2_nvidia_isaac_sim_agp_page_t dp0, dp1;
        if (!uwrosv2_nvidia_isaac_sim_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_nvidia_isaac_sim_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();
        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();
        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);
        uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t d1; uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t d3;
        if (!uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_decode(reasm, 24u, &d1) || !uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_decode(reasm + 24u, 24u, &d3)) __builtin_trap();
        if (d1.drive_mode_code != b1.drive_mode_code || d3.timeline_state_code != b3.timeline_state_code) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();
        ap0[0] = 0x42u;
        if (uwrosv2_nvidia_isaac_sim_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();
    }
    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */
    {
        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;
        if (UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();
        if (!uwrosv2_nvidia_isaac_sim_mujoco_admit_target_mrad(500) || uwrosv2_nvidia_isaac_sim_mujoco_admit_target_mrad(2000)) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();
        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();
        mj_r40[8] = 16u; mj_r40[16] = 7u;
        if (!uwrosv2_nvidia_isaac_sim_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();
        if (uwrosv2_nvidia_isaac_sim_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();
    }
}
