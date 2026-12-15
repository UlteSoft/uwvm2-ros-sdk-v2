// Complete ubtech MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_confidence(data, len) != Some(1061158912UL) { abort("confidence") }
  if read_bits_confidence(data, len - 1) != None { abort("trunc") }
  if read_bits_pose_pose_position_z(data, len) != Some(4593671619917905920UL) { abort("pose_pose_position_z") }
  if read_bits_pose_pose_position_z(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 63, 64, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0]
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
  let sub_switch_walker_gait_mode = WalkerGaitLifecycleClient::new()
  let cmd_switch_walker_gait_mode = WalkerGaitModeCmd::sample()
  let bad_switch_walker_gait_mode : WalkerGaitModeCmd = { gait_mode_code: 77, servo_power_bit: 1, walk_step_hz_x10: 15, step_length_mm: 220, watchdog_ms: 100 }
  if !cmd_switch_walker_gait_mode.validate() || bad_switch_walker_gait_mode.validate() { abort("val_switch_walker_gait_mode") }
  match bad_switch_walker_gait_mode.encode() { Some(_) => abort("enc_bad_switch_walker_gait_mode"); None => () }
  match sub_switch_walker_gait_mode.switch_walker_gait_mode(bad_switch_walker_gait_mode) { Some(_) => abort("sub_bad_switch_walker_gait_mode"); None => () }
  if sub_switch_walker_gait_mode.next_seq != 1UL { abort("seq1_switch_walker_gait_mode") }
  match sub_switch_walker_gait_mode.switch_walker_gait_mode(cmd_switch_walker_gait_mode) {
    None => abort("sub_ok_switch_walker_gait_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_switch_walker_gait_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_switch_walker_gait_mode") } else { match WalkerGaitModeCmd::decode(py) { None => abort("dec_switch_walker_gait_mode"); Some(dr) => if dr.gait_mode_code != cmd_switch_walker_gait_mode.gait_mode_code { abort("cmp_switch_walker_gait_mode") } } }
    }
  }
  if sub_switch_walker_gait_mode.next_seq != 2UL { abort("seq2_switch_walker_gait_mode") }
  let sub_publish_limb_joint_target = WalkerLimbMotionClient::new()
  let cmd_publish_limb_joint_target = WalkerLimbJointCmd::sample()
  let bad_publish_limb_joint_target : WalkerLimbJointCmd = { limb_group_code: 16, joint_index: 6, pos_q_mrad: 480, vel_dq_mrad_s: 950, stiffness_permille: 750 }
  if !cmd_publish_limb_joint_target.validate() || bad_publish_limb_joint_target.validate() { abort("val_publish_limb_joint_target") }
  match bad_publish_limb_joint_target.encode() { Some(_) => abort("enc_bad_publish_limb_joint_target"); None => () }
  match sub_publish_limb_joint_target.publish_limb_joint_target(bad_publish_limb_joint_target) { Some(_) => abort("sub_bad_publish_limb_joint_target"); None => () }
  if sub_publish_limb_joint_target.next_seq != 1UL { abort("seq1_publish_limb_joint_target") }
  match sub_publish_limb_joint_target.publish_limb_joint_target(cmd_publish_limb_joint_target) {
    None => abort("sub_ok_publish_limb_joint_target")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_limb_joint_target")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_limb_joint_target") } else { match WalkerLimbJointCmd::decode(py) { None => abort("dec_publish_limb_joint_target"); Some(dr) => if dr.limb_group_code != cmd_publish_limb_joint_target.limb_group_code { abort("cmp_publish_limb_joint_target") } } }
    }
  }
  if sub_publish_limb_joint_target.next_seq != 2UL { abort("seq2_publish_limb_joint_target") }
  let sub_execute_grasp_candidate = WalkerHandGraspClient::new()
  let cmd_execute_grasp_candidate = WalkerHandGraspCmd::sample()
  let bad_execute_grasp_candidate : WalkerHandGraspCmd = { hand_side_code: 7, candidate_score_permille: 880, grasp_width_um: 48000, grasp_force_mn: 12000, object_class_id: 12 }
  if !cmd_execute_grasp_candidate.validate() || bad_execute_grasp_candidate.validate() { abort("val_execute_grasp_candidate") }
  match bad_execute_grasp_candidate.encode() { Some(_) => abort("enc_bad_execute_grasp_candidate"); None => () }
  match sub_execute_grasp_candidate.execute_grasp_candidate(bad_execute_grasp_candidate) { Some(_) => abort("sub_bad_execute_grasp_candidate"); None => () }
  if sub_execute_grasp_candidate.next_seq != 1UL { abort("seq1_execute_grasp_candidate") }
  match sub_execute_grasp_candidate.execute_grasp_candidate(cmd_execute_grasp_candidate) {
    None => abort("sub_ok_execute_grasp_candidate")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_execute_grasp_candidate")
      Some((sq, py)) => if sq != 1UL { abort("sq_execute_grasp_candidate") } else { match WalkerHandGraspCmd::decode(py) { None => abort("dec_execute_grasp_candidate"); Some(dr) => if dr.hand_side_code != cmd_execute_grasp_candidate.hand_side_code { abort("cmp_execute_grasp_candidate") } } }
    }
  }
  if sub_execute_grasp_candidate.next_seq != 2UL { abort("seq2_execute_grasp_candidate") }
  let sub_decode_walker_telemetry = WalkerHumanoidTelemetryClient::new()
  let cmd_decode_walker_telemetry = WalkerHumanoidTelemetry::sample()
  let bad_decode_walker_telemetry : WalkerHumanoidTelemetry = { gait_mode_code: 99, batt_soc_pct: 84, joint_q_mrad: 479, servo_temp_mc: 39500, grasp_contact_bit: 1 }
  if !cmd_decode_walker_telemetry.validate() || bad_decode_walker_telemetry.validate() { abort("val_decode_walker_telemetry") }
  match bad_decode_walker_telemetry.encode() { Some(_) => abort("enc_bad_decode_walker_telemetry"); None => () }
  match sub_decode_walker_telemetry.decode_walker_telemetry(bad_decode_walker_telemetry) { Some(_) => abort("sub_bad_decode_walker_telemetry"); None => () }
  if sub_decode_walker_telemetry.next_seq != 1UL { abort("seq1_decode_walker_telemetry") }
  match sub_decode_walker_telemetry.decode_walker_telemetry(cmd_decode_walker_telemetry) {
    None => abort("sub_ok_decode_walker_telemetry")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_walker_telemetry")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_walker_telemetry") } else { match WalkerHumanoidTelemetry::decode(py) { None => abort("dec_decode_walker_telemetry"); Some(dr) => if dr.gait_mode_code != cmd_decode_walker_telemetry.gait_mode_code { abort("cmp_decode_walker_telemetry") } } }
    }
  }
  if sub_decode_walker_telemetry.next_seq != 2UL { abort("seq2_decode_walker_telemetry") }
  match (WalkerLimbJointCmd::sample().encode(), WalkerHumanoidTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (WalkerLimbJointCmd::decode(pay0), WalkerHumanoidTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("WalkerSdk::Connect") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("grab_demo_msgs") { abort("ng") }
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
