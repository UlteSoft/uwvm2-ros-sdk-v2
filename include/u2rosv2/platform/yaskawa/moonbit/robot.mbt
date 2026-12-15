// Complete yaskawa RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.yaskawa.v1"
pub let default_version : UInt = 512U
pub let default_profile_id : UInt = 2733954916U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 19
pub let official_constant_count : Int = 13
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_motoros2_0_2_0 : UInt = 2733954916U
pub let wire_type_motoros2_interfaces_errorinfo : UInt = 1U
pub let const_motoros2_interfaces_msg_motionready_ready : Int = 0
pub let const_motoros2_interfaces_msg_motionready_not_ready_unspecified : Int = 1
pub let const_motoros2_interfaces_msg_motionready_not_ready_alarm : Int = 2
pub let const_motoros2_interfaces_msg_motionready_not_ready_hold : Int = 4
pub let const_motoros2_interfaces_msg_queueresultenum_queue_success : Int = 0
pub let const_motoros2_interfaces_msg_queueresultenum_queue_busy : Int = 1
pub let const_motoros2_interfaces_msg_errorinfo_err_not_in_remote : Int = 1027
pub let const_motoros2_interfaces_srv_starttrajmode_result_ok : Int = 0
pub let const_motoros2_interfaces_msg_motionready_not_ready_estop : Int = 8
pub let const_motoros2_interfaces_msg_motionready_not_ready_servo_off : Int = 16
pub let const_motoros2_interfaces_msg_queueresultenum_queue_invalid_data : Int = 2
pub let const_motoros2_interfaces_msg_errorinfo_err_invalid_frame : Int = 1028
pub let const_motoros2_interfaces_srv_starttrajmode_result_not_ready : Int = 1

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
pub let domain_control_hz : Int = 250
pub let motoros2_ready_code : Int = 0
pub let motoros2_servos_on : Int = 1
pub let motoros2_traj_active : Int = 1
pub let motoros2_traj_abort : Int = 2
pub let motoros2_err_not_ready : Int = 1027
pub let motoros2_io_input : Int = 0
pub let motoros2_io_output : Int = 1
pub let motoros2_group_r1 : Int = 0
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

pub struct MotoRos2TrajModeCmd {
  traj_mode_op : Int
  servo_enable_bit : Int
  motion_group_idx : Int
  clear_alarm_bit : Int
  watchdog_ms : Int
}
pub fn MotoRos2TrajModeCmd::sample() -> MotoRos2TrajModeCmd {
  { traj_mode_op: 1, servo_enable_bit: 1, motion_group_idx: 0, clear_alarm_bit: 1, watchdog_ms: 100 }
}
pub fn MotoRos2TrajModeCmd::validate(self : MotoRos2TrajModeCmd) -> Bool {
  if self.traj_mode_op < 0 || self.traj_mode_op > 3 { return false }
  if self.servo_enable_bit < 0 || self.servo_enable_bit > 1 { return false }
  if self.motion_group_idx < 0 || self.motion_group_idx > 3 { return false }
  if self.clear_alarm_bit < 0 || self.clear_alarm_bit > 1 { return false }
  if self.watchdog_ms < 10 || self.watchdog_ms > 5000 { return false }
  true
}
pub fn MotoRos2TrajModeCmd::encode(self : MotoRos2TrajModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000961)
  wros_push_i32_le(out, self.traj_mode_op)
  wros_push_i32_le(out, self.servo_enable_bit)
  wros_push_i32_le(out, self.motion_group_idx)
  wros_push_i32_le(out, self.clear_alarm_bit)
  wros_push_i32_le(out, self.watchdog_ms)
  Some(out)
}
pub fn MotoRos2TrajModeCmd::decode(data : Array[Int]) -> MotoRos2TrajModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000961 { return None }
  let rec : MotoRos2TrajModeCmd = { traj_mode_op: wros_read_i32_le(data, 4), servo_enable_bit: wros_read_i32_le(data, 8), motion_group_idx: wros_read_i32_le(data, 12), clear_alarm_bit: wros_read_i32_le(data, 16), watchdog_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct MotoRos2JointTrajPtCmd {
  group_idx : Int
  joint_idx : Int
  pos_mrad : Int
  vel_mrad_s : Int
  time_from_start_ms : Int
}
pub fn MotoRos2JointTrajPtCmd::sample() -> MotoRos2JointTrajPtCmd {
  { group_idx: 0, joint_idx: 2, pos_mrad: 523, vel_mrad_s: 800, time_from_start_ms: 40 }
}
pub fn MotoRos2JointTrajPtCmd::validate(self : MotoRos2JointTrajPtCmd) -> Bool {
  if self.group_idx < 0 || self.group_idx > 3 { return false }
  if self.joint_idx < 0 || self.joint_idx > 5 { return false }
  if self.pos_mrad < -3142 || self.pos_mrad > 3142 { return false }
  if self.vel_mrad_s < -4000 || self.vel_mrad_s > 4000 { return false }
  if self.time_from_start_ms < 4 || self.time_from_start_ms > 30000 { return false }
  true
}
pub fn MotoRos2JointTrajPtCmd::encode(self : MotoRos2JointTrajPtCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000962)
  wros_push_i32_le(out, self.group_idx)
  wros_push_i32_le(out, self.joint_idx)
  wros_push_i32_le(out, self.pos_mrad)
  wros_push_i32_le(out, self.vel_mrad_s)
  wros_push_i32_le(out, self.time_from_start_ms)
  Some(out)
}
pub fn MotoRos2JointTrajPtCmd::decode(data : Array[Int]) -> MotoRos2JointTrajPtCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000962 { return None }
  let rec : MotoRos2JointTrajPtCmd = { group_idx: wros_read_i32_le(data, 4), joint_idx: wros_read_i32_le(data, 8), pos_mrad: wros_read_i32_le(data, 12), vel_mrad_s: wros_read_i32_le(data, 16), time_from_start_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct MotoRos2SingleIoCmd {
  io_write_bit : Int
  io_address : Int
  io_byte_val : Int
  group_io_width : Int
  register_val : Int
}
pub fn MotoRos2SingleIoCmd::sample() -> MotoRos2SingleIoCmd {
  { io_write_bit: 1, io_address: 1001, io_byte_val: 1, group_io_width: 8, register_val: 42 }
}
pub fn MotoRos2SingleIoCmd::validate(self : MotoRos2SingleIoCmd) -> Bool {
  if self.io_write_bit < 0 || self.io_write_bit > 1 { return false }
  if self.io_address < 1 || self.io_address > 4096 { return false }
  if self.io_byte_val < 0 || self.io_byte_val > 255 { return false }
  if self.group_io_width < 1 || self.group_io_width > 16 { return false }
  if self.register_val < 0 || self.register_val > 65535 { return false }
  true
}
pub fn MotoRos2SingleIoCmd::encode(self : MotoRos2SingleIoCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000963)
  wros_push_i32_le(out, self.io_write_bit)
  wros_push_i32_le(out, self.io_address)
  wros_push_i32_le(out, self.io_byte_val)
  wros_push_i32_le(out, self.group_io_width)
  wros_push_i32_le(out, self.register_val)
  Some(out)
}
pub fn MotoRos2SingleIoCmd::decode(data : Array[Int]) -> MotoRos2SingleIoCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000963 { return None }
  let rec : MotoRos2SingleIoCmd = { io_write_bit: wros_read_i32_le(data, 4), io_address: wros_read_i32_le(data, 8), io_byte_val: wros_read_i32_le(data, 12), group_io_width: wros_read_i32_le(data, 16), register_val: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct MotoRos2ControllerTelemetry {
  motion_ready_bit : Int
  error_code : Int
  servos_on_bit : Int
  meas_q_mrad : Int
  teach_pendant_mode : Int
}
pub fn MotoRos2ControllerTelemetry::sample() -> MotoRos2ControllerTelemetry {
  { motion_ready_bit: 1, error_code: 1027, servos_on_bit: 1, meas_q_mrad: 522, teach_pendant_mode: 2 }
}
pub fn MotoRos2ControllerTelemetry::validate(self : MotoRos2ControllerTelemetry) -> Bool {
  if self.motion_ready_bit < 0 || self.motion_ready_bit > 1 { return false }
  if self.error_code < 0 || self.error_code > 9999 { return false }
  if self.servos_on_bit < 0 || self.servos_on_bit > 1 { return false }
  if self.meas_q_mrad < -3142 || self.meas_q_mrad > 3142 { return false }
  if self.teach_pendant_mode < 0 || self.teach_pendant_mode > 2 { return false }
  true
}
pub fn MotoRos2ControllerTelemetry::encode(self : MotoRos2ControllerTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000964)
  wros_push_i32_le(out, self.motion_ready_bit)
  wros_push_i32_le(out, self.error_code)
  wros_push_i32_le(out, self.servos_on_bit)
  wros_push_i32_le(out, self.meas_q_mrad)
  wros_push_i32_le(out, self.teach_pendant_mode)
  Some(out)
}
pub fn MotoRos2ControllerTelemetry::decode(data : Array[Int]) -> MotoRos2ControllerTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000964 { return None }
  let rec : MotoRos2ControllerTelemetry = { motion_ready_bit: wros_read_i32_le(data, 4), error_code: wros_read_i32_le(data, 8), servos_on_bit: wros_read_i32_le(data, 12), meas_q_mrad: wros_read_i32_le(data, 16), teach_pendant_mode: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct MotoRos2ServoModeClient {
  mut next_seq : UInt64
}
pub fn MotoRos2ServoModeClient::new() -> MotoRos2ServoModeClient { { next_seq: 1UL } }
pub fn MotoRos2ServoModeClient::start_trajectory_mode(self : MotoRos2ServoModeClient, cmd : MotoRos2TrajModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn MotoRos2ServoModeClient::start_trajectory_mode_submit(self : MotoRos2ServoModeClient, cmd : MotoRos2TrajModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.start_trajectory_mode(cmd) {
    None => (22, [])
    Some(req) => transport("yaskawa.command.submit", capability, memory_index, req)
  }
}

pub struct MotoRos2TrajQueueClient {
  mut next_seq : UInt64
}
pub fn MotoRos2TrajQueueClient::new() -> MotoRos2TrajQueueClient { { next_seq: 1UL } }
pub fn MotoRos2TrajQueueClient::send_joint_trajectory_point(self : MotoRos2TrajQueueClient, cmd : MotoRos2JointTrajPtCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn MotoRos2TrajQueueClient::send_joint_trajectory_point_submit(self : MotoRos2TrajQueueClient, cmd : MotoRos2JointTrajPtCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_joint_trajectory_point(cmd) {
    None => (22, [])
    Some(req) => transport("yaskawa.command.submit", capability, memory_index, req)
  }
}

pub struct MotoRos2IoRegisterClient {
  mut next_seq : UInt64
}
pub fn MotoRos2IoRegisterClient::new() -> MotoRos2IoRegisterClient { { next_seq: 1UL } }
pub fn MotoRos2IoRegisterClient::write_single_io_address(self : MotoRos2IoRegisterClient, cmd : MotoRos2SingleIoCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn MotoRos2IoRegisterClient::write_single_io_address_submit(self : MotoRos2IoRegisterClient, cmd : MotoRos2SingleIoCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.write_single_io_address(cmd) {
    None => (22, [])
    Some(req) => transport("yaskawa.command.submit", capability, memory_index, req)
  }
}

pub struct MotoRos2StatusTelemetryClient {
  mut next_seq : UInt64
}
pub fn MotoRos2StatusTelemetryClient::new() -> MotoRos2StatusTelemetryClient { { next_seq: 1UL } }
pub fn MotoRos2StatusTelemetryClient::decode_error_info_and_status(self : MotoRos2StatusTelemetryClient, cmd : MotoRos2ControllerTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn MotoRos2StatusTelemetryClient::decode_error_info_and_status_submit(self : MotoRos2StatusTelemetryClient, cmd : MotoRos2ControllerTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_error_info_and_status(cmd) {
    None => (22, [])
    Some(req) => transport("yaskawa.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 7
pub let mujoco_nv : Int = 7
pub let mujoco_nu : Int = 0
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "MotoRos2::Init", "MotoRos2::StartTrajMode", "MotoRos2::StopTrajMode",
  "MotoRos2::ResetError", "MotoRos2::StartPointQueueMode", "MotoRos2::QueueTrajPoint",
  "MotoRos2::ReadSingleIO", "MotoRos2::WriteSingleIO", "MotoRos2::ReadGroupIO",
  "MotoRos2::WriteGroupIO", "MotoRos2::ReadMRegister", "MotoRos2::WriteMRegister",
  "MotoRos2::GetMotionReady", "MotoRos2::GetErrorInfo", "MotoRos2::SelectTool",
  "MotoRos2::StopPointQueueMode"
]
pub let native_group_list : Array[String] = [
  "motoros2_interfaces", "motoros2_client_interface"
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