// Complete ufactory RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.ufactory.v1"
pub let default_version : UInt = 65536U
pub let default_profile_id : UInt = 740312003U
pub let profile_count : Int = 2
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 20
pub let official_constant_count : Int = 13
pub let route_count : Int = 6
pub let feedback_route_count : Int = 2
pub let command_route_count : Int = 4
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_xarm_ros2_2_0_0 : UInt = 2924500240U
pub let profile_xarm_ros_1_0_0 : UInt = 740312003U
pub let wire_type_xarm_msgs_iostate : UInt = 1U
pub let const_xarm_msgs_msg_robotmsg_mode_pos_traj : Int = 0
pub let const_xarm_msgs_msg_robotmsg_mode_servo_j : Int = 1
pub let const_xarm_msgs_msg_robotmsg_mode_teach_j : Int = 2
pub let const_xarm_msgs_msg_robotmsg_mode_cart_vel : Int = 5
pub let const_xarm_msgs_msg_robotmsg_state_sport : Int = 1
pub let const_xarm_msgs_msg_robotmsg_state_ready : Int = 2
pub let const_xarm_msgs_msg_robotmsg_state_stop : Int = 4
pub let const_xarm_msgs_msg_iostate_digital_port_count : Int = 8
pub let const_xarm_msgs_msg_robotmsg_state_pause : Int = 3
pub let const_xarm_msgs_msg_robotmsg_state_sys_error : Int = 5
pub let const_xarm_msgs_msg_robotmsg_mode_cart_linear : Int = 4
pub let const_xarm_msgs_msg_robotmsg_mode_jog : Int = 6
pub let const_xarm_msgs_msg_iostate_cgpio_input_count : Int = 16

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

pub let domain_dof : Int = 7
pub let domain_control_hz : Int = 250
pub let xarm_mode_pos_traj : Int = 0
pub let xarm_mode_servo_j : Int = 1
pub let xarm_mode_joint_teach : Int = 2
pub let xarm_mode_cart_vel : Int = 5
pub let xarm_state_sport : Int = 1
pub let xarm_state_ready : Int = 2
pub let xarm_state_stop : Int = 4
pub let xarm_err_none : Int = 0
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

pub struct XArmAxisStateModeCmd {
  motion_enable_bit : Int
  ctrl_mode_code : Int
  robot_state_req : Int
  clean_error_bit : Int
  axis_dof_cnt : Int
}
pub fn XArmAxisStateModeCmd::sample() -> XArmAxisStateModeCmd {
  { motion_enable_bit: 1, ctrl_mode_code: 1, robot_state_req: 0, clean_error_bit: 1, axis_dof_cnt: 7 }
}
pub fn XArmAxisStateModeCmd::validate(self : XArmAxisStateModeCmd) -> Bool {
  if self.motion_enable_bit < 0 || self.motion_enable_bit > 1 { return false }
  if self.ctrl_mode_code < 0 || self.ctrl_mode_code > 7 { return false }
  if self.robot_state_req < 0 || self.robot_state_req > 5 { return false }
  if self.clean_error_bit < 0 || self.clean_error_bit > 1 { return false }
  if self.axis_dof_cnt < 5 || self.axis_dof_cnt > 7 { return false }
  true
}
pub fn XArmAxisStateModeCmd::encode(self : XArmAxisStateModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999937)
  wros_push_i32_le(out, self.motion_enable_bit)
  wros_push_i32_le(out, self.ctrl_mode_code)
  wros_push_i32_le(out, self.robot_state_req)
  wros_push_i32_le(out, self.clean_error_bit)
  wros_push_i32_le(out, self.axis_dof_cnt)
  Some(out)
}
pub fn XArmAxisStateModeCmd::decode(data : Array[Int]) -> XArmAxisStateModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999937 { return None }
  let rec : XArmAxisStateModeCmd = { motion_enable_bit: wros_read_i32_le(data, 4), ctrl_mode_code: wros_read_i32_le(data, 8), robot_state_req: wros_read_i32_le(data, 12), clean_error_bit: wros_read_i32_le(data, 16), axis_dof_cnt: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct XArmServoJointCmd {
  servo_stream_bit : Int
  axis_index : Int
  angle_mdeg : Int
  speed_mdeg_s : Int
  acc_mdeg_s2 : Int
}
pub fn XArmServoJointCmd::sample() -> XArmServoJointCmd {
  { servo_stream_bit: 1, axis_index: 2, angle_mdeg: 45000, speed_mdeg_s: 30000, acc_mdeg_s2: 60000 }
}
pub fn XArmServoJointCmd::validate(self : XArmServoJointCmd) -> Bool {
  if self.servo_stream_bit < 0 || self.servo_stream_bit > 1 { return false }
  if self.axis_index < 0 || self.axis_index > 6 { return false }
  if self.angle_mdeg < -360000 || self.angle_mdeg > 360000 { return false }
  if self.speed_mdeg_s < 100 || self.speed_mdeg_s > 180000 { return false }
  if self.acc_mdeg_s2 < 100 || self.acc_mdeg_s2 > 500000 { return false }
  true
}
pub fn XArmServoJointCmd::encode(self : XArmServoJointCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999938)
  wros_push_i32_le(out, self.servo_stream_bit)
  wros_push_i32_le(out, self.axis_index)
  wros_push_i32_le(out, self.angle_mdeg)
  wros_push_i32_le(out, self.speed_mdeg_s)
  wros_push_i32_le(out, self.acc_mdeg_s2)
  Some(out)
}
pub fn XArmServoJointCmd::decode(data : Array[Int]) -> XArmServoJointCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999938 { return None }
  let rec : XArmServoJointCmd = { servo_stream_bit: wros_read_i32_le(data, 4), axis_index: wros_read_i32_le(data, 8), angle_mdeg: wros_read_i32_le(data, 12), speed_mdeg_s: wros_read_i32_le(data, 16), acc_mdeg_s2: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct XArmGripperIoCmd {
  gripper_enable_bit : Int
  gripper_pos_ticks : Int
  gripper_speed_ticks : Int
  tgpio_do_mask : Int
  cgpio_do_mask : Int
}
pub fn XArmGripperIoCmd::sample() -> XArmGripperIoCmd {
  { gripper_enable_bit: 1, gripper_pos_ticks: 450, gripper_speed_ticks: 1500, tgpio_do_mask: 1, cgpio_do_mask: 2 }
}
pub fn XArmGripperIoCmd::validate(self : XArmGripperIoCmd) -> Bool {
  if self.gripper_enable_bit < 0 || self.gripper_enable_bit > 1 { return false }
  if self.gripper_pos_ticks < 0 || self.gripper_pos_ticks > 850 { return false }
  if self.gripper_speed_ticks < 100 || self.gripper_speed_ticks > 5000 { return false }
  if self.tgpio_do_mask < 0 || self.tgpio_do_mask > 3 { return false }
  if self.cgpio_do_mask < 0 || self.cgpio_do_mask > 255 { return false }
  true
}
pub fn XArmGripperIoCmd::encode(self : XArmGripperIoCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999939)
  wros_push_i32_le(out, self.gripper_enable_bit)
  wros_push_i32_le(out, self.gripper_pos_ticks)
  wros_push_i32_le(out, self.gripper_speed_ticks)
  wros_push_i32_le(out, self.tgpio_do_mask)
  wros_push_i32_le(out, self.cgpio_do_mask)
  Some(out)
}
pub fn XArmGripperIoCmd::decode(data : Array[Int]) -> XArmGripperIoCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999939 { return None }
  let rec : XArmGripperIoCmd = { gripper_enable_bit: wros_read_i32_le(data, 4), gripper_pos_ticks: wros_read_i32_le(data, 8), gripper_speed_ticks: wros_read_i32_le(data, 12), tgpio_do_mask: wros_read_i32_le(data, 16), cgpio_do_mask: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct XArmRealtimeTelemetry {
  err_code : Int
  warn_code : Int
  digital_io_word : Int
  meas_q_mdeg : Int
  collision_sens : Int
}
pub fn XArmRealtimeTelemetry::sample() -> XArmRealtimeTelemetry {
  { err_code: 0, warn_code: 0, digital_io_word: 1, meas_q_mdeg: 44990, collision_sens: 3 }
}
pub fn XArmRealtimeTelemetry::validate(self : XArmRealtimeTelemetry) -> Bool {
  if self.err_code < 0 || self.err_code > 255 { return false }
  if self.warn_code < 0 || self.warn_code > 255 { return false }
  if self.digital_io_word < 0 || self.digital_io_word > 65535 { return false }
  if self.meas_q_mdeg < -360000 || self.meas_q_mdeg > 360000 { return false }
  if self.collision_sens < 0 || self.collision_sens > 5 { return false }
  true
}
pub fn XArmRealtimeTelemetry::encode(self : XArmRealtimeTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999940)
  wros_push_i32_le(out, self.err_code)
  wros_push_i32_le(out, self.warn_code)
  wros_push_i32_le(out, self.digital_io_word)
  wros_push_i32_le(out, self.meas_q_mdeg)
  wros_push_i32_le(out, self.collision_sens)
  Some(out)
}
pub fn XArmRealtimeTelemetry::decode(data : Array[Int]) -> XArmRealtimeTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999940 { return None }
  let rec : XArmRealtimeTelemetry = { err_code: wros_read_i32_le(data, 4), warn_code: wros_read_i32_le(data, 8), digital_io_word: wros_read_i32_le(data, 12), meas_q_mdeg: wros_read_i32_le(data, 16), collision_sens: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct XArmMotionStateClient {
  mut next_seq : UInt64
}
pub fn XArmMotionStateClient::new() -> XArmMotionStateClient { { next_seq: 1UL } }
pub fn XArmMotionStateClient::enable_and_configure_mode(self : XArmMotionStateClient, cmd : XArmAxisStateModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn XArmMotionStateClient::enable_and_configure_mode_submit(self : XArmMotionStateClient, cmd : XArmAxisStateModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.enable_and_configure_mode(cmd) {
    None => (22, [])
    Some(req) => transport("ufactory.command.submit", capability, memory_index, req)
  }
}

pub struct XArmServoMotionClient {
  mut next_seq : UInt64
}
pub fn XArmServoMotionClient::new() -> XArmServoMotionClient { { next_seq: 1UL } }
pub fn XArmServoMotionClient::send_servo_joint_setpoint(self : XArmServoMotionClient, cmd : XArmServoJointCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn XArmServoMotionClient::send_servo_joint_setpoint_submit(self : XArmServoMotionClient, cmd : XArmServoJointCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_servo_joint_setpoint(cmd) {
    None => (22, [])
    Some(req) => transport("ufactory.command.submit", capability, memory_index, req)
  }
}

pub struct XArmGripperCioClient {
  mut next_seq : UInt64
}
pub fn XArmGripperCioClient::new() -> XArmGripperCioClient { { next_seq: 1UL } }
pub fn XArmGripperCioClient::control_gripper_and_gpio(self : XArmGripperCioClient, cmd : XArmGripperIoCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn XArmGripperCioClient::control_gripper_and_gpio_submit(self : XArmGripperCioClient, cmd : XArmGripperIoCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.control_gripper_and_gpio(cmd) {
    None => (22, [])
    Some(req) => transport("ufactory.command.submit", capability, memory_index, req)
  }
}

pub struct XArmRealtimeTelemetryClient {
  mut next_seq : UInt64
}
pub fn XArmRealtimeTelemetryClient::new() -> XArmRealtimeTelemetryClient { { next_seq: 1UL } }
pub fn XArmRealtimeTelemetryClient::decode_io_and_error_state(self : XArmRealtimeTelemetryClient, cmd : XArmRealtimeTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn XArmRealtimeTelemetryClient::decode_io_and_error_state_submit(self : XArmRealtimeTelemetryClient, cmd : XArmRealtimeTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_io_and_error_state(cmd) {
    None => (22, [])
    Some(req) => transport("ufactory.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 6
pub let mujoco_nv : Int = 6
pub let mujoco_nu : Int = 6
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "XArmAPI::motion_enable", "XArmAPI::set_mode", "XArmAPI::set_state",
  "XArmAPI::clean_error", "XArmAPI::clean_warn", "XArmAPI::set_servo_angle",
  "XArmAPI::set_servo_angle_j", "XArmAPI::set_position", "XArmAPI::set_servo_cartesian",
  "XArmAPI::set_gripper_enable", "XArmAPI::set_gripper_position", "XArmAPI::set_tgpio_digital",
  "XArmAPI::set_cgpio_digital", "XArmAPI::get_state", "XArmAPI::get_err_warn_code",
  "XArmAPI::emergency_stop"
]
pub let native_group_list : Array[String] = [
  "xarm_msgs", "xarm_api", "XArmAPI"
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