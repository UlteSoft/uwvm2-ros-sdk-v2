// Complete limx RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.limx.v1"
pub let default_version : UInt = 65536U
pub let default_profile_id : UInt = 1313700722U
pub let profile_count : Int = 2
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 18
pub let official_constant_count : Int = 13
pub let route_count : Int = 6
pub let feedback_route_count : Int = 2
pub let command_route_count : Int = 4
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_limxsdk_ros2_1_0_0 : UInt = 3293243281U
pub let profile_limxsdk_1_0_0 : UInt = 1313700722U
pub let wire_type_limxsdk_msg_perception_msgs_heightestimateresult : UInt = 1U
pub let const_limxsdk_msg_robotcmd_mode_set_zero : Int = 0
pub let const_limxsdk_msg_robotcmd_mode_stand : Int = 1
pub let const_limxsdk_msg_robotcmd_mode_walk : Int = 2
pub let const_limxsdk_msg_robotcmd_mode_damping : Int = 3
pub let const_limxsdk_msg_diagnosticvalue_diag_ok : Int = 0
pub let const_limxsdk_msg_diagnosticvalue_diag_warn : Int = 1
pub let const_limxsdk_msg_diagnosticvalue_diag_error : Int = 2
pub let const_limxsdk_msg_robotstate_pointfoot_dof : Int = 6
pub let const_limxsdk_msg_robotcmd_mode_calibration : Int = 4
pub let const_limxsdk_msg_diagnosticvalue_diag_fatal : Int = 3
pub let const_limxsdk_msg_robotstate_humanoid_dof : Int = 31
pub let const_limxsdk_msg_robotstate_wheeledbiped_dof : Int = 8
pub let const_limxsdk_msg_safetylimit_default_control_hz : Int = 500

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

pub let domain_dof : Int = 12
pub let domain_control_hz : Int = 1000
pub let limx_mode_idle : Int = 0
pub let limx_mode_stand : Int = 1
pub let limx_mode_walk : Int = 2
pub let limx_mode_damping : Int = 3
pub let limx_motor_kp_active : Int = 1
pub let limx_percept_flat : Int = 0
pub let limx_percept_stairs : Int = 1
pub let limx_imu_calib_ok : Int = 1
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

pub struct LimxLocomotionModeCmd {
  loco_mode_code : Int
  percept_mode_code : Int
  motor_enable_bit : Int
  stand_height_mm : Int
  watchdog_ms : Int
}
pub fn LimxLocomotionModeCmd::sample() -> LimxLocomotionModeCmd {
  { loco_mode_code: 2, percept_mode_code: 1, motor_enable_bit: 1, stand_height_mm: 620, watchdog_ms: 50 }
}
pub fn LimxLocomotionModeCmd::validate(self : LimxLocomotionModeCmd) -> Bool {
  if self.loco_mode_code < 0 || self.loco_mode_code > 5 { return false }
  if self.percept_mode_code < 0 || self.percept_mode_code > 3 { return false }
  if self.motor_enable_bit < 0 || self.motor_enable_bit > 1 { return false }
  if self.stand_height_mm < 350 || self.stand_height_mm > 850 { return false }
  if self.watchdog_ms < 5 || self.watchdog_ms > 2000 { return false }
  true
}
pub fn LimxLocomotionModeCmd::encode(self : LimxLocomotionModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996609)
  wros_push_i32_le(out, self.loco_mode_code)
  wros_push_i32_le(out, self.percept_mode_code)
  wros_push_i32_le(out, self.motor_enable_bit)
  wros_push_i32_le(out, self.stand_height_mm)
  wros_push_i32_le(out, self.watchdog_ms)
  Some(out)
}
pub fn LimxLocomotionModeCmd::decode(data : Array[Int]) -> LimxLocomotionModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996609 { return None }
  let rec : LimxLocomotionModeCmd = { loco_mode_code: wros_read_i32_le(data, 4), percept_mode_code: wros_read_i32_le(data, 8), motor_enable_bit: wros_read_i32_le(data, 12), stand_height_mm: wros_read_i32_le(data, 16), watchdog_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct LimxPointFootMotorCmd {
  leg_slot_idx : Int
  motor_idx : Int
  q_des_mrad : Int
  dq_des_mrad_s : Int
  tau_ff_mnm : Int
}
pub fn LimxPointFootMotorCmd::sample() -> LimxPointFootMotorCmd {
  { leg_slot_idx: 0, motor_idx: 2, q_des_mrad: -450, dq_des_mrad_s: 800, tau_ff_mnm: 9500 }
}
pub fn LimxPointFootMotorCmd::validate(self : LimxPointFootMotorCmd) -> Bool {
  if self.leg_slot_idx < 0 || self.leg_slot_idx > 1 { return false }
  if self.motor_idx < 0 || self.motor_idx > 11 { return false }
  if self.q_des_mrad < -3142 || self.q_des_mrad > 3142 { return false }
  if self.dq_des_mrad_s < -12000 || self.dq_des_mrad_s > 12000 { return false }
  if self.tau_ff_mnm < -80000 || self.tau_ff_mnm > 80000 { return false }
  true
}
pub fn LimxPointFootMotorCmd::encode(self : LimxPointFootMotorCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996610)
  wros_push_i32_le(out, self.leg_slot_idx)
  wros_push_i32_le(out, self.motor_idx)
  wros_push_i32_le(out, self.q_des_mrad)
  wros_push_i32_le(out, self.dq_des_mrad_s)
  wros_push_i32_le(out, self.tau_ff_mnm)
  Some(out)
}
pub fn LimxPointFootMotorCmd::decode(data : Array[Int]) -> LimxPointFootMotorCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996610 { return None }
  let rec : LimxPointFootMotorCmd = { leg_slot_idx: wros_read_i32_le(data, 4), motor_idx: wros_read_i32_le(data, 8), q_des_mrad: wros_read_i32_le(data, 12), dq_des_mrad_s: wros_read_i32_le(data, 16), tau_ff_mnm: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct LimxSensorCalibCmd {
  calib_action_code : Int
  height_grid_hz : Int
  imu_rate_hz : Int
  frame_width_cells : Int
  diag_verbose_bit : Int
}
pub fn LimxSensorCalibCmd::sample() -> LimxSensorCalibCmd {
  { calib_action_code: 1, height_grid_hz: 30, imu_rate_hz: 500, frame_width_cells: 64, diag_verbose_bit: 1 }
}
pub fn LimxSensorCalibCmd::validate(self : LimxSensorCalibCmd) -> Bool {
  if self.calib_action_code < 0 || self.calib_action_code > 3 { return false }
  if self.height_grid_hz < 5 || self.height_grid_hz > 100 { return false }
  if self.imu_rate_hz < 100 || self.imu_rate_hz > 1000 { return false }
  if self.frame_width_cells < 8 || self.frame_width_cells > 256 { return false }
  if self.diag_verbose_bit < 0 || self.diag_verbose_bit > 1 { return false }
  true
}
pub fn LimxSensorCalibCmd::encode(self : LimxSensorCalibCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996611)
  wros_push_i32_le(out, self.calib_action_code)
  wros_push_i32_le(out, self.height_grid_hz)
  wros_push_i32_le(out, self.imu_rate_hz)
  wros_push_i32_le(out, self.frame_width_cells)
  wros_push_i32_le(out, self.diag_verbose_bit)
  Some(out)
}
pub fn LimxSensorCalibCmd::decode(data : Array[Int]) -> LimxSensorCalibCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996611 { return None }
  let rec : LimxSensorCalibCmd = { calib_action_code: wros_read_i32_le(data, 4), height_grid_hz: wros_read_i32_le(data, 8), imu_rate_hz: wros_read_i32_le(data, 12), frame_width_cells: wros_read_i32_le(data, 16), diag_verbose_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct LimxDiagnosticTelemetry {
  loco_mode_code : Int
  est_height_mm : Int
  imu_pitch_mrad : Int
  batt_voltage_mv : Int
  diag_fault_mask : Int
}
pub fn LimxDiagnosticTelemetry::sample() -> LimxDiagnosticTelemetry {
  { loco_mode_code: 2, est_height_mm: 615, imu_pitch_mrad: 10, batt_voltage_mv: 50400, diag_fault_mask: 0 }
}
pub fn LimxDiagnosticTelemetry::validate(self : LimxDiagnosticTelemetry) -> Bool {
  if self.loco_mode_code < 0 || self.loco_mode_code > 5 { return false }
  if self.est_height_mm < 0 || self.est_height_mm > 1200 { return false }
  if self.imu_pitch_mrad < -1570 || self.imu_pitch_mrad > 1570 { return false }
  if self.batt_voltage_mv < 36000 || self.batt_voltage_mv > 58800 { return false }
  if self.diag_fault_mask < 0 || self.diag_fault_mask > 255 { return false }
  true
}
pub fn LimxDiagnosticTelemetry::encode(self : LimxDiagnosticTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996612)
  wros_push_i32_le(out, self.loco_mode_code)
  wros_push_i32_le(out, self.est_height_mm)
  wros_push_i32_le(out, self.imu_pitch_mrad)
  wros_push_i32_le(out, self.batt_voltage_mv)
  wros_push_i32_le(out, self.diag_fault_mask)
  Some(out)
}
pub fn LimxDiagnosticTelemetry::decode(data : Array[Int]) -> LimxDiagnosticTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996612 { return None }
  let rec : LimxDiagnosticTelemetry = { loco_mode_code: wros_read_i32_le(data, 4), est_height_mm: wros_read_i32_le(data, 8), imu_pitch_mrad: wros_read_i32_le(data, 12), batt_voltage_mv: wros_read_i32_le(data, 16), diag_fault_mask: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct LimxStandLifecycleClient {
  mut next_seq : UInt64
}
pub fn LimxStandLifecycleClient::new() -> LimxStandLifecycleClient { { next_seq: 1UL } }
pub fn LimxStandLifecycleClient::switch_locomotion_mode(self : LimxStandLifecycleClient, cmd : LimxLocomotionModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn LimxStandLifecycleClient::switch_locomotion_mode_submit(self : LimxStandLifecycleClient, cmd : LimxLocomotionModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.switch_locomotion_mode(cmd) {
    None => (22, [])
    Some(req) => transport("limx.command.submit", capability, memory_index, req)
  }
}

pub struct LimxLowLevelMotorClient {
  mut next_seq : UInt64
}
pub fn LimxLowLevelMotorClient::new() -> LimxLowLevelMotorClient { { next_seq: 1UL } }
pub fn LimxLowLevelMotorClient::publish_robot_cmd(self : LimxLowLevelMotorClient, cmd : LimxPointFootMotorCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn LimxLowLevelMotorClient::publish_robot_cmd_submit(self : LimxLowLevelMotorClient, cmd : LimxPointFootMotorCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_robot_cmd(cmd) {
    None => (22, [])
    Some(req) => transport("limx.command.submit", capability, memory_index, req)
  }
}

pub struct LimxImuCalibrationClient {
  mut next_seq : UInt64
}
pub fn LimxImuCalibrationClient::new() -> LimxImuCalibrationClient { { next_seq: 1UL } }
pub fn LimxImuCalibrationClient::trigger_perception_and_calib(self : LimxImuCalibrationClient, cmd : LimxSensorCalibCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn LimxImuCalibrationClient::trigger_perception_and_calib_submit(self : LimxImuCalibrationClient, cmd : LimxSensorCalibCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.trigger_perception_and_calib(cmd) {
    None => (22, [])
    Some(req) => transport("limx.command.submit", capability, memory_index, req)
  }
}

pub struct LimxDiagnosticTelemetryClient {
  mut next_seq : UInt64
}
pub fn LimxDiagnosticTelemetryClient::new() -> LimxDiagnosticTelemetryClient { { next_seq: 1UL } }
pub fn LimxDiagnosticTelemetryClient::decode_height_and_diag(self : LimxDiagnosticTelemetryClient, cmd : LimxDiagnosticTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn LimxDiagnosticTelemetryClient::decode_height_and_diag_submit(self : LimxDiagnosticTelemetryClient, cmd : LimxDiagnosticTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_height_and_diag(cmd) {
    None => (22, [])
    Some(req) => transport("limx.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 13
pub let mujoco_nv : Int = 12
pub let mujoco_nu : Int = 6
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "PointFoot::getInstance", "PointFoot::init", "PointFoot::subscribeRobotState",
  "PointFoot::publishRobotCmd", "PointFoot::subscribeImuData", "PointFoot::subscribeSensorJoy",
  "PointFoot::subscribeDiagnosticValue", "PointFoot::getMotorNumber", "WheeledBiped::init",
  "WheeledBiped::publishRobotCmd", "WheeledBiped::subscribeRobotState", "Humanoid::init",
  "Humanoid::publishRobotCmd", "Humanoid::subscribeRobotState", "HeightEstimate::Subscribe",
  "SafetyGuard::CheckLimits"
]
pub let native_group_list : Array[String] = [
  "limxsdk", "limxsdk::msg::perception_msgs"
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