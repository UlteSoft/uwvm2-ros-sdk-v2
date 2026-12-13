// Complete boston_dynamics MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_x(data, len, 1) != Some(3204448256UL) { abort("x") }
  if read_bits_x(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_y(data, len, 1) != Some(1067450368UL) { abort("y") }
  if read_bits_y(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_z(data, len, 1) != Some(1061158912UL) { abort("z") }
  if read_bits_z(data, len - 1, 1) != None { abort("trunc") }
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
  let sub_acquire_lease_and_power_on = SpotLeasePowerClient::new()
  let cmd_acquire_lease_and_power_on = SpotLeasePowerCmd::sample()
  let bad_acquire_lease_and_power_on : SpotLeasePowerCmd = { lease_resource_code: 99, estop_state_code: 1, motor_power_code: 2, stand_height_mm: 0, lease_epoch_id: 1001 }
  if !cmd_acquire_lease_and_power_on.validate() || bad_acquire_lease_and_power_on.validate() { abort("val_acquire_lease_and_power_on") }
  match bad_acquire_lease_and_power_on.encode() { Some(_) => abort("enc_bad_acquire_lease_and_power_on"); None => () }
  match sub_acquire_lease_and_power_on.acquire_lease_and_power_on(bad_acquire_lease_and_power_on) { Some(_) => abort("sub_bad_acquire_lease_and_power_on"); None => () }
  if sub_acquire_lease_and_power_on.next_seq != 1UL { abort("seq1_acquire_lease_and_power_on") }
  match sub_acquire_lease_and_power_on.acquire_lease_and_power_on(cmd_acquire_lease_and_power_on) {
    None => abort("sub_ok_acquire_lease_and_power_on")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_acquire_lease_and_power_on")
      Some((sq, py)) => if sq != 1UL { abort("sq_acquire_lease_and_power_on") } else { match SpotLeasePowerCmd::decode(py) { None => abort("dec_acquire_lease_and_power_on"); Some(dr) => if dr.lease_resource_code != cmd_acquire_lease_and_power_on.lease_resource_code { abort("cmp_acquire_lease_and_power_on") } } }
    }
  }
  if sub_acquire_lease_and_power_on.next_seq != 2UL { abort("seq2_acquire_lease_and_power_on") }
  let sub_send_se2_velocity_command = SpotMobilityCommandClient::new()
  let cmd_send_se2_velocity_command = SpotSe2VelocityCmd::sample()
  let bad_send_se2_velocity_command : SpotSe2VelocityCmd = { gait_mode_code: 55, locomotion_hint: 2, vx_mm_s: 850, vy_mm_s: 0, vyaw_mrad_s: 250 }
  if !cmd_send_se2_velocity_command.validate() || bad_send_se2_velocity_command.validate() { abort("val_send_se2_velocity_command") }
  match bad_send_se2_velocity_command.encode() { Some(_) => abort("enc_bad_send_se2_velocity_command"); None => () }
  match sub_send_se2_velocity_command.send_se2_velocity_command(bad_send_se2_velocity_command) { Some(_) => abort("sub_bad_send_se2_velocity_command"); None => () }
  if sub_send_se2_velocity_command.next_seq != 1UL { abort("seq1_send_se2_velocity_command") }
  match sub_send_se2_velocity_command.send_se2_velocity_command(cmd_send_se2_velocity_command) {
    None => abort("sub_ok_send_se2_velocity_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_se2_velocity_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_se2_velocity_command") } else { match SpotSe2VelocityCmd::decode(py) { None => abort("dec_send_se2_velocity_command"); Some(dr) => if dr.gait_mode_code != cmd_send_se2_velocity_command.gait_mode_code { abort("cmp_send_se2_velocity_command") } } }
    }
  }
  if sub_send_se2_velocity_command.next_seq != 2UL { abort("seq2_send_se2_velocity_command") }
  let sub_command_arm_claw_gripper = SpotArmGripperClient::new()
  let cmd_command_arm_claw_gripper = SpotArmClawCmd::sample()
  let bad_command_arm_claw_gripper : SpotArmClawCmd = { arm_stow_mode: 20, claw_open_permille: 420, max_vel_permille: 600, max_torque_mnm: 5500, force_open_flag: 0 }
  if !cmd_command_arm_claw_gripper.validate() || bad_command_arm_claw_gripper.validate() { abort("val_command_arm_claw_gripper") }
  match bad_command_arm_claw_gripper.encode() { Some(_) => abort("enc_bad_command_arm_claw_gripper"); None => () }
  match sub_command_arm_claw_gripper.command_arm_claw_gripper(bad_command_arm_claw_gripper) { Some(_) => abort("sub_bad_command_arm_claw_gripper"); None => () }
  if sub_command_arm_claw_gripper.next_seq != 1UL { abort("seq1_command_arm_claw_gripper") }
  match sub_command_arm_claw_gripper.command_arm_claw_gripper(cmd_command_arm_claw_gripper) {
    None => abort("sub_ok_command_arm_claw_gripper")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_command_arm_claw_gripper")
      Some((sq, py)) => if sq != 1UL { abort("sq_command_arm_claw_gripper") } else { match SpotArmClawCmd::decode(py) { None => abort("dec_command_arm_claw_gripper"); Some(dr) => if dr.arm_stow_mode != cmd_command_arm_claw_gripper.arm_stow_mode { abort("cmp_command_arm_claw_gripper") } } }
    }
  }
  if sub_command_arm_claw_gripper.next_seq != 2UL { abort("seq2_command_arm_claw_gripper") }
  let sub_poll_robot_state_and_cloud = SpotStateMetricsClient::new()
  let cmd_poll_robot_state_and_cloud = SpotMetricsTelemetry::sample()
  let bad_poll_robot_state_and_cloud : SpotMetricsTelemetry = { power_state_code: 44, estop_cut_flag: 0, charge_pct: 94, body_vx_mm_s: 840, point_cnt: 4096 }
  if !cmd_poll_robot_state_and_cloud.validate() || bad_poll_robot_state_and_cloud.validate() { abort("val_poll_robot_state_and_cloud") }
  match bad_poll_robot_state_and_cloud.encode() { Some(_) => abort("enc_bad_poll_robot_state_and_cloud"); None => () }
  match sub_poll_robot_state_and_cloud.poll_robot_state_and_cloud(bad_poll_robot_state_and_cloud) { Some(_) => abort("sub_bad_poll_robot_state_and_cloud"); None => () }
  if sub_poll_robot_state_and_cloud.next_seq != 1UL { abort("seq1_poll_robot_state_and_cloud") }
  match sub_poll_robot_state_and_cloud.poll_robot_state_and_cloud(cmd_poll_robot_state_and_cloud) {
    None => abort("sub_ok_poll_robot_state_and_cloud")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_poll_robot_state_and_cloud")
      Some((sq, py)) => if sq != 1UL { abort("sq_poll_robot_state_and_cloud") } else { match SpotMetricsTelemetry::decode(py) { None => abort("dec_poll_robot_state_and_cloud"); Some(dr) => if dr.power_state_code != cmd_poll_robot_state_and_cloud.power_state_code { abort("cmp_poll_robot_state_and_cloud") } } }
    }
  }
  if sub_poll_robot_state_and_cloud.next_seq != 2UL { abort("seq2_poll_robot_state_and_cloud") }
  match (SpotSe2VelocityCmd::sample().encode(), SpotMetricsTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (SpotSe2VelocityCmd::decode(pay0), SpotMetricsTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("LeaseClient::AcquireLease") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("bosdyn.api") { abort("ng") }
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
