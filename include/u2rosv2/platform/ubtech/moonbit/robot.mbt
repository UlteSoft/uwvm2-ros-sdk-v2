// Complete ubtech RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.ubtech.v1"
pub let default_version : UInt = 65536U
pub let default_profile_id : UInt = 4288009472U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 18
pub let official_constant_count : Int = 13
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_tk_sdk_1_0_0 : UInt = 4288009472U
pub let wire_type_grab_demo_msgs_graspcandidate : UInt = 1U
pub let const_walker_msgs_msg_walkcommand_gait_stand : Int = 0
pub let const_walker_msgs_msg_walkcommand_gait_walk : Int = 1
pub let const_walker_msgs_msg_walkcommand_gait_crouch : Int = 2
pub let const_grab_demo_msgs_msg_graspcandidate_hand_left : Int = 0
pub let const_grab_demo_msgs_msg_graspcandidate_hand_right : Int = 1
pub let const_walker_msgs_msg_jointcommand_mode_position : Int = 1
pub let const_walker_msgs_msg_powerstate_servo_power_on : Int = 1
pub let const_walker_msgs_msg_handstatus_grasp_confirmed : Int = 1
pub let const_walker_msgs_msg_walkcommand_gait_stop : Int = 3
pub let const_walker_msgs_msg_jointcommand_mode_velocity : Int = 2
pub let const_walker_msgs_msg_jointcommand_mode_torque : Int = 3
pub let const_walker_msgs_msg_powerstate_servo_power_off : Int = 0
pub let const_walker_msgs_msg_handstatus_grasp_idle : Int = 0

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

pub let domain_dof : Int = 32
pub let domain_control_hz : Int = 500
pub let walker_gait_stand : Int = 0
pub let walker_gait_walk : Int = 1
pub let walker_gait_crouch : Int = 2
pub let walker_limb_upper : Int = 1
pub let walker_limb_lower : Int = 2
pub let walker_hand_left : Int = 0
pub let walker_hand_right : Int = 1
pub let walker_servo_enabled : Int = 1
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

pub struct WalkerGaitModeCmd {
  gait_mode_code : Int
  servo_power_bit : Int
  walk_step_hz_x10 : Int
  step_length_mm : Int
  watchdog_ms : Int
}
pub fn WalkerGaitModeCmd::sample() -> WalkerGaitModeCmd {
  { gait_mode_code: 1, servo_power_bit: 1, walk_step_hz_x10: 15, step_length_mm: 220, watchdog_ms: 100 }
}
pub fn WalkerGaitModeCmd::validate(self : WalkerGaitModeCmd) -> Bool {
  if self.gait_mode_code < 0 || self.gait_mode_code > 5 { return false }
  if self.servo_power_bit < 0 || self.servo_power_bit > 1 { return false }
  if self.walk_step_hz_x10 < 5 || self.walk_step_hz_x10 > 30 { return false }
  if self.step_length_mm < 0 || self.step_length_mm > 450 { return false }
  if self.watchdog_ms < 10 || self.watchdog_ms > 5000 { return false }
  true
}
pub fn WalkerGaitModeCmd::encode(self : WalkerGaitModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999681)
  wros_push_i32_le(out, self.gait_mode_code)
  wros_push_i32_le(out, self.servo_power_bit)
  wros_push_i32_le(out, self.walk_step_hz_x10)
  wros_push_i32_le(out, self.step_length_mm)
  wros_push_i32_le(out, self.watchdog_ms)
  Some(out)
}
pub fn WalkerGaitModeCmd::decode(data : Array[Int]) -> WalkerGaitModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999681 { return None }
  let rec : WalkerGaitModeCmd = { gait_mode_code: wros_read_i32_le(data, 4), servo_power_bit: wros_read_i32_le(data, 8), walk_step_hz_x10: wros_read_i32_le(data, 12), step_length_mm: wros_read_i32_le(data, 16), watchdog_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct WalkerLimbJointCmd {
  limb_group_code : Int
  joint_index : Int
  pos_q_mrad : Int
  vel_dq_mrad_s : Int
  stiffness_permille : Int
}
pub fn WalkerLimbJointCmd::sample() -> WalkerLimbJointCmd {
  { limb_group_code: 1, joint_index: 6, pos_q_mrad: 480, vel_dq_mrad_s: 950, stiffness_permille: 750 }
}
pub fn WalkerLimbJointCmd::validate(self : WalkerLimbJointCmd) -> Bool {
  if self.limb_group_code < 1 || self.limb_group_code > 2 { return false }
  if self.joint_index < 0 || self.joint_index > 31 { return false }
  if self.pos_q_mrad < -3142 || self.pos_q_mrad > 3142 { return false }
  if self.vel_dq_mrad_s < -6000 || self.vel_dq_mrad_s > 6000 { return false }
  if self.stiffness_permille < 0 || self.stiffness_permille > 1000 { return false }
  true
}
pub fn WalkerLimbJointCmd::encode(self : WalkerLimbJointCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999682)
  wros_push_i32_le(out, self.limb_group_code)
  wros_push_i32_le(out, self.joint_index)
  wros_push_i32_le(out, self.pos_q_mrad)
  wros_push_i32_le(out, self.vel_dq_mrad_s)
  wros_push_i32_le(out, self.stiffness_permille)
  Some(out)
}
pub fn WalkerLimbJointCmd::decode(data : Array[Int]) -> WalkerLimbJointCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999682 { return None }
  let rec : WalkerLimbJointCmd = { limb_group_code: wros_read_i32_le(data, 4), joint_index: wros_read_i32_le(data, 8), pos_q_mrad: wros_read_i32_le(data, 12), vel_dq_mrad_s: wros_read_i32_le(data, 16), stiffness_permille: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct WalkerHandGraspCmd {
  hand_side_code : Int
  candidate_score_permille : Int
  grasp_width_um : Int
  grasp_force_mn : Int
  object_class_id : Int
}
pub fn WalkerHandGraspCmd::sample() -> WalkerHandGraspCmd {
  { hand_side_code: 1, candidate_score_permille: 880, grasp_width_um: 48000, grasp_force_mn: 12000, object_class_id: 12 }
}
pub fn WalkerHandGraspCmd::validate(self : WalkerHandGraspCmd) -> Bool {
  if self.hand_side_code < 0 || self.hand_side_code > 1 { return false }
  if self.candidate_score_permille < 0 || self.candidate_score_permille > 1000 { return false }
  if self.grasp_width_um < 0 || self.grasp_width_um > 95000 { return false }
  if self.grasp_force_mn < 500 || self.grasp_force_mn > 30000 { return false }
  if self.object_class_id < 0 || self.object_class_id > 10000 { return false }
  true
}
pub fn WalkerHandGraspCmd::encode(self : WalkerHandGraspCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999683)
  wros_push_i32_le(out, self.hand_side_code)
  wros_push_i32_le(out, self.candidate_score_permille)
  wros_push_i32_le(out, self.grasp_width_um)
  wros_push_i32_le(out, self.grasp_force_mn)
  wros_push_i32_le(out, self.object_class_id)
  Some(out)
}
pub fn WalkerHandGraspCmd::decode(data : Array[Int]) -> WalkerHandGraspCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999683 { return None }
  let rec : WalkerHandGraspCmd = { hand_side_code: wros_read_i32_le(data, 4), candidate_score_permille: wros_read_i32_le(data, 8), grasp_width_um: wros_read_i32_le(data, 12), grasp_force_mn: wros_read_i32_le(data, 16), object_class_id: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct WalkerHumanoidTelemetry {
  gait_mode_code : Int
  batt_soc_pct : Int
  joint_q_mrad : Int
  servo_temp_mc : Int
  grasp_contact_bit : Int
}
pub fn WalkerHumanoidTelemetry::sample() -> WalkerHumanoidTelemetry {
  { gait_mode_code: 1, batt_soc_pct: 84, joint_q_mrad: 479, servo_temp_mc: 39500, grasp_contact_bit: 1 }
}
pub fn WalkerHumanoidTelemetry::validate(self : WalkerHumanoidTelemetry) -> Bool {
  if self.gait_mode_code < 0 || self.gait_mode_code > 5 { return false }
  if self.batt_soc_pct < 0 || self.batt_soc_pct > 100 { return false }
  if self.joint_q_mrad < -3142 || self.joint_q_mrad > 3142 { return false }
  if self.servo_temp_mc < 0 || self.servo_temp_mc > 90000 { return false }
  if self.grasp_contact_bit < 0 || self.grasp_contact_bit > 1 { return false }
  true
}
pub fn WalkerHumanoidTelemetry::encode(self : WalkerHumanoidTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999684)
  wros_push_i32_le(out, self.gait_mode_code)
  wros_push_i32_le(out, self.batt_soc_pct)
  wros_push_i32_le(out, self.joint_q_mrad)
  wros_push_i32_le(out, self.servo_temp_mc)
  wros_push_i32_le(out, self.grasp_contact_bit)
  Some(out)
}
pub fn WalkerHumanoidTelemetry::decode(data : Array[Int]) -> WalkerHumanoidTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999684 { return None }
  let rec : WalkerHumanoidTelemetry = { gait_mode_code: wros_read_i32_le(data, 4), batt_soc_pct: wros_read_i32_le(data, 8), joint_q_mrad: wros_read_i32_le(data, 12), servo_temp_mc: wros_read_i32_le(data, 16), grasp_contact_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct WalkerGaitLifecycleClient {
  mut next_seq : UInt64
}
pub fn WalkerGaitLifecycleClient::new() -> WalkerGaitLifecycleClient { { next_seq: 1UL } }
pub fn WalkerGaitLifecycleClient::switch_walker_gait_mode(self : WalkerGaitLifecycleClient, cmd : WalkerGaitModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn WalkerGaitLifecycleClient::switch_walker_gait_mode_submit(self : WalkerGaitLifecycleClient, cmd : WalkerGaitModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.switch_walker_gait_mode(cmd) {
    None => (22, [])
    Some(req) => transport("ubtech.command.submit", capability, memory_index, req)
  }
}

pub struct WalkerLimbMotionClient {
  mut next_seq : UInt64
}
pub fn WalkerLimbMotionClient::new() -> WalkerLimbMotionClient { { next_seq: 1UL } }
pub fn WalkerLimbMotionClient::publish_limb_joint_target(self : WalkerLimbMotionClient, cmd : WalkerLimbJointCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn WalkerLimbMotionClient::publish_limb_joint_target_submit(self : WalkerLimbMotionClient, cmd : WalkerLimbJointCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_limb_joint_target(cmd) {
    None => (22, [])
    Some(req) => transport("ubtech.command.submit", capability, memory_index, req)
  }
}

pub struct WalkerHandGraspClient {
  mut next_seq : UInt64
}
pub fn WalkerHandGraspClient::new() -> WalkerHandGraspClient { { next_seq: 1UL } }
pub fn WalkerHandGraspClient::execute_grasp_candidate(self : WalkerHandGraspClient, cmd : WalkerHandGraspCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn WalkerHandGraspClient::execute_grasp_candidate_submit(self : WalkerHandGraspClient, cmd : WalkerHandGraspCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.execute_grasp_candidate(cmd) {
    None => (22, [])
    Some(req) => transport("ubtech.command.submit", capability, memory_index, req)
  }
}

pub struct WalkerHumanoidTelemetryClient {
  mut next_seq : UInt64
}
pub fn WalkerHumanoidTelemetryClient::new() -> WalkerHumanoidTelemetryClient { { next_seq: 1UL } }
pub fn WalkerHumanoidTelemetryClient::decode_walker_telemetry(self : WalkerHumanoidTelemetryClient, cmd : WalkerHumanoidTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn WalkerHumanoidTelemetryClient::decode_walker_telemetry_submit(self : WalkerHumanoidTelemetryClient, cmd : WalkerHumanoidTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_walker_telemetry(cmd) {
    None => (22, [])
    Some(req) => transport("ubtech.feedback.submit", capability, memory_index, req)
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
  "WalkerSdk::Connect", "WalkerSdk::EnableServos", "WalkerSdk::SwitchGaitMode",
  "WalkerSdk::SendWalkVelocity", "WalkerSdk::SendUpperLimbCmd", "WalkerSdk::SendLowerLimbCmd",
  "WalkerSdk::ExecuteGraspCandidate", "WalkerSdk::OpenHand", "WalkerSdk::CloseHand",
  "WalkerSdk::GetJointState", "WalkerSdk::GetImuFeedback", "WalkerSdk::GetPowerState",
  "WalkerSdk::Disconnect", "WalkerSdk::GetGaitState", "WalkerSdk::StopWalk",
  "WalkerSdk::ResetEmergency"
]
pub let native_group_list : Array[String] = [
  "grab_demo_msgs", "walker_msgs", "tk_sdk"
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