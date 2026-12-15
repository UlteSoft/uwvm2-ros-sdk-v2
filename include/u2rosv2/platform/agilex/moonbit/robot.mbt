// Complete agilex RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.agilex.v1"
pub let default_version : UInt = 771U
pub let default_profile_id : UInt = 3566125322U
pub let profile_count : Int = 14
pub let wire_type_count : Int = 20
pub let official_record_count : Int = 20
pub let official_constant_count : Int = 14
pub let route_count : Int = 89
pub let feedback_route_count : Int = 66
pub let command_route_count : Int = 23
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_bunker_ros2_0_1_0 : UInt = 4088204024U
pub let profile_bunker_ros_0_3_3 : UInt = 1158266563U
pub let profile_hunter_ros2_0_0_0 : UInt = 602953770U
pub let profile_hunter_ros_0_0_0 : UInt = 2556491372U
pub let profile_limo_ros2_0_0_1 : UInt = 1803409470U
pub let profile_limo_ros_0_0_0 : UInt = 2011160489U
pub let profile_ranger_ros2_0_0_1 : UInt = 3843848140U
pub let profile_ranger_ros_0_1_0 : UInt = 1994716960U
pub let profile_scout_mini_omni_ros_0_3_3 : UInt = 3115481864U
pub let profile_scout_ros2_0_1_0 : UInt = 2966649747U
pub let profile_scout_ros_0_3_3 : UInt = 3566125322U
pub let profile_titan_ros_0_1_0 : UInt = 371417601U
pub let profile_tracer_ros2_0_1_0 : UInt = 3984242740U
pub let profile_tracer_ros_0_0_0 : UInt = 1704217659U
pub let wire_type_geometry_msgs_msg_vector3 : UInt = 330273489U
pub let wire_type_scout_msgs_msg_scoutbmsstatus : UInt = 756478153U
pub let wire_type_std_msgs_msg_header : UInt = 1051438685U
pub let wire_type_geometry_msgs_msg_pose : UInt = 1403995258U
pub let wire_type_scout_msgs_msg_scoutstatus : UInt = 1545351409U
pub let wire_type_geometry_msgs_msg_point : UInt = 1571244019U
pub let wire_type_tf2_msgs_msg_tfmessage : UInt = 1872740098U
pub let wire_type_scout_msgs_msg_scoutlightstate : UInt = 1904982770U
pub let wire_type_nav_msgs_msg_odometry : UInt = 1939916691U
pub let wire_type_geometry_msgs_msg_twistwithcovariance : UInt = 2430634955U
pub let wire_type_geometry_msgs_msg_twist : UInt = 2728878210U
pub let wire_type_builtin_interfaces_msg_time : UInt = 2749373673U
pub let wire_type_scout_msgs_msg_scoutmotorstate : UInt = 3246500489U
pub let wire_type_scout_msgs_msg_scoutlightcmd : UInt = 3284720527U
pub let wire_type_geometry_msgs_msg_quaternion : UInt = 3542516987U
pub let wire_type_geometry_msgs_msg_posewithcovariance : UInt = 3617021779U
pub let wire_type_geometry_msgs_msg_transform : UInt = 3634546013U
pub let wire_type_geometry_msgs_msg_transformstamped : UInt = 3741478445U
pub let wire_type_scout_msgs_msg_scoutdriverstate : UInt = 3772078606U
pub let wire_type_scout_msgs_msg_scoutrsstatus : UInt = 4263365726U
pub let const_scout_msgs_msg_scoutlightcmd_light_breath : Int = 2
pub let const_scout_msgs_msg_scoutlightcmd_light_const_off : Int = 0
pub let const_scout_msgs_msg_scoutlightcmd_light_const_on : Int = 1
pub let const_scout_msgs_msg_scoutlightcmd_light_custom : Int = 3
pub let const_scout_msgs_msg_scoutstatus_light_id_front : Int = 0
pub let const_scout_msgs_msg_scoutstatus_light_id_rear : Int = 1
pub let const_scout_msgs_msg_scoutstatus_motor_id_front_left : Int = 1
pub let const_scout_msgs_msg_scoutstatus_motor_id_front_right : Int = 0
pub let const_scout_msgs_msg_scoutstatus_motor_id_rear_left : Int = 3
pub let const_scout_msgs_msg_scoutstatus_motor_id_rear_right : Int = 2
pub let const_scout_msgs_msg_scoutstatus_base_state_normal : Int = 0
pub let const_scout_msgs_msg_scoutstatus_base_state_estop : Int = 1
pub let const_scout_msgs_msg_scoutstatus_control_mode_rc : Int = 0
pub let const_scout_msgs_msg_scoutstatus_control_mode_can : Int = 1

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
pub let agilex_ctrl_idle : Int = 0
pub let agilex_ctrl_can : Int = 1
pub let agilex_ctrl_rc : Int = 2
pub let agilex_light_const_on : Int = 1
pub let agilex_light_breath : Int = 2
pub let agilex_park_off : Int = 0
pub let agilex_park_on : Int = 1
pub let agilex_gripper_enable : Int = 1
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

pub struct AgilexChassisModeCmd {
  ctrl_mode_code : Int
  park_brake_flag : Int
  can_bus_idx : Int
  base_state_req : Int
  watchdog_ms : Int
}
pub fn AgilexChassisModeCmd::sample() -> AgilexChassisModeCmd {
  { ctrl_mode_code: 1, park_brake_flag: 0, can_bus_idx: 0, base_state_req: 1, watchdog_ms: 100 }
}
pub fn AgilexChassisModeCmd::validate(self : AgilexChassisModeCmd) -> Bool {
  if self.ctrl_mode_code < 0 || self.ctrl_mode_code > 3 { return false }
  if self.park_brake_flag < 0 || self.park_brake_flag > 1 { return false }
  if self.can_bus_idx < 0 || self.can_bus_idx > 3 { return false }
  if self.base_state_req < 0 || self.base_state_req > 4 { return false }
  if self.watchdog_ms < 20 || self.watchdog_ms > 2000 { return false }
  true
}
pub fn AgilexChassisModeCmd::encode(self : AgilexChassisModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992513)
  wros_push_i32_le(out, self.ctrl_mode_code)
  wros_push_i32_le(out, self.park_brake_flag)
  wros_push_i32_le(out, self.can_bus_idx)
  wros_push_i32_le(out, self.base_state_req)
  wros_push_i32_le(out, self.watchdog_ms)
  Some(out)
}
pub fn AgilexChassisModeCmd::decode(data : Array[Int]) -> AgilexChassisModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992513 { return None }
  let rec : AgilexChassisModeCmd = { ctrl_mode_code: wros_read_i32_le(data, 4), park_brake_flag: wros_read_i32_le(data, 8), can_bus_idx: wros_read_i32_le(data, 12), base_state_req: wros_read_i32_le(data, 16), watchdog_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AgilexTwistArmCmd {
  drive_mode_code : Int
  arm_joint_idx : Int
  linear_x_mm_s : Int
  angular_z_mrad_s : Int
  joint_pos_mrad : Int
}
pub fn AgilexTwistArmCmd::sample() -> AgilexTwistArmCmd {
  { drive_mode_code: 1, arm_joint_idx: 0, linear_x_mm_s: 600, angular_z_mrad_s: 300, joint_pos_mrad: 420 }
}
pub fn AgilexTwistArmCmd::validate(self : AgilexTwistArmCmd) -> Bool {
  if self.drive_mode_code < 0 || self.drive_mode_code > 3 { return false }
  if self.arm_joint_idx < 0 || self.arm_joint_idx > 5 { return false }
  if self.linear_x_mm_s < -3000 || self.linear_x_mm_s > 3000 { return false }
  if self.angular_z_mrad_s < -2500 || self.angular_z_mrad_s > 2500 { return false }
  if self.joint_pos_mrad < -3142 || self.joint_pos_mrad > 3142 { return false }
  true
}
pub fn AgilexTwistArmCmd::encode(self : AgilexTwistArmCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992514)
  wros_push_i32_le(out, self.drive_mode_code)
  wros_push_i32_le(out, self.arm_joint_idx)
  wros_push_i32_le(out, self.linear_x_mm_s)
  wros_push_i32_le(out, self.angular_z_mrad_s)
  wros_push_i32_le(out, self.joint_pos_mrad)
  Some(out)
}
pub fn AgilexTwistArmCmd::decode(data : Array[Int]) -> AgilexTwistArmCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992514 { return None }
  let rec : AgilexTwistArmCmd = { drive_mode_code: wros_read_i32_le(data, 4), arm_joint_idx: wros_read_i32_le(data, 8), linear_x_mm_s: wros_read_i32_le(data, 12), angular_z_mrad_s: wros_read_i32_le(data, 16), joint_pos_mrad: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AgilexPiperGripperCmd {
  gripper_enable_flag : Int
  stroke_um : Int
  effort_mn : Int
  light_mode_code : Int
  light_pct : Int
}
pub fn AgilexPiperGripperCmd::sample() -> AgilexPiperGripperCmd {
  { gripper_enable_flag: 1, stroke_um: 35000, effort_mn: 15000, light_mode_code: 1, light_pct: 80 }
}
pub fn AgilexPiperGripperCmd::validate(self : AgilexPiperGripperCmd) -> Bool {
  if self.gripper_enable_flag < 0 || self.gripper_enable_flag > 1 { return false }
  if self.stroke_um < 0 || self.stroke_um > 70000 { return false }
  if self.effort_mn < 500 || self.effort_mn > 50000 { return false }
  if self.light_mode_code < 0 || self.light_mode_code > 3 { return false }
  if self.light_pct < 0 || self.light_pct > 100 { return false }
  true
}
pub fn AgilexPiperGripperCmd::encode(self : AgilexPiperGripperCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992515)
  wros_push_i32_le(out, self.gripper_enable_flag)
  wros_push_i32_le(out, self.stroke_um)
  wros_push_i32_le(out, self.effort_mn)
  wros_push_i32_le(out, self.light_mode_code)
  wros_push_i32_le(out, self.light_pct)
  Some(out)
}
pub fn AgilexPiperGripperCmd::decode(data : Array[Int]) -> AgilexPiperGripperCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992515 { return None }
  let rec : AgilexPiperGripperCmd = { gripper_enable_flag: wros_read_i32_le(data, 4), stroke_um: wros_read_i32_le(data, 8), effort_mn: wros_read_i32_le(data, 12), light_mode_code: wros_read_i32_le(data, 16), light_pct: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AgilexPlatformTelemetry {
  ctrl_mode_code : Int
  bms_voltage_mv : Int
  bms_current_ma : Int
  meas_vel_mm_s : Int
  fault_code_word : Int
}
pub fn AgilexPlatformTelemetry::sample() -> AgilexPlatformTelemetry {
  { ctrl_mode_code: 1, bms_voltage_mv: 26400, bms_current_ma: 3200, meas_vel_mm_s: 595, fault_code_word: 0 }
}
pub fn AgilexPlatformTelemetry::validate(self : AgilexPlatformTelemetry) -> Bool {
  if self.ctrl_mode_code < 0 || self.ctrl_mode_code > 3 { return false }
  if self.bms_voltage_mv < 20000 || self.bms_voltage_mv > 30500 { return false }
  if self.bms_current_ma < -50000 || self.bms_current_ma > 50000 { return false }
  if self.meas_vel_mm_s < -3000 || self.meas_vel_mm_s > 3000 { return false }
  if self.fault_code_word < 0 || self.fault_code_word > 65535 { return false }
  true
}
pub fn AgilexPlatformTelemetry::encode(self : AgilexPlatformTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992516)
  wros_push_i32_le(out, self.ctrl_mode_code)
  wros_push_i32_le(out, self.bms_voltage_mv)
  wros_push_i32_le(out, self.bms_current_ma)
  wros_push_i32_le(out, self.meas_vel_mm_s)
  wros_push_i32_le(out, self.fault_code_word)
  Some(out)
}
pub fn AgilexPlatformTelemetry::decode(data : Array[Int]) -> AgilexPlatformTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992516 { return None }
  let rec : AgilexPlatformTelemetry = { ctrl_mode_code: wros_read_i32_le(data, 4), bms_voltage_mv: wros_read_i32_le(data, 8), bms_current_ma: wros_read_i32_le(data, 12), meas_vel_mm_s: wros_read_i32_le(data, 16), fault_code_word: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AgilexChassisModeClient {
  mut next_seq : UInt64
}
pub fn AgilexChassisModeClient::new() -> AgilexChassisModeClient { { next_seq: 1UL } }
pub fn AgilexChassisModeClient::enable_can_control_mode(self : AgilexChassisModeClient, cmd : AgilexChassisModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AgilexChassisModeClient::enable_can_control_mode_submit(self : AgilexChassisModeClient, cmd : AgilexChassisModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.enable_can_control_mode(cmd) {
    None => (22, [])
    Some(req) => transport("agilex.command.submit", capability, memory_index, req)
  }
}

pub struct AgilexMobilityArmClient {
  mut next_seq : UInt64
}
pub fn AgilexMobilityArmClient::new() -> AgilexMobilityArmClient { { next_seq: 1UL } }
pub fn AgilexMobilityArmClient::send_motion_twist_or_joint(self : AgilexMobilityArmClient, cmd : AgilexTwistArmCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AgilexMobilityArmClient::send_motion_twist_or_joint_submit(self : AgilexMobilityArmClient, cmd : AgilexTwistArmCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_motion_twist_or_joint(cmd) {
    None => (22, [])
    Some(req) => transport("agilex.command.submit", capability, memory_index, req)
  }
}

pub struct AgilexPiperGripperClient {
  mut next_seq : UInt64
}
pub fn AgilexPiperGripperClient::new() -> AgilexPiperGripperClient { { next_seq: 1UL } }
pub fn AgilexPiperGripperClient::set_gripper_and_lights(self : AgilexPiperGripperClient, cmd : AgilexPiperGripperCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AgilexPiperGripperClient::set_gripper_and_lights_submit(self : AgilexPiperGripperClient, cmd : AgilexPiperGripperCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_gripper_and_lights(cmd) {
    None => (22, [])
    Some(req) => transport("agilex.command.submit", capability, memory_index, req)
  }
}

pub struct AgilexPlatformTelemetryClient {
  mut next_seq : UInt64
}
pub fn AgilexPlatformTelemetryClient::new() -> AgilexPlatformTelemetryClient { { next_seq: 1UL } }
pub fn AgilexPlatformTelemetryClient::decode_bms_and_motion(self : AgilexPlatformTelemetryClient, cmd : AgilexPlatformTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AgilexPlatformTelemetryClient::decode_bms_and_motion_submit(self : AgilexPlatformTelemetryClient, cmd : AgilexPlatformTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_bms_and_motion(cmd) {
    None => (22, [])
    Some(req) => transport("agilex.feedback.submit", capability, memory_index, req)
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
  "ScoutBase::Connect", "ScoutBase::EnableCommandedMode", "ScoutBase::SetMotionCommand",
  "ScoutBase::SetLightCommand", "ScoutBase::GetRobotState", "ScoutBase::GetActuatorState",
  "ScoutBase::GetBmsStatus", "ScoutBase::ResetErrorStatus", "PiperInterface::EnableArm",
  "PiperInterface::DisableArm", "PiperInterface::JointCtrl", "PiperInterface::EndPoseCtrl",
  "PiperInterface::GripperCtrl", "PiperInterface::EmergencyStop", "PiperInterface::GetArmStatus",
  "PiperInterface::GetJointFeedback"
]
pub let native_group_list : Array[String] = [
  "scout_msgs", "piper_msgs", "ugv_sdk"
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