// Complete universal_robots MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_status(data, len) != Some(3UL) { abort("status") }
  if read_bits_status(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 3]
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
  let sub_power_on_and_release_brakes = UrDashboardClient::new()
  let cmd_power_on_and_release_brakes = UrDashboardModeCmd::sample()
  let bad_power_on_and_release_brakes : UrDashboardModeCmd = { dashboard_op_code: 77, robot_mode_target: 7, safety_reset_bit: 1, program_slot_id: 12, speed_slider_pct: 80 }
  if !cmd_power_on_and_release_brakes.validate() || bad_power_on_and_release_brakes.validate() { abort("val_power_on_and_release_brakes") }
  match bad_power_on_and_release_brakes.encode() { Some(_) => abort("enc_bad_power_on_and_release_brakes"); None => () }
  match sub_power_on_and_release_brakes.power_on_and_release_brakes(bad_power_on_and_release_brakes) { Some(_) => abort("sub_bad_power_on_and_release_brakes"); None => () }
  if sub_power_on_and_release_brakes.next_seq != 1UL { abort("seq1_power_on_and_release_brakes") }
  match sub_power_on_and_release_brakes.power_on_and_release_brakes(cmd_power_on_and_release_brakes) {
    None => abort("sub_ok_power_on_and_release_brakes")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_power_on_and_release_brakes")
      Some((sq, py)) => if sq != 1UL { abort("sq_power_on_and_release_brakes") } else { match UrDashboardModeCmd::decode(py) { None => abort("dec_power_on_and_release_brakes"); Some(dr) => if dr.dashboard_op_code != cmd_power_on_and_release_brakes.dashboard_op_code { abort("cmp_power_on_and_release_brakes") } } }
    }
  }
  if sub_power_on_and_release_brakes.next_seq != 2UL { abort("seq2_power_on_and_release_brakes") }
  let sub_send_rtde_servo_j = UrRtdeControlClient::new()
  let cmd_send_rtde_servo_j = UrRtdeServoJCmd::sample()
  let bad_send_rtde_servo_j : UrRtdeServoJCmd = { axis_index: 12, q_des_mrad: 1570, dq_des_mrad_s: 900, lookahead_ms: 100, gain_p: 300 }
  if !cmd_send_rtde_servo_j.validate() || bad_send_rtde_servo_j.validate() { abort("val_send_rtde_servo_j") }
  match bad_send_rtde_servo_j.encode() { Some(_) => abort("enc_bad_send_rtde_servo_j"); None => () }
  match sub_send_rtde_servo_j.send_rtde_servo_j(bad_send_rtde_servo_j) { Some(_) => abort("sub_bad_send_rtde_servo_j"); None => () }
  if sub_send_rtde_servo_j.next_seq != 1UL { abort("seq1_send_rtde_servo_j") }
  match sub_send_rtde_servo_j.send_rtde_servo_j(cmd_send_rtde_servo_j) {
    None => abort("sub_ok_send_rtde_servo_j")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_rtde_servo_j")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_rtde_servo_j") } else { match UrRtdeServoJCmd::decode(py) { None => abort("dec_send_rtde_servo_j"); Some(dr) => if dr.axis_index != cmd_send_rtde_servo_j.axis_index { abort("cmp_send_rtde_servo_j") } } }
    }
  }
  if sub_send_rtde_servo_j.next_seq != 2UL { abort("seq2_send_rtde_servo_j") }
  let sub_set_tool_voltage_and_payload = UrToolIoClient::new()
  let cmd_set_tool_voltage_and_payload = UrToolIoPayloadCmd::sample()
  let bad_set_tool_voltage_and_payload : UrToolIoPayloadCmd = { tool_voltage_v: 60, dout_pin_idx: 2, dout_level_bit: 1, payload_mass_g: 1250, aout_permille: 500 }
  if !cmd_set_tool_voltage_and_payload.validate() || bad_set_tool_voltage_and_payload.validate() { abort("val_set_tool_voltage_and_payload") }
  match bad_set_tool_voltage_and_payload.encode() { Some(_) => abort("enc_bad_set_tool_voltage_and_payload"); None => () }
  match sub_set_tool_voltage_and_payload.set_tool_voltage_and_payload(bad_set_tool_voltage_and_payload) { Some(_) => abort("sub_bad_set_tool_voltage_and_payload"); None => () }
  if sub_set_tool_voltage_and_payload.next_seq != 1UL { abort("seq1_set_tool_voltage_and_payload") }
  match sub_set_tool_voltage_and_payload.set_tool_voltage_and_payload(cmd_set_tool_voltage_and_payload) {
    None => abort("sub_ok_set_tool_voltage_and_payload")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_tool_voltage_and_payload")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_tool_voltage_and_payload") } else { match UrToolIoPayloadCmd::decode(py) { None => abort("dec_set_tool_voltage_and_payload"); Some(dr) => if dr.tool_voltage_v != cmd_set_tool_voltage_and_payload.tool_voltage_v { abort("cmp_set_tool_voltage_and_payload") } } }
    }
  }
  if sub_set_tool_voltage_and_payload.next_seq != 2UL { abort("seq2_set_tool_voltage_and_payload") }
  let sub_read_rtde_and_safety_status = UrRtdeReceiveClient::new()
  let cmd_read_rtde_and_safety_status = UrRtdeReceiveTelemetry::sample()
  let bad_read_rtde_and_safety_status : UrRtdeReceiveTelemetry = { robot_mode_code: 99, safety_mode_code: 1, program_running: 1, actual_q_mrad: 1569, speed_scaling_pct: 80 }
  if !cmd_read_rtde_and_safety_status.validate() || bad_read_rtde_and_safety_status.validate() { abort("val_read_rtde_and_safety_status") }
  match bad_read_rtde_and_safety_status.encode() { Some(_) => abort("enc_bad_read_rtde_and_safety_status"); None => () }
  match sub_read_rtde_and_safety_status.read_rtde_and_safety_status(bad_read_rtde_and_safety_status) { Some(_) => abort("sub_bad_read_rtde_and_safety_status"); None => () }
  if sub_read_rtde_and_safety_status.next_seq != 1UL { abort("seq1_read_rtde_and_safety_status") }
  match sub_read_rtde_and_safety_status.read_rtde_and_safety_status(cmd_read_rtde_and_safety_status) {
    None => abort("sub_ok_read_rtde_and_safety_status")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_read_rtde_and_safety_status")
      Some((sq, py)) => if sq != 1UL { abort("sq_read_rtde_and_safety_status") } else { match UrRtdeReceiveTelemetry::decode(py) { None => abort("dec_read_rtde_and_safety_status"); Some(dr) => if dr.robot_mode_code != cmd_read_rtde_and_safety_status.robot_mode_code { abort("cmp_read_rtde_and_safety_status") } } }
    }
  }
  if sub_read_rtde_and_safety_status.next_seq != 2UL { abort("seq2_read_rtde_and_safety_status") }
  match (UrRtdeServoJCmd::sample().encode(), UrRtdeReceiveTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (UrRtdeServoJCmd::decode(pay0), UrRtdeReceiveTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("RTDEControlInterface::moveJ") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("ur_dashboard_msgs") { abort("ng") }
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
