// Complete flexiv MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_pin(data, len) != Some(6UL) { abort("pin") }
  if read_bits_pin(data, len - 1) != None { abort("trunc") }
  if read_bits_state(data, len) != Some(1UL) { abort("state") }
  if read_bits_state(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 6, 1]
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
  let sub_enable_and_set_rdk_mode = FlexivModeLifecycleClient::new()
  let cmd_enable_and_set_rdk_mode = FlexivOperationalModeCmd::sample()
  let bad_enable_and_set_rdk_mode : FlexivOperationalModeCmd = { rdk_mode_code: 99, enable_drive_bit: 1, clear_fault_bit: 1, plan_index_id: 0, watchdog_ms: 100 }
  if !cmd_enable_and_set_rdk_mode.validate() || bad_enable_and_set_rdk_mode.validate() { abort("val_enable_and_set_rdk_mode") }
  match bad_enable_and_set_rdk_mode.encode() { Some(_) => abort("enc_bad_enable_and_set_rdk_mode"); None => () }
  match sub_enable_and_set_rdk_mode.enable_and_set_rdk_mode(bad_enable_and_set_rdk_mode) { Some(_) => abort("sub_bad_enable_and_set_rdk_mode"); None => () }
  if sub_enable_and_set_rdk_mode.next_seq != 1UL { abort("seq1_enable_and_set_rdk_mode") }
  match sub_enable_and_set_rdk_mode.enable_and_set_rdk_mode(cmd_enable_and_set_rdk_mode) {
    None => abort("sub_ok_enable_and_set_rdk_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_enable_and_set_rdk_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_enable_and_set_rdk_mode") } else { match FlexivOperationalModeCmd::decode(py) { None => abort("dec_enable_and_set_rdk_mode"); Some(dr) => if dr.rdk_mode_code != cmd_enable_and_set_rdk_mode.rdk_mode_code { abort("cmp_enable_and_set_rdk_mode") } } }
    }
  }
  if sub_enable_and_set_rdk_mode.next_seq != 2UL { abort("seq2_enable_and_set_rdk_mode") }
  let sub_stream_joint_torque_command = FlexivRtTorqueMotionClient::new()
  let cmd_stream_joint_torque_command = FlexivRtJointTorqueCmd::sample()
  let bad_stream_joint_torque_command : FlexivRtJointTorqueCmd = { control_mode_code: 18, axis_index: 3, pos_q_mrad: 400, torque_mnm: 6500, max_vel_mrad_s: 1500 }
  if !cmd_stream_joint_torque_command.validate() || bad_stream_joint_torque_command.validate() { abort("val_stream_joint_torque_command") }
  match bad_stream_joint_torque_command.encode() { Some(_) => abort("enc_bad_stream_joint_torque_command"); None => () }
  match sub_stream_joint_torque_command.stream_joint_torque_command(bad_stream_joint_torque_command) { Some(_) => abort("sub_bad_stream_joint_torque_command"); None => () }
  if sub_stream_joint_torque_command.next_seq != 1UL { abort("seq1_stream_joint_torque_command") }
  match sub_stream_joint_torque_command.stream_joint_torque_command(cmd_stream_joint_torque_command) {
    None => abort("sub_ok_stream_joint_torque_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_stream_joint_torque_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_stream_joint_torque_command") } else { match FlexivRtJointTorqueCmd::decode(py) { None => abort("dec_stream_joint_torque_command"); Some(dr) => if dr.control_mode_code != cmd_stream_joint_torque_command.control_mode_code { abort("cmp_stream_joint_torque_command") } } }
    }
  }
  if sub_stream_joint_torque_command.next_seq != 2UL { abort("seq2_stream_joint_torque_command") }
  let sub_set_cartesian_stiffness_and_gripper = FlexivCartesianGripperClient::new()
  let cmd_set_cartesian_stiffness_and_gripper = FlexivCartesianImpedanceCmd::sample()
  let bad_set_cartesian_stiffness_and_gripper : FlexivCartesianImpedanceCmd = { gripper_op_code: 19, width_um: 42000, force_limit_mn: 25000, trans_stiff_n_m: 2500, do_port_mask: 1 }
  if !cmd_set_cartesian_stiffness_and_gripper.validate() || bad_set_cartesian_stiffness_and_gripper.validate() { abort("val_set_cartesian_stiffness_and_gripper") }
  match bad_set_cartesian_stiffness_and_gripper.encode() { Some(_) => abort("enc_bad_set_cartesian_stiffness_and_gripper"); None => () }
  match sub_set_cartesian_stiffness_and_gripper.set_cartesian_stiffness_and_gripper(bad_set_cartesian_stiffness_and_gripper) { Some(_) => abort("sub_bad_set_cartesian_stiffness_and_gripper"); None => () }
  if sub_set_cartesian_stiffness_and_gripper.next_seq != 1UL { abort("seq1_set_cartesian_stiffness_and_gripper") }
  match sub_set_cartesian_stiffness_and_gripper.set_cartesian_stiffness_and_gripper(cmd_set_cartesian_stiffness_and_gripper) {
    None => abort("sub_ok_set_cartesian_stiffness_and_gripper")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_cartesian_stiffness_and_gripper")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_cartesian_stiffness_and_gripper") } else { match FlexivCartesianImpedanceCmd::decode(py) { None => abort("dec_set_cartesian_stiffness_and_gripper"); Some(dr) => if dr.gripper_op_code != cmd_set_cartesian_stiffness_and_gripper.gripper_op_code { abort("cmp_set_cartesian_stiffness_and_gripper") } } }
    }
  }
  if sub_set_cartesian_stiffness_and_gripper.next_seq != 2UL { abort("seq2_set_cartesian_stiffness_and_gripper") }
  let sub_decode_robot_states_and_digital_io = FlexivRobotStatesClient::new()
  let cmd_decode_robot_states_and_digital_io = FlexivRobotStatesTelemetry::sample()
  let bad_decode_robot_states_and_digital_io : FlexivRobotStatesTelemetry = { rdk_mode_code: 99, fault_state_bit: 0, joint_q_mrad: 398, ext_force_mn: 1250, digital_in_mask: 5 }
  if !cmd_decode_robot_states_and_digital_io.validate() || bad_decode_robot_states_and_digital_io.validate() { abort("val_decode_robot_states_and_digital_io") }
  match bad_decode_robot_states_and_digital_io.encode() { Some(_) => abort("enc_bad_decode_robot_states_and_digital_io"); None => () }
  match sub_decode_robot_states_and_digital_io.decode_robot_states_and_digital_io(bad_decode_robot_states_and_digital_io) { Some(_) => abort("sub_bad_decode_robot_states_and_digital_io"); None => () }
  if sub_decode_robot_states_and_digital_io.next_seq != 1UL { abort("seq1_decode_robot_states_and_digital_io") }
  match sub_decode_robot_states_and_digital_io.decode_robot_states_and_digital_io(cmd_decode_robot_states_and_digital_io) {
    None => abort("sub_ok_decode_robot_states_and_digital_io")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_robot_states_and_digital_io")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_robot_states_and_digital_io") } else { match FlexivRobotStatesTelemetry::decode(py) { None => abort("dec_decode_robot_states_and_digital_io"); Some(dr) => if dr.rdk_mode_code != cmd_decode_robot_states_and_digital_io.rdk_mode_code { abort("cmp_decode_robot_states_and_digital_io") } } }
    }
  }
  if sub_decode_robot_states_and_digital_io.next_seq != 2UL { abort("seq2_decode_robot_states_and_digital_io") }
  match (FlexivRtJointTorqueCmd::sample().encode(), FlexivRobotStatesTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (FlexivRtJointTorqueCmd::decode(pay0), FlexivRobotStatesTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("Gripper.getGripperStates") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("flexiv_rdk") { abort("ng") }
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
