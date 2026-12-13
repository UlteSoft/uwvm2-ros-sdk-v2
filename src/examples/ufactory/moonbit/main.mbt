// Complete ufactory MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_digital_1(data, len) != Some(1UL) { abort("digital_1") }
  if read_bits_digital_1(data, len - 1) != None { abort("trunc") }
  if read_bits_digital_2(data, len) != Some(0UL) { abort("digital_2") }
  if read_bits_digital_2(data, len - 1) != None { abort("trunc") }
  if read_bits_analog_1(data, len) != Some(1067450368UL) { abort("analog_1") }
  if read_bits_analog_1(data, len - 1) != None { abort("trunc") }
  if read_bits_analog_2(data, len) != Some(1080033280UL) { abort("analog_2") }
  if read_bits_analog_2(data, len - 1) != None { abort("trunc") }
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
  let sub_enable_and_configure_mode = XArmMotionStateClient::new()
  let cmd_enable_and_configure_mode = XArmAxisStateModeCmd::sample()
  let bad_enable_and_configure_mode : XArmAxisStateModeCmd = { motion_enable_bit: 9, ctrl_mode_code: 1, robot_state_req: 0, clean_error_bit: 1, axis_dof_cnt: 7 }
  if !cmd_enable_and_configure_mode.validate() || bad_enable_and_configure_mode.validate() { abort("val_enable_and_configure_mode") }
  match bad_enable_and_configure_mode.encode() { Some(_) => abort("enc_bad_enable_and_configure_mode"); None => () }
  match sub_enable_and_configure_mode.enable_and_configure_mode(bad_enable_and_configure_mode) { Some(_) => abort("sub_bad_enable_and_configure_mode"); None => () }
  if sub_enable_and_configure_mode.next_seq != 1UL { abort("seq1_enable_and_configure_mode") }
  match sub_enable_and_configure_mode.enable_and_configure_mode(cmd_enable_and_configure_mode) {
    None => abort("sub_ok_enable_and_configure_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_enable_and_configure_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_enable_and_configure_mode") } else { match XArmAxisStateModeCmd::decode(py) { None => abort("dec_enable_and_configure_mode"); Some(dr) => if dr.motion_enable_bit != cmd_enable_and_configure_mode.motion_enable_bit { abort("cmp_enable_and_configure_mode") } } }
    }
  }
  if sub_enable_and_configure_mode.next_seq != 2UL { abort("seq2_enable_and_configure_mode") }
  let sub_send_servo_joint_setpoint = XArmServoMotionClient::new()
  let cmd_send_servo_joint_setpoint = XArmServoJointCmd::sample()
  let bad_send_servo_joint_setpoint : XArmServoJointCmd = { servo_stream_bit: 8, axis_index: 2, angle_mdeg: 45000, speed_mdeg_s: 30000, acc_mdeg_s2: 60000 }
  if !cmd_send_servo_joint_setpoint.validate() || bad_send_servo_joint_setpoint.validate() { abort("val_send_servo_joint_setpoint") }
  match bad_send_servo_joint_setpoint.encode() { Some(_) => abort("enc_bad_send_servo_joint_setpoint"); None => () }
  match sub_send_servo_joint_setpoint.send_servo_joint_setpoint(bad_send_servo_joint_setpoint) { Some(_) => abort("sub_bad_send_servo_joint_setpoint"); None => () }
  if sub_send_servo_joint_setpoint.next_seq != 1UL { abort("seq1_send_servo_joint_setpoint") }
  match sub_send_servo_joint_setpoint.send_servo_joint_setpoint(cmd_send_servo_joint_setpoint) {
    None => abort("sub_ok_send_servo_joint_setpoint")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_servo_joint_setpoint")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_servo_joint_setpoint") } else { match XArmServoJointCmd::decode(py) { None => abort("dec_send_servo_joint_setpoint"); Some(dr) => if dr.servo_stream_bit != cmd_send_servo_joint_setpoint.servo_stream_bit { abort("cmp_send_servo_joint_setpoint") } } }
    }
  }
  if sub_send_servo_joint_setpoint.next_seq != 2UL { abort("seq2_send_servo_joint_setpoint") }
  let sub_control_gripper_and_gpio = XArmGripperCioClient::new()
  let cmd_control_gripper_and_gpio = XArmGripperIoCmd::sample()
  let bad_control_gripper_and_gpio : XArmGripperIoCmd = { gripper_enable_bit: 6, gripper_pos_ticks: 450, gripper_speed_ticks: 1500, tgpio_do_mask: 1, cgpio_do_mask: 2 }
  if !cmd_control_gripper_and_gpio.validate() || bad_control_gripper_and_gpio.validate() { abort("val_control_gripper_and_gpio") }
  match bad_control_gripper_and_gpio.encode() { Some(_) => abort("enc_bad_control_gripper_and_gpio"); None => () }
  match sub_control_gripper_and_gpio.control_gripper_and_gpio(bad_control_gripper_and_gpio) { Some(_) => abort("sub_bad_control_gripper_and_gpio"); None => () }
  if sub_control_gripper_and_gpio.next_seq != 1UL { abort("seq1_control_gripper_and_gpio") }
  match sub_control_gripper_and_gpio.control_gripper_and_gpio(cmd_control_gripper_and_gpio) {
    None => abort("sub_ok_control_gripper_and_gpio")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_control_gripper_and_gpio")
      Some((sq, py)) => if sq != 1UL { abort("sq_control_gripper_and_gpio") } else { match XArmGripperIoCmd::decode(py) { None => abort("dec_control_gripper_and_gpio"); Some(dr) => if dr.gripper_enable_bit != cmd_control_gripper_and_gpio.gripper_enable_bit { abort("cmp_control_gripper_and_gpio") } } }
    }
  }
  if sub_control_gripper_and_gpio.next_seq != 2UL { abort("seq2_control_gripper_and_gpio") }
  let sub_decode_io_and_error_state = XArmRealtimeTelemetryClient::new()
  let cmd_decode_io_and_error_state = XArmRealtimeTelemetry::sample()
  let bad_decode_io_and_error_state : XArmRealtimeTelemetry = { err_code: 4096, warn_code: 0, digital_io_word: 1, meas_q_mdeg: 44990, collision_sens: 3 }
  if !cmd_decode_io_and_error_state.validate() || bad_decode_io_and_error_state.validate() { abort("val_decode_io_and_error_state") }
  match bad_decode_io_and_error_state.encode() { Some(_) => abort("enc_bad_decode_io_and_error_state"); None => () }
  match sub_decode_io_and_error_state.decode_io_and_error_state(bad_decode_io_and_error_state) { Some(_) => abort("sub_bad_decode_io_and_error_state"); None => () }
  if sub_decode_io_and_error_state.next_seq != 1UL { abort("seq1_decode_io_and_error_state") }
  match sub_decode_io_and_error_state.decode_io_and_error_state(cmd_decode_io_and_error_state) {
    None => abort("sub_ok_decode_io_and_error_state")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_io_and_error_state")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_io_and_error_state") } else { match XArmRealtimeTelemetry::decode(py) { None => abort("dec_decode_io_and_error_state"); Some(dr) => if dr.err_code != cmd_decode_io_and_error_state.err_code { abort("cmp_decode_io_and_error_state") } } }
    }
  }
  if sub_decode_io_and_error_state.next_seq != 2UL { abort("seq2_decode_io_and_error_state") }
  match (XArmServoJointCmd::sample().encode(), XArmRealtimeTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (XArmServoJointCmd::decode(pay0), XArmRealtimeTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("XArmAPI::motion_enable") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("xarm_msgs") { abort("ng") }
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
