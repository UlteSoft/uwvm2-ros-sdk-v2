// Complete agilex MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_soc(data, len) != Some(4634872519633928192UL) { abort("soc") }
  if read_bits_soc(data, len - 1) != None { abort("trunc") }
  if read_bits_battery_voltage(data, len) != Some(4631987401122643968UL) { abort("battery_voltage") }
  if read_bits_battery_voltage(data, len - 1) != None { abort("trunc") }
  if read_bits_battery_current(data, len) != Some(13832806255468478464UL) { abort("battery_current") }
  if read_bits_battery_current(data, len - 1) != None { abort("trunc") }
  if read_bits_alarm_status_1(data, len) != Some(2UL) { abort("alarm_status_1") }
  if read_bits_alarm_status_1(data, len - 1) != None { abort("trunc") }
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
  let sub_enable_can_control_mode = AgilexChassisModeClient::new()
  let cmd_enable_can_control_mode = AgilexChassisModeCmd::sample()
  let bad_enable_can_control_mode : AgilexChassisModeCmd = { ctrl_mode_code: 42, park_brake_flag: 0, can_bus_idx: 0, base_state_req: 1, watchdog_ms: 100 }
  if !cmd_enable_can_control_mode.validate() || bad_enable_can_control_mode.validate() { abort("val_enable_can_control_mode") }
  match bad_enable_can_control_mode.encode() { Some(_) => abort("enc_bad_enable_can_control_mode"); None => () }
  match sub_enable_can_control_mode.enable_can_control_mode(bad_enable_can_control_mode) { Some(_) => abort("sub_bad_enable_can_control_mode"); None => () }
  if sub_enable_can_control_mode.next_seq != 1UL { abort("seq1_enable_can_control_mode") }
  match sub_enable_can_control_mode.enable_can_control_mode(cmd_enable_can_control_mode) {
    None => abort("sub_ok_enable_can_control_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_enable_can_control_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_enable_can_control_mode") } else { match AgilexChassisModeCmd::decode(py) { None => abort("dec_enable_can_control_mode"); Some(dr) => if dr.ctrl_mode_code != cmd_enable_can_control_mode.ctrl_mode_code { abort("cmp_enable_can_control_mode") } } }
    }
  }
  if sub_enable_can_control_mode.next_seq != 2UL { abort("seq2_enable_can_control_mode") }
  let sub_send_motion_twist_or_joint = AgilexMobilityArmClient::new()
  let cmd_send_motion_twist_or_joint = AgilexTwistArmCmd::sample()
  let bad_send_motion_twist_or_joint : AgilexTwistArmCmd = { drive_mode_code: 15, arm_joint_idx: 0, linear_x_mm_s: 600, angular_z_mrad_s: 300, joint_pos_mrad: 420 }
  if !cmd_send_motion_twist_or_joint.validate() || bad_send_motion_twist_or_joint.validate() { abort("val_send_motion_twist_or_joint") }
  match bad_send_motion_twist_or_joint.encode() { Some(_) => abort("enc_bad_send_motion_twist_or_joint"); None => () }
  match sub_send_motion_twist_or_joint.send_motion_twist_or_joint(bad_send_motion_twist_or_joint) { Some(_) => abort("sub_bad_send_motion_twist_or_joint"); None => () }
  if sub_send_motion_twist_or_joint.next_seq != 1UL { abort("seq1_send_motion_twist_or_joint") }
  match sub_send_motion_twist_or_joint.send_motion_twist_or_joint(cmd_send_motion_twist_or_joint) {
    None => abort("sub_ok_send_motion_twist_or_joint")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_motion_twist_or_joint")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_motion_twist_or_joint") } else { match AgilexTwistArmCmd::decode(py) { None => abort("dec_send_motion_twist_or_joint"); Some(dr) => if dr.drive_mode_code != cmd_send_motion_twist_or_joint.drive_mode_code { abort("cmp_send_motion_twist_or_joint") } } }
    }
  }
  if sub_send_motion_twist_or_joint.next_seq != 2UL { abort("seq2_send_motion_twist_or_joint") }
  let sub_set_gripper_and_lights = AgilexPiperGripperClient::new()
  let cmd_set_gripper_and_lights = AgilexPiperGripperCmd::sample()
  let bad_set_gripper_and_lights : AgilexPiperGripperCmd = { gripper_enable_flag: 5, stroke_um: 35000, effort_mn: 15000, light_mode_code: 1, light_pct: 80 }
  if !cmd_set_gripper_and_lights.validate() || bad_set_gripper_and_lights.validate() { abort("val_set_gripper_and_lights") }
  match bad_set_gripper_and_lights.encode() { Some(_) => abort("enc_bad_set_gripper_and_lights"); None => () }
  match sub_set_gripper_and_lights.set_gripper_and_lights(bad_set_gripper_and_lights) { Some(_) => abort("sub_bad_set_gripper_and_lights"); None => () }
  if sub_set_gripper_and_lights.next_seq != 1UL { abort("seq1_set_gripper_and_lights") }
  match sub_set_gripper_and_lights.set_gripper_and_lights(cmd_set_gripper_and_lights) {
    None => abort("sub_ok_set_gripper_and_lights")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_gripper_and_lights")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_gripper_and_lights") } else { match AgilexPiperGripperCmd::decode(py) { None => abort("dec_set_gripper_and_lights"); Some(dr) => if dr.gripper_enable_flag != cmd_set_gripper_and_lights.gripper_enable_flag { abort("cmp_set_gripper_and_lights") } } }
    }
  }
  if sub_set_gripper_and_lights.next_seq != 2UL { abort("seq2_set_gripper_and_lights") }
  let sub_decode_bms_and_motion = AgilexPlatformTelemetryClient::new()
  let cmd_decode_bms_and_motion = AgilexPlatformTelemetry::sample()
  let bad_decode_bms_and_motion : AgilexPlatformTelemetry = { ctrl_mode_code: 22, bms_voltage_mv: 26400, bms_current_ma: 3200, meas_vel_mm_s: 595, fault_code_word: 0 }
  if !cmd_decode_bms_and_motion.validate() || bad_decode_bms_and_motion.validate() { abort("val_decode_bms_and_motion") }
  match bad_decode_bms_and_motion.encode() { Some(_) => abort("enc_bad_decode_bms_and_motion"); None => () }
  match sub_decode_bms_and_motion.decode_bms_and_motion(bad_decode_bms_and_motion) { Some(_) => abort("sub_bad_decode_bms_and_motion"); None => () }
  if sub_decode_bms_and_motion.next_seq != 1UL { abort("seq1_decode_bms_and_motion") }
  match sub_decode_bms_and_motion.decode_bms_and_motion(cmd_decode_bms_and_motion) {
    None => abort("sub_ok_decode_bms_and_motion")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_bms_and_motion")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_bms_and_motion") } else { match AgilexPlatformTelemetry::decode(py) { None => abort("dec_decode_bms_and_motion"); Some(dr) => if dr.ctrl_mode_code != cmd_decode_bms_and_motion.ctrl_mode_code { abort("cmp_decode_bms_and_motion") } } }
    }
  }
  if sub_decode_bms_and_motion.next_seq != 2UL { abort("seq2_decode_bms_and_motion") }
  match (AgilexTwistArmCmd::sample().encode(), AgilexPlatformTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (AgilexTwistArmCmd::decode(pay0), AgilexPlatformTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("ScoutBase::Connect") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("scout_msgs") { abort("ng") }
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
