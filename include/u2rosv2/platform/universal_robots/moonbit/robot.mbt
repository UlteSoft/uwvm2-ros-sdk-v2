// Complete universal_robots RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.universal_robots.v1"
pub let default_version : UInt = 459520U
pub let default_profile_id : UInt = 3501097133U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 3
pub let official_record_count : Int = 96
pub let official_constant_count : Int = 114
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_ur_ros2_7_3_0 : UInt = 3501097133U
pub let wire_type_ur_dashboard_msgs_safetystatus : UInt = 1U
pub let wire_type_ur_dashboard_msgs_robotmode : UInt = 2U
pub let wire_type_ur_dashboard_msgs_programstate : UInt = 3U
pub let const_ur_dashboard_msgs_msg_operationalmode_manual : String = "MANUAL"
pub let const_ur_dashboard_msgs_msg_operationalmode_automatic : String = "AUTOMATIC"
pub let const_ur_dashboard_msgs_msg_programinformation_program_state_draft : String = "DRAFT"
pub let const_ur_dashboard_msgs_msg_programinformation_program_state_final : String = "FINAL"
pub let const_ur_dashboard_msgs_msg_programstate_stopped : String = "STOPPED"
pub let const_ur_dashboard_msgs_msg_programstate_playing : String = "PLAYING"
pub let const_ur_dashboard_msgs_msg_programstate_paused : String = "PAUSED"
pub let const_ur_dashboard_msgs_msg_robotmode_no_controller : Int = -1
pub let const_ur_dashboard_msgs_msg_robotmode_disconnected : Int = 0
pub let const_ur_dashboard_msgs_msg_robotmode_confirm_safety : Int = 1
pub let const_ur_dashboard_msgs_msg_robotmode_booting : Int = 2
pub let const_ur_dashboard_msgs_msg_robotmode_power_off : Int = 3
pub let const_ur_dashboard_msgs_msg_robotmode_power_on : Int = 4
pub let const_ur_dashboard_msgs_msg_robotmode_idle : Int = 5
pub let const_ur_dashboard_msgs_msg_robotmode_backdrive : Int = 6
pub let const_ur_dashboard_msgs_msg_robotmode_running : Int = 7
pub let const_ur_dashboard_msgs_msg_robotmode_updating_firmware : Int = 8
pub let const_ur_dashboard_msgs_msg_safetymode_normal : Int = 1
pub let const_ur_dashboard_msgs_msg_safetymode_reduced : Int = 2
pub let const_ur_dashboard_msgs_msg_safetymode_protective_stop : Int = 3
pub let const_ur_dashboard_msgs_msg_safetymode_recovery : Int = 4
pub let const_ur_dashboard_msgs_msg_safetymode_safeguard_stop : Int = 5
pub let const_ur_dashboard_msgs_msg_safetymode_system_emergency_stop : Int = 6
pub let const_ur_dashboard_msgs_msg_safetymode_robot_emergency_stop : Int = 7
pub let const_ur_dashboard_msgs_msg_safetymode_violation : Int = 8
pub let const_ur_dashboard_msgs_msg_safetymode_fault : Int = 9
pub let const_ur_dashboard_msgs_msg_safetymode_validate_joint_id : Int = 10
pub let const_ur_dashboard_msgs_msg_safetymode_undefined_safety_mode : Int = 11
pub let const_ur_dashboard_msgs_msg_safetymode_automatic_mode_safeguard_stop : Int = 12
pub let const_ur_dashboard_msgs_msg_safetymode_system_three_position_enabling_stop : Int = 13
pub let const_ur_dashboard_msgs_msg_safetystatus_normal : Int = 1
pub let const_ur_dashboard_msgs_msg_safetystatus_reduced : Int = 2
pub let const_ur_dashboard_msgs_msg_safetystatus_protective_stop : Int = 3
pub let const_ur_dashboard_msgs_msg_safetystatus_recovery : Int = 4
pub let const_ur_dashboard_msgs_msg_safetystatus_safeguard_stop : Int = 5
pub let const_ur_dashboard_msgs_msg_safetystatus_system_emergency_stop : Int = 6
pub let const_ur_dashboard_msgs_msg_safetystatus_robot_emergency_stop : Int = 7
pub let const_ur_dashboard_msgs_msg_safetystatus_violation : Int = 8
pub let const_ur_dashboard_msgs_msg_safetystatus_fault : Int = 9
pub let const_ur_dashboard_msgs_msg_safetystatus_validate_joint_id : Int = 10
pub let const_ur_dashboard_msgs_msg_safetystatus_undefined_safety_mode : Int = 11
pub let const_ur_dashboard_msgs_msg_safetystatus_automatic_mode_safeguard_stop : Int = 12
pub let const_ur_dashboard_msgs_msg_safetystatus_system_three_position_enabling_stop : Int = 13
pub let const_ur_dashboard_msgs_msg_safetystatus_tp_three_position_enabling_stop : Int = 14
pub let const_ur_dashboard_msgs_msg_safetystatus_immi_emergency_stop : Int = 15
pub let const_ur_dashboard_msgs_msg_safetystatus_immi_safeguard_stop : Int = 16
pub let const_ur_dashboard_msgs_msg_safetystatus_profisafe_waiting_for_parameters : Int = 17
pub let const_ur_dashboard_msgs_msg_safetystatus_profisafe_automatic_mode_safeguard_stop : Int = 18
pub let const_ur_dashboard_msgs_msg_safetystatus_profisafe_safeguard_stop : Int = 19
pub let const_ur_dashboard_msgs_msg_safetystatus_profisafe_emergency_stop : Int = 20
pub let const_ur_dashboard_msgs_msg_safetystatus_safety_api_safeguard_stop : Int = 22
pub let const_ur_dashboard_msgs_msg_safetystatus_io_plane_stop : Int = 23
pub let const_ur_dashboard_msgs_msg_userrole_programmer : String = "PROGRAMMER"
pub let const_ur_dashboard_msgs_msg_userrole_operator : String = "OPERATOR"
pub let const_ur_dashboard_msgs_msg_userrole_none : String = "NONE"
pub let const_ur_dashboard_msgs_msg_userrole_locked : String = "LOCKED"
pub let const_ur_dashboard_msgs_msg_userrole_restricted : String = "RESTRICTED"
pub let const_ur_dashboard_msgs_srv_generateflightreport_request_controller : String = "controller"
pub let const_ur_dashboard_msgs_srv_generateflightreport_request_software : String = "software"
pub let const_ur_dashboard_msgs_srv_generateflightreport_request_system : String = "system"
pub let const_ur_msgs_msg_analog_current : Int = 0
pub let const_ur_msgs_msg_analog_voltage : Int = 1
pub let const_ur_msgs_msg_tooldatamsg_analog_input_range_current : Int = 0
pub let const_ur_msgs_msg_tooldatamsg_analog_input_range_voltage : Int = 1
pub let const_ur_msgs_msg_tooldatamsg_tool_bootloader_mode : Int = 249
pub let const_ur_msgs_msg_tooldatamsg_tool_running_mode : Int = 253
pub let const_ur_msgs_msg_tooldatamsg_tool_idle_mode : Int = 255
pub let const_ur_msgs_srv_setforcemode_request_tcp_to_origin : Int = 1
pub let const_ur_msgs_srv_setforcemode_request_no_transform : Int = 2
pub let const_ur_msgs_srv_setforcemode_request_tcp_velocity_to_x_y : Int = 3
pub let const_ur_msgs_srv_setio_request_pin_aout0 : Int = 0
pub let const_ur_msgs_srv_setio_request_pin_aout1 : Int = 1
pub let const_ur_msgs_srv_setio_request_pin_dout0 : Int = 0
pub let const_ur_msgs_srv_setio_request_pin_dout1 : Int = 1
pub let const_ur_msgs_srv_setio_request_pin_dout2 : Int = 2
pub let const_ur_msgs_srv_setio_request_pin_dout3 : Int = 3
pub let const_ur_msgs_srv_setio_request_pin_dout4 : Int = 4
pub let const_ur_msgs_srv_setio_request_pin_dout5 : Int = 5
pub let const_ur_msgs_srv_setio_request_pin_dout6 : Int = 6
pub let const_ur_msgs_srv_setio_request_pin_dout7 : Int = 7
pub let const_ur_msgs_srv_setio_request_pin_conf_out0 : Int = 8
pub let const_ur_msgs_srv_setio_request_pin_conf_out1 : Int = 9
pub let const_ur_msgs_srv_setio_request_pin_conf_out2 : Int = 10
pub let const_ur_msgs_srv_setio_request_pin_conf_out3 : Int = 11
pub let const_ur_msgs_srv_setio_request_pin_conf_out4 : Int = 12
pub let const_ur_msgs_srv_setio_request_pin_conf_out5 : Int = 13
pub let const_ur_msgs_srv_setio_request_pin_conf_out6 : Int = 14
pub let const_ur_msgs_srv_setio_request_pin_conf_out7 : Int = 15
pub let const_ur_msgs_srv_setio_request_pin_tool_dout0 : Int = 16
pub let const_ur_msgs_srv_setio_request_pin_tool_dout1 : Int = 17
pub let const_ur_msgs_srv_setio_request_pin_tool_t1_dout0 : Int = 18
pub let const_ur_msgs_srv_setio_request_pin_tool_t1_dout1 : Int = 19
pub let const_ur_msgs_srv_setio_request_pin_tool_t1_dout2 : Int = 20
pub let const_ur_msgs_srv_setio_request_pin_tool_t1_dout3 : Int = 21
pub let const_ur_msgs_srv_setio_request_fun_set_digital_out : Int = 1
pub let const_ur_msgs_srv_setio_request_fun_set_flag : Int = 2
pub let const_ur_msgs_srv_setio_request_fun_set_analog_out : Int = 3
pub let const_ur_msgs_srv_setio_request_fun_set_tool_voltage : Int = 4
pub let const_ur_msgs_srv_setio_request_fun_set_tool_voltage_t2 : Int = 5
pub let const_ur_msgs_srv_setio_request_state_off : Int = 0
pub let const_ur_msgs_srv_setio_request_state_on : Int = 1
pub let const_ur_msgs_srv_setio_request_state_tool_voltage_0v : Int = 0
pub let const_ur_msgs_srv_setio_request_state_tool_voltage_12v : Int = 12
pub let const_ur_msgs_srv_setio_request_state_tool_voltage_24v : Int = 24
pub let const_ur_msgs_srv_setio_request_state_tool_voltage_48v : Int = 48
pub let const_ur_msgs_action_followjointtrajectoryuntil_goal_tool_contact : Int = 0
pub let const_ur_msgs_action_followjointtrajectoryuntil_result_successful : Int = 0
pub let const_ur_msgs_action_followjointtrajectoryuntil_result_invalid_goal : Int = -1
pub let const_ur_msgs_action_followjointtrajectoryuntil_result_invalid_joints : Int = -2
pub let const_ur_msgs_action_followjointtrajectoryuntil_result_old_header_timestamp : Int = -3
pub let const_ur_msgs_action_followjointtrajectoryuntil_result_path_tolerance_violated : Int = -4
pub let const_ur_msgs_action_followjointtrajectoryuntil_result_goal_tolerance_violated : Int = -5
pub let const_ur_msgs_action_followjointtrajectoryuntil_result_triggered : Int = 0
pub let const_ur_msgs_action_followjointtrajectoryuntil_result_not_triggered : Int = 1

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
pub let domain_control_hz : Int = 500
pub let ur_mode_power_off : Int = 3
pub let ur_mode_idle : Int = 5
pub let ur_mode_running : Int = 7
pub let ur_safety_normal : Int = 1
pub let ur_safety_protective_stop : Int = 3
pub let ur_prog_stopped : Int = 0
pub let ur_prog_playing : Int = 1
pub let ur_tool_voltage_24v : Int = 24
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

pub struct UrDashboardModeCmd {
  dashboard_op_code : Int
  robot_mode_target : Int
  safety_reset_bit : Int
  program_slot_id : Int
  speed_slider_pct : Int
}
pub fn UrDashboardModeCmd::sample() -> UrDashboardModeCmd {
  { dashboard_op_code: 1, robot_mode_target: 7, safety_reset_bit: 1, program_slot_id: 12, speed_slider_pct: 80 }
}
pub fn UrDashboardModeCmd::validate(self : UrDashboardModeCmd) -> Bool {
  if self.dashboard_op_code < 0 || self.dashboard_op_code > 8 { return false }
  if self.robot_mode_target < 0 || self.robot_mode_target > 8 { return false }
  if self.safety_reset_bit < 0 || self.safety_reset_bit > 1 { return false }
  if self.program_slot_id < 0 || self.program_slot_id > 1024 { return false }
  if self.speed_slider_pct < 1 || self.speed_slider_pct > 100 { return false }
  true
}
pub fn UrDashboardModeCmd::encode(self : UrDashboardModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000449)
  wros_push_i32_le(out, self.dashboard_op_code)
  wros_push_i32_le(out, self.robot_mode_target)
  wros_push_i32_le(out, self.safety_reset_bit)
  wros_push_i32_le(out, self.program_slot_id)
  wros_push_i32_le(out, self.speed_slider_pct)
  Some(out)
}
pub fn UrDashboardModeCmd::decode(data : Array[Int]) -> UrDashboardModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000449 { return None }
  let rec : UrDashboardModeCmd = { dashboard_op_code: wros_read_i32_le(data, 4), robot_mode_target: wros_read_i32_le(data, 8), safety_reset_bit: wros_read_i32_le(data, 12), program_slot_id: wros_read_i32_le(data, 16), speed_slider_pct: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct UrRtdeServoJCmd {
  axis_index : Int
  q_des_mrad : Int
  dq_des_mrad_s : Int
  lookahead_ms : Int
  gain_p : Int
}
pub fn UrRtdeServoJCmd::sample() -> UrRtdeServoJCmd {
  { axis_index: 2, q_des_mrad: 1570, dq_des_mrad_s: 900, lookahead_ms: 100, gain_p: 300 }
}
pub fn UrRtdeServoJCmd::validate(self : UrRtdeServoJCmd) -> Bool {
  if self.axis_index < 0 || self.axis_index > 5 { return false }
  if self.q_des_mrad < -6283 || self.q_des_mrad > 6283 { return false }
  if self.dq_des_mrad_s < -3300 || self.dq_des_mrad_s > 3300 { return false }
  if self.lookahead_ms < 30 || self.lookahead_ms > 200 { return false }
  if self.gain_p < 100 || self.gain_p > 2000 { return false }
  true
}
pub fn UrRtdeServoJCmd::encode(self : UrRtdeServoJCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000450)
  wros_push_i32_le(out, self.axis_index)
  wros_push_i32_le(out, self.q_des_mrad)
  wros_push_i32_le(out, self.dq_des_mrad_s)
  wros_push_i32_le(out, self.lookahead_ms)
  wros_push_i32_le(out, self.gain_p)
  Some(out)
}
pub fn UrRtdeServoJCmd::decode(data : Array[Int]) -> UrRtdeServoJCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000450 { return None }
  let rec : UrRtdeServoJCmd = { axis_index: wros_read_i32_le(data, 4), q_des_mrad: wros_read_i32_le(data, 8), dq_des_mrad_s: wros_read_i32_le(data, 12), lookahead_ms: wros_read_i32_le(data, 16), gain_p: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct UrToolIoPayloadCmd {
  tool_voltage_v : Int
  dout_pin_idx : Int
  dout_level_bit : Int
  payload_mass_g : Int
  aout_permille : Int
}
pub fn UrToolIoPayloadCmd::sample() -> UrToolIoPayloadCmd {
  { tool_voltage_v: 24, dout_pin_idx: 2, dout_level_bit: 1, payload_mass_g: 1250, aout_permille: 500 }
}
pub fn UrToolIoPayloadCmd::validate(self : UrToolIoPayloadCmd) -> Bool {
  if self.tool_voltage_v < 0 || self.tool_voltage_v > 24 { return false }
  if self.dout_pin_idx < 0 || self.dout_pin_idx > 17 { return false }
  if self.dout_level_bit < 0 || self.dout_level_bit > 1 { return false }
  if self.payload_mass_g < 0 || self.payload_mass_g > 20000 { return false }
  if self.aout_permille < 0 || self.aout_permille > 1000 { return false }
  true
}
pub fn UrToolIoPayloadCmd::encode(self : UrToolIoPayloadCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000451)
  wros_push_i32_le(out, self.tool_voltage_v)
  wros_push_i32_le(out, self.dout_pin_idx)
  wros_push_i32_le(out, self.dout_level_bit)
  wros_push_i32_le(out, self.payload_mass_g)
  wros_push_i32_le(out, self.aout_permille)
  Some(out)
}
pub fn UrToolIoPayloadCmd::decode(data : Array[Int]) -> UrToolIoPayloadCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000451 { return None }
  let rec : UrToolIoPayloadCmd = { tool_voltage_v: wros_read_i32_le(data, 4), dout_pin_idx: wros_read_i32_le(data, 8), dout_level_bit: wros_read_i32_le(data, 12), payload_mass_g: wros_read_i32_le(data, 16), aout_permille: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct UrRtdeReceiveTelemetry {
  robot_mode_code : Int
  safety_mode_code : Int
  program_running : Int
  actual_q_mrad : Int
  speed_scaling_pct : Int
}
pub fn UrRtdeReceiveTelemetry::sample() -> UrRtdeReceiveTelemetry {
  { robot_mode_code: 7, safety_mode_code: 1, program_running: 1, actual_q_mrad: 1569, speed_scaling_pct: 80 }
}
pub fn UrRtdeReceiveTelemetry::validate(self : UrRtdeReceiveTelemetry) -> Bool {
  if self.robot_mode_code < 0 || self.robot_mode_code > 8 { return false }
  if self.safety_mode_code < 1 || self.safety_mode_code > 11 { return false }
  if self.program_running < 0 || self.program_running > 1 { return false }
  if self.actual_q_mrad < -6283 || self.actual_q_mrad > 6283 { return false }
  if self.speed_scaling_pct < 0 || self.speed_scaling_pct > 100 { return false }
  true
}
pub fn UrRtdeReceiveTelemetry::encode(self : UrRtdeReceiveTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1465000452)
  wros_push_i32_le(out, self.robot_mode_code)
  wros_push_i32_le(out, self.safety_mode_code)
  wros_push_i32_le(out, self.program_running)
  wros_push_i32_le(out, self.actual_q_mrad)
  wros_push_i32_le(out, self.speed_scaling_pct)
  Some(out)
}
pub fn UrRtdeReceiveTelemetry::decode(data : Array[Int]) -> UrRtdeReceiveTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1465000452 { return None }
  let rec : UrRtdeReceiveTelemetry = { robot_mode_code: wros_read_i32_le(data, 4), safety_mode_code: wros_read_i32_le(data, 8), program_running: wros_read_i32_le(data, 12), actual_q_mrad: wros_read_i32_le(data, 16), speed_scaling_pct: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct UrDashboardClient {
  mut next_seq : UInt64
}
pub fn UrDashboardClient::new() -> UrDashboardClient { { next_seq: 1UL } }
pub fn UrDashboardClient::power_on_and_release_brakes(self : UrDashboardClient, cmd : UrDashboardModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn UrDashboardClient::power_on_and_release_brakes_submit(self : UrDashboardClient, cmd : UrDashboardModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.power_on_and_release_brakes(cmd) {
    None => (22, [])
    Some(req) => transport("universal_robots.command.submit", capability, memory_index, req)
  }
}

pub struct UrRtdeControlClient {
  mut next_seq : UInt64
}
pub fn UrRtdeControlClient::new() -> UrRtdeControlClient { { next_seq: 1UL } }
pub fn UrRtdeControlClient::send_rtde_servo_j(self : UrRtdeControlClient, cmd : UrRtdeServoJCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn UrRtdeControlClient::send_rtde_servo_j_submit(self : UrRtdeControlClient, cmd : UrRtdeServoJCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_rtde_servo_j(cmd) {
    None => (22, [])
    Some(req) => transport("universal_robots.command.submit", capability, memory_index, req)
  }
}

pub struct UrToolIoClient {
  mut next_seq : UInt64
}
pub fn UrToolIoClient::new() -> UrToolIoClient { { next_seq: 1UL } }
pub fn UrToolIoClient::set_tool_voltage_and_payload(self : UrToolIoClient, cmd : UrToolIoPayloadCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn UrToolIoClient::set_tool_voltage_and_payload_submit(self : UrToolIoClient, cmd : UrToolIoPayloadCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_tool_voltage_and_payload(cmd) {
    None => (22, [])
    Some(req) => transport("universal_robots.command.submit", capability, memory_index, req)
  }
}

pub struct UrRtdeReceiveClient {
  mut next_seq : UInt64
}
pub fn UrRtdeReceiveClient::new() -> UrRtdeReceiveClient { { next_seq: 1UL } }
pub fn UrRtdeReceiveClient::read_rtde_and_safety_status(self : UrRtdeReceiveClient, cmd : UrRtdeReceiveTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn UrRtdeReceiveClient::read_rtde_and_safety_status_submit(self : UrRtdeReceiveClient, cmd : UrRtdeReceiveTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.read_rtde_and_safety_status(cmd) {
    None => (22, [])
    Some(req) => transport("universal_robots.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 6
pub let mujoco_nv : Int = 6
pub let mujoco_nu : Int = 6
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "RTDEControlInterface::moveJ", "RTDEControlInterface::moveL", "RTDEControlInterface::servoJ",
  "RTDEControlInterface::speedJ", "RTDEControlInterface::stopJ", "RTDEControlInterface::setPayload",
  "RTDEControlInterface::zeroFtSensor", "RTDEReceiveInterface::getActualQ", "RTDEReceiveInterface::getRobotMode",
  "RTDEReceiveInterface::getSafetyMode", "DashboardClient::powerOn", "DashboardClient::brakeRelease",
  "DashboardClient::play", "DashboardClient::stop", "DashboardClient::unlockProtectiveStop",
  "RTDEIOInterface::setStandardDigitalOut"
]
pub let native_group_list : Array[String] = [
  "ur_dashboard_msgs", "ur_msgs"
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