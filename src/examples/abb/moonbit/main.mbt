// Complete abb MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_x(data, len) != Some(1095237632UL) { abort("x") }
  if read_bits_x(data, len - 1) != None { abort("trunc") }
  if read_bits_y(data, len) != Some(3224371200UL) { abort("y") }
  if read_bits_y(data, len - 1) != None { abort("trunc") }
  if read_bits_z(data, len) != Some(1056964608UL) { abort("z") }
  if read_bits_z(data, len - 1) != None { abort("trunc") }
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
  let sub_set_auto_motors_and_rapid = AbbRwsStateMachineClient::new()
  let cmd_set_auto_motors_and_rapid = AbbRwsStateCmd::sample()
  let bad_set_auto_motors_and_rapid : AbbRwsStateCmd = { op_mode_code: 99, motors_state: 1, rapid_exec_flag: 1, sm_addin_state: 2, mech_unit_idx: 0 }
  if !cmd_set_auto_motors_and_rapid.validate() || bad_set_auto_motors_and_rapid.validate() { abort("val_set_auto_motors_and_rapid") }
  match bad_set_auto_motors_and_rapid.encode() { Some(_) => abort("enc_bad_set_auto_motors_and_rapid"); None => () }
  match sub_set_auto_motors_and_rapid.set_auto_motors_and_rapid(bad_set_auto_motors_and_rapid) { Some(_) => abort("sub_bad_set_auto_motors_and_rapid"); None => () }
  if sub_set_auto_motors_and_rapid.next_seq != 1UL { abort("seq1_set_auto_motors_and_rapid") }
  match sub_set_auto_motors_and_rapid.set_auto_motors_and_rapid(cmd_set_auto_motors_and_rapid) {
    None => abort("sub_ok_set_auto_motors_and_rapid")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_auto_motors_and_rapid")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_auto_motors_and_rapid") } else { match AbbRwsStateCmd::decode(py) { None => abort("dec_set_auto_motors_and_rapid"); Some(dr) => if dr.op_mode_code != cmd_set_auto_motors_and_rapid.op_mode_code { abort("cmp_set_auto_motors_and_rapid") } } }
    }
  }
  if sub_set_auto_motors_and_rapid.next_seq != 2UL { abort("seq2_set_auto_motors_and_rapid") }
  let sub_send_egm_joint_reference = AbbEgmGuidanceClient::new()
  let cmd_send_egm_joint_reference = AbbEgmJointCmd::sample()
  let bad_send_egm_joint_reference : AbbEgmJointCmd = { egm_channel_idx: 16, axis_index: 2, joint_target_mdeg: 45000, speed_ref_mdeg_s: 25000, cond_min_ms: 200 }
  if !cmd_send_egm_joint_reference.validate() || bad_send_egm_joint_reference.validate() { abort("val_send_egm_joint_reference") }
  match bad_send_egm_joint_reference.encode() { Some(_) => abort("enc_bad_send_egm_joint_reference"); None => () }
  match sub_send_egm_joint_reference.send_egm_joint_reference(bad_send_egm_joint_reference) { Some(_) => abort("sub_bad_send_egm_joint_reference"); None => () }
  if sub_send_egm_joint_reference.next_seq != 1UL { abort("seq1_send_egm_joint_reference") }
  match sub_send_egm_joint_reference.send_egm_joint_reference(cmd_send_egm_joint_reference) {
    None => abort("sub_ok_send_egm_joint_reference")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_egm_joint_reference")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_egm_joint_reference") } else { match AbbEgmJointCmd::decode(py) { None => abort("dec_send_egm_joint_reference"); Some(dr) => if dr.egm_channel_idx != cmd_send_egm_joint_reference.egm_channel_idx { abort("cmp_send_egm_joint_reference") } } }
    }
  }
  if sub_send_egm_joint_reference.next_seq != 2UL { abort("seq2_send_egm_joint_reference") }
  let sub_write_signal_and_symbol = AbbRapidIoClient::new()
  let cmd_write_signal_and_symbol = AbbRapidIoCmd::sample()
  let bad_write_signal_and_symbol : AbbRapidIoCmd = { signal_port_idx: 512, digital_out_val: 1, analog_mv_out: 5000, rapid_task_idx: 0, symbol_tag_id: 101 }
  if !cmd_write_signal_and_symbol.validate() || bad_write_signal_and_symbol.validate() { abort("val_write_signal_and_symbol") }
  match bad_write_signal_and_symbol.encode() { Some(_) => abort("enc_bad_write_signal_and_symbol"); None => () }
  match sub_write_signal_and_symbol.write_signal_and_symbol(bad_write_signal_and_symbol) { Some(_) => abort("sub_bad_write_signal_and_symbol"); None => () }
  if sub_write_signal_and_symbol.next_seq != 1UL { abort("seq1_write_signal_and_symbol") }
  match sub_write_signal_and_symbol.write_signal_and_symbol(cmd_write_signal_and_symbol) {
    None => abort("sub_ok_write_signal_and_symbol")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_write_signal_and_symbol")
      Some((sq, py)) => if sq != 1UL { abort("sq_write_signal_and_symbol") } else { match AbbRapidIoCmd::decode(py) { None => abort("dec_write_signal_and_symbol"); Some(dr) => if dr.signal_port_idx != cmd_write_signal_and_symbol.signal_port_idx { abort("cmp_write_signal_and_symbol") } } }
    }
  }
  if sub_write_signal_and_symbol.next_seq != 2UL { abort("seq2_write_signal_and_symbol") }
  let sub_monitor_controller_state = AbbControllerMonitorClient::new()
  let cmd_monitor_controller_state = AbbEgmControllerTelemetry::sample()
  let bad_monitor_controller_state : AbbEgmControllerTelemetry = { ctrl_mode_code: 99, egm_util_pct: 73, axis_pos_mdeg: 44950, axis_vel_mdeg_s: 12000, motors_on_bit: 1 }
  if !cmd_monitor_controller_state.validate() || bad_monitor_controller_state.validate() { abort("val_monitor_controller_state") }
  match bad_monitor_controller_state.encode() { Some(_) => abort("enc_bad_monitor_controller_state"); None => () }
  match sub_monitor_controller_state.monitor_controller_state(bad_monitor_controller_state) { Some(_) => abort("sub_bad_monitor_controller_state"); None => () }
  if sub_monitor_controller_state.next_seq != 1UL { abort("seq1_monitor_controller_state") }
  match sub_monitor_controller_state.monitor_controller_state(cmd_monitor_controller_state) {
    None => abort("sub_ok_monitor_controller_state")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_monitor_controller_state")
      Some((sq, py)) => if sq != 1UL { abort("sq_monitor_controller_state") } else { match AbbEgmControllerTelemetry::decode(py) { None => abort("dec_monitor_controller_state"); Some(dr) => if dr.ctrl_mode_code != cmd_monitor_controller_state.ctrl_mode_code { abort("cmp_monitor_controller_state") } } }
    }
  }
  if sub_monitor_controller_state.next_seq != 2UL { abort("seq2_monitor_controller_state") }
  match (AbbEgmJointCmd::sample().encode(), AbbEgmControllerTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (AbbEgmJointCmd::decode(pay0), AbbEgmControllerTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("Channel::getMechanicalUnitGroupName") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("std_msgs") { abort("ng") }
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
