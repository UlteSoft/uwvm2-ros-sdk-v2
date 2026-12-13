// Complete fourier MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_timestamp(data, len) != Some(4294967302UL) { abort("timestamp") }
  if read_bits_timestamp(data, len - 1) != None { abort("trunc") }
  if read_bits_q(data, len, 1) != Some(13817043656772681728UL) { abort("q") }
  if read_bits_q(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_q_dot(data, len, 1) != Some(4602678819172646912UL) { abort("q_dot") }
  if read_bits_q_dot(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_lf_touch(data, len) != Some(4598175219545276416UL) { abort("lf_touch") }
  if read_bits_lf_touch(data, len - 1) != None { abort("trunc") }
  if read_bits_rf_touch(data, len) != Some(4604930618986332160UL) { abort("rf_touch") }
  if read_bits_rf_touch(data, len - 1) != None { abort("trunc") }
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
  let sub_set_aurora_fsm_state = FourierFsmLifecycleClient::new()
  let cmd_set_aurora_fsm_state = FourierFsmStateCmd::sample()
  let bad_set_aurora_fsm_state : FourierFsmStateCmd = { fsm_state_code: 99, upper_mode_code: 1, vx_cmd_mm_s: 500, vyaw_mrad_s: 0, safety_stand_bit: 1 }
  if !cmd_set_aurora_fsm_state.validate() || bad_set_aurora_fsm_state.validate() { abort("val_set_aurora_fsm_state") }
  match bad_set_aurora_fsm_state.encode() { Some(_) => abort("enc_bad_set_aurora_fsm_state"); None => () }
  match sub_set_aurora_fsm_state.set_aurora_fsm_state(bad_set_aurora_fsm_state) { Some(_) => abort("sub_bad_set_aurora_fsm_state"); None => () }
  if sub_set_aurora_fsm_state.next_seq != 1UL { abort("seq1_set_aurora_fsm_state") }
  match sub_set_aurora_fsm_state.set_aurora_fsm_state(cmd_set_aurora_fsm_state) {
    None => abort("sub_ok_set_aurora_fsm_state")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_aurora_fsm_state")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_aurora_fsm_state") } else { match FourierFsmStateCmd::decode(py) { None => abort("dec_set_aurora_fsm_state"); Some(dr) => if dr.fsm_state_code != cmd_set_aurora_fsm_state.fsm_state_code { abort("cmp_set_aurora_fsm_state") } } }
    }
  }
  if sub_set_aurora_fsm_state.next_seq != 2UL { abort("seq2_set_aurora_fsm_state") }
  let sub_set_joint_pd_command = FourierWholeBodyPdClient::new()
  let cmd_set_joint_pd_command = FourierWholeBodyPdCmd::sample()
  let bad_set_joint_pd_command : FourierWholeBodyPdCmd = { body_segment_code: 18, joint_index: 5, q_des_mrad: 250, dq_des_mrad_s: 400, kp_gain_milli: 120000 }
  if !cmd_set_joint_pd_command.validate() || bad_set_joint_pd_command.validate() { abort("val_set_joint_pd_command") }
  match bad_set_joint_pd_command.encode() { Some(_) => abort("enc_bad_set_joint_pd_command"); None => () }
  match sub_set_joint_pd_command.set_joint_pd_command(bad_set_joint_pd_command) { Some(_) => abort("sub_bad_set_joint_pd_command"); None => () }
  if sub_set_joint_pd_command.next_seq != 1UL { abort("seq1_set_joint_pd_command") }
  match sub_set_joint_pd_command.set_joint_pd_command(cmd_set_joint_pd_command) {
    None => abort("sub_ok_set_joint_pd_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_joint_pd_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_joint_pd_command") } else { match FourierWholeBodyPdCmd::decode(py) { None => abort("dec_set_joint_pd_command"); Some(dr) => if dr.body_segment_code != cmd_set_joint_pd_command.body_segment_code { abort("cmp_set_joint_pd_command") } } }
    }
  }
  if sub_set_joint_pd_command.next_seq != 2UL { abort("seq2_set_joint_pd_command") }
  let sub_set_dex_hand_fingers = FourierDexHandClient::new()
  let cmd_set_dex_hand_fingers = FourierDexHandCmd::sample()
  let bad_set_dex_hand_fingers : FourierDexHandCmd = { hand_side_code: 6, finger_idx: 0, angle_permille: 650, force_cap_mn: 6000, speed_permille: 500 }
  if !cmd_set_dex_hand_fingers.validate() || bad_set_dex_hand_fingers.validate() { abort("val_set_dex_hand_fingers") }
  match bad_set_dex_hand_fingers.encode() { Some(_) => abort("enc_bad_set_dex_hand_fingers"); None => () }
  match sub_set_dex_hand_fingers.set_dex_hand_fingers(bad_set_dex_hand_fingers) { Some(_) => abort("sub_bad_set_dex_hand_fingers"); None => () }
  if sub_set_dex_hand_fingers.next_seq != 1UL { abort("seq1_set_dex_hand_fingers") }
  match sub_set_dex_hand_fingers.set_dex_hand_fingers(cmd_set_dex_hand_fingers) {
    None => abort("sub_ok_set_dex_hand_fingers")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_dex_hand_fingers")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_dex_hand_fingers") } else { match FourierDexHandCmd::decode(py) { None => abort("dec_set_dex_hand_fingers"); Some(dr) => if dr.hand_side_code != cmd_set_dex_hand_fingers.hand_side_code { abort("cmp_set_dex_hand_fingers") } } }
    }
  }
  if sub_set_dex_hand_fingers.next_seq != 2UL { abort("seq2_set_dex_hand_fingers") }
  let sub_decode_aurora_state = FourierAuroraTelemetryClient::new()
  let cmd_decode_aurora_state = FourierAuroraTelemetry::sample()
  let bad_decode_aurora_state : FourierAuroraTelemetry = { fsm_state_code: 88, base_vx_mm_s: 495, joint_q_mrad: 248, imu_pitch_mrad: 15, batt_soc_pct: 91 }
  if !cmd_decode_aurora_state.validate() || bad_decode_aurora_state.validate() { abort("val_decode_aurora_state") }
  match bad_decode_aurora_state.encode() { Some(_) => abort("enc_bad_decode_aurora_state"); None => () }
  match sub_decode_aurora_state.decode_aurora_state(bad_decode_aurora_state) { Some(_) => abort("sub_bad_decode_aurora_state"); None => () }
  if sub_decode_aurora_state.next_seq != 1UL { abort("seq1_decode_aurora_state") }
  match sub_decode_aurora_state.decode_aurora_state(cmd_decode_aurora_state) {
    None => abort("sub_ok_decode_aurora_state")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_aurora_state")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_aurora_state") } else { match FourierAuroraTelemetry::decode(py) { None => abort("dec_decode_aurora_state"); Some(dr) => if dr.fsm_state_code != cmd_decode_aurora_state.fsm_state_code { abort("cmp_decode_aurora_state") } } }
    }
  }
  if sub_decode_aurora_state.next_seq != 2UL { abort("seq2_decode_aurora_state") }
  match (FourierWholeBodyPdCmd::sample().encode(), FourierAuroraTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (FourierWholeBodyPdCmd::decode(pay0), FourierAuroraTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("AuroraClient::Init") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("fourier_aurora") { abort("ng") }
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
