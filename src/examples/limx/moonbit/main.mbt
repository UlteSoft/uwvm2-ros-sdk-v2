// Complete limx MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_estimate_height(data, len) != Some(4603804719079489536UL) { abort("estimate_height") }
  if read_bits_estimate_height(data, len - 1) != None { abort("trunc") }
  if read_bits_header_seq(data, len) != Some(524UL) { abort("header_seq") }
  if read_bits_header_seq(data, len - 1) != None { abort("trunc") }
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
  let sub_switch_locomotion_mode = LimxStandLifecycleClient::new()
  let cmd_switch_locomotion_mode = LimxLocomotionModeCmd::sample()
  let bad_switch_locomotion_mode : LimxLocomotionModeCmd = { loco_mode_code: 88, percept_mode_code: 1, motor_enable_bit: 1, stand_height_mm: 620, watchdog_ms: 50 }
  if !cmd_switch_locomotion_mode.validate() || bad_switch_locomotion_mode.validate() { abort("val_switch_locomotion_mode") }
  match bad_switch_locomotion_mode.encode() { Some(_) => abort("enc_bad_switch_locomotion_mode"); None => () }
  match sub_switch_locomotion_mode.switch_locomotion_mode(bad_switch_locomotion_mode) { Some(_) => abort("sub_bad_switch_locomotion_mode"); None => () }
  if sub_switch_locomotion_mode.next_seq != 1UL { abort("seq1_switch_locomotion_mode") }
  match sub_switch_locomotion_mode.switch_locomotion_mode(cmd_switch_locomotion_mode) {
    None => abort("sub_ok_switch_locomotion_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_switch_locomotion_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_switch_locomotion_mode") } else { match LimxLocomotionModeCmd::decode(py) { None => abort("dec_switch_locomotion_mode"); Some(dr) => if dr.loco_mode_code != cmd_switch_locomotion_mode.loco_mode_code { abort("cmp_switch_locomotion_mode") } } }
    }
  }
  if sub_switch_locomotion_mode.next_seq != 2UL { abort("seq2_switch_locomotion_mode") }
  let sub_publish_robot_cmd = LimxLowLevelMotorClient::new()
  let cmd_publish_robot_cmd = LimxPointFootMotorCmd::sample()
  let bad_publish_robot_cmd : LimxPointFootMotorCmd = { leg_slot_idx: 8, motor_idx: 2, q_des_mrad: -450, dq_des_mrad_s: 800, tau_ff_mnm: 9500 }
  if !cmd_publish_robot_cmd.validate() || bad_publish_robot_cmd.validate() { abort("val_publish_robot_cmd") }
  match bad_publish_robot_cmd.encode() { Some(_) => abort("enc_bad_publish_robot_cmd"); None => () }
  match sub_publish_robot_cmd.publish_robot_cmd(bad_publish_robot_cmd) { Some(_) => abort("sub_bad_publish_robot_cmd"); None => () }
  if sub_publish_robot_cmd.next_seq != 1UL { abort("seq1_publish_robot_cmd") }
  match sub_publish_robot_cmd.publish_robot_cmd(cmd_publish_robot_cmd) {
    None => abort("sub_ok_publish_robot_cmd")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_robot_cmd")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_robot_cmd") } else { match LimxPointFootMotorCmd::decode(py) { None => abort("dec_publish_robot_cmd"); Some(dr) => if dr.leg_slot_idx != cmd_publish_robot_cmd.leg_slot_idx { abort("cmp_publish_robot_cmd") } } }
    }
  }
  if sub_publish_robot_cmd.next_seq != 2UL { abort("seq2_publish_robot_cmd") }
  let sub_trigger_perception_and_calib = LimxImuCalibrationClient::new()
  let cmd_trigger_perception_and_calib = LimxSensorCalibCmd::sample()
  let bad_trigger_perception_and_calib : LimxSensorCalibCmd = { calib_action_code: 25, height_grid_hz: 30, imu_rate_hz: 500, frame_width_cells: 64, diag_verbose_bit: 1 }
  if !cmd_trigger_perception_and_calib.validate() || bad_trigger_perception_and_calib.validate() { abort("val_trigger_perception_and_calib") }
  match bad_trigger_perception_and_calib.encode() { Some(_) => abort("enc_bad_trigger_perception_and_calib"); None => () }
  match sub_trigger_perception_and_calib.trigger_perception_and_calib(bad_trigger_perception_and_calib) { Some(_) => abort("sub_bad_trigger_perception_and_calib"); None => () }
  if sub_trigger_perception_and_calib.next_seq != 1UL { abort("seq1_trigger_perception_and_calib") }
  match sub_trigger_perception_and_calib.trigger_perception_and_calib(cmd_trigger_perception_and_calib) {
    None => abort("sub_ok_trigger_perception_and_calib")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_trigger_perception_and_calib")
      Some((sq, py)) => if sq != 1UL { abort("sq_trigger_perception_and_calib") } else { match LimxSensorCalibCmd::decode(py) { None => abort("dec_trigger_perception_and_calib"); Some(dr) => if dr.calib_action_code != cmd_trigger_perception_and_calib.calib_action_code { abort("cmp_trigger_perception_and_calib") } } }
    }
  }
  if sub_trigger_perception_and_calib.next_seq != 2UL { abort("seq2_trigger_perception_and_calib") }
  let sub_decode_height_and_diag = LimxDiagnosticTelemetryClient::new()
  let cmd_decode_height_and_diag = LimxDiagnosticTelemetry::sample()
  let bad_decode_height_and_diag : LimxDiagnosticTelemetry = { loco_mode_code: 77, est_height_mm: 615, imu_pitch_mrad: 10, batt_voltage_mv: 50400, diag_fault_mask: 0 }
  if !cmd_decode_height_and_diag.validate() || bad_decode_height_and_diag.validate() { abort("val_decode_height_and_diag") }
  match bad_decode_height_and_diag.encode() { Some(_) => abort("enc_bad_decode_height_and_diag"); None => () }
  match sub_decode_height_and_diag.decode_height_and_diag(bad_decode_height_and_diag) { Some(_) => abort("sub_bad_decode_height_and_diag"); None => () }
  if sub_decode_height_and_diag.next_seq != 1UL { abort("seq1_decode_height_and_diag") }
  match sub_decode_height_and_diag.decode_height_and_diag(cmd_decode_height_and_diag) {
    None => abort("sub_ok_decode_height_and_diag")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_height_and_diag")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_height_and_diag") } else { match LimxDiagnosticTelemetry::decode(py) { None => abort("dec_decode_height_and_diag"); Some(dr) => if dr.loco_mode_code != cmd_decode_height_and_diag.loco_mode_code { abort("cmp_decode_height_and_diag") } } }
    }
  }
  if sub_decode_height_and_diag.next_seq != 2UL { abort("seq2_decode_height_and_diag") }
  match (LimxPointFootMotorCmd::sample().encode(), LimxDiagnosticTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (LimxPointFootMotorCmd::decode(pay0), LimxDiagnosticTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("PointFoot::getInstance") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("limxsdk") { abort("ng") }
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
