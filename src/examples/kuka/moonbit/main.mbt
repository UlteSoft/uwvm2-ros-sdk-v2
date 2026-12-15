// Complete kuka MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_cycle_time(data, len) != Some(2UL) { abort("cycle_time") }
  if read_bits_cycle_time(data, len - 1) != None { abort("trunc") }
  if read_bits_drives_powered(data, len) != Some(1UL) { abort("drives_powered") }
  if read_bits_drives_powered(data, len - 1) != None { abort("trunc") }
  if read_bits_guard_stop(data, len) != Some(0UL) { abort("guard_stop") }
  if read_bits_guard_stop(data, len - 1) != None { abort("trunc") }
  if read_bits_operation_mode(data, len) != Some(3UL) { abort("operation_mode") }
  if read_bits_operation_mode(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0]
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
  let sub_configure_fri_session_mode = KukaFriSessionClient::new()
  let cmd_configure_fri_session_mode = KukaFriSessionModeCmd::sample()
  let bad_configure_fri_session_mode : KukaFriSessionModeCmd = { session_state_req: 88, ctrl_mode_code: 20, drives_enable_bit: 1, safety_ack_bit: 1, sample_rate_ms: 1 }
  if !cmd_configure_fri_session_mode.validate() || bad_configure_fri_session_mode.validate() { abort("val_configure_fri_session_mode") }
  match bad_configure_fri_session_mode.encode() { Some(_) => abort("enc_bad_configure_fri_session_mode"); None => () }
  match sub_configure_fri_session_mode.configure_fri_session_mode(bad_configure_fri_session_mode) { Some(_) => abort("sub_bad_configure_fri_session_mode"); None => () }
  if sub_configure_fri_session_mode.next_seq != 1UL { abort("seq1_configure_fri_session_mode") }
  match sub_configure_fri_session_mode.configure_fri_session_mode(cmd_configure_fri_session_mode) {
    None => abort("sub_ok_configure_fri_session_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_fri_session_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_fri_session_mode") } else { match KukaFriSessionModeCmd::decode(py) { None => abort("dec_configure_fri_session_mode"); Some(dr) => if dr.session_state_req != cmd_configure_fri_session_mode.session_state_req { abort("cmp_configure_fri_session_mode") } } }
    }
  }
  if sub_configure_fri_session_mode.next_seq != 2UL { abort("seq2_configure_fri_session_mode") }
  let sub_send_fri_joint_impedance_cmd = KukaFriJointOverlayClient::new()
  let cmd_send_fri_joint_impedance_cmd = KukaFriJointTorqueCmd::sample()
  let bad_send_fri_joint_impedance_cmd : KukaFriJointTorqueCmd = { axis_index: 18, pos_q_mrad: 500, stiffness_nm_rad: 450, damping_permille: 700, torque_overlay_mnm: 8000 }
  if !cmd_send_fri_joint_impedance_cmd.validate() || bad_send_fri_joint_impedance_cmd.validate() { abort("val_send_fri_joint_impedance_cmd") }
  match bad_send_fri_joint_impedance_cmd.encode() { Some(_) => abort("enc_bad_send_fri_joint_impedance_cmd"); None => () }
  match sub_send_fri_joint_impedance_cmd.send_fri_joint_impedance_cmd(bad_send_fri_joint_impedance_cmd) { Some(_) => abort("sub_bad_send_fri_joint_impedance_cmd"); None => () }
  if sub_send_fri_joint_impedance_cmd.next_seq != 1UL { abort("seq1_send_fri_joint_impedance_cmd") }
  match sub_send_fri_joint_impedance_cmd.send_fri_joint_impedance_cmd(cmd_send_fri_joint_impedance_cmd) {
    None => abort("sub_ok_send_fri_joint_impedance_cmd")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_fri_joint_impedance_cmd")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_fri_joint_impedance_cmd") } else { match KukaFriJointTorqueCmd::decode(py) { None => abort("dec_send_fri_joint_impedance_cmd"); Some(dr) => if dr.axis_index != cmd_send_fri_joint_impedance_cmd.axis_index { abort("cmp_send_fri_joint_impedance_cmd") } } }
    }
  }
  if sub_send_fri_joint_impedance_cmd.next_seq != 2UL { abort("seq2_send_fri_joint_impedance_cmd") }
  let sub_send_rsi_cartesian_corr = KukaRsiCartesianIoClient::new()
  let cmd_send_rsi_cartesian_corr = KukaRsiCartesianCmd::sample()
  let bad_send_rsi_cartesian_corr : KukaRsiCartesianCmd = { rsi_frame_id: -3, dx_um: 1200, dy_um: -500, dz_um: 800, krc_dout_mask: 1 }
  if !cmd_send_rsi_cartesian_corr.validate() || bad_send_rsi_cartesian_corr.validate() { abort("val_send_rsi_cartesian_corr") }
  match bad_send_rsi_cartesian_corr.encode() { Some(_) => abort("enc_bad_send_rsi_cartesian_corr"); None => () }
  match sub_send_rsi_cartesian_corr.send_rsi_cartesian_corr(bad_send_rsi_cartesian_corr) { Some(_) => abort("sub_bad_send_rsi_cartesian_corr"); None => () }
  if sub_send_rsi_cartesian_corr.next_seq != 1UL { abort("seq1_send_rsi_cartesian_corr") }
  match sub_send_rsi_cartesian_corr.send_rsi_cartesian_corr(cmd_send_rsi_cartesian_corr) {
    None => abort("sub_ok_send_rsi_cartesian_corr")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_rsi_cartesian_corr")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_rsi_cartesian_corr") } else { match KukaRsiCartesianCmd::decode(py) { None => abort("dec_send_rsi_cartesian_corr"); Some(dr) => if dr.rsi_frame_id != cmd_send_rsi_cartesian_corr.rsi_frame_id { abort("cmp_send_rsi_cartesian_corr") } } }
    }
  }
  if sub_send_rsi_cartesian_corr.next_seq != 2UL { abort("seq2_send_rsi_cartesian_corr") }
  let sub_read_kss_and_fri_telemetry = KukaFriMonitorClient::new()
  let cmd_read_kss_and_fri_telemetry = KukaFriMonitorTelemetry::sample()
  let bad_read_kss_and_fri_telemetry : KukaFriMonitorTelemetry = { session_state_code: 77, tracking_perf_pct: 98, meas_q_mrad: 499, ext_tau_mnm: 650, kss_drives_on_bit: 1 }
  if !cmd_read_kss_and_fri_telemetry.validate() || bad_read_kss_and_fri_telemetry.validate() { abort("val_read_kss_and_fri_telemetry") }
  match bad_read_kss_and_fri_telemetry.encode() { Some(_) => abort("enc_bad_read_kss_and_fri_telemetry"); None => () }
  match sub_read_kss_and_fri_telemetry.read_kss_and_fri_telemetry(bad_read_kss_and_fri_telemetry) { Some(_) => abort("sub_bad_read_kss_and_fri_telemetry"); None => () }
  if sub_read_kss_and_fri_telemetry.next_seq != 1UL { abort("seq1_read_kss_and_fri_telemetry") }
  match sub_read_kss_and_fri_telemetry.read_kss_and_fri_telemetry(cmd_read_kss_and_fri_telemetry) {
    None => abort("sub_ok_read_kss_and_fri_telemetry")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_read_kss_and_fri_telemetry")
      Some((sq, py)) => if sq != 1UL { abort("sq_read_kss_and_fri_telemetry") } else { match KukaFriMonitorTelemetry::decode(py) { None => abort("dec_read_kss_and_fri_telemetry"); Some(dr) => if dr.session_state_code != cmd_read_kss_and_fri_telemetry.session_state_code { abort("cmp_read_kss_and_fri_telemetry") } } }
    }
  }
  if sub_read_kss_and_fri_telemetry.next_seq != 2UL { abort("seq2_read_kss_and_fri_telemetry") }
  match (KukaFriJointTorqueCmd::sample().encode(), KukaFriMonitorTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (KukaFriJointTorqueCmd::decode(pay0), KukaFriMonitorTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("kuka.fri.CartesianVector") || has_native_method("__wros_nonexistent__") { abort("nm") }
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
