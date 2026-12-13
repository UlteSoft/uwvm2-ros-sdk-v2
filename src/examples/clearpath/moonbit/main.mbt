// Complete clearpath MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_state(data, len) != Some(3UL) { abort("state") }
  if read_bits_state(data, len - 1) != None { abort("trunc") }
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
  let sub_configure_safety_and_drive_mode = ClearpathPlatformModeClient::new()
  let cmd_configure_safety_and_drive_mode = ClearpathPlatformModeCmd::sample()
  let bad_configure_safety_and_drive_mode : ClearpathPlatformModeCmd = { platform_mode_code: 44, estop_clear_flag: 1, mcu_enable_mask: 15, safety_stop_flag: 0, watchdog_ms: 250 }
  if !cmd_configure_safety_and_drive_mode.validate() || bad_configure_safety_and_drive_mode.validate() { abort("val_configure_safety_and_drive_mode") }
  match bad_configure_safety_and_drive_mode.encode() { Some(_) => abort("enc_bad_configure_safety_and_drive_mode"); None => () }
  match sub_configure_safety_and_drive_mode.configure_safety_and_drive_mode(bad_configure_safety_and_drive_mode) { Some(_) => abort("sub_bad_configure_safety_and_drive_mode"); None => () }
  if sub_configure_safety_and_drive_mode.next_seq != 1UL { abort("seq1_configure_safety_and_drive_mode") }
  match sub_configure_safety_and_drive_mode.configure_safety_and_drive_mode(cmd_configure_safety_and_drive_mode) {
    None => abort("sub_ok_configure_safety_and_drive_mode")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_safety_and_drive_mode")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_safety_and_drive_mode") } else { match ClearpathPlatformModeCmd::decode(py) { None => abort("dec_configure_safety_and_drive_mode"); Some(dr) => if dr.platform_mode_code != cmd_configure_safety_and_drive_mode.platform_mode_code { abort("cmp_configure_safety_and_drive_mode") } } }
    }
  }
  if sub_configure_safety_and_drive_mode.next_seq != 2UL { abort("seq2_configure_safety_and_drive_mode") }
  let sub_publish_velocity_twist = ClearpathDriveMotionClient::new()
  let cmd_publish_velocity_twist = ClearpathCmdVelDriveCmd::sample()
  let bad_publish_velocity_twist : ClearpathCmdVelDriveCmd = { kinematics_mode: 20, wheel_mask: 15, vx_mm_s: 750, vy_mm_s: 0, wz_mrad_s: 400 }
  if !cmd_publish_velocity_twist.validate() || bad_publish_velocity_twist.validate() { abort("val_publish_velocity_twist") }
  match bad_publish_velocity_twist.encode() { Some(_) => abort("enc_bad_publish_velocity_twist"); None => () }
  match sub_publish_velocity_twist.publish_velocity_twist(bad_publish_velocity_twist) { Some(_) => abort("sub_bad_publish_velocity_twist"); None => () }
  if sub_publish_velocity_twist.next_seq != 1UL { abort("seq1_publish_velocity_twist") }
  match sub_publish_velocity_twist.publish_velocity_twist(cmd_publish_velocity_twist) {
    None => abort("sub_ok_publish_velocity_twist")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_velocity_twist")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_velocity_twist") } else { match ClearpathCmdVelDriveCmd::decode(py) { None => abort("dec_publish_velocity_twist"); Some(dr) => if dr.kinematics_mode != cmd_publish_velocity_twist.kinematics_mode { abort("cmp_publish_velocity_twist") } } }
    }
  }
  if sub_publish_velocity_twist.next_seq != 2UL { abort("seq2_publish_velocity_twist") }
  let sub_trigger_dock_and_lights = ClearpathDockLightingClient::new()
  let cmd_trigger_dock_and_lights = ClearpathDockLightCmd::sample()
  let bad_trigger_dock_and_lights : ClearpathDockLightCmd = { dock_action_code: 30, light_pattern_code: 2, red_lvl: 0, green_lvl: 220, blue_lvl: 120 }
  if !cmd_trigger_dock_and_lights.validate() || bad_trigger_dock_and_lights.validate() { abort("val_trigger_dock_and_lights") }
  match bad_trigger_dock_and_lights.encode() { Some(_) => abort("enc_bad_trigger_dock_and_lights"); None => () }
  match sub_trigger_dock_and_lights.trigger_dock_and_lights(bad_trigger_dock_and_lights) { Some(_) => abort("sub_bad_trigger_dock_and_lights"); None => () }
  if sub_trigger_dock_and_lights.next_seq != 1UL { abort("seq1_trigger_dock_and_lights") }
  match sub_trigger_dock_and_lights.trigger_dock_and_lights(cmd_trigger_dock_and_lights) {
    None => abort("sub_ok_trigger_dock_and_lights")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_trigger_dock_and_lights")
      Some((sq, py)) => if sq != 1UL { abort("sq_trigger_dock_and_lights") } else { match ClearpathDockLightCmd::decode(py) { None => abort("dec_trigger_dock_and_lights"); Some(dr) => if dr.dock_action_code != cmd_trigger_dock_and_lights.dock_action_code { abort("cmp_trigger_dock_and_lights") } } }
    }
  }
  if sub_trigger_dock_and_lights.next_seq != 2UL { abort("seq2_trigger_dock_and_lights") }
  let sub_decode_dock_and_battery = ClearpathBmsTelemetryClient::new()
  let cmd_decode_dock_and_battery = ClearpathBmsTelemetry::sample()
  let bad_decode_dock_and_battery : ClearpathBmsTelemetry = { dock_state_code: 77, bms_soc_pct: 88, pack_voltage_mv: 27800, meas_vx_mm_s: 745, stop_engaged_flag: 0 }
  if !cmd_decode_dock_and_battery.validate() || bad_decode_dock_and_battery.validate() { abort("val_decode_dock_and_battery") }
  match bad_decode_dock_and_battery.encode() { Some(_) => abort("enc_bad_decode_dock_and_battery"); None => () }
  match sub_decode_dock_and_battery.decode_dock_and_battery(bad_decode_dock_and_battery) { Some(_) => abort("sub_bad_decode_dock_and_battery"); None => () }
  if sub_decode_dock_and_battery.next_seq != 1UL { abort("seq1_decode_dock_and_battery") }
  match sub_decode_dock_and_battery.decode_dock_and_battery(cmd_decode_dock_and_battery) {
    None => abort("sub_ok_decode_dock_and_battery")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_dock_and_battery")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_dock_and_battery") } else { match ClearpathBmsTelemetry::decode(py) { None => abort("dec_decode_dock_and_battery"); Some(dr) => if dr.dock_state_code != cmd_decode_dock_and_battery.dock_state_code { abort("cmp_decode_dock_and_battery") } } }
    }
  }
  if sub_decode_dock_and_battery.next_seq != 2UL { abort("seq2_decode_dock_and_battery") }
  match (ClearpathCmdVelDriveCmd::sample().encode(), ClearpathBmsTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (ClearpathCmdVelDriveCmd::decode(pay0), ClearpathBmsTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("PlatformController::SetStopStatus") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("clearpath_platform_msgs") { abort("ng") }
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
