// Complete doosan MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_level(data, len) != Some(2UL) { abort("level") }
  if read_bits_level(data, len - 1) != None { abort("trunc") }
  if read_bits_group(data, len) != Some(3UL) { abort("group") }
  if read_bits_group(data, len - 1) != None { abort("trunc") }
  if read_bits_index(data, len) != Some(4294967289UL) { abort("index") }
  if read_bits_index(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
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
  let sub_request_access_and_mode = DoosanAccessControlClient::new()
  let cmd_request_access_and_mode = DoosanAccessModeCmd::sample()
  let bad_request_access_and_mode : DoosanAccessModeCmd = { access_ctrl_code: 20, robot_mode_code: 1, safety_mode_code: 0, servo_power_bit: 1, speed_mode_pct: 50 }
  if !cmd_request_access_and_mode.validate() || bad_request_access_and_mode.validate() { abort("val_request_access_and_mode") }
  match bad_request_access_and_mode.encode() { Some(_) => abort("enc_bad_request_access_and_mode"); None => () }
  match sub_request_access_and_mode.request_access_and_mode(bad_request_access_and_mode) { Some(_) => abort("sub_bad_request_access_and_mode"); None => () }
  if sub_request_access_and_mode.next_seq != 1UL { abort("seq1_request_access_and_mode") }
  match sub_request_access_and_mode.request_access_and_mode(cmd_request_access_and_mode) {
    None => abort("sub_ok_request_access_and_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_request_access_and_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_request_access_and_mode") } else { match DoosanAccessModeCmd::decode(py) { None => abort("dec_request_access_and_mode"); Some(dr) => if dr.access_ctrl_code != cmd_request_access_and_mode.access_ctrl_code { abort("cmp_request_access_and_mode") } } }
    }
  }
  if sub_request_access_and_mode.next_seq != 2UL { abort("seq2_request_access_and_mode") }
  let sub_send_rt_servo_joint = DoosanRtMotionClient::new()
  let cmd_send_rt_servo_joint = DoosanMoveJRtCmd::sample()
  let bad_send_rt_servo_joint : DoosanMoveJRtCmd = { traj_coord_mode: 18, axis_index: 2, pos_j_mdeg: 45000, vel_j_mdeg_s: 30000, acc_j_mdeg_s2: 60000 }
  if !cmd_send_rt_servo_joint.validate() || bad_send_rt_servo_joint.validate() { abort("val_send_rt_servo_joint") }
  match bad_send_rt_servo_joint.encode() { Some(_) => abort("enc_bad_send_rt_servo_joint"); None => () }
  match sub_send_rt_servo_joint.send_rt_servo_joint(bad_send_rt_servo_joint) { Some(_) => abort("sub_bad_send_rt_servo_joint"); None => () }
  if sub_send_rt_servo_joint.next_seq != 1UL { abort("seq1_send_rt_servo_joint") }
  match sub_send_rt_servo_joint.send_rt_servo_joint(cmd_send_rt_servo_joint) {
    None => abort("sub_ok_send_rt_servo_joint")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_rt_servo_joint")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_rt_servo_joint") } else { match DoosanMoveJRtCmd::decode(py) { None => abort("dec_send_rt_servo_joint"); Some(dr) => if dr.traj_coord_mode != cmd_send_rt_servo_joint.traj_coord_mode { abort("cmp_send_rt_servo_joint") } } }
    }
  }
  if sub_send_rt_servo_joint.next_seq != 2UL { abort("seq2_send_rt_servo_joint") }
  let sub_configure_task_compliance = DoosanForceComplianceClient::new()
  let cmd_configure_task_compliance = DoosanForceControlCmd::sample()
  let bad_configure_task_compliance : DoosanForceControlCmd = { compliance_enable: 5, force_axis_mask: 4, target_force_mn: 10000, stiffness_n_m: 3000, tool_do_idx: 1 }
  if !cmd_configure_task_compliance.validate() || bad_configure_task_compliance.validate() { abort("val_configure_task_compliance") }
  match bad_configure_task_compliance.encode() { Some(_) => abort("enc_bad_configure_task_compliance"); None => () }
  match sub_configure_task_compliance.configure_task_compliance(bad_configure_task_compliance) { Some(_) => abort("sub_bad_configure_task_compliance"); None => () }
  if sub_configure_task_compliance.next_seq != 1UL { abort("seq1_configure_task_compliance") }
  match sub_configure_task_compliance.configure_task_compliance(cmd_configure_task_compliance) {
    None => abort("sub_ok_configure_task_compliance")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_task_compliance")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_task_compliance") } else { match DoosanForceControlCmd::decode(py) { None => abort("dec_configure_task_compliance"); Some(dr) => if dr.compliance_enable != cmd_configure_task_compliance.compliance_enable { abort("cmp_configure_task_compliance") } } }
    }
  }
  if sub_configure_task_compliance.next_seq != 2UL { abort("seq2_configure_task_compliance") }
  let sub_poll_monitoring_and_alarm = DoosanMonitoringTelemetryClient::new()
  let cmd_poll_monitoring_and_alarm = DoosanMonitoringTelemetry::sample()
  let bad_poll_monitoring_and_alarm : DoosanMonitoringTelemetry = { robot_state_code: 99, alarm_level_code: 0, joint_pos_mdeg: 44990, joint_torque_mnm: 18500, safety_stop_bit: 0 }
  if !cmd_poll_monitoring_and_alarm.validate() || bad_poll_monitoring_and_alarm.validate() { abort("val_poll_monitoring_and_alarm") }
  match bad_poll_monitoring_and_alarm.encode() { Some(_) => abort("enc_bad_poll_monitoring_and_alarm"); None => () }
  match sub_poll_monitoring_and_alarm.poll_monitoring_and_alarm(bad_poll_monitoring_and_alarm) { Some(_) => abort("sub_bad_poll_monitoring_and_alarm"); None => () }
  if sub_poll_monitoring_and_alarm.next_seq != 1UL { abort("seq1_poll_monitoring_and_alarm") }
  match sub_poll_monitoring_and_alarm.poll_monitoring_and_alarm(cmd_poll_monitoring_and_alarm) {
    None => abort("sub_ok_poll_monitoring_and_alarm")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_poll_monitoring_and_alarm")
      Some((sq, py)) => if sq != 1UL { abort("sq_poll_monitoring_and_alarm") } else { match DoosanMonitoringTelemetry::decode(py) { None => abort("dec_poll_monitoring_and_alarm"); Some(dr) => if dr.robot_state_code != cmd_poll_monitoring_and_alarm.robot_state_code { abort("cmp_poll_monitoring_and_alarm") } } }
    }
  }
  if sub_poll_monitoring_and_alarm.next_seq != 2UL { abort("seq2_poll_monitoring_and_alarm") }
  match (DoosanMoveJRtCmd::sample().encode(), DoosanMonitoringTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (DoosanMoveJRtCmd::decode(pay0), DoosanMonitoringTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("c/CheckNewFlange") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("drfl") { abort("ng") }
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
