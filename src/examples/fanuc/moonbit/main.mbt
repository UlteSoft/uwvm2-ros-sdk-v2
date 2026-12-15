// Complete fanuc MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_force_x(data, len) != Some(3223322624UL) { abort("force_x") }
  if read_bits_force_x(data, len - 1) != None { abort("trunc") }
  if read_bits_force_z(data, len) != Some(1090781184UL) { abort("force_z") }
  if read_bits_force_z(data, len - 1) != None { abort("trunc") }
  if read_bits_moment_z(data, len) != Some(3187671040UL) { abort("moment_z") }
  if read_bits_moment_z(data, len - 1) != None { abort("trunc") }
  if read_bits_fs_type(data, len) != Some(2UL) { abort("fs_type") }
  if read_bits_fs_type(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2]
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
  let sub_initialize_rmi_and_start_stream = FanucRmiControllerClient::new()
  let cmd_initialize_rmi_and_start_stream = FanucRmiModeCmd::sample()
  let bad_initialize_rmi_and_start_stream : FanucRmiModeCmd = { rmi_op_code: 88, stream_mode_bit: 1, motion_group_idx: 1, speed_override_pct: 60, seq_sync_id: 100 }
  if !cmd_initialize_rmi_and_start_stream.validate() || bad_initialize_rmi_and_start_stream.validate() { abort("val_initialize_rmi_and_start_stream") }
  match bad_initialize_rmi_and_start_stream.encode() { Some(_) => abort("enc_bad_initialize_rmi_and_start_stream"); None => () }
  match sub_initialize_rmi_and_start_stream.initialize_rmi_and_start_stream(bad_initialize_rmi_and_start_stream) { Some(_) => abort("sub_bad_initialize_rmi_and_start_stream"); None => () }
  if sub_initialize_rmi_and_start_stream.next_seq != 1UL { abort("seq1_initialize_rmi_and_start_stream") }
  match sub_initialize_rmi_and_start_stream.initialize_rmi_and_start_stream(cmd_initialize_rmi_and_start_stream) {
    None => abort("sub_ok_initialize_rmi_and_start_stream")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_initialize_rmi_and_start_stream")
      Some((sq, py)) => if sq != 1UL { abort("sq_initialize_rmi_and_start_stream") } else { match FanucRmiModeCmd::decode(py) { None => abort("dec_initialize_rmi_and_start_stream"); Some(dr) => if dr.rmi_op_code != cmd_initialize_rmi_and_start_stream.rmi_op_code { abort("cmp_initialize_rmi_and_start_stream") } } }
    }
  }
  if sub_initialize_rmi_and_start_stream.next_seq != 2UL { abort("seq2_initialize_rmi_and_start_stream") }
  let sub_send_stream_joint_command = FanucStreamMotionClient::new()
  let cmd_send_stream_joint_command = FanucStreamJointCmd::sample()
  let bad_send_stream_joint_command : FanucStreamJointCmd = { coord_select_code: 9, axis_index: 1, joint_cmd_mdeg: 25000, io_type_code: 0, last_packet_flag: 0 }
  if !cmd_send_stream_joint_command.validate() || bad_send_stream_joint_command.validate() { abort("val_send_stream_joint_command") }
  match bad_send_stream_joint_command.encode() { Some(_) => abort("enc_bad_send_stream_joint_command"); None => () }
  match sub_send_stream_joint_command.send_stream_joint_command(bad_send_stream_joint_command) { Some(_) => abort("sub_bad_send_stream_joint_command"); None => () }
  if sub_send_stream_joint_command.next_seq != 1UL { abort("seq1_send_stream_joint_command") }
  match sub_send_stream_joint_command.send_stream_joint_command(cmd_send_stream_joint_command) {
    None => abort("sub_ok_send_stream_joint_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_stream_joint_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_stream_joint_command") } else { match FanucStreamJointCmd::decode(py) { None => abort("dec_send_stream_joint_command"); Some(dr) => if dr.coord_select_code != cmd_send_stream_joint_command.coord_select_code { abort("cmp_send_stream_joint_command") } } }
    }
  }
  if sub_send_stream_joint_command.next_seq != 2UL { abort("seq2_send_stream_joint_command") }
  let sub_write_register_or_dout = FanucToolIoRegisterClient::new()
  let cmd_write_register_or_dout = FanucToolIoRegCmd::sample()
  let bad_write_register_or_dout : FanucToolIoRegCmd = { reg_kind_code: 25, port_index: 10, reg_int_val: 250, do_bit_val: 1, group_mask: 1 }
  if !cmd_write_register_or_dout.validate() || bad_write_register_or_dout.validate() { abort("val_write_register_or_dout") }
  match bad_write_register_or_dout.encode() { Some(_) => abort("enc_bad_write_register_or_dout"); None => () }
  match sub_write_register_or_dout.write_register_or_dout(bad_write_register_or_dout) { Some(_) => abort("sub_bad_write_register_or_dout"); None => () }
  if sub_write_register_or_dout.next_seq != 1UL { abort("seq1_write_register_or_dout") }
  match sub_write_register_or_dout.write_register_or_dout(cmd_write_register_or_dout) {
    None => abort("sub_ok_write_register_or_dout")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_write_register_or_dout")
      Some((sq, py)) => if sq != 1UL { abort("sq_write_register_or_dout") } else { match FanucToolIoRegCmd::decode(py) { None => abort("dec_write_register_or_dout"); Some(dr) => if dr.reg_kind_code != cmd_write_register_or_dout.reg_kind_code { abort("cmp_write_register_or_dout") } } }
    }
  }
  if sub_write_register_or_dout.next_seq != 2UL { abort("seq2_write_register_or_dout") }
  let sub_read_force_and_stream_status = FanucStreamStatusClient::new()
  let cmd_read_force_and_stream_status = FanucStreamStatusTelemetry::sample()
  let bad_read_force_and_stream_status : FanucStreamStatusTelemetry = { stream_status_code: 77, servo_ready_bit: 1, meas_force_mn: 4200, meas_joint_mdeg: 24980, fault_code: 0 }
  if !cmd_read_force_and_stream_status.validate() || bad_read_force_and_stream_status.validate() { abort("val_read_force_and_stream_status") }
  match bad_read_force_and_stream_status.encode() { Some(_) => abort("enc_bad_read_force_and_stream_status"); None => () }
  match sub_read_force_and_stream_status.read_force_and_stream_status(bad_read_force_and_stream_status) { Some(_) => abort("sub_bad_read_force_and_stream_status"); None => () }
  if sub_read_force_and_stream_status.next_seq != 1UL { abort("seq1_read_force_and_stream_status") }
  match sub_read_force_and_stream_status.read_force_and_stream_status(cmd_read_force_and_stream_status) {
    None => abort("sub_ok_read_force_and_stream_status")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_read_force_and_stream_status")
      Some((sq, py)) => if sq != 1UL { abort("sq_read_force_and_stream_status") } else { match FanucStreamStatusTelemetry::decode(py) { None => abort("dec_read_force_and_stream_status"); Some(dr) => if dr.stream_status_code != cmd_read_force_and_stream_status.stream_status_code { abort("cmp_read_force_and_stream_status") } } }
    }
  }
  if sub_read_force_and_stream_status.next_seq != 2UL { abort("seq2_read_force_and_stream_status") }
  match (FanucStreamJointCmd::sample().encode(), FanucStreamStatusTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (FanucStreamJointCmd::decode(pay0), FanucStreamStatusTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("fanuc_stream/msg/CommandPacket") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("fanuc_stream") { abort("ng") }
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
