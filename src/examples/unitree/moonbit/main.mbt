// Complete unitree MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_soc(data, len) != Some(85UL) { abort("soc") }
  if read_bits_soc(data, len - 1) != None { abort("trunc") }
  if read_bits_current(data, len) != Some(4294966046UL) { abort("current") }
  if read_bits_current(data, len - 1) != None { abort("trunc") }
  if read_bits_cycle(data, len) != Some(42UL) { abort("cycle") }
  if read_bits_cycle(data, len - 1) != None { abort("trunc") }
  if read_bits_cell_vol(data, len, 1) != Some(3980UL) { abort("cell_vol") }
  if read_bits_cell_vol(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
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
  let sub_call_sport_api_command = UnitreeSportClient::new()
  let cmd_call_sport_api_command = UnitreeSportModeCmd::sample()
  let bad_call_sport_api_command : UnitreeSportModeCmd = { sport_api_id: 9999, speed_level: 1, vx_mm_s: 800, vy_mm_s: 0, vyaw_mrad_s: 500 }
  if !cmd_call_sport_api_command.validate() || bad_call_sport_api_command.validate() { abort("val_call_sport_api_command") }
  match bad_call_sport_api_command.encode() { Some(_) => abort("enc_bad_call_sport_api_command"); None => () }
  match sub_call_sport_api_command.call_sport_api_command(bad_call_sport_api_command) { Some(_) => abort("sub_bad_call_sport_api_command"); None => () }
  if sub_call_sport_api_command.next_seq != 1UL { abort("seq1_call_sport_api_command") }
  match sub_call_sport_api_command.call_sport_api_command(cmd_call_sport_api_command) {
    None => abort("sub_ok_call_sport_api_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_call_sport_api_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_call_sport_api_command") } else { match UnitreeSportModeCmd::decode(py) { None => abort("dec_call_sport_api_command"); Some(dr) => if dr.sport_api_id != cmd_call_sport_api_command.sport_api_id { abort("cmp_call_sport_api_command") } } }
    }
  }
  if sub_call_sport_api_command.next_seq != 2UL { abort("seq2_call_sport_api_command") }
  let sub_publish_low_cmd_motor = UnitreeLowLevelMotorClient::new()
  let cmd_publish_low_cmd_motor = UnitreeLowMotorCmd::sample()
  let bad_publish_low_cmd_motor : UnitreeLowMotorCmd = { motor_index: 48, q_mrad: 125, dq_mrad_s: 600, tau_mnm: 3200, kp_milli: 20000 }
  if !cmd_publish_low_cmd_motor.validate() || bad_publish_low_cmd_motor.validate() { abort("val_publish_low_cmd_motor") }
  match bad_publish_low_cmd_motor.encode() { Some(_) => abort("enc_bad_publish_low_cmd_motor"); None => () }
  match sub_publish_low_cmd_motor.publish_low_cmd_motor(bad_publish_low_cmd_motor) { Some(_) => abort("sub_bad_publish_low_cmd_motor"); None => () }
  if sub_publish_low_cmd_motor.next_seq != 1UL { abort("seq1_publish_low_cmd_motor") }
  match sub_publish_low_cmd_motor.publish_low_cmd_motor(cmd_publish_low_cmd_motor) {
    None => abort("sub_ok_publish_low_cmd_motor")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_low_cmd_motor")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_low_cmd_motor") } else { match UnitreeLowMotorCmd::decode(py) { None => abort("dec_publish_low_cmd_motor"); Some(dr) => if dr.motor_index != cmd_publish_low_cmd_motor.motor_index { abort("cmp_publish_low_cmd_motor") } } }
    }
  }
  if sub_publish_low_cmd_motor.next_seq != 2UL { abort("seq2_publish_low_cmd_motor") }
  let sub_configure_vui_and_avoidance = UnitreeVuiObstacleClient::new()
  let cmd_configure_vui_and_avoidance = UnitreeVuiAvoidCmd::sample()
  let bad_configure_vui_and_avoidance : UnitreeVuiAvoidCmd = { vui_volume_lvl: 42, led_brightness: 8, led_color_code: 2, avoid_enable_bit: 1, radar_freq_hz: 15 }
  if !cmd_configure_vui_and_avoidance.validate() || bad_configure_vui_and_avoidance.validate() { abort("val_configure_vui_and_avoidance") }
  match bad_configure_vui_and_avoidance.encode() { Some(_) => abort("enc_bad_configure_vui_and_avoidance"); None => () }
  match sub_configure_vui_and_avoidance.configure_vui_and_avoidance(bad_configure_vui_and_avoidance) { Some(_) => abort("sub_bad_configure_vui_and_avoidance"); None => () }
  if sub_configure_vui_and_avoidance.next_seq != 1UL { abort("seq1_configure_vui_and_avoidance") }
  match sub_configure_vui_and_avoidance.configure_vui_and_avoidance(cmd_configure_vui_and_avoidance) {
    None => abort("sub_ok_configure_vui_and_avoidance")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_vui_and_avoidance")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_vui_and_avoidance") } else { match UnitreeVuiAvoidCmd::decode(py) { None => abort("dec_configure_vui_and_avoidance"); Some(dr) => if dr.vui_volume_lvl != cmd_configure_vui_and_avoidance.vui_volume_lvl { abort("cmp_configure_vui_and_avoidance") } } }
    }
  }
  if sub_configure_vui_and_avoidance.next_seq != 2UL { abort("seq2_configure_vui_and_avoidance") }
  let sub_decode_bms_and_sport_state = UnitreeBmsTelemetryClient::new()
  let cmd_decode_bms_and_sport_state = UnitreeBmsSportTelemetry::sample()
  let bad_decode_bms_and_sport_state : UnitreeBmsSportTelemetry = { bms_soc_pct: 180, bms_current_ma: -4200, bms_cycle_cnt: 38, cell_temp_c: 29, tick_ms: 41347 }
  if !cmd_decode_bms_and_sport_state.validate() || bad_decode_bms_and_sport_state.validate() { abort("val_decode_bms_and_sport_state") }
  match bad_decode_bms_and_sport_state.encode() { Some(_) => abort("enc_bad_decode_bms_and_sport_state"); None => () }
  match sub_decode_bms_and_sport_state.decode_bms_and_sport_state(bad_decode_bms_and_sport_state) { Some(_) => abort("sub_bad_decode_bms_and_sport_state"); None => () }
  if sub_decode_bms_and_sport_state.next_seq != 1UL { abort("seq1_decode_bms_and_sport_state") }
  match sub_decode_bms_and_sport_state.decode_bms_and_sport_state(cmd_decode_bms_and_sport_state) {
    None => abort("sub_ok_decode_bms_and_sport_state")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_bms_and_sport_state")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_bms_and_sport_state") } else { match UnitreeBmsSportTelemetry::decode(py) { None => abort("dec_decode_bms_and_sport_state"); Some(dr) => if dr.bms_soc_pct != cmd_decode_bms_and_sport_state.bms_soc_pct { abort("cmp_decode_bms_and_sport_state") } } }
    }
  }
  if sub_decode_bms_and_sport_state.next_seq != 2UL { abort("seq2_decode_bms_and_sport_state") }
  match (UnitreeLowMotorCmd::sample().encode(), UnitreeBmsSportTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (UnitreeLowMotorCmd::decode(pay0), UnitreeBmsSportTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("SportClient::Init") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("unitree_api") { abort("ng") }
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
