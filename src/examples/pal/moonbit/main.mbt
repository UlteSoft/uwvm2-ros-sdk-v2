// Complete pal MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_charge_state(data, len) != Some(3UL) { abort("charge_state") }
  if read_bits_charge_state(data, len - 1) != None { abort("trunc") }
  if read_bits_battery_percentage(data, len) != Some(1116143616UL) { abort("battery_percentage") }
  if read_bits_battery_percentage(data, len - 1) != None { abort("trunc") }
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
  let sub_execute_play_motion_preset = PalMotionManagerClient::new()
  let cmd_execute_play_motion_preset = PalPlayMotionModeCmd::sample()
  let bad_execute_play_motion_preset : PalPlayMotionModeCmd = { motion_preset_code: 99, skip_planning_bit: 0, controller_slot_idx: 1, activate_ctrl_bit: 1, watchdog_ms: 250 }
  if !cmd_execute_play_motion_preset.validate() || bad_execute_play_motion_preset.validate() { abort("val_execute_play_motion_preset") }
  match bad_execute_play_motion_preset.encode() { Some(_) => abort("enc_bad_execute_play_motion_preset"); None => () }
  match sub_execute_play_motion_preset.execute_play_motion_preset(bad_execute_play_motion_preset) { Some(_) => abort("sub_bad_execute_play_motion_preset"); None => () }
  if sub_execute_play_motion_preset.next_seq != 1UL { abort("seq1_execute_play_motion_preset") }
  match sub_execute_play_motion_preset.execute_play_motion_preset(cmd_execute_play_motion_preset) {
    None => abort("sub_ok_execute_play_motion_preset")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_execute_play_motion_preset")
      Some((sq, py)) => if sq != 1UL { abort("sq_execute_play_motion_preset") } else { match PalPlayMotionModeCmd::decode(py) { None => abort("dec_execute_play_motion_preset"); Some(dr) => if dr.motion_preset_code != cmd_execute_play_motion_preset.motion_preset_code { abort("cmp_execute_play_motion_preset") } } }
    }
  }
  if sub_execute_play_motion_preset.next_seq != 2UL { abort("seq2_execute_play_motion_preset") }
  let sub_send_torso_and_arm_goal = PalWholeBodyTrajClient::new()
  let cmd_send_torso_and_arm_goal = PalWholeBodyJointCmd::sample()
  let bad_send_torso_and_arm_goal : PalWholeBodyJointCmd = { group_idx: 12, joint_idx: 3, torso_lift_mm: 200, arm_q_mrad: 650, base_vx_mm_s: 300 }
  if !cmd_send_torso_and_arm_goal.validate() || bad_send_torso_and_arm_goal.validate() { abort("val_send_torso_and_arm_goal") }
  match bad_send_torso_and_arm_goal.encode() { Some(_) => abort("enc_bad_send_torso_and_arm_goal"); None => () }
  match sub_send_torso_and_arm_goal.send_torso_and_arm_goal(bad_send_torso_and_arm_goal) { Some(_) => abort("sub_bad_send_torso_and_arm_goal"); None => () }
  if sub_send_torso_and_arm_goal.next_seq != 1UL { abort("seq1_send_torso_and_arm_goal") }
  match sub_send_torso_and_arm_goal.send_torso_and_arm_goal(cmd_send_torso_and_arm_goal) {
    None => abort("sub_ok_send_torso_and_arm_goal")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_torso_and_arm_goal")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_torso_and_arm_goal") } else { match PalWholeBodyJointCmd::decode(py) { None => abort("dec_send_torso_and_arm_goal"); Some(dr) => if dr.group_idx != cmd_send_torso_and_arm_goal.group_idx { abort("cmp_send_torso_and_arm_goal") } } }
    }
  }
  if sub_send_torso_and_arm_goal.next_seq != 2UL { abort("seq2_send_torso_and_arm_goal") }
  let sub_command_gripper_and_tts = PalGripperTtsClient::new()
  let cmd_command_gripper_and_tts = PalGripperSpeechCmd::sample()
  let bad_command_gripper_and_tts : PalGripperSpeechCmd = { gripper_op_code: 19, finger_gap_um: 45000, effort_mn: 18000, tts_phrase_id: 12, head_tilt_mrad: -200 }
  if !cmd_command_gripper_and_tts.validate() || bad_command_gripper_and_tts.validate() { abort("val_command_gripper_and_tts") }
  match bad_command_gripper_and_tts.encode() { Some(_) => abort("enc_bad_command_gripper_and_tts"); None => () }
  match sub_command_gripper_and_tts.command_gripper_and_tts(bad_command_gripper_and_tts) { Some(_) => abort("sub_bad_command_gripper_and_tts"); None => () }
  if sub_command_gripper_and_tts.next_seq != 1UL { abort("seq1_command_gripper_and_tts") }
  match sub_command_gripper_and_tts.command_gripper_and_tts(cmd_command_gripper_and_tts) {
    None => abort("sub_ok_command_gripper_and_tts")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_command_gripper_and_tts")
      Some((sq, py)) => if sq != 1UL { abort("sq_command_gripper_and_tts") } else { match PalGripperSpeechCmd::decode(py) { None => abort("dec_command_gripper_and_tts"); Some(dr) => if dr.gripper_op_code != cmd_command_gripper_and_tts.gripper_op_code { abort("cmp_command_gripper_and_tts") } } }
    }
  }
  if sub_command_gripper_and_tts.next_seq != 2UL { abort("seq2_command_gripper_and_tts") }
  let sub_read_battery_and_diagnostics = PalDiagnosticsClient::new()
  let cmd_read_battery_and_diagnostics = PalControllerTelemetry::sample()
  let bad_read_battery_and_diagnostics : PalControllerTelemetry = { charge_level_code: 88, batt_voltage_mv: 25200, torso_meas_mm: 199, arm_meas_mrad: 648, estop_active_bit: 0 }
  if !cmd_read_battery_and_diagnostics.validate() || bad_read_battery_and_diagnostics.validate() { abort("val_read_battery_and_diagnostics") }
  match bad_read_battery_and_diagnostics.encode() { Some(_) => abort("enc_bad_read_battery_and_diagnostics"); None => () }
  match sub_read_battery_and_diagnostics.read_battery_and_diagnostics(bad_read_battery_and_diagnostics) { Some(_) => abort("sub_bad_read_battery_and_diagnostics"); None => () }
  if sub_read_battery_and_diagnostics.next_seq != 1UL { abort("seq1_read_battery_and_diagnostics") }
  match sub_read_battery_and_diagnostics.read_battery_and_diagnostics(cmd_read_battery_and_diagnostics) {
    None => abort("sub_ok_read_battery_and_diagnostics")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_read_battery_and_diagnostics")
      Some((sq, py)) => if sq != 1UL { abort("sq_read_battery_and_diagnostics") } else { match PalControllerTelemetry::decode(py) { None => abort("dec_read_battery_and_diagnostics"); Some(dr) => if dr.charge_level_code != cmd_read_battery_and_diagnostics.charge_level_code { abort("cmp_read_battery_and_diagnostics") } } }
    }
  }
  if sub_read_battery_and_diagnostics.next_seq != 2UL { abort("seq2_read_battery_and_diagnostics") }
  match (PalWholeBodyJointCmd::sample().encode(), PalControllerTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (PalWholeBodyJointCmd::decode(pay0), PalControllerTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("PlayMotionClient::sendGoal") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("pal_device_msgs") { abort("ng") }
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
