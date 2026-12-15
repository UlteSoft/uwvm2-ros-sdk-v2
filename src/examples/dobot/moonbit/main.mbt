// Complete dobot MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_is_enable(data, len) != Some(0UL) { abort("is_enable") }
  if read_bits_is_enable(data, len - 1) != None { abort("trunc") }
  if read_bits_is_connected(data, len) != Some(1UL) { abort("is_connected") }
  if read_bits_is_connected(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 1]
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
  let sub_enable_and_clear_error = DobotDashboardClient::new()
  let cmd_enable_and_clear_error = DobotDashboardModeCmd::sample()
  let bad_enable_and_clear_error : DobotDashboardModeCmd = { dashboard_op_code: 99, speed_factor_pct: 60, payload_g: 1500, user_frame_idx: 0, clear_alarm_bit: 1 }
  if !cmd_enable_and_clear_error.validate() || bad_enable_and_clear_error.validate() { abort("val_enable_and_clear_error") }
  match bad_enable_and_clear_error.encode() { Some(_) => abort("enc_bad_enable_and_clear_error"); None => () }
  match sub_enable_and_clear_error.enable_and_clear_error(bad_enable_and_clear_error) { Some(_) => abort("sub_bad_enable_and_clear_error"); None => () }
  if sub_enable_and_clear_error.next_seq != 1UL { abort("seq1_enable_and_clear_error") }
  match sub_enable_and_clear_error.enable_and_clear_error(cmd_enable_and_clear_error) {
    None => abort("sub_ok_enable_and_clear_error")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_enable_and_clear_error")
      Some((sq, py)) => if sq != 1UL { abort("sq_enable_and_clear_error") } else { match DobotDashboardModeCmd::decode(py) { None => abort("dec_enable_and_clear_error"); Some(dr) => if dr.dashboard_op_code != cmd_enable_and_clear_error.dashboard_op_code { abort("cmp_enable_and_clear_error") } } }
    }
  }
  if sub_enable_and_clear_error.next_seq != 2UL { abort("seq2_enable_and_clear_error") }
  let sub_send_mov_j_or_servo_j = DobotMotionMoveClient::new()
  let cmd_send_mov_j_or_servo_j = DobotMovJServoCmd::sample()
  let bad_send_mov_j_or_servo_j : DobotMovJServoCmd = { motion_cmd_code: 40, axis_index: 1, target_mdeg: 30000, vel_ratio_pct: 50, acc_ratio_pct: 45 }
  if !cmd_send_mov_j_or_servo_j.validate() || bad_send_mov_j_or_servo_j.validate() { abort("val_send_mov_j_or_servo_j") }
  match bad_send_mov_j_or_servo_j.encode() { Some(_) => abort("enc_bad_send_mov_j_or_servo_j"); None => () }
  match sub_send_mov_j_or_servo_j.send_mov_j_or_servo_j(bad_send_mov_j_or_servo_j) { Some(_) => abort("sub_bad_send_mov_j_or_servo_j"); None => () }
  if sub_send_mov_j_or_servo_j.next_seq != 1UL { abort("seq1_send_mov_j_or_servo_j") }
  match sub_send_mov_j_or_servo_j.send_mov_j_or_servo_j(cmd_send_mov_j_or_servo_j) {
    None => abort("sub_ok_send_mov_j_or_servo_j")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_mov_j_or_servo_j")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_mov_j_or_servo_j") } else { match DobotMovJServoCmd::decode(py) { None => abort("dec_send_mov_j_or_servo_j"); Some(dr) => if dr.motion_cmd_code != cmd_send_mov_j_or_servo_j.motion_cmd_code { abort("cmp_send_mov_j_or_servo_j") } } }
    }
  }
  if sub_send_mov_j_or_servo_j.next_seq != 2UL { abort("seq2_send_mov_j_or_servo_j") }
  let sub_set_tool_digital_output = DobotToolIoGripperClient::new()
  let cmd_set_tool_digital_output = DobotToolIoCmd::sample()
  let bad_set_tool_digital_output : DobotToolIoCmd = { tool_do_idx: 128, tool_do_state: 1, tool_ao_mv: 5000, collision_lvl: 3, suction_enable_bit: 1 }
  if !cmd_set_tool_digital_output.validate() || bad_set_tool_digital_output.validate() { abort("val_set_tool_digital_output") }
  match bad_set_tool_digital_output.encode() { Some(_) => abort("enc_bad_set_tool_digital_output"); None => () }
  match sub_set_tool_digital_output.set_tool_digital_output(bad_set_tool_digital_output) { Some(_) => abort("sub_bad_set_tool_digital_output"); None => () }
  if sub_set_tool_digital_output.next_seq != 1UL { abort("seq1_set_tool_digital_output") }
  match sub_set_tool_digital_output.set_tool_digital_output(cmd_set_tool_digital_output) {
    None => abort("sub_ok_set_tool_digital_output")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_tool_digital_output")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_tool_digital_output") } else { match DobotToolIoCmd::decode(py) { None => abort("dec_set_tool_digital_output"); Some(dr) => if dr.tool_do_idx != cmd_set_tool_digital_output.tool_do_idx { abort("cmp_set_tool_digital_output") } } }
    }
  }
  if sub_set_tool_digital_output.next_seq != 2UL { abort("seq2_set_tool_digital_output") }
  let sub_read_robot_status_packet = DobotRealtimeTelemetryClient::new()
  let cmd_read_robot_status_packet = DobotRealtimeTelemetry::sample()
  let bad_read_robot_status_packet : DobotRealtimeTelemetry = { robot_mode_code: 99, error_status_flag: 0, speed_scaling_pct: 60, actual_q_mdeg: 29980, tool_di_mask: 3 }
  if !cmd_read_robot_status_packet.validate() || bad_read_robot_status_packet.validate() { abort("val_read_robot_status_packet") }
  match bad_read_robot_status_packet.encode() { Some(_) => abort("enc_bad_read_robot_status_packet"); None => () }
  match sub_read_robot_status_packet.read_robot_status_packet(bad_read_robot_status_packet) { Some(_) => abort("sub_bad_read_robot_status_packet"); None => () }
  if sub_read_robot_status_packet.next_seq != 1UL { abort("seq1_read_robot_status_packet") }
  match sub_read_robot_status_packet.read_robot_status_packet(cmd_read_robot_status_packet) {
    None => abort("sub_ok_read_robot_status_packet")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_read_robot_status_packet")
      Some((sq, py)) => if sq != 1UL { abort("sq_read_robot_status_packet") } else { match DobotRealtimeTelemetry::decode(py) { None => abort("dec_read_robot_status_packet"); Some(dr) => if dr.robot_mode_code != cmd_read_robot_status_packet.robot_mode_code { abort("cmp_read_robot_status_packet") } } }
    }
  }
  if sub_read_robot_status_packet.next_seq != 2UL { abort("seq2_read_robot_status_packet") }
  match (DobotMovJServoCmd::sample().encode(), DobotRealtimeTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (DobotMovJServoCmd::decode(pay0), DobotRealtimeTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("DobotDashboard::EnableRobot") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("dobot_msgs_v4") { abort("ng") }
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
