// Complete nvidia RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.nvidia.v1"
pub let default_version : UInt = 196864U
pub let default_profile_id : UInt = 4155559655U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 19
pub let official_constant_count : Int = 13
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_isaac_nova_3_1_0 : UInt = 4155559655U
pub let wire_type_isaac_ros_nova_interfaces_encoderticks : UInt = 1U
pub let const_isaac_ros_nova_interfaces_msg_correlatedtimestamp_sync_ptp_locked : Int = 1
pub let const_isaac_ros_nova_interfaces_msg_correlatedtimestamp_sync_phc_ready : Int = 2
pub let const_isaac_ros_nova_interfaces_msg_encoderticks_wheel_left : Int = 0
pub let const_isaac_ros_nova_interfaces_msg_encoderticks_wheel_right : Int = 1
pub let const_isaac_ros_nova_interfaces_msg_novadiagnostics_orin_nominal : Int = 0
pub let const_isaac_ros_nova_interfaces_msg_novadiagnostics_orin_thermal_warn : Int = 1
pub let const_nav2_controller_nav_cmd_autonomous : Int = 2
pub let const_isaac_ros_segway_rmp_rmp_enable_motors : Int = 1
pub let const_isaac_ros_nova_interfaces_msg_novadiagnostics_orin_thermal_crit : Int = 2
pub let const_isaac_ros_nova_interfaces_msg_correlatedtimestamp_sync_holdover : Int = 3
pub let const_isaac_ros_segway_rmp_rmp_disable_motors : Int = 0
pub let const_nav2_controller_nav_cmd_teleop : Int = 1
pub let const_isaac_ros_nova_nova_carter_dof : Int = 2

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

pub let domain_dof : Int = 4
pub let domain_control_hz : Int = 100
pub let nova_state_unconfigured : Int = 1
pub let nova_state_active : Int = 3
pub let nova_nav_teleop : Int = 1
pub let nova_nav_autonomous : Int = 2
pub let nova_hawk_sync_on : Int = 1
pub let nova_lidar_xt32 : Int = 2
pub let nova_correlate_ok : Int = 0
pub let nova_fault_none : Int = 0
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

pub struct NovaLifecycleModeCmd {
  lifecycle_req_code : Int
  nav_mode_code : Int
  rmp_drive_enable : Int
  sensor_rig_mask : Int
  watchdog_ms : Int
}
pub fn NovaLifecycleModeCmd::sample() -> NovaLifecycleModeCmd {
  { lifecycle_req_code: 3, nav_mode_code: 2, rmp_drive_enable: 1, sensor_rig_mask: 15, watchdog_ms: 200 }
}
pub fn NovaLifecycleModeCmd::validate(self : NovaLifecycleModeCmd) -> Bool {
  if self.lifecycle_req_code < 1 || self.lifecycle_req_code > 4 { return false }
  if self.nav_mode_code < 0 || self.nav_mode_code > 3 { return false }
  if self.rmp_drive_enable < 0 || self.rmp_drive_enable > 1 { return false }
  if self.sensor_rig_mask < 0 || self.sensor_rig_mask > 63 { return false }
  if self.watchdog_ms < 20 || self.watchdog_ms > 5000 { return false }
  true
}
pub fn NovaLifecycleModeCmd::encode(self : NovaLifecycleModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996865)
  wros_push_i32_le(out, self.lifecycle_req_code)
  wros_push_i32_le(out, self.nav_mode_code)
  wros_push_i32_le(out, self.rmp_drive_enable)
  wros_push_i32_le(out, self.sensor_rig_mask)
  wros_push_i32_le(out, self.watchdog_ms)
  Some(out)
}
pub fn NovaLifecycleModeCmd::decode(data : Array[Int]) -> NovaLifecycleModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996865 { return None }
  let rec : NovaLifecycleModeCmd = { lifecycle_req_code: wros_read_i32_le(data, 4), nav_mode_code: wros_read_i32_le(data, 8), rmp_drive_enable: wros_read_i32_le(data, 12), sensor_rig_mask: wros_read_i32_le(data, 16), watchdog_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct NovaChassisNavCmd {
  cmd_priority_code : Int
  vx_mm_s : Int
  vy_mm_s : Int
  wz_mrad_s : Int
  wheel_limit_rpm : Int
}
pub fn NovaChassisNavCmd::sample() -> NovaChassisNavCmd {
  { cmd_priority_code: 2, vx_mm_s: 1100, vy_mm_s: 0, wz_mrad_s: 350, wheel_limit_rpm: 180 }
}
pub fn NovaChassisNavCmd::validate(self : NovaChassisNavCmd) -> Bool {
  if self.cmd_priority_code < 0 || self.cmd_priority_code > 4 { return false }
  if self.vx_mm_s < -2000 || self.vx_mm_s > 2000 { return false }
  if self.vy_mm_s < -500 || self.vy_mm_s > 500 { return false }
  if self.wz_mrad_s < -2500 || self.wz_mrad_s > 2500 { return false }
  if self.wheel_limit_rpm < 10 || self.wheel_limit_rpm > 400 { return false }
  true
}
pub fn NovaChassisNavCmd::encode(self : NovaChassisNavCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996866)
  wros_push_i32_le(out, self.cmd_priority_code)
  wros_push_i32_le(out, self.vx_mm_s)
  wros_push_i32_le(out, self.vy_mm_s)
  wros_push_i32_le(out, self.wz_mrad_s)
  wros_push_i32_le(out, self.wheel_limit_rpm)
  Some(out)
}
pub fn NovaChassisNavCmd::decode(data : Array[Int]) -> NovaChassisNavCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996866 { return None }
  let rec : NovaChassisNavCmd = { cmd_priority_code: wros_read_i32_le(data, 4), vx_mm_s: wros_read_i32_le(data, 8), vy_mm_s: wros_read_i32_le(data, 12), wz_mrad_s: wros_read_i32_le(data, 16), wheel_limit_rpm: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct NovaSensorSyncCmd {
  sync_enable_bit : Int
  hawk_fps_hz : Int
  lidar_hz : Int
  ptp_offset_us : Int
  exposure_us : Int
}
pub fn NovaSensorSyncCmd::sample() -> NovaSensorSyncCmd {
  { sync_enable_bit: 1, hawk_fps_hz: 30, lidar_hz: 10, ptp_offset_us: 12, exposure_us: 8500 }
}
pub fn NovaSensorSyncCmd::validate(self : NovaSensorSyncCmd) -> Bool {
  if self.sync_enable_bit < 0 || self.sync_enable_bit > 1 { return false }
  if self.hawk_fps_hz < 10 || self.hawk_fps_hz > 60 { return false }
  if self.lidar_hz < 5 || self.lidar_hz > 20 { return false }
  if self.ptp_offset_us < -1000 || self.ptp_offset_us > 1000 { return false }
  if self.exposure_us < 100 || self.exposure_us > 30000 { return false }
  true
}
pub fn NovaSensorSyncCmd::encode(self : NovaSensorSyncCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996867)
  wros_push_i32_le(out, self.sync_enable_bit)
  wros_push_i32_le(out, self.hawk_fps_hz)
  wros_push_i32_le(out, self.lidar_hz)
  wros_push_i32_le(out, self.ptp_offset_us)
  wros_push_i32_le(out, self.exposure_us)
  Some(out)
}
pub fn NovaSensorSyncCmd::decode(data : Array[Int]) -> NovaSensorSyncCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996867 { return None }
  let rec : NovaSensorSyncCmd = { sync_enable_bit: wros_read_i32_le(data, 4), hawk_fps_hz: wros_read_i32_le(data, 8), lidar_hz: wros_read_i32_le(data, 12), ptp_offset_us: wros_read_i32_le(data, 16), exposure_us: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct NovaHealthTelemetry {
  platform_state_code : Int
  left_ticks_delta : Int
  right_ticks_delta : Int
  correlate_err_us : Int
  orin_temp_mc : Int
}
pub fn NovaHealthTelemetry::sample() -> NovaHealthTelemetry {
  { platform_state_code: 3, left_ticks_delta: 2048, right_ticks_delta: 2052, correlate_err_us: 45, orin_temp_mc: 54200 }
}
pub fn NovaHealthTelemetry::validate(self : NovaHealthTelemetry) -> Bool {
  if self.platform_state_code < 1 || self.platform_state_code > 4 { return false }
  if self.left_ticks_delta < -100000 || self.left_ticks_delta > 100000 { return false }
  if self.right_ticks_delta < -100000 || self.right_ticks_delta > 100000 { return false }
  if self.correlate_err_us < 0 || self.correlate_err_us > 5000 { return false }
  if self.orin_temp_mc < 0 || self.orin_temp_mc > 95000 { return false }
  true
}
pub fn NovaHealthTelemetry::encode(self : NovaHealthTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996868)
  wros_push_i32_le(out, self.platform_state_code)
  wros_push_i32_le(out, self.left_ticks_delta)
  wros_push_i32_le(out, self.right_ticks_delta)
  wros_push_i32_le(out, self.correlate_err_us)
  wros_push_i32_le(out, self.orin_temp_mc)
  Some(out)
}
pub fn NovaHealthTelemetry::decode(data : Array[Int]) -> NovaHealthTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996868 { return None }
  let rec : NovaHealthTelemetry = { platform_state_code: wros_read_i32_le(data, 4), left_ticks_delta: wros_read_i32_le(data, 8), right_ticks_delta: wros_read_i32_le(data, 12), correlate_err_us: wros_read_i32_le(data, 16), orin_temp_mc: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct NovaSystemLifecycleClient {
  mut next_seq : UInt64
}
pub fn NovaSystemLifecycleClient::new() -> NovaSystemLifecycleClient { { next_seq: 1UL } }
pub fn NovaSystemLifecycleClient::activate_nova_manager(self : NovaSystemLifecycleClient, cmd : NovaLifecycleModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn NovaSystemLifecycleClient::activate_nova_manager_submit(self : NovaSystemLifecycleClient, cmd : NovaLifecycleModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.activate_nova_manager(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia.command.submit", capability, memory_index, req)
  }
}

pub struct NovaOdometryNavClient {
  mut next_seq : UInt64
}
pub fn NovaOdometryNavClient::new() -> NovaOdometryNavClient { { next_seq: 1UL } }
pub fn NovaOdometryNavClient::send_carter_twist_command(self : NovaOdometryNavClient, cmd : NovaChassisNavCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn NovaOdometryNavClient::send_carter_twist_command_submit(self : NovaOdometryNavClient, cmd : NovaChassisNavCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_carter_twist_command(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia.command.submit", capability, memory_index, req)
  }
}

pub struct NovaHawkSensorSyncClient {
  mut next_seq : UInt64
}
pub fn NovaHawkSensorSyncClient::new() -> NovaHawkSensorSyncClient { { next_seq: 1UL } }
pub fn NovaHawkSensorSyncClient::configure_hawk_ptp_sync(self : NovaHawkSensorSyncClient, cmd : NovaSensorSyncCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn NovaHawkSensorSyncClient::configure_hawk_ptp_sync_submit(self : NovaHawkSensorSyncClient, cmd : NovaSensorSyncCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.configure_hawk_ptp_sync(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia.command.submit", capability, memory_index, req)
  }
}

pub struct NovaHealthTelemetryClient {
  mut next_seq : UInt64
}
pub fn NovaHealthTelemetryClient::new() -> NovaHealthTelemetryClient { { next_seq: 1UL } }
pub fn NovaHealthTelemetryClient::decode_encoder_ticks(self : NovaHealthTelemetryClient, cmd : NovaHealthTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn NovaHealthTelemetryClient::decode_encoder_ticks_submit(self : NovaHealthTelemetryClient, cmd : NovaHealthTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_encoder_ticks(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 15
pub let mujoco_nv : Int = 14
pub let mujoco_nu : Int = 8
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "NovaNode::OnConfigure", "NovaNode::OnActivate", "CorrelatedTimestampDriver::Publish",
  "EncoderTicksNode::PublishTicks", "HawkDriverNode::StartStream", "LidarDriverNode::StartScan",
  "SegwayRmpNode::SendCmdVel", "SegwayRmpNode::GetOdometry", "SegwayRmpNode::GetBatteryState",
  "NovaPreflightChecker::RunAll", "NovaDiagAggregator::Collect", "PtpClockSync::CheckOffset",
  "NovaNode::OnDeactivate", "SegwayRmpNode::ResetOdometry", "CorrelatedTimestampDriver::Sync",
  "PtpClockSync::GetClockState"
]
pub let native_group_list : Array[String] = [
  "isaac_ros_nova_interfaces", "isaac_ros_nova", "isaac_ros_segway_rmp"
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