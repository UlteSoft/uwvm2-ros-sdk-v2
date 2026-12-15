// Complete nvidia-isaac-sim MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_clock_sec(data, len) != Some(5UL) { abort("clock_sec") }
  if read_bits_clock_sec(data, len - 1) != None { abort("trunc") }
  if read_bits_clock_nanosec(data, len) != Some(62500000UL) { abort("clock_nanosec") }
  if read_bits_clock_nanosec(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 5, 3, 185, 172, 160]
  check(be, be.length())
  let env = driver_encode_command(42UL, [0x11, 0x22, 0x33, 0x44])
  match driver_decode_feedback(env) {
    None => abort("env")
    Some((seq, payload)) => if seq != 42UL || payload != [0x11, 0x22, 0x33, 0x44] { abort("fb") }
  }
  if client_version() != default_version { abort("ver") }
  if client_profile() != default_profile_id { abort("prof") }
  if !verify_robot_client() { abort("robot") }
  if !verify_agp() || !verify_parity() { abort("parity") }
  if domain_dof_query().to_int() != domain_dof || domain_hz_query().to_int() != domain_control_hz { abort("dom_meta") }
  let sub_set_simulation_timeline = IsaacSimTimelineClient::new()
  let cmd_set_simulation_timeline = IsaacSimStepModeCmd::sample()
  let bad_set_simulation_timeline : IsaacSimStepModeCmd = { timeline_state_code: 44, physx_gpu_bit: 1, physics_dt_us: 4166, substeps_cnt: 2, step_frames_cnt: 1 }
  if !cmd_set_simulation_timeline.validate() || bad_set_simulation_timeline.validate() { abort("val_set_simulation_timeline") }
  match bad_set_simulation_timeline.encode() { Some(_) => abort("enc_bad_set_simulation_timeline"); None => () }
  match sub_set_simulation_timeline.set_simulation_timeline(bad_set_simulation_timeline) { Some(_) => abort("sub_bad_set_simulation_timeline"); None => () }
  if sub_set_simulation_timeline.next_seq != 1UL { abort("seq1_set_simulation_timeline") }
  match sub_set_simulation_timeline.set_simulation_timeline(cmd_set_simulation_timeline) {
    None => abort("sub_ok_set_simulation_timeline")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_simulation_timeline")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_simulation_timeline") } else { match IsaacSimStepModeCmd::decode(py) { None => abort("dec_set_simulation_timeline"); Some(dr) => if dr.timeline_state_code != cmd_set_simulation_timeline.timeline_state_code { abort("cmp_set_simulation_timeline") } } }
    }
  }
  if sub_set_simulation_timeline.next_seq != 2UL { abort("seq2_set_simulation_timeline") }
  let sub_command_articulation_joints = IsaacSimArticulationClient::new()
  let cmd_command_articulation_joints = IsaacSimArticulationCmd::sample()
  let bad_command_articulation_joints : IsaacSimArticulationCmd = { drive_mode_code: 22, joint_index: 3, target_pos_mrad: 785, target_vel_mrad_s: 1200, max_effort_mnm: 25000 }
  if !cmd_command_articulation_joints.validate() || bad_command_articulation_joints.validate() { abort("val_command_articulation_joints") }
  match bad_command_articulation_joints.encode() { Some(_) => abort("enc_bad_command_articulation_joints"); None => () }
  match sub_command_articulation_joints.command_articulation_joints(bad_command_articulation_joints) { Some(_) => abort("sub_bad_command_articulation_joints"); None => () }
  if sub_command_articulation_joints.next_seq != 1UL { abort("seq1_command_articulation_joints") }
  match sub_command_articulation_joints.command_articulation_joints(cmd_command_articulation_joints) {
    None => abort("sub_ok_command_articulation_joints")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_command_articulation_joints")
      Some((sq, py)) => if sq != 1UL { abort("sq_command_articulation_joints") } else { match IsaacSimArticulationCmd::decode(py) { None => abort("dec_command_articulation_joints"); Some(dr) => if dr.drive_mode_code != cmd_command_articulation_joints.drive_mode_code { abort("cmp_command_articulation_joints") } } }
    }
  }
  if sub_command_articulation_joints.next_seq != 2UL { abort("seq2_command_articulation_joints") }
  let sub_configure_rtx_sensor_rig = IsaacSimSensorCaptureClient::new()
  let cmd_configure_rtx_sensor_rig = IsaacSimSensorRigCmd::sample()
  let bad_configure_rtx_sensor_rig : IsaacSimSensorRigCmd = { rtx_lidar_enable: 7, rgbd_camera_enable: 1, render_width_px: 640, render_height_px: 480, publish_fps_hz: 30 }
  if !cmd_configure_rtx_sensor_rig.validate() || bad_configure_rtx_sensor_rig.validate() { abort("val_configure_rtx_sensor_rig") }
  match bad_configure_rtx_sensor_rig.encode() { Some(_) => abort("enc_bad_configure_rtx_sensor_rig"); None => () }
  match sub_configure_rtx_sensor_rig.configure_rtx_sensor_rig(bad_configure_rtx_sensor_rig) { Some(_) => abort("sub_bad_configure_rtx_sensor_rig"); None => () }
  if sub_configure_rtx_sensor_rig.next_seq != 1UL { abort("seq1_configure_rtx_sensor_rig") }
  match sub_configure_rtx_sensor_rig.configure_rtx_sensor_rig(cmd_configure_rtx_sensor_rig) {
    None => abort("sub_ok_configure_rtx_sensor_rig")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_rtx_sensor_rig")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_rtx_sensor_rig") } else { match IsaacSimSensorRigCmd::decode(py) { None => abort("dec_configure_rtx_sensor_rig"); Some(dr) => if dr.rtx_lidar_enable != cmd_configure_rtx_sensor_rig.rtx_lidar_enable { abort("cmp_configure_rtx_sensor_rig") } } }
    }
  }
  if sub_configure_rtx_sensor_rig.next_seq != 2UL { abort("seq2_configure_rtx_sensor_rig") }
  let sub_decode_sim_clock_telemetry = IsaacSimPhysicsTelemetryClient::new()
  let cmd_decode_sim_clock_telemetry = IsaacSimPhysicsTelemetry::sample()
  let bad_decode_sim_clock_telemetry : IsaacSimPhysicsTelemetry = { timeline_state_code: 66, sim_sec: 42, sim_subsec_us: 50000, physx_step_us: 1250, active_contacts: 4 }
  if !cmd_decode_sim_clock_telemetry.validate() || bad_decode_sim_clock_telemetry.validate() { abort("val_decode_sim_clock_telemetry") }
  match bad_decode_sim_clock_telemetry.encode() { Some(_) => abort("enc_bad_decode_sim_clock_telemetry"); None => () }
  match sub_decode_sim_clock_telemetry.decode_sim_clock_telemetry(bad_decode_sim_clock_telemetry) { Some(_) => abort("sub_bad_decode_sim_clock_telemetry"); None => () }
  if sub_decode_sim_clock_telemetry.next_seq != 1UL { abort("seq1_decode_sim_clock_telemetry") }
  match sub_decode_sim_clock_telemetry.decode_sim_clock_telemetry(cmd_decode_sim_clock_telemetry) {
    None => abort("sub_ok_decode_sim_clock_telemetry")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_sim_clock_telemetry")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_sim_clock_telemetry") } else { match IsaacSimPhysicsTelemetry::decode(py) { None => abort("dec_decode_sim_clock_telemetry"); Some(dr) => if dr.timeline_state_code != cmd_decode_sim_clock_telemetry.timeline_state_code { abort("cmp_decode_sim_clock_telemetry") } } }
    }
  }
  if sub_decode_sim_clock_telemetry.next_seq != 2UL { abort("seq2_decode_sim_clock_telemetry") }
  match (IsaacSimArticulationCmd::sample().encode(), IsaacSimPhysicsTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (IsaacSimArticulationCmd::decode(pay0), IsaacSimPhysicsTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("SimulationContext::play") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("simulation_interfaces") { abort("ng") }
  if mujoco_submit_bytes != 288 || mujoco_result_bytes != 40 || !mujoco_admit_target_mrad(500) || mujoco_admit_target_mrad(2000) { abort("mj_meta") }
  if mujoco_compute_pd_milli(500, 100, 200) != 780 || mujoco_compute_pd_milli(-500, 100, 200) != -1000 { abort("mj_pd") }
  match mujoco_encode_driver_submit(7UL, 1000000UL, 500) {
    None => abort("mj_enc")
    Some(mb) => if mb.length() != 288 || mb[262] != 0xe0 || mb[263] != 0x3f { abort("mj_f64") }
  }
  match mujoco_encode_driver_submit(7UL, 1000000UL, 2000) { Some(_) => abort("mj_rej"); None => () }
  let mj_r40 = [0,0,0,0,0,0,0,0, 16,0,0,0,0,0,0,0, 7,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0]
  match mujoco_decode_driver_result(mj_r40) {
    None => abort("mj_dec")
    Some((st, bl, sq)) => if st != 0UL || bl != 16UL || sq != 7UL { abort("mj_dec_v") }
  }
}
