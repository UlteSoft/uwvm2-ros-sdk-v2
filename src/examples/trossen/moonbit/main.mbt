// Complete trossen MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_temps(data, len, 1) != Some(41UL) { abort("temps") }
  if read_bits_temps(data, len - 1, 1) != None { abort("trunc") }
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
  let sub_set_operating_mode_and_torque = InterbotixModeConfigClient::new()
  let cmd_set_operating_mode_and_torque = InterbotixOperatingModeCmd::sample()
  let bad_set_operating_mode_and_torque : InterbotixOperatingModeCmd = { cmd_target_type: 19, operating_mode: 0, torque_enable_bit: 1, profile_vel_ms: 1200, profile_acc_ms: 300 }
  if !cmd_set_operating_mode_and_torque.validate() || bad_set_operating_mode_and_torque.validate() { abort("val_set_operating_mode_and_torque") }
  match bad_set_operating_mode_and_torque.encode() { Some(_) => abort("enc_bad_set_operating_mode_and_torque"); None => () }
  match sub_set_operating_mode_and_torque.set_operating_mode_and_torque(bad_set_operating_mode_and_torque) { Some(_) => abort("sub_bad_set_operating_mode_and_torque"); None => () }
  if sub_set_operating_mode_and_torque.next_seq != 1UL { abort("seq1_set_operating_mode_and_torque") }
  match sub_set_operating_mode_and_torque.set_operating_mode_and_torque(cmd_set_operating_mode_and_torque) {
    None => abort("sub_ok_set_operating_mode_and_torque")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_operating_mode_and_torque")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_operating_mode_and_torque") } else { match InterbotixOperatingModeCmd::decode(py) { None => abort("dec_set_operating_mode_and_torque"); Some(dr) => if dr.cmd_target_type != cmd_set_operating_mode_and_torque.cmd_target_type { abort("cmp_set_operating_mode_and_torque") } } }
    }
  }
  if sub_set_operating_mode_and_torque.next_seq != 2UL { abort("seq2_set_operating_mode_and_torque") }
  let sub_publish_joint_group_command = InterbotixJointGroupClient::new()
  let cmd_publish_joint_group_command = InterbotixJointGroupCmd::sample()
  let bad_publish_joint_group_command : InterbotixJointGroupCmd = { group_idx: 18, joint_idx: 1, angle_mrad: 520, moving_time_ms: 1500, accel_time_ms: 300 }
  if !cmd_publish_joint_group_command.validate() || bad_publish_joint_group_command.validate() { abort("val_publish_joint_group_command") }
  match bad_publish_joint_group_command.encode() { Some(_) => abort("enc_bad_publish_joint_group_command"); None => () }
  match sub_publish_joint_group_command.publish_joint_group_command(bad_publish_joint_group_command) { Some(_) => abort("sub_bad_publish_joint_group_command"); None => () }
  if sub_publish_joint_group_command.next_seq != 1UL { abort("seq1_publish_joint_group_command") }
  match sub_publish_joint_group_command.publish_joint_group_command(cmd_publish_joint_group_command) {
    None => abort("sub_ok_publish_joint_group_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_joint_group_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_joint_group_command") } else { match InterbotixJointGroupCmd::decode(py) { None => abort("dec_publish_joint_group_command"); Some(dr) => if dr.group_idx != cmd_publish_joint_group_command.group_idx { abort("cmp_publish_joint_group_command") } } }
    }
  }
  if sub_publish_joint_group_command.next_seq != 2UL { abort("seq2_publish_joint_group_command") }
  let sub_actuate_gripper_pwm = InterbotixGripperPwmClient::new()
  let cmd_actuate_gripper_pwm = InterbotixGripperPwmCmd::sample()
  let bad_actuate_gripper_pwm : InterbotixGripperPwmCmd = { gripper_mode_code: 20, pwm_cmd_ticks: 250, delay_ms: 400, pressure_permille: 550, sleep_pose_bit: 0 }
  if !cmd_actuate_gripper_pwm.validate() || bad_actuate_gripper_pwm.validate() { abort("val_actuate_gripper_pwm") }
  match bad_actuate_gripper_pwm.encode() { Some(_) => abort("enc_bad_actuate_gripper_pwm"); None => () }
  match sub_actuate_gripper_pwm.actuate_gripper_pwm(bad_actuate_gripper_pwm) { Some(_) => abort("sub_bad_actuate_gripper_pwm"); None => () }
  if sub_actuate_gripper_pwm.next_seq != 1UL { abort("seq1_actuate_gripper_pwm") }
  match sub_actuate_gripper_pwm.actuate_gripper_pwm(cmd_actuate_gripper_pwm) {
    None => abort("sub_ok_actuate_gripper_pwm")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_actuate_gripper_pwm")
      Some((sq, py)) => if sq != 1UL { abort("sq_actuate_gripper_pwm") } else { match InterbotixGripperPwmCmd::decode(py) { None => abort("dec_actuate_gripper_pwm"); Some(dr) => if dr.gripper_mode_code != cmd_actuate_gripper_pwm.gripper_mode_code { abort("cmp_actuate_gripper_pwm") } } }
    }
  }
  if sub_actuate_gripper_pwm.next_seq != 2UL { abort("seq2_actuate_gripper_pwm") }
  let sub_read_joint_temps_and_loads = InterbotixArmTelemetryClient::new()
  let cmd_read_joint_temps_and_loads = InterbotixArmTelemetry::sample()
  let bad_read_joint_temps_and_loads : InterbotixArmTelemetry = { joint_count: 32, waist_temp_c: 41, shoulder_temp_c: 43, meas_q_mrad: 518, torque_enabled_bit: 1 }
  if !cmd_read_joint_temps_and_loads.validate() || bad_read_joint_temps_and_loads.validate() { abort("val_read_joint_temps_and_loads") }
  match bad_read_joint_temps_and_loads.encode() { Some(_) => abort("enc_bad_read_joint_temps_and_loads"); None => () }
  match sub_read_joint_temps_and_loads.read_joint_temps_and_loads(bad_read_joint_temps_and_loads) { Some(_) => abort("sub_bad_read_joint_temps_and_loads"); None => () }
  if sub_read_joint_temps_and_loads.next_seq != 1UL { abort("seq1_read_joint_temps_and_loads") }
  match sub_read_joint_temps_and_loads.read_joint_temps_and_loads(cmd_read_joint_temps_and_loads) {
    None => abort("sub_ok_read_joint_temps_and_loads")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_read_joint_temps_and_loads")
      Some((sq, py)) => if sq != 1UL { abort("sq_read_joint_temps_and_loads") } else { match InterbotixArmTelemetry::decode(py) { None => abort("dec_read_joint_temps_and_loads"); Some(dr) => if dr.joint_count != cmd_read_joint_temps_and_loads.joint_count { abort("cmp_read_joint_temps_and_loads") } } }
    }
  }
  if sub_read_joint_temps_and_loads.next_seq != 2UL { abort("seq2_read_joint_temps_and_loads") }
  match (InterbotixJointGroupCmd::sample().encode(), InterbotixArmTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (InterbotixJointGroupCmd::decode(pay0), InterbotixArmTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("InterbotixManipulatorXS::start_robot") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("interbotix_xs_msgs") { abort("ng") }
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
