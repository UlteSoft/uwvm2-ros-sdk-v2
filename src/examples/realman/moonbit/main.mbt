// Complete realman MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_joint_error(data, len, 1) != Some(258UL) { abort("joint_error") }
  if read_bits_joint_error(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_dof(data, len) != Some(2UL) { abort("dof") }
  if read_bits_dof(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 2, 2]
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
  let sub_set_arm_power_and_collision = RealmanArmStateClient::new()
  let cmd_set_arm_power_and_collision = RealmanArmEnableCmd::sample()
  let bad_set_arm_power_and_collision : RealmanArmEnableCmd = { arm_enable_bit: 8, clear_err_bit: 1, collision_stage: 3, work_frame_idx: 0, tool_frame_idx: 1 }
  if !cmd_set_arm_power_and_collision.validate() || bad_set_arm_power_and_collision.validate() { abort("val_set_arm_power_and_collision") }
  match bad_set_arm_power_and_collision.encode() { Some(_) => abort("enc_bad_set_arm_power_and_collision"); None => () }
  match sub_set_arm_power_and_collision.set_arm_power_and_collision(bad_set_arm_power_and_collision) { Some(_) => abort("sub_bad_set_arm_power_and_collision"); None => () }
  if sub_set_arm_power_and_collision.next_seq != 1UL { abort("seq1_set_arm_power_and_collision") }
  match sub_set_arm_power_and_collision.set_arm_power_and_collision(cmd_set_arm_power_and_collision) {
    None => abort("sub_ok_set_arm_power_and_collision")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_arm_power_and_collision")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_arm_power_and_collision") } else { match RealmanArmEnableCmd::decode(py) { None => abort("dec_set_arm_power_and_collision"); Some(dr) => if dr.arm_enable_bit != cmd_set_arm_power_and_collision.arm_enable_bit { abort("cmp_set_arm_power_and_collision") } } }
    }
  }
  if sub_set_arm_power_and_collision.next_seq != 2UL { abort("seq2_set_arm_power_and_collision") }
  let sub_send_movej_canfd = RealmanCanfdMoveClient::new()
  let cmd_send_movej_canfd = RealmanMoveJServoCmd::sample()
  let bad_send_movej_canfd : RealmanMoveJServoCmd = { cmd_kind_code: 18, joint_idx: 2, angle_mdeg: 45000, speed_pct: 40, follow_flag_bit: 1 }
  if !cmd_send_movej_canfd.validate() || bad_send_movej_canfd.validate() { abort("val_send_movej_canfd") }
  match bad_send_movej_canfd.encode() { Some(_) => abort("enc_bad_send_movej_canfd"); None => () }
  match sub_send_movej_canfd.send_movej_canfd(bad_send_movej_canfd) { Some(_) => abort("sub_bad_send_movej_canfd"); None => () }
  if sub_send_movej_canfd.next_seq != 1UL { abort("seq1_send_movej_canfd") }
  match sub_send_movej_canfd.send_movej_canfd(cmd_send_movej_canfd) {
    None => abort("sub_ok_send_movej_canfd")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_movej_canfd")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_movej_canfd") } else { match RealmanMoveJServoCmd::decode(py) { None => abort("dec_send_movej_canfd"); Some(dr) => if dr.cmd_kind_code != cmd_send_movej_canfd.cmd_kind_code { abort("cmp_send_movej_canfd") } } }
    }
  }
  if sub_send_movej_canfd.next_seq != 2UL { abort("seq2_send_movej_canfd") }
  let sub_pick_gripper_and_zero_force = RealmanForceGripperClient::new()
  let cmd_pick_gripper_and_zero_force = RealmanForceGripperCmd::sample()
  let bad_pick_gripper_and_zero_force : RealmanForceGripperCmd = { effector_op_code: 15, gripper_speed_u16: 500, gripper_force_u16: 350, force_zero_bit: 1, hand_posture_idx: 2 }
  if !cmd_pick_gripper_and_zero_force.validate() || bad_pick_gripper_and_zero_force.validate() { abort("val_pick_gripper_and_zero_force") }
  match bad_pick_gripper_and_zero_force.encode() { Some(_) => abort("enc_bad_pick_gripper_and_zero_force"); None => () }
  match sub_pick_gripper_and_zero_force.pick_gripper_and_zero_force(bad_pick_gripper_and_zero_force) { Some(_) => abort("sub_bad_pick_gripper_and_zero_force"); None => () }
  if sub_pick_gripper_and_zero_force.next_seq != 1UL { abort("seq1_pick_gripper_and_zero_force") }
  match sub_pick_gripper_and_zero_force.pick_gripper_and_zero_force(cmd_pick_gripper_and_zero_force) {
    None => abort("sub_ok_pick_gripper_and_zero_force")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_pick_gripper_and_zero_force")
      Some((sq, py)) => if sq != 1UL { abort("sq_pick_gripper_and_zero_force") } else { match RealmanForceGripperCmd::decode(py) { None => abort("dec_pick_gripper_and_zero_force"); Some(dr) => if dr.effector_op_code != cmd_pick_gripper_and_zero_force.effector_op_code { abort("cmp_pick_gripper_and_zero_force") } } }
    }
  }
  if sub_pick_gripper_and_zero_force.next_seq != 2UL { abort("seq2_pick_gripper_and_zero_force") }
  let sub_decode_joint_error_and_state = RealmanRealtimeTelemetryClient::new()
  let cmd_decode_joint_error_and_state = RealmanArmTelemetry::sample()
  let bad_decode_joint_error_and_state : RealmanArmTelemetry = { arm_err_code: 99999, joint_err_mask: 0, meas_angle_mdeg: 44990, joint_current_ma: 1600, force_fz_mn: 2400 }
  if !cmd_decode_joint_error_and_state.validate() || bad_decode_joint_error_and_state.validate() { abort("val_decode_joint_error_and_state") }
  match bad_decode_joint_error_and_state.encode() { Some(_) => abort("enc_bad_decode_joint_error_and_state"); None => () }
  match sub_decode_joint_error_and_state.decode_joint_error_and_state(bad_decode_joint_error_and_state) { Some(_) => abort("sub_bad_decode_joint_error_and_state"); None => () }
  if sub_decode_joint_error_and_state.next_seq != 1UL { abort("seq1_decode_joint_error_and_state") }
  match sub_decode_joint_error_and_state.decode_joint_error_and_state(cmd_decode_joint_error_and_state) {
    None => abort("sub_ok_decode_joint_error_and_state")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_joint_error_and_state")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_joint_error_and_state") } else { match RealmanArmTelemetry::decode(py) { None => abort("dec_decode_joint_error_and_state"); Some(dr) => if dr.arm_err_code != cmd_decode_joint_error_and_state.arm_err_code { abort("cmp_decode_joint_error_and_state") } } }
    }
  }
  if sub_decode_joint_error_and_state.next_seq != 2UL { abort("seq2_decode_joint_error_and_state") }
  match (RealmanMoveJServoCmd::sample().encode(), RealmanArmTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (RealmanMoveJServoCmd::decode(pay0), RealmanArmTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("RM_Arm::rm_create_robot_arm") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("rm_ros_interfaces") { abort("ng") }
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
