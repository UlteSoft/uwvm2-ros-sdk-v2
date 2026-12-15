// Complete booster MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_rpy(data, len, 1) != Some(1048576000UL) { abort("rpy") }
  if read_bits_rpy(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_gyro(data, len, 1) != Some(3217031168UL) { abort("gyro") }
  if read_bits_gyro(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_acc(data, len, 1) != Some(1092354048UL) { abort("acc") }
  if read_bits_acc(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0]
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
  let sub_change_locomotion_mode = BoosterLocoModeClient::new()
  let cmd_change_locomotion_mode = BoosterLocoModeCmd::sample()
  let bad_change_locomotion_mode : BoosterLocoModeCmd = { loco_mode_code: 77, prepare_height_mm: 680, gait_enable_bit: 1, recover_trigger_bit: 0, api_token_id: 2001 }
  if !cmd_change_locomotion_mode.validate() || bad_change_locomotion_mode.validate() { abort("val_change_locomotion_mode") }
  match bad_change_locomotion_mode.encode() { Some(_) => abort("enc_bad_change_locomotion_mode"); None => () }
  match sub_change_locomotion_mode.change_locomotion_mode(bad_change_locomotion_mode) { Some(_) => abort("sub_bad_change_locomotion_mode"); None => () }
  if sub_change_locomotion_mode.next_seq != 1UL { abort("seq1_change_locomotion_mode") }
  match sub_change_locomotion_mode.change_locomotion_mode(cmd_change_locomotion_mode) {
    None => abort("sub_ok_change_locomotion_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_change_locomotion_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_change_locomotion_mode") } else { match BoosterLocoModeCmd::decode(py) { None => abort("dec_change_locomotion_mode"); Some(dr) => if dr.loco_mode_code != cmd_change_locomotion_mode.loco_mode_code { abort("cmp_change_locomotion_mode") } } }
    }
  }
  if sub_change_locomotion_mode.next_seq != 2UL { abort("seq2_change_locomotion_mode") }
  let sub_publish_low_level_motor_cmd = BoosterLowMotorClient::new()
  let cmd_publish_low_level_motor_cmd = BoosterLowMotorCmd::sample()
  let bad_publish_low_level_motor_cmd : BoosterLowMotorCmd = { motor_slot_idx: 48, pos_q_mrad: 350, vel_dq_mrad_s: 900, kp_gain_milli: 45000, kd_gain_milli: 2500 }
  if !cmd_publish_low_level_motor_cmd.validate() || bad_publish_low_level_motor_cmd.validate() { abort("val_publish_low_level_motor_cmd") }
  match bad_publish_low_level_motor_cmd.encode() { Some(_) => abort("enc_bad_publish_low_level_motor_cmd"); None => () }
  match sub_publish_low_level_motor_cmd.publish_low_level_motor_cmd(bad_publish_low_level_motor_cmd) { Some(_) => abort("sub_bad_publish_low_level_motor_cmd"); None => () }
  if sub_publish_low_level_motor_cmd.next_seq != 1UL { abort("seq1_publish_low_level_motor_cmd") }
  match sub_publish_low_level_motor_cmd.publish_low_level_motor_cmd(cmd_publish_low_level_motor_cmd) {
    None => abort("sub_ok_publish_low_level_motor_cmd")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_low_level_motor_cmd")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_low_level_motor_cmd") } else { match BoosterLowMotorCmd::decode(py) { None => abort("dec_publish_low_level_motor_cmd"); Some(dr) => if dr.motor_slot_idx != cmd_publish_low_level_motor_cmd.motor_slot_idx { abort("cmp_publish_low_level_motor_cmd") } } }
    }
  }
  if sub_publish_low_level_motor_cmd.next_seq != 2UL { abort("seq2_publish_low_level_motor_cmd") }
  let sub_rotate_head_and_control_hand = BoosterHeadHandAuxClient::new()
  let cmd_rotate_head_and_control_hand = BoosterHeadHandAuxCmd::sample()
  let bad_rotate_head_and_control_hand : BoosterHeadHandAuxCmd = { hand_side_code: 4, head_pitch_mrad: 150, head_yaw_mrad: -100, hand_close_permille: 500, led_pattern_code: 2 }
  if !cmd_rotate_head_and_control_hand.validate() || bad_rotate_head_and_control_hand.validate() { abort("val_rotate_head_and_control_hand") }
  match bad_rotate_head_and_control_hand.encode() { Some(_) => abort("enc_bad_rotate_head_and_control_hand"); None => () }
  match sub_rotate_head_and_control_hand.rotate_head_and_control_hand(bad_rotate_head_and_control_hand) { Some(_) => abort("sub_bad_rotate_head_and_control_hand"); None => () }
  if sub_rotate_head_and_control_hand.next_seq != 1UL { abort("seq1_rotate_head_and_control_hand") }
  match sub_rotate_head_and_control_hand.rotate_head_and_control_hand(cmd_rotate_head_and_control_hand) {
    None => abort("sub_ok_rotate_head_and_control_hand")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_rotate_head_and_control_hand")
      Some((sq, py)) => if sq != 1UL { abort("sq_rotate_head_and_control_hand") } else { match BoosterHeadHandAuxCmd::decode(py) { None => abort("dec_rotate_head_and_control_hand"); Some(dr) => if dr.hand_side_code != cmd_rotate_head_and_control_hand.hand_side_code { abort("cmp_rotate_head_and_control_hand") } } }
    }
  }
  if sub_rotate_head_and_control_hand.next_seq != 2UL { abort("seq2_rotate_head_and_control_hand") }
  let sub_decode_imu_and_motor_diag = BoosterDiagTelemetryClient::new()
  let cmd_decode_imu_and_motor_diag = BoosterDiagTelemetry::sample()
  let bad_decode_imu_and_motor_diag : BoosterDiagTelemetry = { loco_mode_code: 88, imu_pitch_mrad: 12, body_vx_mm_s: 800, batt_soc_pct: 89, temp_max_mc: 41200 }
  if !cmd_decode_imu_and_motor_diag.validate() || bad_decode_imu_and_motor_diag.validate() { abort("val_decode_imu_and_motor_diag") }
  match bad_decode_imu_and_motor_diag.encode() { Some(_) => abort("enc_bad_decode_imu_and_motor_diag"); None => () }
  match sub_decode_imu_and_motor_diag.decode_imu_and_motor_diag(bad_decode_imu_and_motor_diag) { Some(_) => abort("sub_bad_decode_imu_and_motor_diag"); None => () }
  if sub_decode_imu_and_motor_diag.next_seq != 1UL { abort("seq1_decode_imu_and_motor_diag") }
  match sub_decode_imu_and_motor_diag.decode_imu_and_motor_diag(cmd_decode_imu_and_motor_diag) {
    None => abort("sub_ok_decode_imu_and_motor_diag")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_imu_and_motor_diag")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_imu_and_motor_diag") } else { match BoosterDiagTelemetry::decode(py) { None => abort("dec_decode_imu_and_motor_diag"); Some(dr) => if dr.loco_mode_code != cmd_decode_imu_and_motor_diag.loco_mode_code { abort("cmp_decode_imu_and_motor_diag") } } }
    }
  }
  if sub_decode_imu_and_motor_diag.next_seq != 2UL { abort("seq2_decode_imu_and_motor_diag") }
  match (BoosterLowMotorCmd::sample().encode(), BoosterDiagTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (BoosterLowMotorCmd::decode(pay0), BoosterDiagTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("B1LocoClient::Init") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("booster_interface") { abort("ng") }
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
