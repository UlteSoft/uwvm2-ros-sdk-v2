// Complete kinova MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_feedback_id_identifier(data, len) != Some(1234UL) { abort("feedback_id_identifier") }
  if read_bits_feedback_id_identifier(data, len - 1) != None { abort("trunc") }
  if read_bits_jitter_comm(data, len) != Some(150UL) { abort("jitter_comm") }
  if read_bits_jitter_comm(data, len - 1) != None { abort("trunc") }
  if read_bits_voltage(data, len) != Some(1111359488UL) { abort("voltage") }
  if read_bits_voltage(data, len - 1) != None { abort("trunc") }
  if read_bits_temperature_motor(data, len) != Some(1109983232UL) { abort("temperature_motor") }
  if read_bits_temperature_motor(data, len - 1) != None { abort("trunc") }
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
  let sub_configure_servoing_and_faults = KortexBaseConfigClient::new()
  let cmd_configure_servoing_and_faults = KortexServoingModeCmd::sample()
  let bad_configure_servoing_and_faults : KortexServoingModeCmd = { servoing_mode_code: 25, ctrl_mode_code: 1, clear_faults_bit: 1, brake_engage_bit: 0, session_id: 100 }
  if !cmd_configure_servoing_and_faults.validate() || bad_configure_servoing_and_faults.validate() { abort("val_configure_servoing_and_faults") }
  match bad_configure_servoing_and_faults.encode() { Some(_) => abort("enc_bad_configure_servoing_and_faults"); None => () }
  match sub_configure_servoing_and_faults.configure_servoing_and_faults(bad_configure_servoing_and_faults) { Some(_) => abort("sub_bad_configure_servoing_and_faults"); None => () }
  if sub_configure_servoing_and_faults.next_seq != 1UL { abort("seq1_configure_servoing_and_faults") }
  match sub_configure_servoing_and_faults.configure_servoing_and_faults(cmd_configure_servoing_and_faults) {
    None => abort("sub_ok_configure_servoing_and_faults")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_servoing_and_faults")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_servoing_and_faults") } else { match KortexServoingModeCmd::decode(py) { None => abort("dec_configure_servoing_and_faults"); Some(dr) => if dr.servoing_mode_code != cmd_configure_servoing_and_faults.servoing_mode_code { abort("cmp_configure_servoing_and_faults") } } }
    }
  }
  if sub_configure_servoing_and_faults.next_seq != 2UL { abort("seq2_configure_servoing_and_faults") }
  let sub_refresh_cyclic_actuator_cmd = KortexBaseCyclicClient::new()
  let cmd_refresh_cyclic_actuator_cmd = KortexCyclicActuatorCmd::sample()
  let bad_refresh_cyclic_actuator_cmd : KortexCyclicActuatorCmd = { actuator_idx: 16, cmd_flags: 1, position_mdeg: 90000, velocity_mdeg_s: 12000, torque_mnm: 4200 }
  if !cmd_refresh_cyclic_actuator_cmd.validate() || bad_refresh_cyclic_actuator_cmd.validate() { abort("val_refresh_cyclic_actuator_cmd") }
  match bad_refresh_cyclic_actuator_cmd.encode() { Some(_) => abort("enc_bad_refresh_cyclic_actuator_cmd"); None => () }
  match sub_refresh_cyclic_actuator_cmd.refresh_cyclic_actuator_cmd(bad_refresh_cyclic_actuator_cmd) { Some(_) => abort("sub_bad_refresh_cyclic_actuator_cmd"); None => () }
  if sub_refresh_cyclic_actuator_cmd.next_seq != 1UL { abort("seq1_refresh_cyclic_actuator_cmd") }
  match sub_refresh_cyclic_actuator_cmd.refresh_cyclic_actuator_cmd(cmd_refresh_cyclic_actuator_cmd) {
    None => abort("sub_ok_refresh_cyclic_actuator_cmd")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_refresh_cyclic_actuator_cmd")
      Some((sq, py)) => if sq != 1UL { abort("sq_refresh_cyclic_actuator_cmd") } else { match KortexCyclicActuatorCmd::decode(py) { None => abort("dec_refresh_cyclic_actuator_cmd"); Some(dr) => if dr.actuator_idx != cmd_refresh_cyclic_actuator_cmd.actuator_idx { abort("cmp_refresh_cyclic_actuator_cmd") } } }
    }
  }
  if sub_refresh_cyclic_actuator_cmd.next_seq != 2UL { abort("seq2_refresh_cyclic_actuator_cmd") }
  let sub_send_gripper_command = KortexGripperClient::new()
  let cmd_send_gripper_command = KortexGripperFingerCmd::sample()
  let bad_send_gripper_command : KortexGripperFingerCmd = { gripper_mode_code: 18, finger_id: 0, position_permille: 480, speed_permille: 500, force_permille: 350 }
  if !cmd_send_gripper_command.validate() || bad_send_gripper_command.validate() { abort("val_send_gripper_command") }
  match bad_send_gripper_command.encode() { Some(_) => abort("enc_bad_send_gripper_command"); None => () }
  match sub_send_gripper_command.send_gripper_command(bad_send_gripper_command) { Some(_) => abort("sub_bad_send_gripper_command"); None => () }
  if sub_send_gripper_command.next_seq != 1UL { abort("seq1_send_gripper_command") }
  match sub_send_gripper_command.send_gripper_command(cmd_send_gripper_command) {
    None => abort("sub_ok_send_gripper_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_gripper_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_gripper_command") } else { match KortexGripperFingerCmd::decode(py) { None => abort("dec_send_gripper_command"); Some(dr) => if dr.gripper_mode_code != cmd_send_gripper_command.gripper_mode_code { abort("cmp_send_gripper_command") } } }
    }
  }
  if sub_send_gripper_command.next_seq != 2UL { abort("seq2_send_gripper_command") }
  let sub_decode_actuator_cyclic_feedback = KortexFeedbackTelemetryClient::new()
  let cmd_decode_actuator_cyclic_feedback = KortexCyclicTelemetry::sample()
  let bad_decode_actuator_cyclic_feedback : KortexCyclicTelemetry = { arm_state_code: 66, bus_voltage_mv: 24100, actuator_pos_mdeg: 89980, motor_current_ma: 1450, fault_bank_a: 0 }
  if !cmd_decode_actuator_cyclic_feedback.validate() || bad_decode_actuator_cyclic_feedback.validate() { abort("val_decode_actuator_cyclic_feedback") }
  match bad_decode_actuator_cyclic_feedback.encode() { Some(_) => abort("enc_bad_decode_actuator_cyclic_feedback"); None => () }
  match sub_decode_actuator_cyclic_feedback.decode_actuator_cyclic_feedback(bad_decode_actuator_cyclic_feedback) { Some(_) => abort("sub_bad_decode_actuator_cyclic_feedback"); None => () }
  if sub_decode_actuator_cyclic_feedback.next_seq != 1UL { abort("seq1_decode_actuator_cyclic_feedback") }
  match sub_decode_actuator_cyclic_feedback.decode_actuator_cyclic_feedback(cmd_decode_actuator_cyclic_feedback) {
    None => abort("sub_ok_decode_actuator_cyclic_feedback")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_actuator_cyclic_feedback")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_actuator_cyclic_feedback") } else { match KortexCyclicTelemetry::decode(py) { None => abort("dec_decode_actuator_cyclic_feedback"); Some(dr) => if dr.arm_state_code != cmd_decode_actuator_cyclic_feedback.arm_state_code { abort("cmp_decode_actuator_cyclic_feedback") } } }
    }
  }
  if sub_decode_actuator_cyclic_feedback.next_seq != 2UL { abort("seq2_decode_actuator_cyclic_feedback") }
  match (KortexCyclicActuatorCmd::sample().encode(), KortexCyclicTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (KortexCyclicActuatorCmd::decode(pay0), KortexCyclicTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("ethcomm.Ethernet_Communication_BroadcastSendPacket") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("kinova_classic") { abort("ng") }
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
