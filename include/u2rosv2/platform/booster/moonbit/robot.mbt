// Complete booster RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.booster.v1"
pub let default_version : UInt = 0U
pub let default_profile_id : UInt = 1381128135U
pub let profile_count : Int = 3
pub let wire_type_count : Int = 44
pub let official_record_count : Int = 44
pub let official_constant_count : Int = 22
pub let route_count : Int = 256
pub let feedback_route_count : Int = 77
pub let command_route_count : Int = 179
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_dds_0_1_0 : UInt = 2156572553U
pub let profile_robocup_0_0_0 : UInt = 3719475107U
pub let profile_ros2_0_0_0 : UInt = 1381128135U
pub let wire_type_booster_interface_msg_odometer : UInt = 133884411U
pub let wire_type_sensor_msgs_msg_image : UInt = 232456162U
pub let wire_type_geometry_msgs_msg_vector3 : UInt = 330273489U
pub let wire_type_booster_interface_msg_robotstatesmsg : UInt = 921379441U
pub let wire_type_std_msgs_msg_header : UInt = 1051438685U
pub let wire_type_booster_interface_srv_agentservice_response : UInt = 1212298560U
pub let wire_type_sensor_msgs_msg_camerainfo : UInt = 1264000006U
pub let wire_type_booster_interface_msg_handcommand : UInt = 1328383740U
pub let wire_type_geometry_msgs_msg_pose : UInt = 1403995258U
pub let wire_type_sensor_msgs_msg_pointcloud2 : UInt = 1505041768U
pub let wire_type_booster_interface_msg_buttoneventmsg : UInt = 1539807115U
pub let wire_type_booster_interface_msg_motorstate : UInt = 1566055396U
pub let wire_type_geometry_msgs_msg_point : UInt = 1571244019U
pub let wire_type_booster_interface_msg_lowcmd : UInt = 1574650312U
pub let wire_type_booster_interface_msg_falldownstate : UInt = 1590628540U
pub let wire_type_sensor_msgs_msg_imu : UInt = 1719955074U
pub let wire_type_booster_interface_msg_motorcmd : UInt = 1741710169U
pub let wire_type_booster_interface_msg_boosterapirespmsg : UInt = 1759816953U
pub let wire_type_booster_interface_msg_robotreplaytrajid : UInt = 1794595277U
pub let wire_type_tf2_msgs_msg_tfmessage : UInt = 1872740098U
pub let wire_type_booster_interface_msg_handactionstatus : UInt = 1896550415U
pub let wire_type_booster_interface_msg_remotecontrollerstate : UInt = 1912194301U
pub let wire_type_nav_msgs_msg_odometry : UInt = 1939916691U
pub let wire_type_booster_interface_msg_pronebodycontrolstatus : UInt = 2035415419U
pub let wire_type_sensor_msgs_msg_regionofinterest : UInt = 2356305858U
pub let wire_type_booster_interface_srv_agentservice_request : UInt = 2423911084U
pub let wire_type_geometry_msgs_msg_twistwithcovariance : UInt = 2430634955U
pub let wire_type_booster_interface_msg_boosterapireqmsg : UInt = 2625770875U
pub let wire_type_geometry_msgs_msg_twist : UInt = 2728878210U
pub let wire_type_builtin_interfaces_msg_time : UInt = 2749373673U
pub let wire_type_sensor_msgs_msg_jointstate : UInt = 2818941008U
pub let wire_type_booster_interface_srv_rpcservice_request : UInt = 2949663358U
pub let wire_type_booster_interface_msg_handddsmsg : UInt = 3202059037U
pub let wire_type_booster_interface_msg_imustate : UInt = 3345205692U
pub let wire_type_booster_interface_msg_handparam : UInt = 3398891788U
pub let wire_type_sensor_msgs_msg_pointfield : UInt = 3512663715U
pub let wire_type_geometry_msgs_msg_quaternion : UInt = 3542516987U
pub let wire_type_geometry_msgs_msg_posewithcovariance : UInt = 3617021779U
pub let wire_type_geometry_msgs_msg_transform : UInt = 3634546013U
pub let wire_type_booster_interface_msg_lowstate : UInt = 3714408117U
pub let wire_type_geometry_msgs_msg_transformstamped : UInt = 3741478445U
pub let wire_type_booster_interface_msg_subtitle : UInt = 3785134926U
pub let wire_type_booster_interface_srv_rpcservice_response : UInt = 3951959874U
pub let wire_type_booster_interface_msg_rawbytesmsg : UInt = 4207518768U
pub let const_booster_interface_msg_buttoneventmsg_double_click : Int = 1
pub let const_booster_interface_msg_buttoneventmsg_long_press_end : Int = 1
pub let const_booster_interface_msg_buttoneventmsg_long_press_hold : Int = 0
pub let const_booster_interface_msg_buttoneventmsg_long_press_start : Int = 1
pub let const_booster_interface_msg_buttoneventmsg_press_down : Int = 0
pub let const_booster_interface_msg_buttoneventmsg_press_up : Int = 1
pub let const_booster_interface_msg_buttoneventmsg_single_click : Int = 0
pub let const_booster_interface_msg_buttoneventmsg_triple_click : Int = 0
pub let const_booster_interface_msg_falldownstate_has_fallen : Int = 2
pub let const_booster_interface_msg_falldownstate_is_falling : Int = 1
pub let const_booster_interface_msg_falldownstate_is_getting_up : Int = 3
pub let const_booster_interface_msg_falldownstate_is_ready : Int = 0
pub let const_booster_interface_msg_lowcmd_cmd_type_parallel : Int = 0
pub let const_booster_interface_msg_lowcmd_cmd_type_serial : Int = 1
pub let const_sensor_msgs_msg_pointfield_float32 : Int = 7
pub let const_sensor_msgs_msg_pointfield_float64 : Int = 8
pub let const_sensor_msgs_msg_pointfield_int16 : Int = 3
pub let const_sensor_msgs_msg_pointfield_int32 : Int = 5
pub let const_sensor_msgs_msg_pointfield_int8 : Int = 1
pub let const_sensor_msgs_msg_pointfield_uint16 : Int = 4
pub let const_sensor_msgs_msg_pointfield_uint32 : Int = 6
pub let const_sensor_msgs_msg_pointfield_uint8 : Int = 2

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

pub let domain_dof : Int = 23
pub let domain_control_hz : Int = 500
pub let booster_mode_damping : Int = 0
pub let booster_mode_prepare : Int = 1
pub let booster_mode_walking : Int = 2
pub let booster_mode_custom : Int = 3
pub let booster_hand_left : Int = 0
pub let booster_hand_right : Int = 1
pub let booster_led_ready : Int = 2
pub let booster_subtitle_en : Int = 1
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

pub struct BoosterLocoModeCmd {
  loco_mode_code : Int
  prepare_height_mm : Int
  gait_enable_bit : Int
  recover_trigger_bit : Int
  api_token_id : Int
}
pub fn BoosterLocoModeCmd::sample() -> BoosterLocoModeCmd {
  { loco_mode_code: 2, prepare_height_mm: 680, gait_enable_bit: 1, recover_trigger_bit: 0, api_token_id: 2001 }
}
pub fn BoosterLocoModeCmd::validate(self : BoosterLocoModeCmd) -> Bool {
  if self.loco_mode_code < 0 || self.loco_mode_code > 5 { return false }
  if self.prepare_height_mm < 200 || self.prepare_height_mm > 900 { return false }
  if self.gait_enable_bit < 0 || self.gait_enable_bit > 1 { return false }
  if self.recover_trigger_bit < 0 || self.recover_trigger_bit > 1 { return false }
  if self.api_token_id < 1000 || self.api_token_id > 9999 { return false }
  true
}
pub fn BoosterLocoModeCmd::encode(self : BoosterLocoModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992769)
  wros_push_i32_le(out, self.loco_mode_code)
  wros_push_i32_le(out, self.prepare_height_mm)
  wros_push_i32_le(out, self.gait_enable_bit)
  wros_push_i32_le(out, self.recover_trigger_bit)
  wros_push_i32_le(out, self.api_token_id)
  Some(out)
}
pub fn BoosterLocoModeCmd::decode(data : Array[Int]) -> BoosterLocoModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992769 { return None }
  let rec : BoosterLocoModeCmd = { loco_mode_code: wros_read_i32_le(data, 4), prepare_height_mm: wros_read_i32_le(data, 8), gait_enable_bit: wros_read_i32_le(data, 12), recover_trigger_bit: wros_read_i32_le(data, 16), api_token_id: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct BoosterLowMotorCmd {
  motor_slot_idx : Int
  pos_q_mrad : Int
  vel_dq_mrad_s : Int
  kp_gain_milli : Int
  kd_gain_milli : Int
}
pub fn BoosterLowMotorCmd::sample() -> BoosterLowMotorCmd {
  { motor_slot_idx: 4, pos_q_mrad: 350, vel_dq_mrad_s: 900, kp_gain_milli: 45000, kd_gain_milli: 2500 }
}
pub fn BoosterLowMotorCmd::validate(self : BoosterLowMotorCmd) -> Bool {
  if self.motor_slot_idx < 0 || self.motor_slot_idx > 22 { return false }
  if self.pos_q_mrad < -3142 || self.pos_q_mrad > 3142 { return false }
  if self.vel_dq_mrad_s < -8000 || self.vel_dq_mrad_s > 8000 { return false }
  if self.kp_gain_milli < 0 || self.kp_gain_milli > 500000 { return false }
  if self.kd_gain_milli < 0 || self.kd_gain_milli > 50000 { return false }
  true
}
pub fn BoosterLowMotorCmd::encode(self : BoosterLowMotorCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992770)
  wros_push_i32_le(out, self.motor_slot_idx)
  wros_push_i32_le(out, self.pos_q_mrad)
  wros_push_i32_le(out, self.vel_dq_mrad_s)
  wros_push_i32_le(out, self.kp_gain_milli)
  wros_push_i32_le(out, self.kd_gain_milli)
  Some(out)
}
pub fn BoosterLowMotorCmd::decode(data : Array[Int]) -> BoosterLowMotorCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992770 { return None }
  let rec : BoosterLowMotorCmd = { motor_slot_idx: wros_read_i32_le(data, 4), pos_q_mrad: wros_read_i32_le(data, 8), vel_dq_mrad_s: wros_read_i32_le(data, 12), kp_gain_milli: wros_read_i32_le(data, 16), kd_gain_milli: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct BoosterHeadHandAuxCmd {
  hand_side_code : Int
  head_pitch_mrad : Int
  head_yaw_mrad : Int
  hand_close_permille : Int
  led_pattern_code : Int
}
pub fn BoosterHeadHandAuxCmd::sample() -> BoosterHeadHandAuxCmd {
  { hand_side_code: 0, head_pitch_mrad: 150, head_yaw_mrad: -100, hand_close_permille: 500, led_pattern_code: 2 }
}
pub fn BoosterHeadHandAuxCmd::validate(self : BoosterHeadHandAuxCmd) -> Bool {
  if self.hand_side_code < 0 || self.hand_side_code > 1 { return false }
  if self.head_pitch_mrad < -600 || self.head_pitch_mrad > 600 { return false }
  if self.head_yaw_mrad < -1200 || self.head_yaw_mrad > 1200 { return false }
  if self.hand_close_permille < 0 || self.hand_close_permille > 1000 { return false }
  if self.led_pattern_code < 0 || self.led_pattern_code > 7 { return false }
  true
}
pub fn BoosterHeadHandAuxCmd::encode(self : BoosterHeadHandAuxCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992771)
  wros_push_i32_le(out, self.hand_side_code)
  wros_push_i32_le(out, self.head_pitch_mrad)
  wros_push_i32_le(out, self.head_yaw_mrad)
  wros_push_i32_le(out, self.hand_close_permille)
  wros_push_i32_le(out, self.led_pattern_code)
  Some(out)
}
pub fn BoosterHeadHandAuxCmd::decode(data : Array[Int]) -> BoosterHeadHandAuxCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992771 { return None }
  let rec : BoosterHeadHandAuxCmd = { hand_side_code: wros_read_i32_le(data, 4), head_pitch_mrad: wros_read_i32_le(data, 8), head_yaw_mrad: wros_read_i32_le(data, 12), hand_close_permille: wros_read_i32_le(data, 16), led_pattern_code: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct BoosterDiagTelemetry {
  loco_mode_code : Int
  imu_pitch_mrad : Int
  body_vx_mm_s : Int
  batt_soc_pct : Int
  temp_max_mc : Int
}
pub fn BoosterDiagTelemetry::sample() -> BoosterDiagTelemetry {
  { loco_mode_code: 2, imu_pitch_mrad: 12, body_vx_mm_s: 800, batt_soc_pct: 89, temp_max_mc: 41200 }
}
pub fn BoosterDiagTelemetry::validate(self : BoosterDiagTelemetry) -> Bool {
  if self.loco_mode_code < 0 || self.loco_mode_code > 5 { return false }
  if self.imu_pitch_mrad < -1570 || self.imu_pitch_mrad > 1570 { return false }
  if self.body_vx_mm_s < -2000 || self.body_vx_mm_s > 2500 { return false }
  if self.batt_soc_pct < 0 || self.batt_soc_pct > 100 { return false }
  if self.temp_max_mc < -10000 || self.temp_max_mc > 95000 { return false }
  true
}
pub fn BoosterDiagTelemetry::encode(self : BoosterDiagTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992772)
  wros_push_i32_le(out, self.loco_mode_code)
  wros_push_i32_le(out, self.imu_pitch_mrad)
  wros_push_i32_le(out, self.body_vx_mm_s)
  wros_push_i32_le(out, self.batt_soc_pct)
  wros_push_i32_le(out, self.temp_max_mc)
  Some(out)
}
pub fn BoosterDiagTelemetry::decode(data : Array[Int]) -> BoosterDiagTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992772 { return None }
  let rec : BoosterDiagTelemetry = { loco_mode_code: wros_read_i32_le(data, 4), imu_pitch_mrad: wros_read_i32_le(data, 8), body_vx_mm_s: wros_read_i32_le(data, 12), batt_soc_pct: wros_read_i32_le(data, 16), temp_max_mc: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct BoosterLocoModeClient {
  mut next_seq : UInt64
}
pub fn BoosterLocoModeClient::new() -> BoosterLocoModeClient { { next_seq: 1UL } }
pub fn BoosterLocoModeClient::change_locomotion_mode(self : BoosterLocoModeClient, cmd : BoosterLocoModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn BoosterLocoModeClient::change_locomotion_mode_submit(self : BoosterLocoModeClient, cmd : BoosterLocoModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.change_locomotion_mode(cmd) {
    None => (22, [])
    Some(req) => transport("booster.command.submit", capability, memory_index, req)
  }
}

pub struct BoosterLowMotorClient {
  mut next_seq : UInt64
}
pub fn BoosterLowMotorClient::new() -> BoosterLowMotorClient { { next_seq: 1UL } }
pub fn BoosterLowMotorClient::publish_low_level_motor_cmd(self : BoosterLowMotorClient, cmd : BoosterLowMotorCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn BoosterLowMotorClient::publish_low_level_motor_cmd_submit(self : BoosterLowMotorClient, cmd : BoosterLowMotorCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_low_level_motor_cmd(cmd) {
    None => (22, [])
    Some(req) => transport("booster.command.submit", capability, memory_index, req)
  }
}

pub struct BoosterHeadHandAuxClient {
  mut next_seq : UInt64
}
pub fn BoosterHeadHandAuxClient::new() -> BoosterHeadHandAuxClient { { next_seq: 1UL } }
pub fn BoosterHeadHandAuxClient::rotate_head_and_control_hand(self : BoosterHeadHandAuxClient, cmd : BoosterHeadHandAuxCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn BoosterHeadHandAuxClient::rotate_head_and_control_hand_submit(self : BoosterHeadHandAuxClient, cmd : BoosterHeadHandAuxCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.rotate_head_and_control_hand(cmd) {
    None => (22, [])
    Some(req) => transport("booster.command.submit", capability, memory_index, req)
  }
}

pub struct BoosterDiagTelemetryClient {
  mut next_seq : UInt64
}
pub fn BoosterDiagTelemetryClient::new() -> BoosterDiagTelemetryClient { { next_seq: 1UL } }
pub fn BoosterDiagTelemetryClient::decode_imu_and_motor_diag(self : BoosterDiagTelemetryClient, cmd : BoosterDiagTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn BoosterDiagTelemetryClient::decode_imu_and_motor_diag_submit(self : BoosterDiagTelemetryClient, cmd : BoosterDiagTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_imu_and_motor_diag(cmd) {
    None => (22, [])
    Some(req) => transport("booster.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 30
pub let mujoco_nv : Int = 29
pub let mujoco_nu : Int = 23
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "B1LocoClient::Init", "B1LocoClient::ChangeMode", "B1LocoClient::Move",
  "B1LocoClient::RotateHead", "B1LocoClient::GetMode", "B1LocoClient::ControlDexterousHand",
  "B1LocoClient::WaveHand", "B1LocoClient::Handshake", "B1LocoClient::SwitchHandEndEffectorControlMode",
  "B1LocoClient::SendApiRequest", "B1LowClient::Init", "B1LowClient::PublishLowCmd",
  "B1LowClient::SubscribeLowState", "B1LowClient::SubscribeImu", "B1LowClient::SubscribeOdometer",
  "B1AudioClient::SubscribeSubtitle"
]
pub let native_group_list : Array[String] = [
  "booster_interface", "booster_robotics_sdk"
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