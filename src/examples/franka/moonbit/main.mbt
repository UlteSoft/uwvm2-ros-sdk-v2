// Complete franka MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_position(data, len, 1) != Some(13830554455654793216UL) { abort("position") }
  if read_bits_position(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_desired_position(data, len, 1) != Some(4607182418800017408UL) { abort("desired_position") }
  if read_bits_desired_position(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_commanded_position(data, len, 1) != Some(13830554455654793216UL) { abort("commanded_position") }
  if read_bits_commanded_position(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_commanded_velocity(data, len, 1) != Some(13812540057145311232UL) { abort("commanded_velocity") }
  if read_bits_commanded_velocity(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_commanded_acceleration(data, len, 1) != Some(13821547256400052224UL) { abort("commanded_acceleration") }
  if read_bits_commanded_acceleration(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0]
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
  let sub_recover_and_set_collision = FrankaModeRecoveryClient::new()
  let cmd_recover_and_set_collision = FrankaModeCmd::sample()
  let bad_recover_and_set_collision : FrankaModeCmd = { robot_mode_req: 99, controller_mode: 0, error_recovery_flag: 1, rt_enforce_flag: 1, collision_torque_mnm: 20000 }
  if !cmd_recover_and_set_collision.validate() || bad_recover_and_set_collision.validate() { abort("val_recover_and_set_collision") }
  match bad_recover_and_set_collision.encode() { Some(_) => abort("enc_bad_recover_and_set_collision"); None => () }
  match sub_recover_and_set_collision.recover_and_set_collision(bad_recover_and_set_collision) { Some(_) => abort("sub_bad_recover_and_set_collision"); None => () }
  if sub_recover_and_set_collision.next_seq != 1UL { abort("seq1_recover_and_set_collision") }
  match sub_recover_and_set_collision.recover_and_set_collision(cmd_recover_and_set_collision) {
    None => abort("sub_ok_recover_and_set_collision")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_recover_and_set_collision")
      Some((sq, py)) => if sq != 1UL { abort("sq_recover_and_set_collision") } else { match FrankaModeCmd::decode(py) { None => abort("dec_recover_and_set_collision"); Some(dr) => if dr.robot_mode_req != cmd_recover_and_set_collision.robot_mode_req { abort("cmp_recover_and_set_collision") } } }
    }
  }
  if sub_recover_and_set_collision.next_seq != 2UL { abort("seq2_recover_and_set_collision") }
  let sub_send_rt_joint_command = FrankaArmMotionClient::new()
  let cmd_send_rt_joint_command = FrankaJointMotionCmd::sample()
  let bad_send_rt_joint_command : FrankaJointMotionCmd = { motion_type_code: 25, joint_index: 2, pos_q_mrad: 450, vel_dq_mrad_s: 600, torque_tau_mnm: 12000 }
  if !cmd_send_rt_joint_command.validate() || bad_send_rt_joint_command.validate() { abort("val_send_rt_joint_command") }
  match bad_send_rt_joint_command.encode() { Some(_) => abort("enc_bad_send_rt_joint_command"); None => () }
  match sub_send_rt_joint_command.send_rt_joint_command(bad_send_rt_joint_command) { Some(_) => abort("sub_bad_send_rt_joint_command"); None => () }
  if sub_send_rt_joint_command.next_seq != 1UL { abort("seq1_send_rt_joint_command") }
  match sub_send_rt_joint_command.send_rt_joint_command(cmd_send_rt_joint_command) {
    None => abort("sub_ok_send_rt_joint_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_rt_joint_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_rt_joint_command") } else { match FrankaJointMotionCmd::decode(py) { None => abort("dec_send_rt_joint_command"); Some(dr) => if dr.motion_type_code != cmd_send_rt_joint_command.motion_type_code { abort("cmp_send_rt_joint_command") } } }
    }
  }
  if sub_send_rt_joint_command.next_seq != 2UL { abort("seq2_send_rt_joint_command") }
  let sub_execute_grasp_action = FrankaGripperClient::new()
  let cmd_execute_grasp_action = FrankaGripperGraspCmd::sample()
  let bad_execute_grasp_action : FrankaGripperGraspCmd = { gripper_op_code: 16, target_width_um: 40000, speed_um_s: 35000, grasp_force_mn: 25000, eps_outer_um: 2000 }
  if !cmd_execute_grasp_action.validate() || bad_execute_grasp_action.validate() { abort("val_execute_grasp_action") }
  match bad_execute_grasp_action.encode() { Some(_) => abort("enc_bad_execute_grasp_action"); None => () }
  match sub_execute_grasp_action.execute_grasp_action(bad_execute_grasp_action) { Some(_) => abort("sub_bad_execute_grasp_action"); None => () }
  if sub_execute_grasp_action.next_seq != 1UL { abort("seq1_execute_grasp_action") }
  match sub_execute_grasp_action.execute_grasp_action(cmd_execute_grasp_action) {
    None => abort("sub_ok_execute_grasp_action")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_execute_grasp_action")
      Some((sq, py)) => if sq != 1UL { abort("sq_execute_grasp_action") } else { match FrankaGripperGraspCmd::decode(py) { None => abort("dec_execute_grasp_action"); Some(dr) => if dr.gripper_op_code != cmd_execute_grasp_action.gripper_op_code { abort("cmp_execute_grasp_action") } } }
    }
  }
  if sub_execute_grasp_action.next_seq != 2UL { abort("seq2_execute_grasp_action") }
  let sub_decode_robot_state_and_elbow = FrankaModelTelemetryClient::new()
  let cmd_decode_robot_state_and_elbow = FrankaModelTelemetry::sample()
  let bad_decode_robot_state_and_elbow : FrankaModelTelemetry = { robot_mode_state: 99, control_rate_pct: 99, meas_q_mrad: 448, ext_tau_mnm: 850, contact_flag_mask: 0 }
  if !cmd_decode_robot_state_and_elbow.validate() || bad_decode_robot_state_and_elbow.validate() { abort("val_decode_robot_state_and_elbow") }
  match bad_decode_robot_state_and_elbow.encode() { Some(_) => abort("enc_bad_decode_robot_state_and_elbow"); None => () }
  match sub_decode_robot_state_and_elbow.decode_robot_state_and_elbow(bad_decode_robot_state_and_elbow) { Some(_) => abort("sub_bad_decode_robot_state_and_elbow"); None => () }
  if sub_decode_robot_state_and_elbow.next_seq != 1UL { abort("seq1_decode_robot_state_and_elbow") }
  match sub_decode_robot_state_and_elbow.decode_robot_state_and_elbow(cmd_decode_robot_state_and_elbow) {
    None => abort("sub_ok_decode_robot_state_and_elbow")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_robot_state_and_elbow")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_robot_state_and_elbow") } else { match FrankaModelTelemetry::decode(py) { None => abort("dec_decode_robot_state_and_elbow"); Some(dr) => if dr.robot_mode_state != cmd_decode_robot_state_and_elbow.robot_mode_state { abort("cmp_decode_robot_state_and_elbow") } } }
    }
  }
  if sub_decode_robot_state_and_elbow.next_seq != 2UL { abort("seq2_decode_robot_state_and_elbow") }
  match (FrankaJointMotionCmd::sample().encode(), FrankaModelTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (FrankaJointMotionCmd::decode(pay0), FrankaModelTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("franka::Torques::Torques") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("franka::ControllerMode") { abort("ng") }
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
