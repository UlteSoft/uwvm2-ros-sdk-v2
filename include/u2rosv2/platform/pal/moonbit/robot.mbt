// Complete pal RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.pal.v1"
pub let default_version : UInt = 3840U
pub let default_profile_id : UInt = 3372065317U
pub let profile_count : Int = 2
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 18
pub let official_constant_count : Int = 13
pub let route_count : Int = 6
pub let feedback_route_count : Int = 2
pub let command_route_count : Int = 4
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_pal_msgs_0_15_0 : UInt = 3372065317U
pub let profile_pal_msgs_ros2_2_0_0 : UInt = 3179888030U
pub let wire_type_pal_device_msgs_batterystate : UInt = 1U
pub let const_pal_device_msgs_batterystate_full : Int = 5
pub let const_pal_device_msgs_batterystate_high : Int = 4
pub let const_pal_device_msgs_batterystate_medium : Int = 3
pub let const_pal_device_msgs_batterystate_low : Int = 2
pub let const_pal_device_msgs_batterystate_critical_low : Int = 1
pub let const_play_motion_msgs_action_playmotion_result_succeeded : Int = 1
pub let const_play_motion_msgs_action_playmotion_result_motion_not_found : Int = -1
pub let const_pal_interaction_msgs_action_tts_goal_max_rate : Int = 100
pub let const_pal_device_msgs_batterystate_unknown : Int = 0
pub let const_play_motion_msgs_action_playmotion_result_timed_out : Int = -2
pub let const_play_motion_msgs_action_playmotion_result_in_collision : Int = -3
pub let const_pal_interaction_msgs_action_tts_goal_min_rate : Int = 10
pub let const_pal_control_msgs_msg_actuatorcurrentlimit_tiago_arm_dof : Int = 7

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

pub let domain_dof : Int = 14
pub let domain_control_hz : Int = 200
pub let pal_charge_full : Int = 5
pub let pal_charge_high : Int = 4
pub let pal_charge_medium : Int = 3
pub let pal_charge_low : Int = 2
pub let pal_motion_stopped : Int = 0
pub let pal_motion_active : Int = 2
pub let pal_gripper_open : Int = 1
pub let pal_tts_en : Int = 1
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

pub struct PalPlayMotionModeCmd {
  motion_preset_code : Int
  skip_planning_bit : Int
  controller_slot_idx : Int
  activate_ctrl_bit : Int
  watchdog_ms : Int
}
pub fn PalPlayMotionModeCmd::sample() -> PalPlayMotionModeCmd {
  { motion_preset_code: 2, skip_planning_bit: 0, controller_slot_idx: 1, activate_ctrl_bit: 1, watchdog_ms: 250 }
}
pub fn PalPlayMotionModeCmd::validate(self : PalPlayMotionModeCmd) -> Bool {
  if self.motion_preset_code < 0 || self.motion_preset_code > 12 { return false }
  if self.skip_planning_bit < 0 || self.skip_planning_bit > 1 { return false }
  if self.controller_slot_idx < 0 || self.controller_slot_idx > 7 { return false }
  if self.activate_ctrl_bit < 0 || self.activate_ctrl_bit > 1 { return false }
  if self.watchdog_ms < 20 || self.watchdog_ms > 5000 { return false }
  true
}
pub fn PalPlayMotionModeCmd::encode(self : PalPlayMotionModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997889)
  wros_push_i32_le(out, self.motion_preset_code)
  wros_push_i32_le(out, self.skip_planning_bit)
  wros_push_i32_le(out, self.controller_slot_idx)
  wros_push_i32_le(out, self.activate_ctrl_bit)
  wros_push_i32_le(out, self.watchdog_ms)
  Some(out)
}
pub fn PalPlayMotionModeCmd::decode(data : Array[Int]) -> PalPlayMotionModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997889 { return None }
  let rec : PalPlayMotionModeCmd = { motion_preset_code: wros_read_i32_le(data, 4), skip_planning_bit: wros_read_i32_le(data, 8), controller_slot_idx: wros_read_i32_le(data, 12), activate_ctrl_bit: wros_read_i32_le(data, 16), watchdog_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct PalWholeBodyJointCmd {
  group_idx : Int
  joint_idx : Int
  torso_lift_mm : Int
  arm_q_mrad : Int
  base_vx_mm_s : Int
}
pub fn PalWholeBodyJointCmd::sample() -> PalWholeBodyJointCmd {
  { group_idx: 1, joint_idx: 3, torso_lift_mm: 200, arm_q_mrad: 650, base_vx_mm_s: 300 }
}
pub fn PalWholeBodyJointCmd::validate(self : PalWholeBodyJointCmd) -> Bool {
  if self.group_idx < 0 || self.group_idx > 3 { return false }
  if self.joint_idx < 0 || self.joint_idx > 13 { return false }
  if self.torso_lift_mm < 0 || self.torso_lift_mm > 350 { return false }
  if self.arm_q_mrad < -2749 || self.arm_q_mrad > 2749 { return false }
  if self.base_vx_mm_s < -1000 || self.base_vx_mm_s > 1000 { return false }
  true
}
pub fn PalWholeBodyJointCmd::encode(self : PalWholeBodyJointCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997890)
  wros_push_i32_le(out, self.group_idx)
  wros_push_i32_le(out, self.joint_idx)
  wros_push_i32_le(out, self.torso_lift_mm)
  wros_push_i32_le(out, self.arm_q_mrad)
  wros_push_i32_le(out, self.base_vx_mm_s)
  Some(out)
}
pub fn PalWholeBodyJointCmd::decode(data : Array[Int]) -> PalWholeBodyJointCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997890 { return None }
  let rec : PalWholeBodyJointCmd = { group_idx: wros_read_i32_le(data, 4), joint_idx: wros_read_i32_le(data, 8), torso_lift_mm: wros_read_i32_le(data, 12), arm_q_mrad: wros_read_i32_le(data, 16), base_vx_mm_s: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct PalGripperSpeechCmd {
  gripper_op_code : Int
  finger_gap_um : Int
  effort_mn : Int
  tts_phrase_id : Int
  head_tilt_mrad : Int
}
pub fn PalGripperSpeechCmd::sample() -> PalGripperSpeechCmd {
  { gripper_op_code: 1, finger_gap_um: 45000, effort_mn: 18000, tts_phrase_id: 12, head_tilt_mrad: -200 }
}
pub fn PalGripperSpeechCmd::validate(self : PalGripperSpeechCmd) -> Bool {
  if self.gripper_op_code < 0 || self.gripper_op_code > 2 { return false }
  if self.finger_gap_um < 0 || self.finger_gap_um > 90000 { return false }
  if self.effort_mn < 500 || self.effort_mn > 45000 { return false }
  if self.tts_phrase_id < 0 || self.tts_phrase_id > 1024 { return false }
  if self.head_tilt_mrad < -980 || self.head_tilt_mrad > 790 { return false }
  true
}
pub fn PalGripperSpeechCmd::encode(self : PalGripperSpeechCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997891)
  wros_push_i32_le(out, self.gripper_op_code)
  wros_push_i32_le(out, self.finger_gap_um)
  wros_push_i32_le(out, self.effort_mn)
  wros_push_i32_le(out, self.tts_phrase_id)
  wros_push_i32_le(out, self.head_tilt_mrad)
  Some(out)
}
pub fn PalGripperSpeechCmd::decode(data : Array[Int]) -> PalGripperSpeechCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997891 { return None }
  let rec : PalGripperSpeechCmd = { gripper_op_code: wros_read_i32_le(data, 4), finger_gap_um: wros_read_i32_le(data, 8), effort_mn: wros_read_i32_le(data, 12), tts_phrase_id: wros_read_i32_le(data, 16), head_tilt_mrad: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct PalControllerTelemetry {
  charge_level_code : Int
  batt_voltage_mv : Int
  torso_meas_mm : Int
  arm_meas_mrad : Int
  estop_active_bit : Int
}
pub fn PalControllerTelemetry::sample() -> PalControllerTelemetry {
  { charge_level_code: 4, batt_voltage_mv: 25200, torso_meas_mm: 199, arm_meas_mrad: 648, estop_active_bit: 0 }
}
pub fn PalControllerTelemetry::validate(self : PalControllerTelemetry) -> Bool {
  if self.charge_level_code < 0 || self.charge_level_code > 5 { return false }
  if self.batt_voltage_mv < 21000 || self.batt_voltage_mv > 29400 { return false }
  if self.torso_meas_mm < 0 || self.torso_meas_mm > 350 { return false }
  if self.arm_meas_mrad < -2749 || self.arm_meas_mrad > 2749 { return false }
  if self.estop_active_bit < 0 || self.estop_active_bit > 1 { return false }
  true
}
pub fn PalControllerTelemetry::encode(self : PalControllerTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997892)
  wros_push_i32_le(out, self.charge_level_code)
  wros_push_i32_le(out, self.batt_voltage_mv)
  wros_push_i32_le(out, self.torso_meas_mm)
  wros_push_i32_le(out, self.arm_meas_mrad)
  wros_push_i32_le(out, self.estop_active_bit)
  Some(out)
}
pub fn PalControllerTelemetry::decode(data : Array[Int]) -> PalControllerTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997892 { return None }
  let rec : PalControllerTelemetry = { charge_level_code: wros_read_i32_le(data, 4), batt_voltage_mv: wros_read_i32_le(data, 8), torso_meas_mm: wros_read_i32_le(data, 12), arm_meas_mrad: wros_read_i32_le(data, 16), estop_active_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct PalMotionManagerClient {
  mut next_seq : UInt64
}
pub fn PalMotionManagerClient::new() -> PalMotionManagerClient { { next_seq: 1UL } }
pub fn PalMotionManagerClient::execute_play_motion_preset(self : PalMotionManagerClient, cmd : PalPlayMotionModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn PalMotionManagerClient::execute_play_motion_preset_submit(self : PalMotionManagerClient, cmd : PalPlayMotionModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.execute_play_motion_preset(cmd) {
    None => (22, [])
    Some(req) => transport("pal.command.submit", capability, memory_index, req)
  }
}

pub struct PalWholeBodyTrajClient {
  mut next_seq : UInt64
}
pub fn PalWholeBodyTrajClient::new() -> PalWholeBodyTrajClient { { next_seq: 1UL } }
pub fn PalWholeBodyTrajClient::send_torso_and_arm_goal(self : PalWholeBodyTrajClient, cmd : PalWholeBodyJointCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn PalWholeBodyTrajClient::send_torso_and_arm_goal_submit(self : PalWholeBodyTrajClient, cmd : PalWholeBodyJointCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_torso_and_arm_goal(cmd) {
    None => (22, [])
    Some(req) => transport("pal.command.submit", capability, memory_index, req)
  }
}

pub struct PalGripperTtsClient {
  mut next_seq : UInt64
}
pub fn PalGripperTtsClient::new() -> PalGripperTtsClient { { next_seq: 1UL } }
pub fn PalGripperTtsClient::command_gripper_and_tts(self : PalGripperTtsClient, cmd : PalGripperSpeechCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn PalGripperTtsClient::command_gripper_and_tts_submit(self : PalGripperTtsClient, cmd : PalGripperSpeechCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.command_gripper_and_tts(cmd) {
    None => (22, [])
    Some(req) => transport("pal.command.submit", capability, memory_index, req)
  }
}

pub struct PalDiagnosticsClient {
  mut next_seq : UInt64
}
pub fn PalDiagnosticsClient::new() -> PalDiagnosticsClient { { next_seq: 1UL } }
pub fn PalDiagnosticsClient::read_battery_and_diagnostics(self : PalDiagnosticsClient, cmd : PalControllerTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn PalDiagnosticsClient::read_battery_and_diagnostics_submit(self : PalDiagnosticsClient, cmd : PalControllerTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.read_battery_and_diagnostics(cmd) {
    None => (22, [])
    Some(req) => transport("pal.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 29
pub let mujoco_nv : Int = 28
pub let mujoco_nu : Int = 14
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "PlayMotionClient::sendGoal", "PlayMotionClient::cancelMotion", "PlayMotionClient::isMotionAvailable",
  "ControllerManager::switchControllers", "TorsoController::sendPositionGoal", "ArmController::followJointTrajectory",
  "GripperController::setGapWidth", "HeadController::pointHeadAt", "TtsActionClient::speakText",
  "BatteryMonitor::getBatteryLevel", "LedManager::setColourEffect", "SafetyMonitor::getEmergencyStop",
  "PlayMotionClient::listMotions", "HeadController::getHeadPosition", "GripperController::getGapWidth",
  "BatteryMonitor::getPowerSource"
]
pub let native_group_list : Array[String] = [
  "pal_device_msgs", "play_motion_msgs", "pal_interaction_msgs"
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