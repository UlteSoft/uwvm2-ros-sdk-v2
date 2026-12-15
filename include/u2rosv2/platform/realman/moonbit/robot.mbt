// Complete realman RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.realman.v1"
pub let default_version : UInt = 131584U
pub let default_profile_id : UInt = 1788676199U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 18
pub let official_constant_count : Int = 13
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_rm_ros2_2_2_0 : UInt = 1788676199U
pub let wire_type_rm_ros_interfaces_jointerrorcode : UInt = 1U
pub let const_rm_ros_interfaces_msg_jointerrorcode_dof_rm65 : Int = 6
pub let const_rm_ros_interfaces_msg_jointerrorcode_dof_rm75 : Int = 7
pub let const_rm_ros_interfaces_msg_movej_max_speed_pct : Int = 100
pub let const_rm_ros_interfaces_msg_gripperpick_gripper_pick_force : Int = 350
pub let const_rm_ros_interfaces_msg_handposture_posture_open : Int = 1
pub let const_rm_ros_interfaces_msg_handposture_posture_grasp : Int = 2
pub let const_rm_ros_interfaces_msg_setrealtimepush_udp_cycle_ms_2 : Int = 2
pub let const_rm_ros_interfaces_msg_stop_emergency_halt : Int = 1
pub let const_rm_ros_interfaces_msg_movej_default_speed_pct : Int = 20
pub let const_rm_ros_interfaces_msg_gripperpick_gripper_default_speed : Int = 500
pub let const_rm_ros_interfaces_msg_setrealtimepush_udp_cycle_ms_5 : Int = 5
pub let const_rm_ros_interfaces_msg_setrealtimepush_udp_cycle_ms_10 : Int = 10
pub let const_rm_ros_interfaces_msg_stop_soft_stop : Int = 0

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
pub let domain_control_hz : Int = 500
pub let realman_arm_disabled : Int = 0
pub let realman_arm_enabled : Int = 1
pub let realman_move_joint : Int = 1
pub let realman_move_canfd : Int = 2
pub let realman_gripper_release : Int = 0
pub let realman_gripper_pick : Int = 1
pub let realman_collision_stage_2 : Int = 2
pub let realman_err_none : Int = 0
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

pub struct RealmanArmEnableCmd {
  arm_enable_bit : Int
  clear_err_bit : Int
  collision_stage : Int
  work_frame_idx : Int
  tool_frame_idx : Int
}
pub fn RealmanArmEnableCmd::sample() -> RealmanArmEnableCmd {
  { arm_enable_bit: 1, clear_err_bit: 1, collision_stage: 3, work_frame_idx: 0, tool_frame_idx: 1 }
}
pub fn RealmanArmEnableCmd::validate(self : RealmanArmEnableCmd) -> Bool {
  if self.arm_enable_bit < 0 || self.arm_enable_bit > 1 { return false }
  if self.clear_err_bit < 0 || self.clear_err_bit > 1 { return false }
  if self.collision_stage < 0 || self.collision_stage > 8 { return false }
  if self.work_frame_idx < 0 || self.work_frame_idx > 10 { return false }
  if self.tool_frame_idx < 0 || self.tool_frame_idx > 10 { return false }
  true
}
pub fn RealmanArmEnableCmd::encode(self : RealmanArmEnableCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998145)
  wros_push_i32_le(out, self.arm_enable_bit)
  wros_push_i32_le(out, self.clear_err_bit)
  wros_push_i32_le(out, self.collision_stage)
  wros_push_i32_le(out, self.work_frame_idx)
  wros_push_i32_le(out, self.tool_frame_idx)
  Some(out)
}
pub fn RealmanArmEnableCmd::decode(data : Array[Int]) -> RealmanArmEnableCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998145 { return None }
  let rec : RealmanArmEnableCmd = { arm_enable_bit: wros_read_i32_le(data, 4), clear_err_bit: wros_read_i32_le(data, 8), collision_stage: wros_read_i32_le(data, 12), work_frame_idx: wros_read_i32_le(data, 16), tool_frame_idx: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct RealmanMoveJServoCmd {
  cmd_kind_code : Int
  joint_idx : Int
  angle_mdeg : Int
  speed_pct : Int
  follow_flag_bit : Int
}
pub fn RealmanMoveJServoCmd::sample() -> RealmanMoveJServoCmd {
  { cmd_kind_code: 2, joint_idx: 2, angle_mdeg: 45000, speed_pct: 40, follow_flag_bit: 1 }
}
pub fn RealmanMoveJServoCmd::validate(self : RealmanMoveJServoCmd) -> Bool {
  if self.cmd_kind_code < 1 || self.cmd_kind_code > 3 { return false }
  if self.joint_idx < 0 || self.joint_idx > 6 { return false }
  if self.angle_mdeg < -360000 || self.angle_mdeg > 360000 { return false }
  if self.speed_pct < 1 || self.speed_pct > 100 { return false }
  if self.follow_flag_bit < 0 || self.follow_flag_bit > 1 { return false }
  true
}
pub fn RealmanMoveJServoCmd::encode(self : RealmanMoveJServoCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998146)
  wros_push_i32_le(out, self.cmd_kind_code)
  wros_push_i32_le(out, self.joint_idx)
  wros_push_i32_le(out, self.angle_mdeg)
  wros_push_i32_le(out, self.speed_pct)
  wros_push_i32_le(out, self.follow_flag_bit)
  Some(out)
}
pub fn RealmanMoveJServoCmd::decode(data : Array[Int]) -> RealmanMoveJServoCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998146 { return None }
  let rec : RealmanMoveJServoCmd = { cmd_kind_code: wros_read_i32_le(data, 4), joint_idx: wros_read_i32_le(data, 8), angle_mdeg: wros_read_i32_le(data, 12), speed_pct: wros_read_i32_le(data, 16), follow_flag_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct RealmanForceGripperCmd {
  effector_op_code : Int
  gripper_speed_u16 : Int
  gripper_force_u16 : Int
  force_zero_bit : Int
  hand_posture_idx : Int
}
pub fn RealmanForceGripperCmd::sample() -> RealmanForceGripperCmd {
  { effector_op_code: 1, gripper_speed_u16: 500, gripper_force_u16: 350, force_zero_bit: 1, hand_posture_idx: 2 }
}
pub fn RealmanForceGripperCmd::validate(self : RealmanForceGripperCmd) -> Bool {
  if self.effector_op_code < 0 || self.effector_op_code > 3 { return false }
  if self.gripper_speed_u16 < 1 || self.gripper_speed_u16 > 1000 { return false }
  if self.gripper_force_u16 < 50 || self.gripper_force_u16 > 1000 { return false }
  if self.force_zero_bit < 0 || self.force_zero_bit > 1 { return false }
  if self.hand_posture_idx < 0 || self.hand_posture_idx > 40 { return false }
  true
}
pub fn RealmanForceGripperCmd::encode(self : RealmanForceGripperCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998147)
  wros_push_i32_le(out, self.effector_op_code)
  wros_push_i32_le(out, self.gripper_speed_u16)
  wros_push_i32_le(out, self.gripper_force_u16)
  wros_push_i32_le(out, self.force_zero_bit)
  wros_push_i32_le(out, self.hand_posture_idx)
  Some(out)
}
pub fn RealmanForceGripperCmd::decode(data : Array[Int]) -> RealmanForceGripperCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998147 { return None }
  let rec : RealmanForceGripperCmd = { effector_op_code: wros_read_i32_le(data, 4), gripper_speed_u16: wros_read_i32_le(data, 8), gripper_force_u16: wros_read_i32_le(data, 12), force_zero_bit: wros_read_i32_le(data, 16), hand_posture_idx: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct RealmanArmTelemetry {
  arm_err_code : Int
  joint_err_mask : Int
  meas_angle_mdeg : Int
  joint_current_ma : Int
  force_fz_mn : Int
}
pub fn RealmanArmTelemetry::sample() -> RealmanArmTelemetry {
  { arm_err_code: 0, joint_err_mask: 0, meas_angle_mdeg: 44990, joint_current_ma: 1600, force_fz_mn: 2400 }
}
pub fn RealmanArmTelemetry::validate(self : RealmanArmTelemetry) -> Bool {
  if self.arm_err_code < 0 || self.arm_err_code > 65535 { return false }
  if self.joint_err_mask < 0 || self.joint_err_mask > 255 { return false }
  if self.meas_angle_mdeg < -360000 || self.meas_angle_mdeg > 360000 { return false }
  if self.joint_current_ma < -20000 || self.joint_current_ma > 20000 { return false }
  if self.force_fz_mn < -200000 || self.force_fz_mn > 200000 { return false }
  true
}
pub fn RealmanArmTelemetry::encode(self : RealmanArmTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998148)
  wros_push_i32_le(out, self.arm_err_code)
  wros_push_i32_le(out, self.joint_err_mask)
  wros_push_i32_le(out, self.meas_angle_mdeg)
  wros_push_i32_le(out, self.joint_current_ma)
  wros_push_i32_le(out, self.force_fz_mn)
  Some(out)
}
pub fn RealmanArmTelemetry::decode(data : Array[Int]) -> RealmanArmTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998148 { return None }
  let rec : RealmanArmTelemetry = { arm_err_code: wros_read_i32_le(data, 4), joint_err_mask: wros_read_i32_le(data, 8), meas_angle_mdeg: wros_read_i32_le(data, 12), joint_current_ma: wros_read_i32_le(data, 16), force_fz_mn: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct RealmanArmStateClient {
  mut next_seq : UInt64
}
pub fn RealmanArmStateClient::new() -> RealmanArmStateClient { { next_seq: 1UL } }
pub fn RealmanArmStateClient::set_arm_power_and_collision(self : RealmanArmStateClient, cmd : RealmanArmEnableCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn RealmanArmStateClient::set_arm_power_and_collision_submit(self : RealmanArmStateClient, cmd : RealmanArmEnableCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_arm_power_and_collision(cmd) {
    None => (22, [])
    Some(req) => transport("realman.command.submit", capability, memory_index, req)
  }
}

pub struct RealmanCanfdMoveClient {
  mut next_seq : UInt64
}
pub fn RealmanCanfdMoveClient::new() -> RealmanCanfdMoveClient { { next_seq: 1UL } }
pub fn RealmanCanfdMoveClient::send_movej_canfd(self : RealmanCanfdMoveClient, cmd : RealmanMoveJServoCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn RealmanCanfdMoveClient::send_movej_canfd_submit(self : RealmanCanfdMoveClient, cmd : RealmanMoveJServoCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_movej_canfd(cmd) {
    None => (22, [])
    Some(req) => transport("realman.command.submit", capability, memory_index, req)
  }
}

pub struct RealmanForceGripperClient {
  mut next_seq : UInt64
}
pub fn RealmanForceGripperClient::new() -> RealmanForceGripperClient { { next_seq: 1UL } }
pub fn RealmanForceGripperClient::pick_gripper_and_zero_force(self : RealmanForceGripperClient, cmd : RealmanForceGripperCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn RealmanForceGripperClient::pick_gripper_and_zero_force_submit(self : RealmanForceGripperClient, cmd : RealmanForceGripperCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.pick_gripper_and_zero_force(cmd) {
    None => (22, [])
    Some(req) => transport("realman.command.submit", capability, memory_index, req)
  }
}

pub struct RealmanRealtimeTelemetryClient {
  mut next_seq : UInt64
}
pub fn RealmanRealtimeTelemetryClient::new() -> RealmanRealtimeTelemetryClient { { next_seq: 1UL } }
pub fn RealmanRealtimeTelemetryClient::decode_joint_error_and_state(self : RealmanRealtimeTelemetryClient, cmd : RealmanArmTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn RealmanRealtimeTelemetryClient::decode_joint_error_and_state_submit(self : RealmanRealtimeTelemetryClient, cmd : RealmanArmTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_joint_error_and_state(cmd) {
    None => (22, [])
    Some(req) => transport("realman.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 6
pub let mujoco_nv : Int = 6
pub let mujoco_nu : Int = 0
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "RM_Arm::rm_create_robot_arm", "RM_Arm::rm_get_arm_software_info", "RM_Arm::rm_movej",
  "RM_Arm::rm_movel", "RM_Arm::rm_movec", "RM_Arm::rm_movej_canfd",
  "RM_Arm::rm_movep_canfd", "RM_Arm::rm_set_arm_stop", "RM_Arm::rm_clear_system_err",
  "RM_Arm::rm_set_gripper_pick", "RM_Arm::rm_set_gripper_position", "RM_Arm::rm_set_hand_posture",
  "RM_Arm::rm_get_joint_err_flag", "RM_Arm::rm_get_force_data", "RM_Arm::rm_zero_force_data",
  "RM_Arm::rm_set_collision_stage"
]
pub let native_group_list : Array[String] = [
  "rm_ros_interfaces", "rm_driver", "rm_control"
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