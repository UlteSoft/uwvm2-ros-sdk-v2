// Complete deep_robotics MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_roll(data, len) != Some(1048576000UL) { abort("roll") }
  if read_bits_roll(data, len - 1) != None { abort("trunc") }
  if read_bits_yaw(data, len) != Some(3208642560UL) { abort("yaw") }
  if read_bits_yaw(data, len - 1) != None { abort("trunc") }
  if read_bits_omega_z(data, len) != Some(1069547520UL) { abort("omega_z") }
  if read_bits_omega_z(data, len - 1) != None { abort("trunc") }
  if read_bits_acc_z(data, len) != Some(1092091904UL) { abort("acc_z") }
  if read_bits_acc_z(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0]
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
  let sub_set_locomotion_gait = DeepRoboticsGaitModeClient::new()
  let cmd_set_locomotion_gait = DeepRoboticsGaitModeCmd::sample()
  let bad_set_locomotion_gait : DeepRoboticsGaitModeCmd = { robot_mode_code: 99, gait_type_code: 1, body_height_mm: 320, stand_enable_bit: 1, watchdog_ms: 100 }
  if !cmd_set_locomotion_gait.validate() || bad_set_locomotion_gait.validate() { abort("val_set_locomotion_gait") }
  match bad_set_locomotion_gait.encode() { Some(_) => abort("enc_bad_set_locomotion_gait"); None => () }
  match sub_set_locomotion_gait.set_locomotion_gait(bad_set_locomotion_gait) { Some(_) => abort("sub_bad_set_locomotion_gait"); None => () }
  if sub_set_locomotion_gait.next_seq != 1UL { abort("seq1_set_locomotion_gait") }
  match sub_set_locomotion_gait.set_locomotion_gait(cmd_set_locomotion_gait) {
    None => abort("sub_ok_set_locomotion_gait")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_set_locomotion_gait")
      Some((sq, py)) => if sq != 1UL { abort("sq_set_locomotion_gait") } else { match DeepRoboticsGaitModeCmd::decode(py) { None => abort("dec_set_locomotion_gait"); Some(dr) => if dr.robot_mode_code != cmd_set_locomotion_gait.robot_mode_code { abort("cmp_set_locomotion_gait") } } }
    }
  }
  if sub_set_locomotion_gait.next_seq != 2UL { abort("seq2_set_locomotion_gait") }
  let sub_send_leg_joint_command = DeepRoboticsJointTorqueClient::new()
  let cmd_send_leg_joint_command = DeepRoboticsJointTorqueCmd::sample()
  let bad_send_leg_joint_command : DeepRoboticsJointTorqueCmd = { leg_index: 12, joint_index: 2, pos_q_mrad: -780, vel_dq_mrad_s: 1500, torque_ff_mnm: 12000 }
  if !cmd_send_leg_joint_command.validate() || bad_send_leg_joint_command.validate() { abort("val_send_leg_joint_command") }
  match bad_send_leg_joint_command.encode() { Some(_) => abort("enc_bad_send_leg_joint_command"); None => () }
  match sub_send_leg_joint_command.send_leg_joint_command(bad_send_leg_joint_command) { Some(_) => abort("sub_bad_send_leg_joint_command"); None => () }
  if sub_send_leg_joint_command.next_seq != 1UL { abort("seq1_send_leg_joint_command") }
  match sub_send_leg_joint_command.send_leg_joint_command(cmd_send_leg_joint_command) {
    None => abort("sub_ok_send_leg_joint_command")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_leg_joint_command")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_leg_joint_command") } else { match DeepRoboticsJointTorqueCmd::decode(py) { None => abort("dec_send_leg_joint_command"); Some(dr) => if dr.leg_index != cmd_send_leg_joint_command.leg_index { abort("cmp_send_leg_joint_command") } } }
    }
  }
  if sub_send_leg_joint_command.next_seq != 2UL { abort("seq2_send_leg_joint_command") }
  let sub_configure_payload_rails = DeepRoboticsPayloadIoClient::new()
  let cmd_configure_payload_rails = DeepRoboticsPayloadIoCmd::sample()
  let bad_configure_payload_rails : DeepRoboticsPayloadIoCmd = { payload_rail_bit: 6, lidar_power_bit: 1, headlight_pct: 75, gait_step_height_mm: 90, aux_port_idx: 1 }
  if !cmd_configure_payload_rails.validate() || bad_configure_payload_rails.validate() { abort("val_configure_payload_rails") }
  match bad_configure_payload_rails.encode() { Some(_) => abort("enc_bad_configure_payload_rails"); None => () }
  match sub_configure_payload_rails.configure_payload_rails(bad_configure_payload_rails) { Some(_) => abort("sub_bad_configure_payload_rails"); None => () }
  if sub_configure_payload_rails.next_seq != 1UL { abort("seq1_configure_payload_rails") }
  match sub_configure_payload_rails.configure_payload_rails(cmd_configure_payload_rails) {
    None => abort("sub_ok_configure_payload_rails")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_payload_rails")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_payload_rails") } else { match DeepRoboticsPayloadIoCmd::decode(py) { None => abort("dec_configure_payload_rails"); Some(dr) => if dr.payload_rail_bit != cmd_configure_payload_rails.payload_rail_bit { abort("cmp_configure_payload_rails") } } }
    }
  }
  if sub_configure_payload_rails.next_seq != 2UL { abort("seq2_configure_payload_rails") }
  let sub_decode_imu_and_contact = DeepRoboticsStateTelemetryClient::new()
  let cmd_decode_imu_and_contact = DeepRoboticsStateTelemetry::sample()
  let bad_decode_imu_and_contact : DeepRoboticsStateTelemetry = { robot_mode_code: 77, imu_roll_mrad: 8, foot_contact_mask: 10, batt_voltage_mv: 49500, joint_temp_mc: 43000 }
  if !cmd_decode_imu_and_contact.validate() || bad_decode_imu_and_contact.validate() { abort("val_decode_imu_and_contact") }
  match bad_decode_imu_and_contact.encode() { Some(_) => abort("enc_bad_decode_imu_and_contact"); None => () }
  match sub_decode_imu_and_contact.decode_imu_and_contact(bad_decode_imu_and_contact) { Some(_) => abort("sub_bad_decode_imu_and_contact"); None => () }
  if sub_decode_imu_and_contact.next_seq != 1UL { abort("seq1_decode_imu_and_contact") }
  match sub_decode_imu_and_contact.decode_imu_and_contact(cmd_decode_imu_and_contact) {
    None => abort("sub_ok_decode_imu_and_contact")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_imu_and_contact")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_imu_and_contact") } else { match DeepRoboticsStateTelemetry::decode(py) { None => abort("dec_decode_imu_and_contact"); Some(dr) => if dr.robot_mode_code != cmd_decode_imu_and_contact.robot_mode_code { abort("cmp_decode_imu_and_contact") } } }
    }
  }
  if sub_decode_imu_and_contact.next_seq != 2UL { abort("seq2_decode_imu_and_contact") }
  match (DeepRoboticsJointTorqueCmd::sample().encode(), DeepRoboticsStateTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (DeepRoboticsJointTorqueCmd::decode(pay0), DeepRoboticsStateTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("Sender::SendCmd") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("drdds") { abort("ng") }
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
