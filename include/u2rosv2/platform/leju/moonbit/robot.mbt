// Complete leju RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.leju.v1"
pub let default_version : UInt = 65536U
pub let default_profile_id : UInt = 1738202912U
pub let profile_count : Int = 2
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 17
pub let official_constant_count : Int = 13
pub let route_count : Int = 6
pub let feedback_route_count : Int = 2
pub let command_route_count : Int = 4
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_kuavo_ros2_1_0_0 : UInt = 3019308907U
pub let profile_kuavo_1_0_0 : UInt = 1738202912U
pub let wire_type_kuavo_msgs_batteryinfo : UInt = 1U
pub let const_kuavo_msgs_msg_jointcmd_arm_control_keep : Int = 0
pub let const_kuavo_msgs_msg_jointcmd_arm_control_auto : Int = 1
pub let const_kuavo_msgs_msg_jointcmd_arm_control_extern : Int = 2
pub let const_kuavo_msgs_msg_batteryinfo_batt_status_discharging : Int = 0
pub let const_kuavo_msgs_msg_batteryinfo_batt_status_charging : Int = 1
pub let const_kuavo_msgs_msg_robothandposition_hand_left : Int = 0
pub let const_kuavo_msgs_msg_robothandposition_hand_right : Int = 1
pub let const_kuavo_msgs_msg_gaittimename_gait_trot : Int = 2
pub let const_kuavo_msgs_msg_gaittimename_gait_stance : Int = 0
pub let const_kuavo_msgs_msg_gaittimename_gait_walk : Int = 1
pub let const_kuavo_msgs_msg_sensorsdata_kuavo_control_hz : Int = 500
pub let const_kuavo_msgs_msg_jointcmd_arm_control_rl : Int = 3
pub let const_kuavo_msgs_srv_changearmctrlmode_result_ok : Int = 0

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

pub let domain_dof : Int = 28
pub let domain_control_hz : Int = 500
pub let kuavo_phase_passive : Int = 0
pub let kuavo_phase_stand : Int = 1
pub let kuavo_phase_trot_walk : Int = 2
pub let kuavo_phase_arm_traj : Int = 3
pub let kuavo_arm_mode_auto : Int = 2
pub let kuavo_hand_side_left : Int = 0
pub let kuavo_hand_side_right : Int = 1
pub let kuavo_bms_normal : Int = 1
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

pub struct KuavoPhaseModeCmd {
  gait_phase_code : Int
  arm_ctrl_mode : Int
  chassis_enable_bit : Int
  calib_zero_bit : Int
  watchdog_ms : Int
}
pub fn KuavoPhaseModeCmd::sample() -> KuavoPhaseModeCmd {
  { gait_phase_code: 2, arm_ctrl_mode: 2, chassis_enable_bit: 1, calib_zero_bit: 0, watchdog_ms: 100 }
}
pub fn KuavoPhaseModeCmd::validate(self : KuavoPhaseModeCmd) -> Bool {
  if self.gait_phase_code < 0 || self.gait_phase_code > 6 { return false }
  if self.arm_ctrl_mode < 0 || self.arm_ctrl_mode > 3 { return false }
  if self.chassis_enable_bit < 0 || self.chassis_enable_bit > 1 { return false }
  if self.calib_zero_bit < 0 || self.calib_zero_bit > 1 { return false }
  if self.watchdog_ms < 10 || self.watchdog_ms > 5000 { return false }
  true
}
pub fn KuavoPhaseModeCmd::encode(self : KuavoPhaseModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996353)
  wros_push_i32_le(out, self.gait_phase_code)
  wros_push_i32_le(out, self.arm_ctrl_mode)
  wros_push_i32_le(out, self.chassis_enable_bit)
  wros_push_i32_le(out, self.calib_zero_bit)
  wros_push_i32_le(out, self.watchdog_ms)
  Some(out)
}
pub fn KuavoPhaseModeCmd::decode(data : Array[Int]) -> KuavoPhaseModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996353 { return None }
  let rec : KuavoPhaseModeCmd = { gait_phase_code: wros_read_i32_le(data, 4), arm_ctrl_mode: wros_read_i32_le(data, 8), chassis_enable_bit: wros_read_i32_le(data, 12), calib_zero_bit: wros_read_i32_le(data, 16), watchdog_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct KuavoWholeBodyJointCmd {
  joint_slot_idx : Int
  q_des_mrad : Int
  dq_des_mrad_s : Int
  cmd_vx_mm_s : Int
  cmd_wz_mrad_s : Int
}
pub fn KuavoWholeBodyJointCmd::sample() -> KuavoWholeBodyJointCmd {
  { joint_slot_idx: 4, q_des_mrad: 320, dq_des_mrad_s: 600, cmd_vx_mm_s: 450, cmd_wz_mrad_s: 0 }
}
pub fn KuavoWholeBodyJointCmd::validate(self : KuavoWholeBodyJointCmd) -> Bool {
  if self.joint_slot_idx < 0 || self.joint_slot_idx > 27 { return false }
  if self.q_des_mrad < -3142 || self.q_des_mrad > 3142 { return false }
  if self.dq_des_mrad_s < -8000 || self.dq_des_mrad_s > 8000 { return false }
  if self.cmd_vx_mm_s < -1200 || self.cmd_vx_mm_s > 1500 { return false }
  if self.cmd_wz_mrad_s < -1200 || self.cmd_wz_mrad_s > 1200 { return false }
  true
}
pub fn KuavoWholeBodyJointCmd::encode(self : KuavoWholeBodyJointCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996354)
  wros_push_i32_le(out, self.joint_slot_idx)
  wros_push_i32_le(out, self.q_des_mrad)
  wros_push_i32_le(out, self.dq_des_mrad_s)
  wros_push_i32_le(out, self.cmd_vx_mm_s)
  wros_push_i32_le(out, self.cmd_wz_mrad_s)
  Some(out)
}
pub fn KuavoWholeBodyJointCmd::decode(data : Array[Int]) -> KuavoWholeBodyJointCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996354 { return None }
  let rec : KuavoWholeBodyJointCmd = { joint_slot_idx: wros_read_i32_le(data, 4), q_des_mrad: wros_read_i32_le(data, 8), dq_des_mrad_s: wros_read_i32_le(data, 12), cmd_vx_mm_s: wros_read_i32_le(data, 16), cmd_wz_mrad_s: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct KuavoDexHandHeadCmd {
  hand_side_code : Int
  finger_mask : Int
  grasp_permille : Int
  head_yaw_mrad : Int
  head_pitch_mrad : Int
}
pub fn KuavoDexHandHeadCmd::sample() -> KuavoDexHandHeadCmd {
  { hand_side_code: 1, finger_mask: 31, grasp_permille: 700, head_yaw_mrad: 100, head_pitch_mrad: -150 }
}
pub fn KuavoDexHandHeadCmd::validate(self : KuavoDexHandHeadCmd) -> Bool {
  if self.hand_side_code < 0 || self.hand_side_code > 1 { return false }
  if self.finger_mask < 0 || self.finger_mask > 63 { return false }
  if self.grasp_permille < 0 || self.grasp_permille > 1000 { return false }
  if self.head_yaw_mrad < -1200 || self.head_yaw_mrad > 1200 { return false }
  if self.head_pitch_mrad < -600 || self.head_pitch_mrad > 600 { return false }
  true
}
pub fn KuavoDexHandHeadCmd::encode(self : KuavoDexHandHeadCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996355)
  wros_push_i32_le(out, self.hand_side_code)
  wros_push_i32_le(out, self.finger_mask)
  wros_push_i32_le(out, self.grasp_permille)
  wros_push_i32_le(out, self.head_yaw_mrad)
  wros_push_i32_le(out, self.head_pitch_mrad)
  Some(out)
}
pub fn KuavoDexHandHeadCmd::decode(data : Array[Int]) -> KuavoDexHandHeadCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996355 { return None }
  let rec : KuavoDexHandHeadCmd = { hand_side_code: wros_read_i32_le(data, 4), finger_mask: wros_read_i32_le(data, 8), grasp_permille: wros_read_i32_le(data, 12), head_yaw_mrad: wros_read_i32_le(data, 16), head_pitch_mrad: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct KuavoHumanoidTelemetry {
  gait_phase_code : Int
  pack_voltage_mv : Int
  batt_soc_pct : Int
  joint_q_mrad : Int
  temp_max_mc : Int
}
pub fn KuavoHumanoidTelemetry::sample() -> KuavoHumanoidTelemetry {
  { gait_phase_code: 2, pack_voltage_mv: 51200, batt_soc_pct: 86, joint_q_mrad: 318, temp_max_mc: 38500 }
}
pub fn KuavoHumanoidTelemetry::validate(self : KuavoHumanoidTelemetry) -> Bool {
  if self.gait_phase_code < 0 || self.gait_phase_code > 6 { return false }
  if self.pack_voltage_mv < 38000 || self.pack_voltage_mv > 58800 { return false }
  if self.batt_soc_pct < 0 || self.batt_soc_pct > 100 { return false }
  if self.joint_q_mrad < -3142 || self.joint_q_mrad > 3142 { return false }
  if self.temp_max_mc < -10000 || self.temp_max_mc > 90000 { return false }
  true
}
pub fn KuavoHumanoidTelemetry::encode(self : KuavoHumanoidTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464996356)
  wros_push_i32_le(out, self.gait_phase_code)
  wros_push_i32_le(out, self.pack_voltage_mv)
  wros_push_i32_le(out, self.batt_soc_pct)
  wros_push_i32_le(out, self.joint_q_mrad)
  wros_push_i32_le(out, self.temp_max_mc)
  Some(out)
}
pub fn KuavoHumanoidTelemetry::decode(data : Array[Int]) -> KuavoHumanoidTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464996356 { return None }
  let rec : KuavoHumanoidTelemetry = { gait_phase_code: wros_read_i32_le(data, 4), pack_voltage_mv: wros_read_i32_le(data, 8), batt_soc_pct: wros_read_i32_le(data, 12), joint_q_mrad: wros_read_i32_le(data, 16), temp_max_mc: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct KuavoPhaseLifecycleClient {
  mut next_seq : UInt64
}
pub fn KuavoPhaseLifecycleClient::new() -> KuavoPhaseLifecycleClient { { next_seq: 1UL } }
pub fn KuavoPhaseLifecycleClient::change_gait_phase_and_arm_mode(self : KuavoPhaseLifecycleClient, cmd : KuavoPhaseModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn KuavoPhaseLifecycleClient::change_gait_phase_and_arm_mode_submit(self : KuavoPhaseLifecycleClient, cmd : KuavoPhaseModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.change_gait_phase_and_arm_mode(cmd) {
    None => (22, [])
    Some(req) => transport("leju.command.submit", capability, memory_index, req)
  }
}

pub struct KuavoWholeBodyMotionClient {
  mut next_seq : UInt64
}
pub fn KuavoWholeBodyMotionClient::new() -> KuavoWholeBodyMotionClient { { next_seq: 1UL } }
pub fn KuavoWholeBodyMotionClient::publish_whole_body_cmd(self : KuavoWholeBodyMotionClient, cmd : KuavoWholeBodyJointCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn KuavoWholeBodyMotionClient::publish_whole_body_cmd_submit(self : KuavoWholeBodyMotionClient, cmd : KuavoWholeBodyJointCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_whole_body_cmd(cmd) {
    None => (22, [])
    Some(req) => transport("leju.command.submit", capability, memory_index, req)
  }
}

pub struct KuavoDexHandHeadClient {
  mut next_seq : UInt64
}
pub fn KuavoDexHandHeadClient::new() -> KuavoDexHandHeadClient { { next_seq: 1UL } }
pub fn KuavoDexHandHeadClient::control_dex_hand_and_head(self : KuavoDexHandHeadClient, cmd : KuavoDexHandHeadCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn KuavoDexHandHeadClient::control_dex_hand_and_head_submit(self : KuavoDexHandHeadClient, cmd : KuavoDexHandHeadCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.control_dex_hand_and_head(cmd) {
    None => (22, [])
    Some(req) => transport("leju.command.submit", capability, memory_index, req)
  }
}

pub struct KuavoHumanoidTelemetryClient {
  mut next_seq : UInt64
}
pub fn KuavoHumanoidTelemetryClient::new() -> KuavoHumanoidTelemetryClient { { next_seq: 1UL } }
pub fn KuavoHumanoidTelemetryClient::read_battery_and_sensors(self : KuavoHumanoidTelemetryClient, cmd : KuavoHumanoidTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn KuavoHumanoidTelemetryClient::read_battery_and_sensors_submit(self : KuavoHumanoidTelemetryClient, cmd : KuavoHumanoidTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.read_battery_and_sensors(cmd) {
    None => (22, [])
    Some(req) => transport("leju.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 15
pub let mujoco_nv : Int = 13
pub let mujoco_nu : Int = 3
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "KuavoRobot::init", "KuavoRobot::controlArm", "KuavoRobot::controlHand",
  "KuavoRobot::controlHead", "KuavoRobot::walk", "KuavoRobot::stance",
  "KuavoRobot::trot", "KuavoRobot::changeArmCtrlMode", "KuavoRobot::changeTorsoCtrlMode",
  "KuavoRobot::getRobotState", "KuavoRobot::getBatteryInfo", "KuavoRobot::getImuData",
  "KuavoRobot::solveFK", "KuavoRobot::solveIK", "KuavoRobot::emergencyStop",
  "KuavoRobot::resetFault"
]
pub let native_group_list : Array[String] = [
  "kuavo_msgs", "kuavo_sdk"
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