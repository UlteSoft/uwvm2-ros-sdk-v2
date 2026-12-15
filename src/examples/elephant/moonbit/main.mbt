// Complete elephant MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_status(data, len) != Some(1UL) { abort("status") }
  if read_bits_status(data, len - 1) != None { abort("trunc") }
  if read_bits_pin1(data, len) != Some(255UL) { abort("pin1") }
  if read_bits_pin1(data, len - 1) != None { abort("trunc") }
  if read_bits_pin2(data, len) != Some(2UL) { abort("pin2") }
  if read_bits_pin2(data, len - 1) != None { abort("trunc") }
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
  let sub_power_on_and_enable_fresh_mode = MyCobotPowerServoClient::new()
  let cmd_power_on_and_enable_fresh_mode = MyCobotPowerModeCmd::sample()
  let bad_power_on_and_enable_fresh_mode : MyCobotPowerModeCmd = { power_on_bit: 8, fresh_mode_code: 1, servo_focus_bit: 1, baud_preset_code: 2, rgb_led_code: 2 }
  if !cmd_power_on_and_enable_fresh_mode.validate() || bad_power_on_and_enable_fresh_mode.validate() { abort("val_power_on_and_enable_fresh_mode") }
  match bad_power_on_and_enable_fresh_mode.encode() { Some(_) => abort("enc_bad_power_on_and_enable_fresh_mode"); None => () }
  match sub_power_on_and_enable_fresh_mode.power_on_and_enable_fresh_mode(bad_power_on_and_enable_fresh_mode) { Some(_) => abort("sub_bad_power_on_and_enable_fresh_mode"); None => () }
  if sub_power_on_and_enable_fresh_mode.next_seq != 1UL { abort("seq1_power_on_and_enable_fresh_mode") }
  match sub_power_on_and_enable_fresh_mode.power_on_and_enable_fresh_mode(cmd_power_on_and_enable_fresh_mode) {
    None => abort("sub_ok_power_on_and_enable_fresh_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_power_on_and_enable_fresh_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_power_on_and_enable_fresh_mode") } else { match MyCobotPowerModeCmd::decode(py) { None => abort("dec_power_on_and_enable_fresh_mode"); Some(dr) => if dr.power_on_bit != cmd_power_on_and_enable_fresh_mode.power_on_bit { abort("cmp_power_on_and_enable_fresh_mode") } } }
    }
  }
  if sub_power_on_and_enable_fresh_mode.next_seq != 2UL { abort("seq2_power_on_and_enable_fresh_mode") }
  let sub_send_joint_angles = MyCobotJointAnglesClient::new()
  let cmd_send_joint_angles = MyCobotAnglesSpeedCmd::sample()
  let bad_send_joint_angles : MyCobotAnglesSpeedCmd = { servo_id: 32, coord_mode: 0, angle_mdeg: 30000, speed_pct: 50, interp_mode: 0 }
  if !cmd_send_joint_angles.validate() || bad_send_joint_angles.validate() { abort("val_send_joint_angles") }
  match bad_send_joint_angles.encode() { Some(_) => abort("enc_bad_send_joint_angles"); None => () }
  match sub_send_joint_angles.send_joint_angles(bad_send_joint_angles) { Some(_) => abort("sub_bad_send_joint_angles"); None => () }
  if sub_send_joint_angles.next_seq != 1UL { abort("seq1_send_joint_angles") }
  match sub_send_joint_angles.send_joint_angles(cmd_send_joint_angles) {
    None => abort("sub_ok_send_joint_angles")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_joint_angles")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_joint_angles") } else { match MyCobotAnglesSpeedCmd::decode(py) { None => abort("dec_send_joint_angles"); Some(dr) => if dr.servo_id != cmd_send_joint_angles.servo_id { abort("cmp_send_joint_angles") } } }
    }
  }
  if sub_send_joint_angles.next_seq != 2UL { abort("seq2_send_joint_angles") }
  let sub_control_gripper_and_pump = MyCobotGripperPumpClient::new()
  let cmd_control_gripper_and_pump = MyCobotGripperIoCmd::sample()
  let bad_control_gripper_and_pump : MyCobotGripperIoCmd = { gripper_state_code: 7, gripper_value_u8: 45, gripper_speed_pct: 60, pump_enable_bit: 1, pin_io_mask: 3 }
  if !cmd_control_gripper_and_pump.validate() || bad_control_gripper_and_pump.validate() { abort("val_control_gripper_and_pump") }
  match bad_control_gripper_and_pump.encode() { Some(_) => abort("enc_bad_control_gripper_and_pump"); None => () }
  match sub_control_gripper_and_pump.control_gripper_and_pump(bad_control_gripper_and_pump) { Some(_) => abort("sub_bad_control_gripper_and_pump"); None => () }
  if sub_control_gripper_and_pump.next_seq != 1UL { abort("seq1_control_gripper_and_pump") }
  match sub_control_gripper_and_pump.control_gripper_and_pump(cmd_control_gripper_and_pump) {
    None => abort("sub_ok_control_gripper_and_pump")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_control_gripper_and_pump")
      Some((sq, py)) => if sq != 1UL { abort("sq_control_gripper_and_pump") } else { match MyCobotGripperIoCmd::decode(py) { None => abort("dec_control_gripper_and_pump"); Some(dr) => if dr.gripper_state_code != cmd_control_gripper_and_pump.gripper_state_code { abort("cmp_control_gripper_and_pump") } } }
    }
  }
  if sub_control_gripper_and_pump.next_seq != 2UL { abort("seq2_control_gripper_and_pump") }
  let sub_decode_pump_and_servo_state = MyCobotStatusTelemetryClient::new()
  let cmd_decode_pump_and_servo_state = MyCobotStatusTelemetry::sample()
  let bad_decode_pump_and_servo_state : MyCobotStatusTelemetry = { power_status_bit: 9, pump_active_bit: 1, meas_angle_mdeg: 29950, servo_temp_mc: 36500, error_flag_word: 0 }
  if !cmd_decode_pump_and_servo_state.validate() || bad_decode_pump_and_servo_state.validate() { abort("val_decode_pump_and_servo_state") }
  match bad_decode_pump_and_servo_state.encode() { Some(_) => abort("enc_bad_decode_pump_and_servo_state"); None => () }
  match sub_decode_pump_and_servo_state.decode_pump_and_servo_state(bad_decode_pump_and_servo_state) { Some(_) => abort("sub_bad_decode_pump_and_servo_state"); None => () }
  if sub_decode_pump_and_servo_state.next_seq != 1UL { abort("seq1_decode_pump_and_servo_state") }
  match sub_decode_pump_and_servo_state.decode_pump_and_servo_state(cmd_decode_pump_and_servo_state) {
    None => abort("sub_ok_decode_pump_and_servo_state")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_pump_and_servo_state")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_pump_and_servo_state") } else { match MyCobotStatusTelemetry::decode(py) { None => abort("dec_decode_pump_and_servo_state"); Some(dr) => if dr.power_status_bit != cmd_decode_pump_and_servo_state.power_status_bit { abort("cmp_decode_pump_and_servo_state") } } }
    }
  }
  if sub_decode_pump_and_servo_state.next_seq != 2UL { abort("seq2_decode_pump_and_servo_state") }
  match (MyCobotAnglesSpeedCmd::sample().encode(), MyCobotStatusTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (MyCobotAnglesSpeedCmd::decode(pay0), MyCobotStatusTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("ChassisControl/close") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("vendor_native") { abort("ng") }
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
