// Complete robotis RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.robotis.v1"
pub let default_version : UInt = 66054U
pub let default_profile_id : UInt = 169880558U
pub let profile_count : Int = 2
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 18
pub let official_constant_count : Int = 16
pub let route_count : Int = 6
pub let feedback_route_count : Int = 2
pub let command_route_count : Int = 4
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_turtlebot3_ros2_2_2_6 : UInt = 2017983292U
pub let profile_turtlebot3_1_2_6 : UInt = 169880558U
pub let wire_type_turtlebot3_msgs_sensorstate : UInt = 1U
pub let const_turtlebot3_msgs_sensorstate_bumper_forward : Int = 1
pub let const_turtlebot3_msgs_sensorstate_bumper_backward : Int = 2
pub let const_turtlebot3_msgs_sensorstate_cliff : Int = 1
pub let const_turtlebot3_msgs_sensorstate_sonar : Int = 1
pub let const_turtlebot3_msgs_sensorstate_illumination : Int = 1
pub let const_turtlebot3_msgs_sensorstate_button0 : Int = 1
pub let const_turtlebot3_msgs_sensorstate_button1 : Int = 2
pub let const_turtlebot3_msgs_sensorstate_error_left_motor : Int = 1
pub let const_turtlebot3_msgs_sensorstate_error_right_motor : Int = 2
pub let const_turtlebot3_msgs_sensorstate_torque_on : Int = 1
pub let const_turtlebot3_msgs_sensorstate_torque_off : Int = 2
pub let const_turtlebot3_msgs_sensorstate_torque_disable : Int = 0
pub let const_turtlebot3_msgs_sensorstate_torque_enable : Int = 1
pub let const_dynamixel_sdk_protocol_version_2_0 : Int = 2
pub let const_dynamixel_sdk_comm_success : Int = 0
pub let const_dynamixel_sdk_comm_tx_fail : Int = -1001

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
pub let dxl_torque_disable : Int = 0
pub let dxl_torque_enable : Int = 1
pub let dxl_mode_current : Int = 0
pub let dxl_mode_velocity : Int = 1
pub let dxl_mode_position : Int = 3
pub let dxl_mode_ext_position : Int = 4
pub let tb3_bumper_none : Int = 0
pub let dxl_comm_success : Int = 0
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

pub struct DynamixelOperatingModeCmd {
  dxl_motor_id : Int
  operating_mode : Int
  torque_enable_bit : Int
  protocol_ver : Int
  baudrate_code : Int
}
pub fn DynamixelOperatingModeCmd::sample() -> DynamixelOperatingModeCmd {
  { dxl_motor_id: 1, operating_mode: 3, torque_enable_bit: 1, protocol_ver: 2, baudrate_code: 3 }
}
pub fn DynamixelOperatingModeCmd::validate(self : DynamixelOperatingModeCmd) -> Bool {
  if self.dxl_motor_id < 1 || self.dxl_motor_id > 252 { return false }
  if self.operating_mode < 0 || self.operating_mode > 16 { return false }
  if self.torque_enable_bit < 0 || self.torque_enable_bit > 1 { return false }
  if self.protocol_ver < 1 || self.protocol_ver > 2 { return false }
  if self.baudrate_code < 0 || self.baudrate_code > 7 { return false }
  true
}
pub fn DynamixelOperatingModeCmd::encode(self : DynamixelOperatingModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998401)
  wros_push_i32_le(out, self.dxl_motor_id)
  wros_push_i32_le(out, self.operating_mode)
  wros_push_i32_le(out, self.torque_enable_bit)
  wros_push_i32_le(out, self.protocol_ver)
  wros_push_i32_le(out, self.baudrate_code)
  Some(out)
}
pub fn DynamixelOperatingModeCmd::decode(data : Array[Int]) -> DynamixelOperatingModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998401 { return None }
  let rec : DynamixelOperatingModeCmd = { dxl_motor_id: wros_read_i32_le(data, 4), operating_mode: wros_read_i32_le(data, 8), torque_enable_bit: wros_read_i32_le(data, 12), protocol_ver: wros_read_i32_le(data, 16), baudrate_code: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DynamixelSyncGoalCmd {
  servo_count : Int
  target_motor_id : Int
  goal_tick_pos : Int
  profile_vel_ticks : Int
  goal_current_ma : Int
}
pub fn DynamixelSyncGoalCmd::sample() -> DynamixelSyncGoalCmd {
  { servo_count: 4, target_motor_id: 2, goal_tick_pos: 2048, profile_vel_ticks: 150, goal_current_ma: 600 }
}
pub fn DynamixelSyncGoalCmd::validate(self : DynamixelSyncGoalCmd) -> Bool {
  if self.servo_count < 1 || self.servo_count > 12 { return false }
  if self.target_motor_id < 1 || self.target_motor_id > 252 { return false }
  if self.goal_tick_pos < -1048575 || self.goal_tick_pos > 1048575 { return false }
  if self.profile_vel_ticks < 0 || self.profile_vel_ticks > 32767 { return false }
  if self.goal_current_ma < -5000 || self.goal_current_ma > 5000 { return false }
  true
}
pub fn DynamixelSyncGoalCmd::encode(self : DynamixelSyncGoalCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998402)
  wros_push_i32_le(out, self.servo_count)
  wros_push_i32_le(out, self.target_motor_id)
  wros_push_i32_le(out, self.goal_tick_pos)
  wros_push_i32_le(out, self.profile_vel_ticks)
  wros_push_i32_le(out, self.goal_current_ma)
  Some(out)
}
pub fn DynamixelSyncGoalCmd::decode(data : Array[Int]) -> DynamixelSyncGoalCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998402 { return None }
  let rec : DynamixelSyncGoalCmd = { servo_count: wros_read_i32_le(data, 4), target_motor_id: wros_read_i32_le(data, 8), goal_tick_pos: wros_read_i32_le(data, 12), profile_vel_ticks: wros_read_i32_le(data, 16), goal_current_ma: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DynamixelRegisterIoCmd {
  reg_addr : Int
  reg_width_bytes : Int
  reg_val : Int
  tb3_sound_id : Int
  led_status_bit : Int
}
pub fn DynamixelRegisterIoCmd::sample() -> DynamixelRegisterIoCmd {
  { reg_addr: 116, reg_width_bytes: 4, reg_val: 2048, tb3_sound_id: 1, led_status_bit: 1 }
}
pub fn DynamixelRegisterIoCmd::validate(self : DynamixelRegisterIoCmd) -> Bool {
  if self.reg_addr < 0 || self.reg_addr > 650 { return false }
  if self.reg_width_bytes < 1 || self.reg_width_bytes > 4 { return false }
  if self.reg_val < -1000000 || self.reg_val > 1000000 { return false }
  if self.tb3_sound_id < 0 || self.tb3_sound_id > 6 { return false }
  if self.led_status_bit < 0 || self.led_status_bit > 1 { return false }
  true
}
pub fn DynamixelRegisterIoCmd::encode(self : DynamixelRegisterIoCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998403)
  wros_push_i32_le(out, self.reg_addr)
  wros_push_i32_le(out, self.reg_width_bytes)
  wros_push_i32_le(out, self.reg_val)
  wros_push_i32_le(out, self.tb3_sound_id)
  wros_push_i32_le(out, self.led_status_bit)
  Some(out)
}
pub fn DynamixelRegisterIoCmd::decode(data : Array[Int]) -> DynamixelRegisterIoCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998403 { return None }
  let rec : DynamixelRegisterIoCmd = { reg_addr: wros_read_i32_le(data, 4), reg_width_bytes: wros_read_i32_le(data, 8), reg_val: wros_read_i32_le(data, 12), tb3_sound_id: wros_read_i32_le(data, 16), led_status_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DynamixelBusTelemetry {
  bumper_state_mask : Int
  batt_voltage_mv : Int
  left_enc_ticks : Int
  right_enc_ticks : Int
  hw_err_status : Int
}
pub fn DynamixelBusTelemetry::sample() -> DynamixelBusTelemetry {
  { bumper_state_mask: 0, batt_voltage_mv: 11800, left_enc_ticks: 4096, right_enc_ticks: 4100, hw_err_status: 0 }
}
pub fn DynamixelBusTelemetry::validate(self : DynamixelBusTelemetry) -> Bool {
  if self.bumper_state_mask < 0 || self.bumper_state_mask > 15 { return false }
  if self.batt_voltage_mv < 9500 || self.batt_voltage_mv > 13200 { return false }
  if self.left_enc_ticks < -10000000 || self.left_enc_ticks > 10000000 { return false }
  if self.right_enc_ticks < -10000000 || self.right_enc_ticks > 10000000 { return false }
  if self.hw_err_status < 0 || self.hw_err_status > 255 { return false }
  true
}
pub fn DynamixelBusTelemetry::encode(self : DynamixelBusTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998404)
  wros_push_i32_le(out, self.bumper_state_mask)
  wros_push_i32_le(out, self.batt_voltage_mv)
  wros_push_i32_le(out, self.left_enc_ticks)
  wros_push_i32_le(out, self.right_enc_ticks)
  wros_push_i32_le(out, self.hw_err_status)
  Some(out)
}
pub fn DynamixelBusTelemetry::decode(data : Array[Int]) -> DynamixelBusTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998404 { return None }
  let rec : DynamixelBusTelemetry = { bumper_state_mask: wros_read_i32_le(data, 4), batt_voltage_mv: wros_read_i32_le(data, 8), left_enc_ticks: wros_read_i32_le(data, 12), right_enc_ticks: wros_read_i32_le(data, 16), hw_err_status: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct DynamixelTorqueModeClient {
  mut next_seq : UInt64
}
pub fn DynamixelTorqueModeClient::new() -> DynamixelTorqueModeClient { { next_seq: 1UL } }
pub fn DynamixelTorqueModeClient::set_operating_mode_and_torque(self : DynamixelTorqueModeClient, cmd : DynamixelOperatingModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DynamixelTorqueModeClient::set_operating_mode_and_torque_submit(self : DynamixelTorqueModeClient, cmd : DynamixelOperatingModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_operating_mode_and_torque(cmd) {
    None => (22, [])
    Some(req) => transport("robotis.command.submit", capability, memory_index, req)
  }
}

pub struct DynamixelSyncWriteClient {
  mut next_seq : UInt64
}
pub fn DynamixelSyncWriteClient::new() -> DynamixelSyncWriteClient { { next_seq: 1UL } }
pub fn DynamixelSyncWriteClient::group_sync_write_goal_positions(self : DynamixelSyncWriteClient, cmd : DynamixelSyncGoalCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DynamixelSyncWriteClient::group_sync_write_goal_positions_submit(self : DynamixelSyncWriteClient, cmd : DynamixelSyncGoalCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.group_sync_write_goal_positions(cmd) {
    None => (22, [])
    Some(req) => transport("robotis.command.submit", capability, memory_index, req)
  }
}

pub struct DynamixelControlTableClient {
  mut next_seq : UInt64
}
pub fn DynamixelControlTableClient::new() -> DynamixelControlTableClient { { next_seq: 1UL } }
pub fn DynamixelControlTableClient::write_control_table_register(self : DynamixelControlTableClient, cmd : DynamixelRegisterIoCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DynamixelControlTableClient::write_control_table_register_submit(self : DynamixelControlTableClient, cmd : DynamixelRegisterIoCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.write_control_table_register(cmd) {
    None => (22, [])
    Some(req) => transport("robotis.command.submit", capability, memory_index, req)
  }
}

pub struct DynamixelBusTelemetryClient {
  mut next_seq : UInt64
}
pub fn DynamixelBusTelemetryClient::new() -> DynamixelBusTelemetryClient { { next_seq: 1UL } }
pub fn DynamixelBusTelemetryClient::decode_turtle_bot3_sensor_state(self : DynamixelBusTelemetryClient, cmd : DynamixelBusTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn DynamixelBusTelemetryClient::decode_turtle_bot3_sensor_state_submit(self : DynamixelBusTelemetryClient, cmd : DynamixelBusTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_turtle_bot3_sensor_state(cmd) {
    None => (22, [])
    Some(req) => transport("robotis.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 27
pub let mujoco_nv : Int = 26
pub let mujoco_nu : Int = 20
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "PortHandler::openPort", "PortHandler::setBaudRate", "PacketHandler::ping",
  "PacketHandler::write1ByteTxRx", "PacketHandler::write4ByteTxRx", "PacketHandler::read4ByteTxRx",
  "GroupSyncWrite::addParam", "GroupSyncWrite::txPacket", "GroupSyncRead::txRxPacket",
  "GroupBulkWrite::txPacket", "GroupBulkRead::txRxPacket", "TurtleBot3::drive",
  "TurtleBot3::setSound", "TurtleBot3::getSensorState", "PortHandler::closePort",
  "PacketHandler::getRxPacketError"
]
pub let native_group_list : Array[String] = [
  "dynamixel_sdk", "turtlebot3_msgs", "dynamixel_workbench_msgs"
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