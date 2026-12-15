// Complete trossen RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.trossen.v1"
pub let default_version : UInt = 65536U
pub let default_profile_id : UInt = 2513120984U
pub let profile_count : Int = 2
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 19
pub let official_constant_count : Int = 13
pub let route_count : Int = 6
pub let feedback_route_count : Int = 2
pub let command_route_count : Int = 4
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_interbotix_ros2_2_0_0 : UInt = 3548952230U
pub let profile_interbotix_1_0_0 : UInt = 2513120984U
pub let wire_type_interbotix_xs_msgs_jointtemps : UInt = 1U
pub let const_interbotix_xs_msgs_srv_operatingmodes_mode_position : Int = 0
pub let const_interbotix_xs_msgs_srv_operatingmodes_mode_ext_position : Int = 1
pub let const_interbotix_xs_msgs_srv_operatingmodes_mode_velocity : Int = 2
pub let const_interbotix_xs_msgs_srv_operatingmodes_mode_pwm : Int = 3
pub let const_interbotix_xs_msgs_srv_torqueenable_cmd_type_group : Int = 0
pub let const_interbotix_xs_msgs_srv_torqueenable_cmd_type_single : Int = 1
pub let const_interbotix_xs_msgs_msg_jointtemps_shutdown_temp_c : Int = 80
pub let const_interbotix_xs_msgs_msg_jointsinglecommand_gripper_default_pwm : Int = 250
pub let const_interbotix_xs_msgs_srv_operatingmodes_mode_current : Int = 4
pub let const_interbotix_xs_msgs_srv_operatingmodes_mode_current_pos : Int = 5
pub let const_interbotix_xs_msgs_msg_jointtemps_warn_temp_c : Int = 70
pub let const_interbotix_xs_msgs_msg_jointsinglecommand_gripper_min_pwm : Int = 150
pub let const_interbotix_xs_msgs_msg_jointsinglecommand_gripper_max_pwm : Int = 350

extern "c" fn wros_mbt_version() -> UInt = "wros_plat_version"
extern "c" fn wros_mbt_profile() -> UInt = "wros_plat_profile"
extern "c" fn wros_mbt_verify_robot() -> Int = "wros_plat_verify_robot"
extern "c" fn wros_mbt_verify_agp() -> Int = "wros_plat_verify_agp"
extern "c" fn wros_mbt_verify_parity() -> Int = "wros_plat_verify_parity"

pub fn client_version() -> UInt { wros_mbt_version() }
pub fn client_profile() -> UInt { wros_mbt_profile() }
pub fn verify_robot_client() -> Bool { wros_mbt_verify_robot() == 1 }
pub fn verify_agp() -> Bool { wros_mbt_verify_agp() == 1 }
pub fn verify_parity() -> Bool { wros_mbt_verify_parity() == 1 }

pub fn agp_encode_page(flags : UInt, total_len : UInt64, page_offset : UInt, payload : Array[Int]) -> Array[Int]? {
  if page_offset.to_uint64() + payload.length().to_uint64() > total_len { return None }
  let out : Array[Int] = [0x41, 0x47, 0x50, 0x01]
  for i = 0; i < 4; i = i + 1 { out.push(((flags >> (8 * i)) & 0xffU).to_int()) }
  for i = 0; i < 8; i = i + 1 { out.push(((total_len >> (8 * i)) & 0xffUL).to_int()) }
  for i = 0; i < 4; i = i + 1 { out.push(((page_offset >> (8 * i)) & 0xffU).to_int()) }
  let plen = payload.length().to_uint()
  for i = 0; i < 4; i = i + 1 { out.push(((plen >> (8 * i)) & 0xffU).to_int()) }
  for i = 0; i < payload.length(); i = i + 1 { out.push(payload[i] & 0xff) }
  Some(out)
}

pub fn agp_decode_page(frame : Array[Int]) -> (UInt, UInt64, UInt, Array[Int])? {
  if frame.length() < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 { return None }
  let mut fl : UInt = 0U; let mut tl : UInt64 = 0UL; let mut off : UInt = 0U; let mut pl : UInt = 0U
  for i = 0; i < 4; i = i + 1 { fl = fl | ((frame[4 + i] & 0xff).to_uint() << (8 * i)) }
  for i = 0; i < 8; i = i + 1 { tl = tl | ((frame[8 + i] & 0xff).to_uint64() << (8 * i)) }
  for i = 0; i < 4; i = i + 1 { off = off | ((frame[16 + i] & 0xff).to_uint() << (8 * i)) }
  for i = 0; i < 4; i = i + 1 { pl = pl | ((frame[20 + i] & 0xff).to_uint() << (8 * i)) }
  if 24UL + pl.to_uint64() != frame.length().to_uint64() { return None }
  if off.to_uint64() + pl.to_uint64() > tl { return None }
  let pay : Array[Int] = []
  for i = 24; i < frame.length(); i = i + 1 { pay.push(frame[i] & 0xff) }
  Some((fl, tl, off, pay))
}

pub fn agp_page_count(total_len : UInt64, page_cap : UInt) -> UInt64 {
  if total_len == 0UL || page_cap == 0U { return 0UL }
  let c = page_cap.to_uint64()
  (total_len + c - 1UL) / c
}

pub fn driver_encode_command(seq : UInt64, payload : Array[Int]) -> Array[Int] {
  let out : Array[Int] = []
  for i = 0; i < 8; i = i + 1 {
    out.push(((seq >> (8 * i)) & 0xffUL).to_int())
  }
  for i = 0; i < payload.length(); i = i + 1 {
    out.push(payload[i] & 0xff)
  }
  out
}

pub fn driver_decode_feedback(frame : Array[Int]) -> (UInt64, Array[Int])? {
  if frame.length() < 8 { return None }
  let mut seq : UInt64 = 0
  for i = 0; i < 8; i = i + 1 {
    seq = seq | ((frame[i] & 0xff).to_uint64() << (8 * i))
  }
  let payload : Array[Int] = []
  for i = 8; i < frame.length(); i = i + 1 {
    payload.push(frame[i] & 0xff)
  }
  Some((seq, payload))
}

pub let domain_dof : Int = 6
pub let domain_control_hz : Int = 200
pub let interbotix_op_position : Int = 0
pub let interbotix_op_ext_position : Int = 1
pub let interbotix_op_velocity : Int = 2
pub let interbotix_op_pwm : Int = 3
pub let interbotix_torque_on : Int = 1
pub let interbotix_torque_off : Int = 0
pub let interbotix_gripper_release : Int = 0
pub let interbotix_gripper_grasp : Int = 1
extern "c" fn wros_mbt_dom_dof() -> UInt = "wros_plat_dom_dof"
extern "c" fn wros_mbt_dom_hz() -> UInt = "wros_plat_dom_control_hz"
extern "c" fn wros_mbt_verify_domain_workflow() -> Int = "wros_plat_verify_domain_workflow"
pub fn domain_dof_query() -> UInt { wros_mbt_dom_dof() }
pub fn domain_hz_query() -> UInt { wros_mbt_dom_hz() }
pub fn verify_domain_workflow() -> Bool { wros_mbt_verify_domain_workflow() == 1 }

fn wros_is_byte(x : Int) -> Bool { x >= 0 && x <= 255 }
fn wros_read_i32_le(b : Array[Int], off : Int) -> Int {
  let u = (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24)
  u
}
fn wros_push_i32_le(out : Array[Int], v : Int) -> Unit {
  for i = 0; i < 4; i = i + 1 { out.push((v >> (8 * i)) & 0xff) }
}

pub struct InterbotixOperatingModeCmd {
  cmd_target_type : Int
  operating_mode : Int
  torque_enable_bit : Int
  profile_vel_ms : Int
  profile_acc_ms : Int
}
pub fn InterbotixOperatingModeCmd::sample() -> InterbotixOperatingModeCmd {
  { cmd_target_type: 0, operating_mode: 0, torque_enable_bit: 1, profile_vel_ms: 1200, profile_acc_ms: 300 }
}
pub fn InterbotixOperatingModeCmd::validate(self : InterbotixOperatingModeCmd) -> Bool {
  if self.cmd_target_type < 0 || self.cmd_target_type > 2 { return false }
  if self.operating_mode < 0 || self.operating_mode > 5 { return false }
  if self.torque_enable_bit < 0 || self.torque_enable_bit > 1 { return false }
  if self.profile_vel_ms < 0 || self.profile_vel_ms > 10000 { return false }
  if self.profile_acc_ms < 0 || self.profile_acc_ms > 5000 { return false }
  true
}
pub fn InterbotixOperatingModeCmd::encode(self : InterbotixOperatingModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999425)
  wros_push_i32_le(out, self.cmd_target_type)
  wros_push_i32_le(out, self.operating_mode)
  wros_push_i32_le(out, self.torque_enable_bit)
  wros_push_i32_le(out, self.profile_vel_ms)
  wros_push_i32_le(out, self.profile_acc_ms)
  Some(out)
}
pub fn InterbotixOperatingModeCmd::decode(data : Array[Int]) -> InterbotixOperatingModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999425 { return None }
  let rec : InterbotixOperatingModeCmd = { cmd_target_type: wros_read_i32_le(data, 4), operating_mode: wros_read_i32_le(data, 8), torque_enable_bit: wros_read_i32_le(data, 12), profile_vel_ms: wros_read_i32_le(data, 16), profile_acc_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct InterbotixJointGroupCmd {
  group_idx : Int
  joint_idx : Int
  angle_mrad : Int
  moving_time_ms : Int
  accel_time_ms : Int
}
pub fn InterbotixJointGroupCmd::sample() -> InterbotixJointGroupCmd {
  { group_idx: 0, joint_idx: 1, angle_mrad: 520, moving_time_ms: 1500, accel_time_ms: 300 }
}
pub fn InterbotixJointGroupCmd::validate(self : InterbotixJointGroupCmd) -> Bool {
  if self.group_idx < 0 || self.group_idx > 4 { return false }
  if self.joint_idx < 0 || self.joint_idx > 5 { return false }
  if self.angle_mrad < -3142 || self.angle_mrad > 3142 { return false }
  if self.moving_time_ms < 10 || self.moving_time_ms > 30000 { return false }
  if self.accel_time_ms < 0 || self.accel_time_ms > 10000 { return false }
  true
}
pub fn InterbotixJointGroupCmd::encode(self : InterbotixJointGroupCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999426)
  wros_push_i32_le(out, self.group_idx)
  wros_push_i32_le(out, self.joint_idx)
  wros_push_i32_le(out, self.angle_mrad)
  wros_push_i32_le(out, self.moving_time_ms)
  wros_push_i32_le(out, self.accel_time_ms)
  Some(out)
}
pub fn InterbotixJointGroupCmd::decode(data : Array[Int]) -> InterbotixJointGroupCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999426 { return None }
  let rec : InterbotixJointGroupCmd = { group_idx: wros_read_i32_le(data, 4), joint_idx: wros_read_i32_le(data, 8), angle_mrad: wros_read_i32_le(data, 12), moving_time_ms: wros_read_i32_le(data, 16), accel_time_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct InterbotixGripperPwmCmd {
  gripper_mode_code : Int
  pwm_cmd_ticks : Int
  delay_ms : Int
  pressure_permille : Int
  sleep_pose_bit : Int
}
pub fn InterbotixGripperPwmCmd::sample() -> InterbotixGripperPwmCmd {
  { gripper_mode_code: 1, pwm_cmd_ticks: 250, delay_ms: 400, pressure_permille: 550, sleep_pose_bit: 0 }
}
pub fn InterbotixGripperPwmCmd::validate(self : InterbotixGripperPwmCmd) -> Bool {
  if self.gripper_mode_code < 0 || self.gripper_mode_code > 2 { return false }
  if self.pwm_cmd_ticks < -500 || self.pwm_cmd_ticks > 500 { return false }
  if self.delay_ms < 0 || self.delay_ms > 5000 { return false }
  if self.pressure_permille < 100 || self.pressure_permille > 1000 { return false }
  if self.sleep_pose_bit < 0 || self.sleep_pose_bit > 1 { return false }
  true
}
pub fn InterbotixGripperPwmCmd::encode(self : InterbotixGripperPwmCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999427)
  wros_push_i32_le(out, self.gripper_mode_code)
  wros_push_i32_le(out, self.pwm_cmd_ticks)
  wros_push_i32_le(out, self.delay_ms)
  wros_push_i32_le(out, self.pressure_permille)
  wros_push_i32_le(out, self.sleep_pose_bit)
  Some(out)
}
pub fn InterbotixGripperPwmCmd::decode(data : Array[Int]) -> InterbotixGripperPwmCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999427 { return None }
  let rec : InterbotixGripperPwmCmd = { gripper_mode_code: wros_read_i32_le(data, 4), pwm_cmd_ticks: wros_read_i32_le(data, 8), delay_ms: wros_read_i32_le(data, 12), pressure_permille: wros_read_i32_le(data, 16), sleep_pose_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct InterbotixArmTelemetry {
  joint_count : Int
  waist_temp_c : Int
  shoulder_temp_c : Int
  meas_q_mrad : Int
  torque_enabled_bit : Int
}
pub fn InterbotixArmTelemetry::sample() -> InterbotixArmTelemetry {
  { joint_count: 6, waist_temp_c: 41, shoulder_temp_c: 43, meas_q_mrad: 518, torque_enabled_bit: 1 }
}
pub fn InterbotixArmTelemetry::validate(self : InterbotixArmTelemetry) -> Bool {
  if self.joint_count < 1 || self.joint_count > 8 { return false }
  if self.waist_temp_c < 0 || self.waist_temp_c > 85 { return false }
  if self.shoulder_temp_c < 0 || self.shoulder_temp_c > 85 { return false }
  if self.meas_q_mrad < -3142 || self.meas_q_mrad > 3142 { return false }
  if self.torque_enabled_bit < 0 || self.torque_enabled_bit > 1 { return false }
  true
}
pub fn InterbotixArmTelemetry::encode(self : InterbotixArmTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999428)
  wros_push_i32_le(out, self.joint_count)
  wros_push_i32_le(out, self.waist_temp_c)
  wros_push_i32_le(out, self.shoulder_temp_c)
  wros_push_i32_le(out, self.meas_q_mrad)
  wros_push_i32_le(out, self.torque_enabled_bit)
  Some(out)
}
pub fn InterbotixArmTelemetry::decode(data : Array[Int]) -> InterbotixArmTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999428 { return None }
  let rec : InterbotixArmTelemetry = { joint_count: wros_read_i32_le(data, 4), waist_temp_c: wros_read_i32_le(data, 8), shoulder_temp_c: wros_read_i32_le(data, 12), meas_q_mrad: wros_read_i32_le(data, 16), torque_enabled_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct InterbotixModeConfigClient {
  mut next_seq : UInt64
}
pub fn InterbotixModeConfigClient::new() -> InterbotixModeConfigClient { { next_seq: 1UL } }
pub fn InterbotixModeConfigClient::set_operating_mode_and_torque(self : InterbotixModeConfigClient, cmd : InterbotixOperatingModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn InterbotixModeConfigClient::set_operating_mode_and_torque_submit(self : InterbotixModeConfigClient, cmd : InterbotixOperatingModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_operating_mode_and_torque(cmd) {
    None => (22, [])
    Some(req) => transport("trossen.command.submit", capability, memory_index, req)
  }
}

pub struct InterbotixJointGroupClient {
  mut next_seq : UInt64
}
pub fn InterbotixJointGroupClient::new() -> InterbotixJointGroupClient { { next_seq: 1UL } }
pub fn InterbotixJointGroupClient::publish_joint_group_command(self : InterbotixJointGroupClient, cmd : InterbotixJointGroupCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn InterbotixJointGroupClient::publish_joint_group_command_submit(self : InterbotixJointGroupClient, cmd : InterbotixJointGroupCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_joint_group_command(cmd) {
    None => (22, [])
    Some(req) => transport("trossen.command.submit", capability, memory_index, req)
  }
}

pub struct InterbotixGripperPwmClient {
  mut next_seq : UInt64
}
pub fn InterbotixGripperPwmClient::new() -> InterbotixGripperPwmClient { { next_seq: 1UL } }
pub fn InterbotixGripperPwmClient::actuate_gripper_pwm(self : InterbotixGripperPwmClient, cmd : InterbotixGripperPwmCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn InterbotixGripperPwmClient::actuate_gripper_pwm_submit(self : InterbotixGripperPwmClient, cmd : InterbotixGripperPwmCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.actuate_gripper_pwm(cmd) {
    None => (22, [])
    Some(req) => transport("trossen.command.submit", capability, memory_index, req)
  }
}

pub struct InterbotixArmTelemetryClient {
  mut next_seq : UInt64
}
pub fn InterbotixArmTelemetryClient::new() -> InterbotixArmTelemetryClient { { next_seq: 1UL } }
pub fn InterbotixArmTelemetryClient::read_joint_temps_and_loads(self : InterbotixArmTelemetryClient, cmd : InterbotixArmTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn InterbotixArmTelemetryClient::read_joint_temps_and_loads_submit(self : InterbotixArmTelemetryClient, cmd : InterbotixArmTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.read_joint_temps_and_loads(cmd) {
    None => (22, [])
    Some(req) => transport("trossen.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 8
pub let mujoco_nv : Int = 8
pub let mujoco_nu : Int = 7
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "InterbotixManipulatorXS::start_robot", "InterbotixArmXSInterface::set_ee_pose_components", "InterbotixArmXSInterface::set_joint_positions",
  "InterbotixArmXSInterface::go_to_home_pose", "InterbotixArmXSInterface::go_to_sleep_pose", "InterbotixGripperXSInterface::grasp",
  "InterbotixGripperXSInterface::release", "InterbotixRobotXSCore::robot_set_operating_modes", "InterbotixRobotXSCore::robot_torque_enable",
  "InterbotixRobotXSCore::robot_set_motor_registers", "InterbotixRobotXSCore::robot_get_motor_registers", "InterbotixRobotXSCore::robot_write_commands",
  "InterbotixManipulatorXS::stop_robot", "InterbotixArmXSInterface::set_joint_velocities", "InterbotixRobotXSCore::robot_reboot_motors",
  "InterbotixGripperXSInterface::set_pressure"
]
pub let native_group_list : Array[String] = [
  "interbotix_xs_msgs", "interbotix_xs_modules"
]
extern "c" fn wros_mbt_has_first_native_method() -> Int = "wros_plat_has_first_native_method"
extern "c" fn wros_mbt_verify_mujoco_protocol() -> Int = "wros_plat_verify_mujoco_protocol"
pub fn has_first_native_method() -> Bool { wros_mbt_has_first_native_method() == 1 }
pub fn verify_mujoco_protocol() -> Bool { wros_mbt_verify_mujoco_protocol() == 1 }
pub fn has_native_method(name : String) -> Bool {
  for i = 0; i < native_method_list.length(); i = i + 1 {
    if native_method_list[i] == name { return true }
  }
  false
}
pub fn has_native_group(name : String) -> Bool {
  for i = 0; i < native_group_list.length(); i = i + 1 {
    if native_group_list[i] == name { return true }
  }
  false
}
pub fn mujoco_admit_target_mrad(angle_mrad : Int) -> Bool {
  angle_mrad >= -1000 && angle_mrad <= 1000
}
pub fn mujoco_compute_pd_milli(target_mrad : Int, qpos_mrad : Int, qvel_mrad_s : Int) -> Int {
  let diff = target_mrad.to_int64() - qpos_mrad.to_int64()
  let num = 2000L * diff - 100L * qvel_mrad_s.to_int64()
  let q = num / 1000L
  if q > 1000L { return 1000 }
  if q < -1000L { return -1000 }
  q.to_int()
}
let mujoco_submit_template_288 : Array[Int] = [
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
  1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
  1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
  1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
  115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
  105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
  81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
  232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
  0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
  100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
  0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
  34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
  32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
  108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
  0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
]
fn wros_write_u64_le_arr(out : Array[Int], off : Int, v : UInt64) -> Unit {
  for i = 0; i < 8; i = i + 1 {
    out[off + i] = ((v >> (8 * i)) & 0xffUL).to_int()
  }
}
fn wros_mrad_f64_le_bytes(angle_mrad : Int) -> Array[Int] {
  if angle_mrad == 0 { return [0, 0, 0, 0, 0, 0, 0, 0] }
  let sign = if angle_mrad < 0 { 1 } else { 0 }
  let mut n = if angle_mrad < 0 { -angle_mrad } else { angle_mrad }
  let mut d = 1000
  let mut e = 0
  while n >= d * 2 { d = d * 2; e = e + 1 }
  while n < d { n = n * 2; e = e - 1 }
  n = n - d
  let mut hi20 = 0
  for _i = 0; _i < 20; _i = _i + 1 { n = n * 2; hi20 = hi20 * 2; if n >= d { hi20 = hi20 + 1; n = n - d } }
  let mut mid16 = 0
  for _i = 0; _i < 16; _i = _i + 1 { n = n * 2; mid16 = mid16 * 2; if n >= d { mid16 = mid16 + 1; n = n - d } }
  let mut lo16 = 0
  for _i = 0; _i < 16; _i = _i + 1 { n = n * 2; lo16 = lo16 * 2; if n >= d { lo16 = lo16 + 1; n = n - d } }
  if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1) {
    lo16 = lo16 + 1
    if lo16 == 65536 {
      lo16 = 0; mid16 = mid16 + 1
      if mid16 == 65536 { mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 { hi20 = 0; e = e + 1 } }
    }
  }
  let b45 = hi20 & 65535
  let b67 = (sign * 2048 + (e + 1023)) * 16 + ((hi20 >> 16) & 15)
  [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
}
pub fn mujoco_encode_driver_submit(seq : UInt64, deadline_ns : UInt64, angle_mrad : Int) -> Array[Int]? {
  if !mujoco_admit_target_mrad(angle_mrad) { return None }
  let out : Array[Int] = []
  for i = 0; i < 288; i = i + 1 { out.push(mujoco_submit_template_288[i]) }
  wros_write_u64_le_arr(out, 0, seq)
  wros_write_u64_le_arr(out, 8, deadline_ns)
  wros_write_u64_le_arr(out, 32, seq)
  let fb = wros_mrad_f64_le_bytes(angle_mrad)
  for i = 0; i < 8; i = i + 1 { out[256 + i] = fb[i] }
  wros_write_u64_le_arr(out, 280, deadline_ns)
  Some(out)
}
pub fn mujoco_decode_driver_result(frame : Array[Int]) -> (UInt64, UInt64, UInt64)? {
  if frame.length() < 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(frame[i]) { return None } }
  let mut st = 0UL; let mut bl = 0UL; let mut sq = 0UL
  for i = 0; i < 8; i = i + 1 {
    st = st | ((frame[i] & 0xff).to_uint64() << (8 * i))
    bl = bl | ((frame[8 + i] & 0xff).to_uint64() << (8 * i))
    sq = sq | ((frame[16 + i] & 0xff).to_uint64() << (8 * i))
  }
  Some((st, bl, sq))
}

pub extern "C" fn wros_plat_encode_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_encode_at"
pub extern "C" fn wros_plat_decode_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_decode_at"
pub extern "C" fn wros_plat_feedback_submit_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_feedback_submit_at"
pub extern "C" fn wros_plat_feedback_take_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_feedback_take_at"
pub extern "C" fn wros_plat_command_submit_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_command_submit_at"
pub extern "C" fn wros_plat_command_result_at(key : UInt64, memory : UInt, req : UInt64, n : UInt64, dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "wros_plat_command_result_at"