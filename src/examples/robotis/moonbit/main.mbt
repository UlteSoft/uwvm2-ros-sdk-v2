// Complete robotis MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_bumper(data, len) != Some(3UL) { abort("bumper") }
  if read_bits_bumper(data, len - 1) != None { abort("trunc") }
  if read_bits_left_encoder(data, len) != Some(4294967191UL) { abort("left_encoder") }
  if read_bits_left_encoder(data, len - 1) != None { abort("trunc") }
  if read_bits_right_encoder(data, len) != Some(300UL) { abort("right_encoder") }
  if read_bits_right_encoder(data, len - 1) != None { abort("trunc") }
  if read_bits_battery(data, len) != Some(1094975488UL) { abort("battery") }
  if read_bits_battery(data, len - 1) != None { abort("trunc") }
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
  let sub_set_operating_mode_and_torque = DynamixelTorqueModeClient::new()
  let cmd_set_operating_mode_and_torque = DynamixelOperatingModeCmd::sample()
  let bad_set_operating_mode_and_torque : DynamixelOperatingModeCmd = { dxl_motor_id: 300, operating_mode: 3, torque_enable_bit: 1, protocol_ver: 2, baudrate_code: 3 }
  if !cmd_set_operating_mode_and_torque.validate() || bad_set_operating_mode_and_torque.validate() { abort("val_set_operating_mode_and_torque") }
  match bad_set_operating_mode_and_torque.encode() { Some(_) => abort("enc_bad_set_operating_mode_and_torque"); None => () }
  match sub_set_operating_mode_and_torque.set_operating_mode_and_torque(bad_set_operating_mode_and_torque) { Some(_) => abort("sub_bad_set_operating_mode_and_torque"); None => () }
  if sub_set_operating_mode_and_torque.next_seq != 1UL { abort("seq1_set_operating_mode_and_torque") }
  match sub_set_operating_mode_and_torque.set_operating_mode_and_torque(cmd_set_operating_mode_and_torque) {
    None => abort("sub_ok_set_operating_mode_and_torque")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_operating_mode_and_torque")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_operating_mode_and_torque") } else { match DynamixelOperatingModeCmd::decode(py) { None => abort("dec_set_operating_mode_and_torque"); Some(dr) => if dr.dxl_motor_id != cmd_set_operating_mode_and_torque.dxl_motor_id { abort("cmp_set_operating_mode_and_torque") } } }
    }
  }
  if sub_set_operating_mode_and_torque.next_seq != 2UL { abort("seq2_set_operating_mode_and_torque") }
  let sub_group_sync_write_goal_positions = DynamixelSyncWriteClient::new()
  let cmd_group_sync_write_goal_positions = DynamixelSyncGoalCmd::sample()
  let bad_group_sync_write_goal_positions : DynamixelSyncGoalCmd = { servo_count: 64, target_motor_id: 2, goal_tick_pos: 2048, profile_vel_ticks: 150, goal_current_ma: 600 }
  if !cmd_group_sync_write_goal_positions.validate() || bad_group_sync_write_goal_positions.validate() { abort("val_group_sync_write_goal_positions") }
  match bad_group_sync_write_goal_positions.encode() { Some(_) => abort("enc_bad_group_sync_write_goal_positions"); None => () }
  match sub_group_sync_write_goal_positions.group_sync_write_goal_positions(bad_group_sync_write_goal_positions) { Some(_) => abort("sub_bad_group_sync_write_goal_positions"); None => () }
  if sub_group_sync_write_goal_positions.next_seq != 1UL { abort("seq1_group_sync_write_goal_positions") }
  match sub_group_sync_write_goal_positions.group_sync_write_goal_positions(cmd_group_sync_write_goal_positions) {
    None => abort("sub_ok_group_sync_write_goal_positions")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_group_sync_write_goal_positions")
      Some((sq, py)) => if sq != 1UL { abort("sq_group_sync_write_goal_positions") } else { match DynamixelSyncGoalCmd::decode(py) { None => abort("dec_group_sync_write_goal_positions"); Some(dr) => if dr.servo_count != cmd_group_sync_write_goal_positions.servo_count { abort("cmp_group_sync_write_goal_positions") } } }
    }
  }
  if sub_group_sync_write_goal_positions.next_seq != 2UL { abort("seq2_group_sync_write_goal_positions") }
  let sub_write_control_table_register = DynamixelControlTableClient::new()
  let cmd_write_control_table_register = DynamixelRegisterIoCmd::sample()
  let bad_write_control_table_register : DynamixelRegisterIoCmd = { reg_addr: 4096, reg_width_bytes: 4, reg_val: 2048, tb3_sound_id: 1, led_status_bit: 1 }
  if !cmd_write_control_table_register.validate() || bad_write_control_table_register.validate() { abort("val_write_control_table_register") }
  match bad_write_control_table_register.encode() { Some(_) => abort("enc_bad_write_control_table_register"); None => () }
  match sub_write_control_table_register.write_control_table_register(bad_write_control_table_register) { Some(_) => abort("sub_bad_write_control_table_register"); None => () }
  if sub_write_control_table_register.next_seq != 1UL { abort("seq1_write_control_table_register") }
  match sub_write_control_table_register.write_control_table_register(cmd_write_control_table_register) {
    None => abort("sub_ok_write_control_table_register")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_write_control_table_register")
      Some((sq, py)) => if sq != 1UL { abort("sq_write_control_table_register") } else { match DynamixelRegisterIoCmd::decode(py) { None => abort("dec_write_control_table_register"); Some(dr) => if dr.reg_addr != cmd_write_control_table_register.reg_addr { abort("cmp_write_control_table_register") } } }
    }
  }
  if sub_write_control_table_register.next_seq != 2UL { abort("seq2_write_control_table_register") }
  let sub_decode_turtle_bot3_sensor_state = DynamixelBusTelemetryClient::new()
  let cmd_decode_turtle_bot3_sensor_state = DynamixelBusTelemetry::sample()
  let bad_decode_turtle_bot3_sensor_state : DynamixelBusTelemetry = { bumper_state_mask: 128, batt_voltage_mv: 11800, left_enc_ticks: 4096, right_enc_ticks: 4100, hw_err_status: 0 }
  if !cmd_decode_turtle_bot3_sensor_state.validate() || bad_decode_turtle_bot3_sensor_state.validate() { abort("val_decode_turtle_bot3_sensor_state") }
  match bad_decode_turtle_bot3_sensor_state.encode() { Some(_) => abort("enc_bad_decode_turtle_bot3_sensor_state"); None => () }
  match sub_decode_turtle_bot3_sensor_state.decode_turtle_bot3_sensor_state(bad_decode_turtle_bot3_sensor_state) { Some(_) => abort("sub_bad_decode_turtle_bot3_sensor_state"); None => () }
  if sub_decode_turtle_bot3_sensor_state.next_seq != 1UL { abort("seq1_decode_turtle_bot3_sensor_state") }
  match sub_decode_turtle_bot3_sensor_state.decode_turtle_bot3_sensor_state(cmd_decode_turtle_bot3_sensor_state) {
    None => abort("sub_ok_decode_turtle_bot3_sensor_state")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_turtle_bot3_sensor_state")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_turtle_bot3_sensor_state") } else { match DynamixelBusTelemetry::decode(py) { None => abort("dec_decode_turtle_bot3_sensor_state"); Some(dr) => if dr.bumper_state_mask != cmd_decode_turtle_bot3_sensor_state.bumper_state_mask { abort("cmp_decode_turtle_bot3_sensor_state") } } }
    }
  }
  if sub_decode_turtle_bot3_sensor_state.next_seq != 2UL { abort("seq2_decode_turtle_bot3_sensor_state") }
  match (DynamixelSyncGoalCmd::sample().encode(), DynamixelBusTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (DynamixelSyncGoalCmd::decode(pay0), DynamixelBusTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("PortHandler::openPort") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("dynamixel_sdk") { abort("ng") }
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
