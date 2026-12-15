// Complete nvidia MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_left_ticks(data, len) != Some(305419896UL) { abort("left_ticks") }
  if read_bits_left_ticks(data, len - 1) != None { abort("trunc") }
  if read_bits_right_ticks(data, len) != Some(7654321UL) { abort("right_ticks") }
  if read_bits_right_ticks(data, len - 1) != None { abort("trunc") }
  if read_bits_encoder_timestamp(data, len) != Some(4294967301UL) { abort("encoder_timestamp") }
  if read_bits_encoder_timestamp(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5]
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
  let sub_activate_nova_manager = NovaSystemLifecycleClient::new()
  let cmd_activate_nova_manager = NovaLifecycleModeCmd::sample()
  let bad_activate_nova_manager : NovaLifecycleModeCmd = { lifecycle_req_code: 99, nav_mode_code: 2, rmp_drive_enable: 1, sensor_rig_mask: 15, watchdog_ms: 200 }
  if !cmd_activate_nova_manager.validate() || bad_activate_nova_manager.validate() { abort("val_activate_nova_manager") }
  match bad_activate_nova_manager.encode() { Some(_) => abort("enc_bad_activate_nova_manager"); None => () }
  match sub_activate_nova_manager.activate_nova_manager(bad_activate_nova_manager) { Some(_) => abort("sub_bad_activate_nova_manager"); None => () }
  if sub_activate_nova_manager.next_seq != 1UL { abort("seq1_activate_nova_manager") }
  match sub_activate_nova_manager.activate_nova_manager(cmd_activate_nova_manager) {
    None => abort("sub_ok_activate_nova_manager")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_activate_nova_manager")
      Some((sq, py)) => if sq != 1UL { abort("sq_activate_nova_manager") } else { match NovaLifecycleModeCmd::decode(py) { None => abort("dec_activate_nova_manager"); Some(dr) => if dr.lifecycle_req_code != cmd_activate_nova_manager.lifecycle_req_code { abort("cmp_activate_nova_manager") } } }
    }
  }
  if sub_activate_nova_manager.next_seq != 2UL { abort("seq2_activate_nova_manager") }
  let sub_send_carter_twist_command = NovaOdometryNavClient::new()
  let cmd_send_carter_twist_command = NovaChassisNavCmd::sample()
  let bad_send_carter_twist_command : NovaChassisNavCmd = { cmd_priority_code: 32, vx_mm_s: 1100, vy_mm_s: 0, wz_mrad_s: 350, wheel_limit_rpm: 180 }
  if !cmd_send_carter_twist_command.validate() || bad_send_carter_twist_command.validate() { abort("val_send_carter_twist_command") }
  match bad_send_carter_twist_command.encode() { Some(_) => abort("enc_bad_send_carter_twist_command"); None => () }
  match sub_send_carter_twist_command.send_carter_twist_command(bad_send_carter_twist_command) { Some(_) => abort("sub_bad_send_carter_twist_command"); None => () }
  if sub_send_carter_twist_command.next_seq != 1UL { abort("seq1_send_carter_twist_command") }
  match sub_send_carter_twist_command.send_carter_twist_command(cmd_send_carter_twist_command) {
    None => abort("sub_ok_send_carter_twist_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_carter_twist_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_carter_twist_command") } else { match NovaChassisNavCmd::decode(py) { None => abort("dec_send_carter_twist_command"); Some(dr) => if dr.cmd_priority_code != cmd_send_carter_twist_command.cmd_priority_code { abort("cmp_send_carter_twist_command") } } }
    }
  }
  if sub_send_carter_twist_command.next_seq != 2UL { abort("seq2_send_carter_twist_command") }
  let sub_configure_hawk_ptp_sync = NovaHawkSensorSyncClient::new()
  let cmd_configure_hawk_ptp_sync = NovaSensorSyncCmd::sample()
  let bad_configure_hawk_ptp_sync : NovaSensorSyncCmd = { sync_enable_bit: 8, hawk_fps_hz: 30, lidar_hz: 10, ptp_offset_us: 12, exposure_us: 8500 }
  if !cmd_configure_hawk_ptp_sync.validate() || bad_configure_hawk_ptp_sync.validate() { abort("val_configure_hawk_ptp_sync") }
  match bad_configure_hawk_ptp_sync.encode() { Some(_) => abort("enc_bad_configure_hawk_ptp_sync"); None => () }
  match sub_configure_hawk_ptp_sync.configure_hawk_ptp_sync(bad_configure_hawk_ptp_sync) { Some(_) => abort("sub_bad_configure_hawk_ptp_sync"); None => () }
  if sub_configure_hawk_ptp_sync.next_seq != 1UL { abort("seq1_configure_hawk_ptp_sync") }
  match sub_configure_hawk_ptp_sync.configure_hawk_ptp_sync(cmd_configure_hawk_ptp_sync) {
    None => abort("sub_ok_configure_hawk_ptp_sync")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_hawk_ptp_sync")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_hawk_ptp_sync") } else { match NovaSensorSyncCmd::decode(py) { None => abort("dec_configure_hawk_ptp_sync"); Some(dr) => if dr.sync_enable_bit != cmd_configure_hawk_ptp_sync.sync_enable_bit { abort("cmp_configure_hawk_ptp_sync") } } }
    }
  }
  if sub_configure_hawk_ptp_sync.next_seq != 2UL { abort("seq2_configure_hawk_ptp_sync") }
  let sub_decode_encoder_ticks = NovaHealthTelemetryClient::new()
  let cmd_decode_encoder_ticks = NovaHealthTelemetry::sample()
  let bad_decode_encoder_ticks : NovaHealthTelemetry = { platform_state_code: 88, left_ticks_delta: 2048, right_ticks_delta: 2052, correlate_err_us: 45, orin_temp_mc: 54200 }
  if !cmd_decode_encoder_ticks.validate() || bad_decode_encoder_ticks.validate() { abort("val_decode_encoder_ticks") }
  match bad_decode_encoder_ticks.encode() { Some(_) => abort("enc_bad_decode_encoder_ticks"); None => () }
  match sub_decode_encoder_ticks.decode_encoder_ticks(bad_decode_encoder_ticks) { Some(_) => abort("sub_bad_decode_encoder_ticks"); None => () }
  if sub_decode_encoder_ticks.next_seq != 1UL { abort("seq1_decode_encoder_ticks") }
  match sub_decode_encoder_ticks.decode_encoder_ticks(cmd_decode_encoder_ticks) {
    None => abort("sub_ok_decode_encoder_ticks")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_encoder_ticks")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_encoder_ticks") } else { match NovaHealthTelemetry::decode(py) { None => abort("dec_decode_encoder_ticks"); Some(dr) => if dr.platform_state_code != cmd_decode_encoder_ticks.platform_state_code { abort("cmp_decode_encoder_ticks") } } }
    }
  }
  if sub_decode_encoder_ticks.next_seq != 2UL { abort("seq2_decode_encoder_ticks") }
  match (NovaChassisNavCmd::sample().encode(), NovaHealthTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (NovaChassisNavCmd::decode(pay0), NovaHealthTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("NovaNode::OnConfigure") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("isaac_ros_nova_interfaces") { abort("ng") }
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
