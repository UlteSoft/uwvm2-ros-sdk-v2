// Complete hello_robot MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_ax(data, len) != Some(1056964608UL) { abort("ax") }
  if read_bits_ax(data, len - 1) != None { abort("trunc") }
  if read_bits_az(data, len) != Some(1092091904UL) { abort("az") }
  if read_bits_az(data, len - 1) != None { abort("trunc") }
  if read_bits_a0(data, len) != Some(65416UL) { abort("a0") }
  if read_bits_a0(data, len - 1) != None { abort("trunc") }
  if read_bits_single_tap_count(data, len) != Some(513UL) { abort("single_tap_count") }
  if read_bits_single_tap_count(data, len - 1) != None { abort("trunc") }
  if read_bits_timestamp(data, len) != Some(305419896UL) { abort("timestamp") }
  if read_bits_timestamp(data, len - 1) != None { abort("trunc") }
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
  let sub_home_and_set_runstop = StretchHomingModeClient::new()
  let cmd_home_and_set_runstop = StretchRunstopModeCmd::sample()
  let bad_home_and_set_runstop : StretchRunstopModeCmd = { ctrl_mode_code: 32, runstop_engage_bit: 0, home_lift_arm_bit: 1, wacc_safety_flag: 1, watchdog_ms: 200 }
  if !cmd_home_and_set_runstop.validate() || bad_home_and_set_runstop.validate() { abort("val_home_and_set_runstop") }
  match bad_home_and_set_runstop.encode() { Some(_) => abort("enc_bad_home_and_set_runstop"); None => () }
  match sub_home_and_set_runstop.home_and_set_runstop(bad_home_and_set_runstop) { Some(_) => abort("sub_bad_home_and_set_runstop"); None => () }
  if sub_home_and_set_runstop.next_seq != 1UL { abort("seq1_home_and_set_runstop") }
  match sub_home_and_set_runstop.home_and_set_runstop(cmd_home_and_set_runstop) {
    None => abort("sub_ok_home_and_set_runstop")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_home_and_set_runstop")
      Some((sq, py)) => if sq != 1UL { abort("sq_home_and_set_runstop") } else { match StretchRunstopModeCmd::decode(py) { None => abort("dec_home_and_set_runstop"); Some(dr) => if dr.ctrl_mode_code != cmd_home_and_set_runstop.ctrl_mode_code { abort("cmp_home_and_set_runstop") } } }
    }
  }
  if sub_home_and_set_runstop.next_seq != 2UL { abort("seq2_home_and_set_runstop") }
  let sub_move_base_lift_and_arm = StretchBaseLiftArmClient::new()
  let cmd_move_base_lift_and_arm = StretchMobileArmCmd::sample()
  let bad_move_base_lift_and_arm : StretchMobileArmCmd = { axis_group_code: 15, base_vx_mm_s: 220, lift_pos_mm: 620, arm_ext_mm: 280, base_wz_mrad_s: 0 }
  if !cmd_move_base_lift_and_arm.validate() || bad_move_base_lift_and_arm.validate() { abort("val_move_base_lift_and_arm") }
  match bad_move_base_lift_and_arm.encode() { Some(_) => abort("enc_bad_move_base_lift_and_arm"); None => () }
  match sub_move_base_lift_and_arm.move_base_lift_and_arm(bad_move_base_lift_and_arm) { Some(_) => abort("sub_bad_move_base_lift_and_arm"); None => () }
  if sub_move_base_lift_and_arm.next_seq != 1UL { abort("seq1_move_base_lift_and_arm") }
  match sub_move_base_lift_and_arm.move_base_lift_and_arm(cmd_move_base_lift_and_arm) {
    None => abort("sub_ok_move_base_lift_and_arm")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_move_base_lift_and_arm")
      Some((sq, py)) => if sq != 1UL { abort("sq_move_base_lift_and_arm") } else { match StretchMobileArmCmd::decode(py) { None => abort("dec_move_base_lift_and_arm"); Some(dr) => if dr.axis_group_code != cmd_move_base_lift_and_arm.axis_group_code { abort("cmp_move_base_lift_and_arm") } } }
    }
  }
  if sub_move_base_lift_and_arm.next_seq != 2UL { abort("seq2_move_base_lift_and_arm") }
  let sub_set_dex_wrist_and_gripper = StretchWristGripperHeadClient::new()
  let cmd_set_dex_wrist_and_gripper = StretchDexWristGripperCmd::sample()
  let bad_set_dex_wrist_and_gripper : StretchDexWristGripperCmd = { wrist_yaw_mrad: 9000, wrist_pitch_mrad: -250, gripper_pct: 50, head_pan_mrad: 0, head_tilt_mrad: -400 }
  if !cmd_set_dex_wrist_and_gripper.validate() || bad_set_dex_wrist_and_gripper.validate() { abort("val_set_dex_wrist_and_gripper") }
  match bad_set_dex_wrist_and_gripper.encode() { Some(_) => abort("enc_bad_set_dex_wrist_and_gripper"); None => () }
  match sub_set_dex_wrist_and_gripper.set_dex_wrist_and_gripper(bad_set_dex_wrist_and_gripper) { Some(_) => abort("sub_bad_set_dex_wrist_and_gripper"); None => () }
  if sub_set_dex_wrist_and_gripper.next_seq != 1UL { abort("seq1_set_dex_wrist_and_gripper") }
  match sub_set_dex_wrist_and_gripper.set_dex_wrist_and_gripper(cmd_set_dex_wrist_and_gripper) {
    None => abort("sub_ok_set_dex_wrist_and_gripper")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_dex_wrist_and_gripper")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_dex_wrist_and_gripper") } else { match StretchDexWristGripperCmd::decode(py) { None => abort("dec_set_dex_wrist_and_gripper"); Some(dr) => if dr.wrist_yaw_mrad != cmd_set_dex_wrist_and_gripper.wrist_yaw_mrad { abort("cmp_set_dex_wrist_and_gripper") } } }
    }
  }
  if sub_set_dex_wrist_and_gripper.next_seq != 2UL { abort("seq2_set_dex_wrist_and_gripper") }
  let sub_unpack_wacc_status = StretchTelemetryClient::new()
  let cmd_unpack_wacc_status = StretchRobotTelemetry::sample()
  let bad_unpack_wacc_status : StretchRobotTelemetry = { runstop_active_bit: 8, homed_ready_bit: 1, pack_voltage_mv: 12800, lift_meas_mm: 618, arm_meas_mm: 279 }
  if !cmd_unpack_wacc_status.validate() || bad_unpack_wacc_status.validate() { abort("val_unpack_wacc_status") }
  match bad_unpack_wacc_status.encode() { Some(_) => abort("enc_bad_unpack_wacc_status"); None => () }
  match sub_unpack_wacc_status.unpack_wacc_status(bad_unpack_wacc_status) { Some(_) => abort("sub_bad_unpack_wacc_status"); None => () }
  if sub_unpack_wacc_status.next_seq != 1UL { abort("seq1_unpack_wacc_status") }
  match sub_unpack_wacc_status.unpack_wacc_status(cmd_unpack_wacc_status) {
    None => abort("sub_ok_unpack_wacc_status")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_unpack_wacc_status")
      Some((sq, py)) => if sq != 1UL { abort("sq_unpack_wacc_status") } else { match StretchRobotTelemetry::decode(py) { None => abort("dec_unpack_wacc_status"); Some(dr) => if dr.runstop_active_bit != cmd_unpack_wacc_status.runstop_active_bit { abort("cmp_unpack_wacc_status") } } }
    }
  }
  if sub_unpack_wacc_status.next_seq != 2UL { abort("seq2_unpack_wacc_status") }
  match (StretchMobileArmCmd::sample().encode(), StretchRobotTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (StretchMobileArmCmd::decode(pay0), StretchRobotTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("AbstractRobotClient.at_goal") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("vendor_native") { abort("ng") }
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
