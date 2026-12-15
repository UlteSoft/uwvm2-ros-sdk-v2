// Complete ros2 RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.ros2.v1"
pub let default_version : UInt = 131072U
pub let default_profile_id : UInt = 1436092777U
pub let profile_count : Int = 4
pub let wire_type_count : Int = 6
pub let official_record_count : Int = 21
pub let official_constant_count : Int = 13
pub let route_count : Int = 17
pub let feedback_route_count : Int = 13
pub let command_route_count : Int = 4
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_humble_2_0_0 : UInt = 3154917560U
pub let profile_jazzy_2_0_0 : UInt = 1436092777U
pub let profile_khi_ros2_1_0_0 : UInt = 2383469745U
pub let profile_melfa_ros2_1_0_0 : UInt = 1090713434U
pub let wire_type_builtin_interfaces_duration : UInt = 1U
pub let wire_type_khi_msgs_msg_actualcurrent : UInt = 391925530U
pub let wire_type_khi_msgs_msg_errorinfo : UInt = 1673698667U
pub let wire_type_melfa_msgs_msg_controlmode : UInt = 3875915072U
pub let wire_type_melfa_msgs_msg_controllertype : UInt = 3450438218U
pub let wire_type_melfa_msgs_msg_gpiostate : UInt = 1865653082U
pub let const_lifecycle_msgs_msg_state_primary_state_unconfigured : Int = 1
pub let const_lifecycle_msgs_msg_state_primary_state_inactive : Int = 2
pub let const_lifecycle_msgs_msg_state_primary_state_active : Int = 3
pub let const_lifecycle_msgs_msg_state_primary_state_finalized : Int = 4
pub let const_lifecycle_msgs_msg_transition_transition_configure : Int = 1
pub let const_lifecycle_msgs_msg_transition_transition_activate : Int = 3
pub let const_action_msgs_msg_goalstatus_status_executing : Int = 2
pub let const_action_msgs_msg_goalstatus_status_succeeded : Int = 4
pub let const_lifecycle_msgs_msg_transition_transition_deactivate : Int = 4
pub let const_lifecycle_msgs_msg_transition_transition_cleanup : Int = 2
pub let const_lifecycle_msgs_msg_transition_transition_unconfigured_shutdown : Int = 5
pub let const_action_msgs_msg_goalstatus_status_unknown : Int = 0
pub let const_action_msgs_msg_goalstatus_status_aborted : Int = 6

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

pub let domain_dof : Int = 8
pub let domain_control_hz : Int = 500
pub let ros2_lc_unconfigured : Int = 1
pub let ros2_lc_inactive : Int = 2
pub let ros2_lc_active : Int = 3
pub let ros2_lc_finalized : Int = 4
pub let ros2_qos_system_default : Int = 0
pub let ros2_qos_sensor_data : Int = 1
pub let ros2_qos_reliable : Int = 1
pub let ros2_action_executing : Int = 2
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

pub struct Ros2LifecycleTransitionCmd {
  transition_id : Int
  target_state_id : Int
  intra_process_bit : Int
  executor_threads : Int
  liveliness_ms : Int
}
pub fn Ros2LifecycleTransitionCmd::sample() -> Ros2LifecycleTransitionCmd {
  { transition_id: 3, target_state_id: 3, intra_process_bit: 1, executor_threads: 1, liveliness_ms: 500 }
}
pub fn Ros2LifecycleTransitionCmd::validate(self : Ros2LifecycleTransitionCmd) -> Bool {
  if self.transition_id < 1 || self.transition_id > 7 { return false }
  if self.target_state_id < 1 || self.target_state_id > 4 { return false }
  if self.intra_process_bit < 0 || self.intra_process_bit > 1 { return false }
  if self.executor_threads < 1 || self.executor_threads > 16 { return false }
  if self.liveliness_ms < 10 || self.liveliness_ms > 10000 { return false }
  true
}
pub fn Ros2LifecycleTransitionCmd::encode(self : Ros2LifecycleTransitionCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999169)
  wros_push_i32_le(out, self.transition_id)
  wros_push_i32_le(out, self.target_state_id)
  wros_push_i32_le(out, self.intra_process_bit)
  wros_push_i32_le(out, self.executor_threads)
  wros_push_i32_le(out, self.liveliness_ms)
  Some(out)
}
pub fn Ros2LifecycleTransitionCmd::decode(data : Array[Int]) -> Ros2LifecycleTransitionCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999169 { return None }
  let rec : Ros2LifecycleTransitionCmd = { transition_id: wros_read_i32_le(data, 4), target_state_id: wros_read_i32_le(data, 8), intra_process_bit: wros_read_i32_le(data, 12), executor_threads: wros_read_i32_le(data, 16), liveliness_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct Ros2QosPublishCmd {
  reliability_code : Int
  durability_code : Int
  history_depth : Int
  deadline_ms : Int
  duration_sec : Int
}
pub fn Ros2QosPublishCmd::sample() -> Ros2QosPublishCmd {
  { reliability_code: 1, durability_code: 1, history_depth: 10, deadline_ms: 20, duration_sec: 2 }
}
pub fn Ros2QosPublishCmd::validate(self : Ros2QosPublishCmd) -> Bool {
  if self.reliability_code < 0 || self.reliability_code > 2 { return false }
  if self.durability_code < 0 || self.durability_code > 2 { return false }
  if self.history_depth < 1 || self.history_depth > 1024 { return false }
  if self.deadline_ms < 1 || self.deadline_ms > 10000 { return false }
  if self.duration_sec < 0 || self.duration_sec > 86400 { return false }
  true
}
pub fn Ros2QosPublishCmd::encode(self : Ros2QosPublishCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999170)
  wros_push_i32_le(out, self.reliability_code)
  wros_push_i32_le(out, self.durability_code)
  wros_push_i32_le(out, self.history_depth)
  wros_push_i32_le(out, self.deadline_ms)
  wros_push_i32_le(out, self.duration_sec)
  Some(out)
}
pub fn Ros2QosPublishCmd::decode(data : Array[Int]) -> Ros2QosPublishCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999170 { return None }
  let rec : Ros2QosPublishCmd = { reliability_code: wros_read_i32_le(data, 4), durability_code: wros_read_i32_le(data, 8), history_depth: wros_read_i32_le(data, 12), deadline_ms: wros_read_i32_le(data, 16), duration_sec: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct Ros2ActionGoalCmd {
  goal_op_code : Int
  uuid_tag_hi : Int
  feedback_rate_hz : Int
  timeout_ms : Int
  cancel_all_bit : Int
}
pub fn Ros2ActionGoalCmd::sample() -> Ros2ActionGoalCmd {
  { goal_op_code: 1, uuid_tag_hi: 2048, feedback_rate_hz: 50, timeout_ms: 5000, cancel_all_bit: 0 }
}
pub fn Ros2ActionGoalCmd::validate(self : Ros2ActionGoalCmd) -> Bool {
  if self.goal_op_code < 1 || self.goal_op_code > 4 { return false }
  if self.uuid_tag_hi < 1 || self.uuid_tag_hi > 999999 { return false }
  if self.feedback_rate_hz < 1 || self.feedback_rate_hz > 500 { return false }
  if self.timeout_ms < 10 || self.timeout_ms > 60000 { return false }
  if self.cancel_all_bit < 0 || self.cancel_all_bit > 1 { return false }
  true
}
pub fn Ros2ActionGoalCmd::encode(self : Ros2ActionGoalCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999171)
  wros_push_i32_le(out, self.goal_op_code)
  wros_push_i32_le(out, self.uuid_tag_hi)
  wros_push_i32_le(out, self.feedback_rate_hz)
  wros_push_i32_le(out, self.timeout_ms)
  wros_push_i32_le(out, self.cancel_all_bit)
  Some(out)
}
pub fn Ros2ActionGoalCmd::decode(data : Array[Int]) -> Ros2ActionGoalCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999171 { return None }
  let rec : Ros2ActionGoalCmd = { goal_op_code: wros_read_i32_le(data, 4), uuid_tag_hi: wros_read_i32_le(data, 8), feedback_rate_hz: wros_read_i32_le(data, 12), timeout_ms: wros_read_i32_le(data, 16), cancel_all_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct Ros2ExecutorTelemetry {
  lifecycle_state_id : Int
  dur_sec : Int
  dur_subsec_us : Int
  qos_deadline_missed : Int
  executor_jitter_us : Int
}
pub fn Ros2ExecutorTelemetry::sample() -> Ros2ExecutorTelemetry {
  { lifecycle_state_id: 3, dur_sec: 4, dur_subsec_us: 50000, qos_deadline_missed: 0, executor_jitter_us: 42 }
}
pub fn Ros2ExecutorTelemetry::validate(self : Ros2ExecutorTelemetry) -> Bool {
  if self.lifecycle_state_id < 1 || self.lifecycle_state_id > 4 { return false }
  if self.dur_sec < -1000000 || self.dur_sec > 1000000 { return false }
  if self.dur_subsec_us < 0 || self.dur_subsec_us > 999999 { return false }
  if self.qos_deadline_missed < 0 || self.qos_deadline_missed > 10000 { return false }
  if self.executor_jitter_us < 0 || self.executor_jitter_us > 50000 { return false }
  true
}
pub fn Ros2ExecutorTelemetry::encode(self : Ros2ExecutorTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464999172)
  wros_push_i32_le(out, self.lifecycle_state_id)
  wros_push_i32_le(out, self.dur_sec)
  wros_push_i32_le(out, self.dur_subsec_us)
  wros_push_i32_le(out, self.qos_deadline_missed)
  wros_push_i32_le(out, self.executor_jitter_us)
  Some(out)
}
pub fn Ros2ExecutorTelemetry::decode(data : Array[Int]) -> Ros2ExecutorTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464999172 { return None }
  let rec : Ros2ExecutorTelemetry = { lifecycle_state_id: wros_read_i32_le(data, 4), dur_sec: wros_read_i32_le(data, 8), dur_subsec_us: wros_read_i32_le(data, 12), qos_deadline_missed: wros_read_i32_le(data, 16), executor_jitter_us: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct Ros2LifecycleNodeClient {
  mut next_seq : UInt64
}
pub fn Ros2LifecycleNodeClient::new() -> Ros2LifecycleNodeClient { { next_seq: 1UL } }
pub fn Ros2LifecycleNodeClient::trigger_lifecycle_transition(self : Ros2LifecycleNodeClient, cmd : Ros2LifecycleTransitionCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn Ros2LifecycleNodeClient::trigger_lifecycle_transition_submit(self : Ros2LifecycleNodeClient, cmd : Ros2LifecycleTransitionCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.trigger_lifecycle_transition(cmd) {
    None => (22, [])
    Some(req) => transport("ros2.command.submit", capability, memory_index, req)
  }
}

pub struct Ros2QosPublisherClient {
  mut next_seq : UInt64
}
pub fn Ros2QosPublisherClient::new() -> Ros2QosPublisherClient { { next_seq: 1UL } }
pub fn Ros2QosPublisherClient::publish_with_qos_profile(self : Ros2QosPublisherClient, cmd : Ros2QosPublishCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn Ros2QosPublisherClient::publish_with_qos_profile_submit(self : Ros2QosPublisherClient, cmd : Ros2QosPublishCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_with_qos_profile(cmd) {
    None => (22, [])
    Some(req) => transport("ros2.command.submit", capability, memory_index, req)
  }
}

pub struct Ros2ActionServiceClient {
  mut next_seq : UInt64
}
pub fn Ros2ActionServiceClient::new() -> Ros2ActionServiceClient { { next_seq: 1UL } }
pub fn Ros2ActionServiceClient::send_goal_or_cancel_action(self : Ros2ActionServiceClient, cmd : Ros2ActionGoalCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn Ros2ActionServiceClient::send_goal_or_cancel_action_submit(self : Ros2ActionServiceClient, cmd : Ros2ActionGoalCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.send_goal_or_cancel_action(cmd) {
    None => (22, [])
    Some(req) => transport("ros2.command.submit", capability, memory_index, req)
  }
}

pub struct Ros2ExecutorTelemetryClient {
  mut next_seq : UInt64
}
pub fn Ros2ExecutorTelemetryClient::new() -> Ros2ExecutorTelemetryClient { { next_seq: 1UL } }
pub fn Ros2ExecutorTelemetryClient::read_duration_and_qos_metrics(self : Ros2ExecutorTelemetryClient, cmd : Ros2ExecutorTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn Ros2ExecutorTelemetryClient::read_duration_and_qos_metrics_submit(self : Ros2ExecutorTelemetryClient, cmd : Ros2ExecutorTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.read_duration_and_qos_metrics(cmd) {
    None => (22, [])
    Some(req) => transport("ros2.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 13
pub let mujoco_nv : Int = 13
pub let mujoco_nu : Int = 8
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "rclcpp::Node::create_publisher", "rclcpp::Node::create_subscription", "rclcpp::Node::create_client",
  "rclcpp::Node::create_service", "rclcpp::Node::create_wall_timer", "rclcpp::Node::declare_parameter",
  "LifecycleNode::on_configure", "LifecycleNode::on_activate", "LifecycleNode::trigger_transition",
  "rclcpp_action::Client::async_send_goal", "rclcpp_action::Client::async_cancel_goal", "SingleThreadedExecutor::spin",
  "rclcpp::init", "rclcpp::shutdown", "LifecycleNode::on_deactivate",
  "LifecycleNode::on_cleanup"
]
pub let native_group_list : Array[String] = [
  "rclcpp", "rclcpp_lifecycle", "rclcpp_action",
  "builtin_interfaces"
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