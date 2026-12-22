// Complete abb RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.abb.v1"
pub let default_version : UInt = 1280U
pub let default_profile_id : UInt = 66756009U
pub let profile_count : Int = 2
pub let wire_type_count : Int = 3
pub let official_record_count : Int = 139
pub let official_constant_count : Int = 127
pub let route_count : Int = 6
pub let feedback_route_count : Int = 2
pub let command_route_count : Int = 4
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 286
pub let profile_abb_robot_driver_0_5_0 : UInt = 66756009U
pub let profile_abb_ros2_1_0_0 : UInt = 1147717684U
pub let wire_type_abb_rapid_msgs_pos : UInt = 1U
pub let wire_type_abb_rapid_msgs_orient : UInt = 2U
pub let wire_type_abb_rapid_msgs_pose : UInt = 3U
pub let const_abb_egm_msgs_egmchannelstate_egm_undefined : Int = 1
pub let const_abb_egm_msgs_egmchannelstate_egm_error : Int = 2
pub let const_abb_egm_msgs_egmchannelstate_egm_stopped : Int = 3
pub let const_abb_egm_msgs_egmchannelstate_egm_running : Int = 4
pub let const_abb_egm_msgs_egmchannelstate_motors_undefined : Int = 1
pub let const_abb_egm_msgs_egmchannelstate_motors_on : Int = 2
pub let const_abb_egm_msgs_egmchannelstate_motors_off : Int = 3
pub let const_abb_egm_msgs_egmchannelstate_rapid_undefined : Int = 1
pub let const_abb_egm_msgs_egmchannelstate_rapid_stopped : Int = 2
pub let const_abb_egm_msgs_egmchannelstate_rapid_running : Int = 3
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_sm_state_unknown : Int = 1
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_sm_state_idle : Int = 2
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_sm_state_initialize : Int = 3
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_sm_state_run_rapid_routine : Int = 4
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_sm_state_run_egm_routine : Int = 5
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_egm_action_unknown : Int = 1
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_egm_action_none : Int = 2
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_egm_action_run_joint : Int = 3
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_egm_action_run_pose : Int = 4
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_egm_action_stop : Int = 5
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_egm_action_start_stream : Int = 6
pub let const_abb_rapid_sm_addin_msgs_statemachinestate_egm_action_stop_stream : Int = 7
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_unknown : Int = 1
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_none : Int = 2
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_initialize : Int = 3
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_calibrate : Int = 4
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_move_to : Int = 5
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_grip_in : Int = 6
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_grip_out : Int = 7
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_blow_on_1 : Int = 8
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_blow_on_2 : Int = 9
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_blow_off_1 : Int = 10
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_blow_off_2 : Int = 11
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_vacuum_on_1 : Int = 12
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_vacuum_on_2 : Int = 13
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_vacuum_off_1 : Int = 14
pub let const_abb_rapid_sm_addin_msgs_setsgcommandrequest_sg_command_vacuum_off_2 : Int = 15
pub let const_abb_robot_msgs_rapidtaskstate_execution_state_unknown : Int = 1
pub let const_abb_robot_msgs_rapidtaskstate_execution_state_ready : Int = 2
pub let const_abb_robot_msgs_rapidtaskstate_execution_state_stopped : Int = 3
pub let const_abb_robot_msgs_rapidtaskstate_execution_state_started : Int = 4
pub let const_abb_robot_msgs_rapidtaskstate_execution_state_uninitialized : Int = 5
pub let const_abb_robot_msgs_serviceresponses_success : String = ""
pub let const_abb_robot_msgs_serviceresponses_rc_success : Int = 1
pub let const_abb_robot_msgs_serviceresponses_failed : String = "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)"
pub let const_abb_robot_msgs_serviceresponses_rc_failed : Int = 2
pub let const_abb_robot_msgs_serviceresponses_server_is_busy : String = "Server is busy"
pub let const_abb_robot_msgs_serviceresponses_rc_server_is_busy : Int = 1001
pub let const_abb_robot_msgs_serviceresponses_empty_filename : String = "Filename is empty"
pub let const_abb_robot_msgs_serviceresponses_rc_empty_filename : Int = 2001
pub let const_abb_robot_msgs_serviceresponses_empty_signal_name : String = "Signal name is empty"
pub let const_abb_robot_msgs_serviceresponses_rc_empty_signal_name : Int = 2002
pub let const_abb_robot_msgs_serviceresponses_empty_rapid_task_name : String = "RAPID task name is empty"
pub let const_abb_robot_msgs_serviceresponses_rc_empty_rapid_task_name : Int = 2003
pub let const_abb_robot_msgs_serviceresponses_empty_rapid_module_name : String = "RAPID module name is empty"
pub let const_abb_robot_msgs_serviceresponses_rc_empty_rapid_module_name : Int = 2004
pub let const_abb_robot_msgs_serviceresponses_empty_rapid_symbol_name : String = "RAPID symbol name is empty"
pub let const_abb_robot_msgs_serviceresponses_rc_empty_rapid_symbol_name : Int = 2005
pub let const_abb_robot_msgs_serviceresponses_not_in_auto_mode : String = "Robot controller is not in AUTO mode"
pub let const_abb_robot_msgs_serviceresponses_rc_not_in_auto_mode : Int = 3001
pub let const_abb_robot_msgs_serviceresponses_motors_are_off : String = "Motors are off"
pub let const_abb_robot_msgs_serviceresponses_rc_motors_are_off : Int = 3002
pub let const_abb_robot_msgs_serviceresponses_motors_are_on : String = "Motors are on"
pub let const_abb_robot_msgs_serviceresponses_rc_motors_are_on : Int = 3003
pub let const_abb_robot_msgs_serviceresponses_rapid_not_stopped : String = "RAPID has not been stopped"
pub let const_abb_robot_msgs_serviceresponses_rc_rapid_not_stopped : Int = 3004
pub let const_abb_robot_msgs_serviceresponses_rapid_not_running : String = "RAPID is not running"
pub let const_abb_robot_msgs_serviceresponses_rc_rapid_not_running : Int = 3005
pub let const_abb_robot_msgs_serviceresponses_sm_runtime_states_missing : String = "No runtime states received for any StateMachine Add-In instance"
pub let const_abb_robot_msgs_serviceresponses_rc_sm_runtime_states_missing : Int = 4001
pub let const_abb_robot_msgs_serviceresponses_sm_unknown_rapid_task : String = "RAPID task not found among known StateMachine Add-In instances"
pub let const_abb_robot_msgs_serviceresponses_rc_sm_unknown_rapid_task : Int = 4002
pub let const_abb_robot_msgs_serviceresponses_sm_uninitialized : String = "StateMachine Add-In instance has not been initialized"
pub let const_abb_robot_msgs_serviceresponses_rc_sm_uninitialized : Int = 4003
pub let const_abb_proto_abb_robot_mechanicalunit_type_undefined : Int = 0
pub let const_abb_proto_abb_robot_mechanicalunit_type_none : Int = 1
pub let const_abb_proto_abb_robot_mechanicalunit_type_tcp_robot : Int = 2
pub let const_abb_proto_abb_robot_mechanicalunit_type_robot : Int = 3
pub let const_abb_proto_abb_robot_mechanicalunit_type_single : Int = 4
pub let const_abb_proto_abb_robot_mechanicalunit_mode_deactivated : Int = 0
pub let const_abb_proto_abb_robot_mechanicalunit_mode_activated : Int = 1
pub let const_abb_proto_abb_robot_rapidtask_executionstate_unknown : Int = 1
pub let const_abb_proto_abb_robot_rapidtask_executionstate_ready : Int = 2
pub let const_abb_proto_abb_robot_rapidtask_executionstate_stopped : Int = 3
pub let const_abb_proto_abb_robot_rapidtask_executionstate_started : Int = 4
pub let const_abb_proto_abb_robot_rapidtask_executionstate_uninitialized : Int = 5
pub let const_abb_proto_abb_egm_egmheader_messagetype_msgtype_undefined : Int = 0
pub let const_abb_proto_abb_egm_egmheader_messagetype_msgtype_command : Int = 1
pub let const_abb_proto_abb_egm_egmheader_messagetype_msgtype_data : Int = 2
pub let const_abb_proto_abb_egm_egmheader_messagetype_msgtype_correction : Int = 3
pub let const_abb_proto_abb_egm_egmheader_messagetype_msgtype_path_correction : Int = 4
pub let const_abb_proto_abb_egm_egmmotorstate_motorstatetype_motors_undefined : Int = 0
pub let const_abb_proto_abb_egm_egmmotorstate_motorstatetype_motors_on : Int = 1
pub let const_abb_proto_abb_egm_egmmotorstate_motorstatetype_motors_off : Int = 2
pub let const_abb_proto_abb_egm_egmmcistate_mcistatetype_mci_undefined : Int = 0
pub let const_abb_proto_abb_egm_egmmcistate_mcistatetype_mci_error : Int = 1
pub let const_abb_proto_abb_egm_egmmcistate_mcistatetype_mci_stopped : Int = 2
pub let const_abb_proto_abb_egm_egmmcistate_mcistatetype_mci_running : Int = 3
pub let const_abb_proto_abb_egm_egmrapidctrlexecstate_rapidctrlexecstatetype_rapid_undefined : Int = 0
pub let const_abb_proto_abb_egm_egmrapidctrlexecstate_rapidctrlexecstatetype_rapid_stopped : Int = 1
pub let const_abb_proto_abb_egm_egmrapidctrlexecstate_rapidctrlexecstatetype_rapid_running : Int = 2
pub let const_abb_proto_abb_egm_wrapper_header_messagetype_undefined : Int = 0
pub let const_abb_proto_abb_egm_wrapper_header_messagetype_data : Int = 1
pub let const_abb_proto_abb_egm_wrapper_header_rwversion_rw_unknown : Int = 0
pub let const_abb_proto_abb_egm_wrapper_header_rwversion_rw_6_10_and_newer : Int = 1
pub let const_abb_proto_abb_egm_wrapper_header_rwversion_rw_between_6_and_6_06_03 : Int = 2
pub let const_abb_proto_abb_egm_wrapper_header_rwversion_rw_between_6_07_and_6_09_02 : Int = 3
pub let const_abb_proto_abb_egm_wrapper_header_egmversion_egm_unknown : Int = 0
pub let const_abb_proto_abb_egm_wrapper_header_egmversion_egm_1_0 : Int = 1
pub let const_abb_proto_abb_egm_wrapper_header_egmversion_egm_1_1 : Int = 2
pub let const_abb_proto_abb_egm_wrapper_status_egmstate_egm_undefined : Int = 0
pub let const_abb_proto_abb_egm_wrapper_status_egmstate_egm_error : Int = 1
pub let const_abb_proto_abb_egm_wrapper_status_egmstate_egm_stopped : Int = 2
pub let const_abb_proto_abb_egm_wrapper_status_egmstate_egm_running : Int = 3
pub let const_abb_proto_abb_egm_wrapper_status_motorstate_motors_undefined : Int = 0
pub let const_abb_proto_abb_egm_wrapper_status_motorstate_motors_on : Int = 1
pub let const_abb_proto_abb_egm_wrapper_status_motorstate_motors_off : Int = 2
pub let const_abb_proto_abb_egm_wrapper_status_rapidexecutionstate_rapid_undefined : Int = 0
pub let const_abb_proto_abb_egm_wrapper_status_rapidexecutionstate_rapid_stopped : Int = 1
pub let const_abb_proto_abb_egm_wrapper_status_rapidexecutionstate_rapid_running : Int = 2
pub let const_abb_proto_abb_egm_wrapper_trajectory_executionprogress_state_undefined : Int = 0
pub let const_abb_proto_abb_egm_wrapper_trajectory_executionprogress_state_normal : Int = 1
pub let const_abb_proto_abb_egm_wrapper_trajectory_executionprogress_state_ramp_down : Int = 2
pub let const_abb_proto_abb_egm_wrapper_trajectory_executionprogress_state_static_goal : Int = 3
pub let const_abb_proto_abb_egm_wrapper_trajectory_executionprogress_substate_none : Int = 0
pub let const_abb_proto_abb_egm_wrapper_trajectory_executionprogress_substate_running : Int = 1
pub let const_abb_proto_abb_egm_wrapper_trajectory_executionprogress_substate_finished : Int = 2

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
pub let abb_rws_opmode_init : Int = 0
pub let abb_rws_opmode_auto : Int = 1
pub let abb_rws_opmode_manual_reduced : Int = 2
pub let abb_egm_state_stopped : Int = 0
pub let abb_egm_state_running : Int = 2
pub let abb_motors_off : Int = 0
pub let abb_motors_on : Int = 1
pub let abb_rapid_exec_running : Int = 1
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

pub struct AbbRwsStateCmd {
  op_mode_code : Int
  motors_state : Int
  rapid_exec_flag : Int
  sm_addin_state : Int
  mech_unit_idx : Int
}
pub fn AbbRwsStateCmd::sample() -> AbbRwsStateCmd {
  { op_mode_code: 1, motors_state: 1, rapid_exec_flag: 1, sm_addin_state: 2, mech_unit_idx: 0 }
}
pub fn AbbRwsStateCmd::validate(self : AbbRwsStateCmd) -> Bool {
  if self.op_mode_code < 0 || self.op_mode_code > 4 { return false }
  if self.motors_state < 0 || self.motors_state > 2 { return false }
  if self.rapid_exec_flag < 0 || self.rapid_exec_flag > 1 { return false }
  if self.sm_addin_state < 0 || self.sm_addin_state > 8 { return false }
  if self.mech_unit_idx < 0 || self.mech_unit_idx > 7 { return false }
  true
}
pub fn AbbRwsStateCmd::encode(self : AbbRwsStateCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992001)
  wros_push_i32_le(out, self.op_mode_code)
  wros_push_i32_le(out, self.motors_state)
  wros_push_i32_le(out, self.rapid_exec_flag)
  wros_push_i32_le(out, self.sm_addin_state)
  wros_push_i32_le(out, self.mech_unit_idx)
  Some(out)
}
pub fn AbbRwsStateCmd::decode(data : Array[Int]) -> AbbRwsStateCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992001 { return None }
  let rec : AbbRwsStateCmd = { op_mode_code: wros_read_i32_le(data, 4), motors_state: wros_read_i32_le(data, 8), rapid_exec_flag: wros_read_i32_le(data, 12), sm_addin_state: wros_read_i32_le(data, 16), mech_unit_idx: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AbbEgmJointCmd {
  egm_channel_idx : Int
  axis_index : Int
  joint_target_mdeg : Int
  speed_ref_mdeg_s : Int
  cond_min_ms : Int
}
pub fn AbbEgmJointCmd::sample() -> AbbEgmJointCmd {
  { egm_channel_idx: 0, axis_index: 2, joint_target_mdeg: 45000, speed_ref_mdeg_s: 25000, cond_min_ms: 200 }
}
pub fn AbbEgmJointCmd::validate(self : AbbEgmJointCmd) -> Bool {
  if self.egm_channel_idx < 0 || self.egm_channel_idx > 3 { return false }
  if self.axis_index < 0 || self.axis_index > 5 { return false }
  if self.joint_target_mdeg < -180000 || self.joint_target_mdeg > 180000 { return false }
  if self.speed_ref_mdeg_s < -120000 || self.speed_ref_mdeg_s > 120000 { return false }
  if self.cond_min_ms < 1 || self.cond_min_ms > 5000 { return false }
  true
}
pub fn AbbEgmJointCmd::encode(self : AbbEgmJointCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992002)
  wros_push_i32_le(out, self.egm_channel_idx)
  wros_push_i32_le(out, self.axis_index)
  wros_push_i32_le(out, self.joint_target_mdeg)
  wros_push_i32_le(out, self.speed_ref_mdeg_s)
  wros_push_i32_le(out, self.cond_min_ms)
  Some(out)
}
pub fn AbbEgmJointCmd::decode(data : Array[Int]) -> AbbEgmJointCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992002 { return None }
  let rec : AbbEgmJointCmd = { egm_channel_idx: wros_read_i32_le(data, 4), axis_index: wros_read_i32_le(data, 8), joint_target_mdeg: wros_read_i32_le(data, 12), speed_ref_mdeg_s: wros_read_i32_le(data, 16), cond_min_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AbbRapidIoCmd {
  signal_port_idx : Int
  digital_out_val : Int
  analog_mv_out : Int
  rapid_task_idx : Int
  symbol_tag_id : Int
}
pub fn AbbRapidIoCmd::sample() -> AbbRapidIoCmd {
  { signal_port_idx: 4, digital_out_val: 1, analog_mv_out: 5000, rapid_task_idx: 0, symbol_tag_id: 101 }
}
pub fn AbbRapidIoCmd::validate(self : AbbRapidIoCmd) -> Bool {
  if self.signal_port_idx < 0 || self.signal_port_idx > 63 { return false }
  if self.digital_out_val < 0 || self.digital_out_val > 1 { return false }
  if self.analog_mv_out < -10000 || self.analog_mv_out > 10000 { return false }
  if self.rapid_task_idx < 0 || self.rapid_task_idx > 7 { return false }
  if self.symbol_tag_id < 1 || self.symbol_tag_id > 99999 { return false }
  true
}
pub fn AbbRapidIoCmd::encode(self : AbbRapidIoCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992003)
  wros_push_i32_le(out, self.signal_port_idx)
  wros_push_i32_le(out, self.digital_out_val)
  wros_push_i32_le(out, self.analog_mv_out)
  wros_push_i32_le(out, self.rapid_task_idx)
  wros_push_i32_le(out, self.symbol_tag_id)
  Some(out)
}
pub fn AbbRapidIoCmd::decode(data : Array[Int]) -> AbbRapidIoCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992003 { return None }
  let rec : AbbRapidIoCmd = { signal_port_idx: wros_read_i32_le(data, 4), digital_out_val: wros_read_i32_le(data, 8), analog_mv_out: wros_read_i32_le(data, 12), rapid_task_idx: wros_read_i32_le(data, 16), symbol_tag_id: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AbbEgmControllerTelemetry {
  ctrl_mode_code : Int
  egm_util_pct : Int
  axis_pos_mdeg : Int
  axis_vel_mdeg_s : Int
  motors_on_bit : Int
}
pub fn AbbEgmControllerTelemetry::sample() -> AbbEgmControllerTelemetry {
  { ctrl_mode_code: 1, egm_util_pct: 73, axis_pos_mdeg: 44950, axis_vel_mdeg_s: 12000, motors_on_bit: 1 }
}
pub fn AbbEgmControllerTelemetry::validate(self : AbbEgmControllerTelemetry) -> Bool {
  if self.ctrl_mode_code < 0 || self.ctrl_mode_code > 4 { return false }
  if self.egm_util_pct < 0 || self.egm_util_pct > 100 { return false }
  if self.axis_pos_mdeg < -180000 || self.axis_pos_mdeg > 180000 { return false }
  if self.axis_vel_mdeg_s < -120000 || self.axis_vel_mdeg_s > 120000 { return false }
  if self.motors_on_bit < 0 || self.motors_on_bit > 1 { return false }
  true
}
pub fn AbbEgmControllerTelemetry::encode(self : AbbEgmControllerTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464992004)
  wros_push_i32_le(out, self.ctrl_mode_code)
  wros_push_i32_le(out, self.egm_util_pct)
  wros_push_i32_le(out, self.axis_pos_mdeg)
  wros_push_i32_le(out, self.axis_vel_mdeg_s)
  wros_push_i32_le(out, self.motors_on_bit)
  Some(out)
}
pub fn AbbEgmControllerTelemetry::decode(data : Array[Int]) -> AbbEgmControllerTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464992004 { return None }
  let rec : AbbEgmControllerTelemetry = { ctrl_mode_code: wros_read_i32_le(data, 4), egm_util_pct: wros_read_i32_le(data, 8), axis_pos_mdeg: wros_read_i32_le(data, 12), axis_vel_mdeg_s: wros_read_i32_le(data, 16), motors_on_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct AbbRwsStateMachineClient {
  mut next_seq : UInt64
}
pub fn AbbRwsStateMachineClient::new() -> AbbRwsStateMachineClient { { next_seq: 1UL } }
pub fn AbbRwsStateMachineClient::set_auto_motors_and_rapid(self : AbbRwsStateMachineClient, cmd : AbbRwsStateCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AbbRwsStateMachineClient::set_auto_motors_and_rapid_submit(self : AbbRwsStateMachineClient, cmd : AbbRwsStateCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_auto_motors_and_rapid(cmd) {
    None => (22, [])
    Some(req) => transport("abb.command.submit", capability, memory_index, req)
  }
}

pub struct AbbEgmGuidanceClient {
  mut next_seq : UInt64
}
pub fn AbbEgmGuidanceClient::new() -> AbbEgmGuidanceClient { { next_seq: 1UL } }
pub fn AbbEgmGuidanceClient::send_egm_joint_reference(self : AbbEgmGuidanceClient, cmd : AbbEgmJointCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AbbEgmGuidanceClient::send_egm_joint_reference_submit(self : AbbEgmGuidanceClient, cmd : AbbEgmJointCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_egm_joint_reference(cmd) {
    None => (22, [])
    Some(req) => transport("abb.command.submit", capability, memory_index, req)
  }
}

pub struct AbbRapidIoClient {
  mut next_seq : UInt64
}
pub fn AbbRapidIoClient::new() -> AbbRapidIoClient { { next_seq: 1UL } }
pub fn AbbRapidIoClient::write_signal_and_symbol(self : AbbRapidIoClient, cmd : AbbRapidIoCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AbbRapidIoClient::write_signal_and_symbol_submit(self : AbbRapidIoClient, cmd : AbbRapidIoCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.write_signal_and_symbol(cmd) {
    None => (22, [])
    Some(req) => transport("abb.command.submit", capability, memory_index, req)
  }
}

pub struct AbbControllerMonitorClient {
  mut next_seq : UInt64
}
pub fn AbbControllerMonitorClient::new() -> AbbControllerMonitorClient { { next_seq: 1UL } }
pub fn AbbControllerMonitorClient::monitor_controller_state(self : AbbControllerMonitorClient, cmd : AbbEgmControllerTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn AbbControllerMonitorClient::monitor_controller_state_submit(self : AbbControllerMonitorClient, cmd : AbbEgmControllerTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.monitor_controller_state(cmd) {
    None => (22, [])
    Some(req) => transport("abb.feedback.submit", capability, memory_index, req)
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
  "Channel::getMechanicalUnitGroupName", "Channel::read", "Channel::write",
  "Controller::calculate", "Controller::update", "ControllerMotion::initialize",
  "ControllerMotion::readInputs", "ControllerMotion::readOutputs", "ControllerMotion::waitForMessage",
  "ControllerMotion::writeInputs", "ControllerMotion::writeOutputs", "EGM::getCurrentAction",
  "EGM::getSettings", "EGM::setSettings", "EGM::signalEGMStartJoint",
  "EGM::signalEGMStartPose", "EGM::signalEGMStartStream", "EGM::signalEGMStop",
  "EGM::signalEGMStopStream", "EGMBaseInterface::getConfiguration", "EGMBaseInterface::getStatus",
  "EGMBaseInterface::isConnected", "EGMBaseInterface::isInitialized", "EGMBaseInterface::setConfiguration",
  "EGMControllerInterface::read", "EGMControllerInterface::waitForMessage", "EGMControllerInterface::write",
  "EGMInterpolator::evaluate", "EGMInterpolator::getDuration", "EGMInterpolator::update",
  "EGMLogger::add", "EGMLogger::calculateTimeLogged", "EGMLogger::flush",
  "EGMManager::read", "EGMManager::waitForMessage", "EGMManager::write",
  "EGMStateController::init", "EGMStateController::starting", "EGMStateController::stopping",
  "EGMStateController::update", "EGMTrajectoryInterface::addTrajectory", "EGMTrajectoryInterface::finishStaticGoal",
  "EGMTrajectoryInterface::getConfiguration", "EGMTrajectoryInterface::resumeTrajectory", "EGMTrajectoryInterface::retrieveExecutionProgress",
  "EGMTrajectoryInterface::setConfiguration", "EGMTrajectoryInterface::setStaticGoal", "EGMTrajectoryInterface::startStaticGoal",
  "EGMTrajectoryInterface::stopTrajectory", "EGMTrajectoryInterface::updateDurationFactor", "InputContainer::current",
  "InputContainer::estimatedSampleTime", "InputContainer::extractParsedInformation", "InputContainer::initial",
  "InputContainer::isFirstMessage", "InputContainer::parseFromArray", "InputContainer::previous",
  "InputContainer::statesOk", "InputContainer::updatePrevious", "Main::getCurrentState",
  "Main::isStateIdle", "Main::isStationary", "MotionStep::conditionMet",
  "MotionStep::evaluateInterpolator", "MotionStep::interpolationDurationReached", "MotionStep::prepareNormalGoal",
  "MotionStep::prepareRampDownGoal", "MotionStep::prepareStaticGoal", "MotionStep::resetMotionStep",
  "MotionStep::updateConfigurations", "MotionStep::updateInterpolator", "OutputContainer::clearReply",
  "OutputContainer::constructReply", "OutputContainer::generateDemoOutputs", "OutputContainer::prepareOutputs",
  "OutputContainer::previous", "OutputContainer::reply", "OutputContainer::sequenceNumber",
  "OutputContainer::updatePrevious", "POCOClient::findSubstringContent", "POCOClient::httpDelete",
  "POCOClient::httpGet", "POCOClient::httpPost", "POCOClient::httpPut",
  "POCOClient::setHTTPTimeout", "POCOClient::webSocketConnect", "POCOClient::webSocketExist",
  "POCOClient::webSocketReceiveFrame", "POCOClient::webSocketShutdown", "RAPID::runCallByVar",
  "RAPID::runModuleLoad", "RAPID::runModuleUnload", "RAPID::runMoveAbsJ",
  "RAPID::runMoveJ", "RAPID::runMoveToCalibrationPosition", "RAPID::setMoveSpeed",
  "RAPID::setRoutineName", "RAPID::signalRunRAPIDRoutine", "RWSInterface::collectRuntimeInfo",
  "RWSInterface::collectStaticInfo", "RWSInterface::deleteFile", "RWSInterface::endSubscription",
  "RWSInterface::forceCloseSubscription", "RWSInterface::getCFGArms", "RWSInterface::getCFGJoints",
  "RWSInterface::getCFGMechanicalUnitGroups", "RWSInterface::getCFGMechanicalUnits", "RWSInterface::getCFGPresentOptions",
  "RWSInterface::getCFGRobots", "RWSInterface::getCFGSingles", "RWSInterface::getCFGTransmission",
  "RWSInterface::getFile", "RWSInterface::getIOSignal", "RWSInterface::getLogText",
  "RWSInterface::getLogTextLatestEvent", "RWSInterface::getMechanicalUnitDynamicInfo", "RWSInterface::getMechanicalUnitJointTarget",
  "RWSInterface::getMechanicalUnitRobTarget", "RWSInterface::getMechanicalUnitStaticInfo", "RWSInterface::getPresentRobotWareOptions",
  "RWSInterface::getRAPIDModulesInfo", "RWSInterface::getRAPIDSymbolData", "RWSInterface::getRAPIDTasks",
  "RWSInterface::getSpeedRatio", "RWSInterface::getSystemInfo", "RWSInterface::isAutoMode",
  "RWSInterface::isMotorsOn", "RWSInterface::isRAPIDRunning", "RWSInterface::registerLocalUser",
  "RWSInterface::registerRemoteUser", "RWSInterface::resetRAPIDProgramPointer", "RWSInterface::setHTTPTimeout",
  "RWSInterface::setIOSignal", "RWSInterface::setMotorsOff", "RWSInterface::setMotorsOn",
  "RWSInterface::setRAPIDSymbolData", "RWSInterface::setSpeedRatio", "RWSInterface::startRAPIDExecution",
  "RWSInterface::startSubscription", "RWSInterface::stopRAPIDExecution", "RWSInterface::uploadFile",
  "RWSInterface::waitForSubscriptionEvent", "RWSManager::collectAndParseSystemData", "RWSManager::collectAndUpdateRuntimeData",
  "RWSManager::debugText", "RWSManager::isInterfaceReady", "RWSManager::runPriorityService",
  "RWSManager::runService", "RWSStateMachineInterface::services", "SG::dualBlow1Off",
  "SG::dualBlow1On", "SG::dualBlow2Off", "SG::dualBlow2On",
  "SG::dualCalibrate", "SG::dualGetSettings", "SG::dualGripIn",
  "SG::dualGripOut", "SG::dualInitialize", "SG::dualMoveTo",
  "SG::dualSetSettings", "SG::dualVacuum1Off", "SG::dualVacuum1On",
  "SG::dualVacuum2Off", "SG::dualVacuum2On", "SG::leftBlow1Off",
  "SG::leftBlow1On", "SG::leftBlow2Off", "SG::leftBlow2On",
  "SG::leftCalibrate", "SG::leftGetSettings", "SG::leftGripIn",
  "SG::leftGripOut", "SG::leftInitialize", "SG::leftMoveTo",
  "SG::leftSetSettings", "SG::leftVacuum1Off", "SG::leftVacuum1On",
  "SG::leftVacuum2Off", "SG::leftVacuum2On", "SG::rightBlow1Off",
  "SG::rightBlow1On", "SG::rightBlow2Off", "SG::rightBlow2On",
  "SG::rightCalibrate", "SG::rightGetSettings", "SG::rightGripIn",
  "SG::rightGripOut", "SG::rightInitialize", "SG::rightMoveTo",
  "SG::rightSetSettings", "SG::rightVacuum1Off", "SG::rightVacuum1On",
  "SG::rightVacuum2Off", "SG::rightVacuum2On", "SG::signalRunSGRoutine",
  "Services::egm", "Services::main", "Services::rapid",
  "Services::sg", "Services::utility", "Services::watchdog",
  "Slerp::evaluate", "Slerp::update", "SoftRamp::evaluate",
  "SoftRamp::update", "SplineConditions::setConditions", "SplinePolynomial::evaluate",
  "SplinePolynomial::update", "StateManager::activateStateManager", "StateManager::getState",
  "StateManager::getSubState", "StateManager::mapState", "StateManager::mapSubState",
  "StateManager::resetStateManager", "StateManager::setPendingState", "StateManager::updateState",
  "StateManager::verifyState", "SubscriptionResources::add", "SubscriptionResources::addIOSignal",
  "SubscriptionResources::addRAPIDPersistantVariable", "SubscriptionResources::getResources", "SystemDataParser::description",
  "Trajectory::addTrajectoryPointBack", "Trajectory::addTrajectoryPointFront", "Trajectory::copyTo",
  "Trajectory::retriveNextTrajectoryPoint", "Trajectory::size", "TrajectoryMotion::addTrajectory",
  "TrajectoryMotion::finishStaticGoal", "TrajectoryMotion::generateOutputs", "TrajectoryMotion::resumeTrajectory",
  "TrajectoryMotion::retrieveExecutionProgress", "TrajectoryMotion::setStaticGoal", "TrajectoryMotion::startStaticGoal",
  "TrajectoryMotion::stopTrajectory", "TrajectoryMotion::updateConfigurations", "TrajectoryMotion::updateDurationFactor",
  "TriBool::isFalse", "TriBool::isTrue", "TriBool::isUnknown",
  "TriBool::toString", "UDPServer::isInitialized", "Utility::getBaseFrame",
  "Utility::getCalibrationTarget", "Watchdog::isActive", "Watchdog::isCheckingExternalStatus",
  "Watchdog::setExternalStatusSignal", "Watchdog::signalStopRequest", "RWSClient::deleteFile",
  "RWSClient::endSubscription", "RWSClient::forceCloseSubscription", "RWSClient::getConfigurationInstances",
  "RWSClient::getContollerService", "RWSClient::getFile", "RWSClient::getIOSignal",
  "RWSClient::getIOSignals", "RWSClient::getLogText", "RWSClient::getLogTextLatestEvent",
  "RWSClient::getMechanicalUnitDynamicInfo", "RWSClient::getMechanicalUnitJointTarget", "RWSClient::getMechanicalUnitRobTarget",
  "RWSClient::getMechanicalUnitStaticInfo", "RWSClient::getPanelControllerState", "RWSClient::getPanelOperationMode",
  "RWSClient::getRAPIDExecution", "RWSClient::getRAPIDModulesInfo", "RWSClient::getRAPIDSymbolData",
  "RWSClient::getRAPIDSymbolProperties", "RWSClient::getRAPIDTasks", "RWSClient::getRobotWareSystem",
  "RWSClient::getSpeedRatio", "RWSClient::logout", "RWSClient::parseMessage",
  "RWSClient::registerLocalUser", "RWSClient::registerRemoteUser", "RWSClient::resetRAPIDProgramPointer",
  "RWSClient::setIOSignal", "RWSClient::setMotorsOff", "RWSClient::setMotorsOn",
  "RWSClient::setRAPIDSymbolData", "RWSClient::setSpeedRatio", "RWSClient::startRAPIDExecution",
  "RWSClient::startSubscription", "RWSClient::stopRAPIDExecution", "RWSClient::uploadFile",
  "RWSClient::waitForSubscriptionEvent"
]
pub let native_group_list : Array[String] = [
  "std_msgs", "abb_egm_msgs", "abb_rapid_msgs",
  "abb_rapid_sm_addin_msgs", "abb_robot_msgs", "abb_libegm",
  "abb_librws", "abb_egm_rws_managers", "abb_robot_driver"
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