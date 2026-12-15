// Complete leju MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_voltage(data, len) != Some(48750UL) { abort("voltage") }
  if read_bits_voltage(data, len - 1) != None { abort("trunc") }
  if read_bits_current(data, len) != Some(4294965196UL) { abort("current") }
  if read_bits_current(data, len - 1) != None { abort("trunc") }
  if read_bits_percentage(data, len) != Some(65UL) { abort("percentage") }
  if read_bits_percentage(data, len - 1) != None { abort("trunc") }
  if read_bits_temperatures(data, len, 1) != Some(65533UL) { abort("temperatures") }
  if read_bits_temperatures(data, len - 1, 1) != None { abort("trunc") }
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
  let sub_change_gait_phase_and_arm_mode = KuavoPhaseLifecycleClient::new()
  let cmd_change_gait_phase_and_arm_mode = KuavoPhaseModeCmd::sample()
  let bad_change_gait_phase_and_arm_mode : KuavoPhaseModeCmd = { gait_phase_code: 77, arm_ctrl_mode: 2, chassis_enable_bit: 1, calib_zero_bit: 0, watchdog_ms: 100 }
  if !cmd_change_gait_phase_and_arm_mode.validate() || bad_change_gait_phase_and_arm_mode.validate() { abort("val_change_gait_phase_and_arm_mode") }
  match bad_change_gait_phase_and_arm_mode.encode() { Some(_) => abort("enc_bad_change_gait_phase_and_arm_mode"); None => () }
  match sub_change_gait_phase_and_arm_mode.change_gait_phase_and_arm_mode(bad_change_gait_phase_and_arm_mode) { Some(_) => abort("sub_bad_change_gait_phase_and_arm_mode"); None => () }
  if sub_change_gait_phase_and_arm_mode.next_seq != 1UL { abort("seq1_change_gait_phase_and_arm_mode") }
  match sub_change_gait_phase_and_arm_mode.change_gait_phase_and_arm_mode(cmd_change_gait_phase_and_arm_mode) {
    None => abort("sub_ok_change_gait_phase_and_arm_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_change_gait_phase_and_arm_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_change_gait_phase_and_arm_mode") } else { match KuavoPhaseModeCmd::decode(py) { None => abort("dec_change_gait_phase_and_arm_mode"); Some(dr) => if dr.gait_phase_code != cmd_change_gait_phase_and_arm_mode.gait_phase_code { abort("cmp_change_gait_phase_and_arm_mode") } } }
    }
  }
  if sub_change_gait_phase_and_arm_mode.next_seq != 2UL { abort("seq2_change_gait_phase_and_arm_mode") }
  let sub_publish_whole_body_cmd = KuavoWholeBodyMotionClient::new()
  let cmd_publish_whole_body_cmd = KuavoWholeBodyJointCmd::sample()
  let bad_publish_whole_body_cmd : KuavoWholeBodyJointCmd = { joint_slot_idx: 64, q_des_mrad: 320, dq_des_mrad_s: 600, cmd_vx_mm_s: 450, cmd_wz_mrad_s: 0 }
  if !cmd_publish_whole_body_cmd.validate() || bad_publish_whole_body_cmd.validate() { abort("val_publish_whole_body_cmd") }
  match bad_publish_whole_body_cmd.encode() { Some(_) => abort("enc_bad_publish_whole_body_cmd"); None => () }
  match sub_publish_whole_body_cmd.publish_whole_body_cmd(bad_publish_whole_body_cmd) { Some(_) => abort("sub_bad_publish_whole_body_cmd"); None => () }
  if sub_publish_whole_body_cmd.next_seq != 1UL { abort("seq1_publish_whole_body_cmd") }
  match sub_publish_whole_body_cmd.publish_whole_body_cmd(cmd_publish_whole_body_cmd) {
    None => abort("sub_ok_publish_whole_body_cmd")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_whole_body_cmd")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_whole_body_cmd") } else { match KuavoWholeBodyJointCmd::decode(py) { None => abort("dec_publish_whole_body_cmd"); Some(dr) => if dr.joint_slot_idx != cmd_publish_whole_body_cmd.joint_slot_idx { abort("cmp_publish_whole_body_cmd") } } }
    }
  }
  if sub_publish_whole_body_cmd.next_seq != 2UL { abort("seq2_publish_whole_body_cmd") }
  let sub_control_dex_hand_and_head = KuavoDexHandHeadClient::new()
  let cmd_control_dex_hand_and_head = KuavoDexHandHeadCmd::sample()
  let bad_control_dex_hand_and_head : KuavoDexHandHeadCmd = { hand_side_code: 6, finger_mask: 31, grasp_permille: 700, head_yaw_mrad: 100, head_pitch_mrad: -150 }
  if !cmd_control_dex_hand_and_head.validate() || bad_control_dex_hand_and_head.validate() { abort("val_control_dex_hand_and_head") }
  match bad_control_dex_hand_and_head.encode() { Some(_) => abort("enc_bad_control_dex_hand_and_head"); None => () }
  match sub_control_dex_hand_and_head.control_dex_hand_and_head(bad_control_dex_hand_and_head) { Some(_) => abort("sub_bad_control_dex_hand_and_head"); None => () }
  if sub_control_dex_hand_and_head.next_seq != 1UL { abort("seq1_control_dex_hand_and_head") }
  match sub_control_dex_hand_and_head.control_dex_hand_and_head(cmd_control_dex_hand_and_head) {
    None => abort("sub_ok_control_dex_hand_and_head")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_control_dex_hand_and_head")
      Some((sq, py)) => if sq != 1UL { abort("sq_control_dex_hand_and_head") } else { match KuavoDexHandHeadCmd::decode(py) { None => abort("dec_control_dex_hand_and_head"); Some(dr) => if dr.hand_side_code != cmd_control_dex_hand_and_head.hand_side_code { abort("cmp_control_dex_hand_and_head") } } }
    }
  }
  if sub_control_dex_hand_and_head.next_seq != 2UL { abort("seq2_control_dex_hand_and_head") }
  let sub_read_battery_and_sensors = KuavoHumanoidTelemetryClient::new()
  let cmd_read_battery_and_sensors = KuavoHumanoidTelemetry::sample()
  let bad_read_battery_and_sensors : KuavoHumanoidTelemetry = { gait_phase_code: 99, pack_voltage_mv: 51200, batt_soc_pct: 86, joint_q_mrad: 318, temp_max_mc: 38500 }
  if !cmd_read_battery_and_sensors.validate() || bad_read_battery_and_sensors.validate() { abort("val_read_battery_and_sensors") }
  match bad_read_battery_and_sensors.encode() { Some(_) => abort("enc_bad_read_battery_and_sensors"); None => () }
  match sub_read_battery_and_sensors.read_battery_and_sensors(bad_read_battery_and_sensors) { Some(_) => abort("sub_bad_read_battery_and_sensors"); None => () }
  if sub_read_battery_and_sensors.next_seq != 1UL { abort("seq1_read_battery_and_sensors") }
  match sub_read_battery_and_sensors.read_battery_and_sensors(cmd_read_battery_and_sensors) {
    None => abort("sub_ok_read_battery_and_sensors")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_read_battery_and_sensors")
      Some((sq, py)) => if sq != 1UL { abort("sq_read_battery_and_sensors") } else { match KuavoHumanoidTelemetry::decode(py) { None => abort("dec_read_battery_and_sensors"); Some(dr) => if dr.gait_phase_code != cmd_read_battery_and_sensors.gait_phase_code { abort("cmp_read_battery_and_sensors") } } }
    }
  }
  if sub_read_battery_and_sensors.next_seq != 2UL { abort("seq2_read_battery_and_sensors") }
  match (KuavoWholeBodyJointCmd::sample().encode(), KuavoHumanoidTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (KuavoWholeBodyJointCmd::decode(pay0), KuavoHumanoidTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("KuavoRobot::init") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("kuavo_msgs") { abort("ng") }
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
