// Complete yaskawa MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_number(data, len) != Some(1027UL) { abort("number") }
  if read_bits_number(data, len - 1) != None { abort("trunc") }
  if read_bits_sub_code(data, len) != Some(4294967294UL) { abort("sub_code") }
  if read_bits_sub_code(data, len - 1) != None { abort("trunc") }
  if read_bits_datetime_sec(data, len) != Some(4294967295UL) { abort("datetime_sec") }
  if read_bits_datetime_sec(data, len - 1) != None { abort("trunc") }
  if read_bits_datetime_nanosec(data, len) != Some(1000UL) { abort("datetime_nanosec") }
  if read_bits_datetime_nanosec(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 255, 255, 255, 254, 255, 255, 255, 255, 0, 0, 3, 232]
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
  let sub_start_trajectory_mode = MotoRos2ServoModeClient::new()
  let cmd_start_trajectory_mode = MotoRos2TrajModeCmd::sample()
  let bad_start_trajectory_mode : MotoRos2TrajModeCmd = { traj_mode_op: 25, servo_enable_bit: 1, motion_group_idx: 0, clear_alarm_bit: 1, watchdog_ms: 100 }
  if !cmd_start_trajectory_mode.validate() || bad_start_trajectory_mode.validate() { abort("val_start_trajectory_mode") }
  match bad_start_trajectory_mode.encode() { Some(_) => abort("enc_bad_start_trajectory_mode"); None => () }
  match sub_start_trajectory_mode.start_trajectory_mode(bad_start_trajectory_mode) { Some(_) => abort("sub_bad_start_trajectory_mode"); None => () }
  if sub_start_trajectory_mode.next_seq != 1UL { abort("seq1_start_trajectory_mode") }
  match sub_start_trajectory_mode.start_trajectory_mode(cmd_start_trajectory_mode) {
    None => abort("sub_ok_start_trajectory_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_start_trajectory_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_start_trajectory_mode") } else { match MotoRos2TrajModeCmd::decode(py) { None => abort("dec_start_trajectory_mode"); Some(dr) => if dr.traj_mode_op != cmd_start_trajectory_mode.traj_mode_op { abort("cmp_start_trajectory_mode") } } }
    }
  }
  if sub_start_trajectory_mode.next_seq != 2UL { abort("seq2_start_trajectory_mode") }
  let sub_send_joint_trajectory_point = MotoRos2TrajQueueClient::new()
  let cmd_send_joint_trajectory_point = MotoRos2JointTrajPtCmd::sample()
  let bad_send_joint_trajectory_point : MotoRos2JointTrajPtCmd = { group_idx: 12, joint_idx: 2, pos_mrad: 523, vel_mrad_s: 800, time_from_start_ms: 40 }
  if !cmd_send_joint_trajectory_point.validate() || bad_send_joint_trajectory_point.validate() { abort("val_send_joint_trajectory_point") }
  match bad_send_joint_trajectory_point.encode() { Some(_) => abort("enc_bad_send_joint_trajectory_point"); None => () }
  match sub_send_joint_trajectory_point.send_joint_trajectory_point(bad_send_joint_trajectory_point) { Some(_) => abort("sub_bad_send_joint_trajectory_point"); None => () }
  if sub_send_joint_trajectory_point.next_seq != 1UL { abort("seq1_send_joint_trajectory_point") }
  match sub_send_joint_trajectory_point.send_joint_trajectory_point(cmd_send_joint_trajectory_point) {
    None => abort("sub_ok_send_joint_trajectory_point")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_joint_trajectory_point")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_joint_trajectory_point") } else { match MotoRos2JointTrajPtCmd::decode(py) { None => abort("dec_send_joint_trajectory_point"); Some(dr) => if dr.group_idx != cmd_send_joint_trajectory_point.group_idx { abort("cmp_send_joint_trajectory_point") } } }
    }
  }
  if sub_send_joint_trajectory_point.next_seq != 2UL { abort("seq2_send_joint_trajectory_point") }
  let sub_write_single_io_address = MotoRos2IoRegisterClient::new()
  let cmd_write_single_io_address = MotoRos2SingleIoCmd::sample()
  let bad_write_single_io_address : MotoRos2SingleIoCmd = { io_write_bit: 7, io_address: 1001, io_byte_val: 1, group_io_width: 8, register_val: 42 }
  if !cmd_write_single_io_address.validate() || bad_write_single_io_address.validate() { abort("val_write_single_io_address") }
  match bad_write_single_io_address.encode() { Some(_) => abort("enc_bad_write_single_io_address"); None => () }
  match sub_write_single_io_address.write_single_io_address(bad_write_single_io_address) { Some(_) => abort("sub_bad_write_single_io_address"); None => () }
  if sub_write_single_io_address.next_seq != 1UL { abort("seq1_write_single_io_address") }
  match sub_write_single_io_address.write_single_io_address(cmd_write_single_io_address) {
    None => abort("sub_ok_write_single_io_address")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_write_single_io_address")
      Some((sq, py)) => if sq != 1UL { abort("sq_write_single_io_address") } else { match MotoRos2SingleIoCmd::decode(py) { None => abort("dec_write_single_io_address"); Some(dr) => if dr.io_write_bit != cmd_write_single_io_address.io_write_bit { abort("cmp_write_single_io_address") } } }
    }
  }
  if sub_write_single_io_address.next_seq != 2UL { abort("seq2_write_single_io_address") }
  let sub_decode_error_info_and_status = MotoRos2StatusTelemetryClient::new()
  let cmd_decode_error_info_and_status = MotoRos2ControllerTelemetry::sample()
  let bad_decode_error_info_and_status : MotoRos2ControllerTelemetry = { motion_ready_bit: 8, error_code: 1027, servos_on_bit: 1, meas_q_mrad: 522, teach_pendant_mode: 2 }
  if !cmd_decode_error_info_and_status.validate() || bad_decode_error_info_and_status.validate() { abort("val_decode_error_info_and_status") }
  match bad_decode_error_info_and_status.encode() { Some(_) => abort("enc_bad_decode_error_info_and_status"); None => () }
  match sub_decode_error_info_and_status.decode_error_info_and_status(bad_decode_error_info_and_status) { Some(_) => abort("sub_bad_decode_error_info_and_status"); None => () }
  if sub_decode_error_info_and_status.next_seq != 1UL { abort("seq1_decode_error_info_and_status") }
  match sub_decode_error_info_and_status.decode_error_info_and_status(cmd_decode_error_info_and_status) {
    None => abort("sub_ok_decode_error_info_and_status")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_error_info_and_status")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_error_info_and_status") } else { match MotoRos2ControllerTelemetry::decode(py) { None => abort("dec_decode_error_info_and_status"); Some(dr) => if dr.motion_ready_bit != cmd_decode_error_info_and_status.motion_ready_bit { abort("cmp_decode_error_info_and_status") } } }
    }
  }
  if sub_decode_error_info_and_status.next_seq != 2UL { abort("seq2_decode_error_info_and_status") }
  match (MotoRos2JointTrajPtCmd::sample().encode(), MotoRos2ControllerTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (MotoRos2JointTrajPtCmd::decode(pay0), MotoRos2ControllerTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("MotoRos2::Init") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("motoros2_interfaces") { abort("ng") }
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
