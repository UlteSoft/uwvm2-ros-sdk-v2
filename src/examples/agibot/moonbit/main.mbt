// Complete agibot MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_position(data, len) != Some(4602678819172646912UL) { abort("position") }
  if read_bits_position(data, len - 1) != None { abort("trunc") }
  if read_bits_velocity(data, len) != Some(13821547256400052224UL) { abort("velocity") }
  if read_bits_velocity(data, len - 1) != None { abort("trunc") }
  if read_bits_effort(data, len) != Some(4610560118520545280UL) { abort("effort") }
  if read_bits_effort(data, len - 1) != None { abort("trunc") }
  if read_bits_error_code(data, len) != Some(257UL) { abort("error_code") }
  if read_bits_error_code(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1]
  check(be, be.length())
  let env = driver_encode_command(42UL, [0x11, 0x22, 0x33, 0x44])
  match driver_decode_feedback(env) {
    None => abort("env")
    Some((seq, payload)) => if seq != 42UL || payload != [0x11, 0x22, 0x33, 0x44] { abort("fb") }
  }
  if client_version() != default_version { abort("ver") }
  if client_profile() != 0U { abort("prof") }
  if !verify_robot_client() { abort("robot") }
  if !verify_agp() || !verify_parity() { abort("parity") }
  if domain_dof_query().to_int() != domain_dof || domain_hz_query().to_int() != domain_control_hz { abort("dom_meta") }
  let sub_transition_mc_action = AimdkLifecycleClient::new()
  let cmd_transition_mc_action = AimdkLifecycleCmd::sample()
  let bad_transition_mc_action : AimdkLifecycleCmd = { action_mode_code: 99, power_domain_idx: 1, enable_motion_bit: 1, head_follow_bit: 1, watchdog_ms: 100 }
  if !cmd_transition_mc_action.validate() || bad_transition_mc_action.validate() { abort("val_transition_mc_action") }
  match bad_transition_mc_action.encode() { Some(_) => abort("enc_bad_transition_mc_action"); None => () }
  match sub_transition_mc_action.transition_mc_action(bad_transition_mc_action) { Some(_) => abort("sub_bad_transition_mc_action"); None => () }
  if sub_transition_mc_action.next_seq != 1UL { abort("seq1_transition_mc_action") }
  match sub_transition_mc_action.transition_mc_action(cmd_transition_mc_action) {
    None => abort("sub_ok_transition_mc_action")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_transition_mc_action")
      Some((sq, py)) => if sq != 1UL { abort("sq_transition_mc_action") } else { match AimdkLifecycleCmd::decode(py) { None => abort("dec_transition_mc_action"); Some(dr) => if dr.action_mode_code != cmd_transition_mc_action.action_mode_code { abort("cmp_transition_mc_action") } } }
    }
  }
  if sub_transition_mc_action.next_seq != 2UL { abort("seq2_transition_mc_action") }
  let sub_publish_whole_body_joints = AimdkWholeBodyMotionClient::new()
  let cmd_publish_whole_body_joints = AimdkWholeBodyJointCmd::sample()
  let bad_publish_whole_body_joints : AimdkWholeBodyJointCmd = { limb_group_idx: 20, joint_slot_idx: 6, pos_target_mrad: 520, vel_limit_mrad_s: 1200, effort_limit_mnm: 22000 }
  if !cmd_publish_whole_body_joints.validate() || bad_publish_whole_body_joints.validate() { abort("val_publish_whole_body_joints") }
  match bad_publish_whole_body_joints.encode() { Some(_) => abort("enc_bad_publish_whole_body_joints"); None => () }
  match sub_publish_whole_body_joints.publish_whole_body_joints(bad_publish_whole_body_joints) { Some(_) => abort("sub_bad_publish_whole_body_joints"); None => () }
  if sub_publish_whole_body_joints.next_seq != 1UL { abort("seq1_publish_whole_body_joints") }
  match sub_publish_whole_body_joints.publish_whole_body_joints(cmd_publish_whole_body_joints) {
    None => abort("sub_ok_publish_whole_body_joints")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_whole_body_joints")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_whole_body_joints") } else { match AimdkWholeBodyJointCmd::decode(py) { None => abort("dec_publish_whole_body_joints"); Some(dr) => if dr.limb_group_idx != cmd_publish_whole_body_joints.limb_group_idx { abort("cmp_publish_whole_body_joints") } } }
    }
  }
  if sub_publish_whole_body_joints.next_seq != 2UL { abort("seq2_publish_whole_body_joints") }
  let sub_set_dex_hand_grasp = AimdkDexHandEffectorClient::new()
  let cmd_set_dex_hand_grasp = AimdkDexHandCmd::sample()
  let bad_set_dex_hand_grasp : AimdkDexHandCmd = { hand_side_code: 7, finger_mask: 31, closure_permille: 680, speed_permille: 450, tactile_cap_mn: 8000 }
  if !cmd_set_dex_hand_grasp.validate() || bad_set_dex_hand_grasp.validate() { abort("val_set_dex_hand_grasp") }
  match bad_set_dex_hand_grasp.encode() { Some(_) => abort("enc_bad_set_dex_hand_grasp"); None => () }
  match sub_set_dex_hand_grasp.set_dex_hand_grasp(bad_set_dex_hand_grasp) { Some(_) => abort("sub_bad_set_dex_hand_grasp"); None => () }
  if sub_set_dex_hand_grasp.next_seq != 1UL { abort("seq1_set_dex_hand_grasp") }
  match sub_set_dex_hand_grasp.set_dex_hand_grasp(cmd_set_dex_hand_grasp) {
    None => abort("sub_ok_set_dex_hand_grasp")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_dex_hand_grasp")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_dex_hand_grasp") } else { match AimdkDexHandCmd::decode(py) { None => abort("dec_set_dex_hand_grasp"); Some(dr) => if dr.hand_side_code != cmd_set_dex_hand_grasp.hand_side_code { abort("cmp_set_dex_hand_grasp") } } }
    }
  }
  if sub_set_dex_hand_grasp.next_seq != 2UL { abort("seq2_set_dex_hand_grasp") }
  let sub_decode_system_telemetry = AimdkSystemTelemetryClient::new()
  let cmd_decode_system_telemetry = AimdkSystemTelemetry::sample()
  let bad_decode_system_telemetry : AimdkSystemTelemetry = { system_state_code: 77, active_dof_cnt: 32, pack_voltage_mv: 48200, joint_pos_mrad: 515, safety_fault_mask: 0 }
  if !cmd_decode_system_telemetry.validate() || bad_decode_system_telemetry.validate() { abort("val_decode_system_telemetry") }
  match bad_decode_system_telemetry.encode() { Some(_) => abort("enc_bad_decode_system_telemetry"); None => () }
  match sub_decode_system_telemetry.decode_system_telemetry(bad_decode_system_telemetry) { Some(_) => abort("sub_bad_decode_system_telemetry"); None => () }
  if sub_decode_system_telemetry.next_seq != 1UL { abort("seq1_decode_system_telemetry") }
  match sub_decode_system_telemetry.decode_system_telemetry(cmd_decode_system_telemetry) {
    None => abort("sub_ok_decode_system_telemetry")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_system_telemetry")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_system_telemetry") } else { match AimdkSystemTelemetry::decode(py) { None => abort("dec_decode_system_telemetry"); Some(dr) => if dr.system_state_code != cmd_decode_system_telemetry.system_state_code { abort("cmp_decode_system_telemetry") } } }
    }
  }
  if sub_decode_system_telemetry.next_seq != 2UL { abort("seq2_decode_system_telemetry") }
  match (AimdkWholeBodyJointCmd::sample().encode(), AimdkSystemTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (AimdkWholeBodyJointCmd::decode(pay0), AimdkSystemTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("AimdkClient::GetMcAction") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("aimdk_msgs") { abort("ng") }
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
