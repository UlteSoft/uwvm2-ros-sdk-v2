// Complete ros1 RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.ros1.v1"
pub let default_version : UInt = 69376U
pub let default_profile_id : UInt = 2787983830U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 20
pub let official_constant_count : Int = 13
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_noetic_1_15_0 : UInt = 2787983830U
pub let wire_type_std_msgs_time : UInt = 1U
pub let const_actionlib_msgs_goalstatus_pending : Int = 0
pub let const_actionlib_msgs_goalstatus_active : Int = 1
pub let const_actionlib_msgs_goalstatus_preempted : Int = 2
pub let const_actionlib_msgs_goalstatus_succeeded : Int = 3
pub let const_actionlib_msgs_goalstatus_aborted : Int = 4
pub let const_actionlib_msgs_goalstatus_rejected : Int = 5
pub let const_roscpp_transporthints_tcp_nodelay : Int = 1
pub let const_std_msgs_time_time_wire_bytes : Int = 8
pub let const_actionlib_msgs_goalstatus_recalling : Int = 7
pub let const_actionlib_msgs_goalstatus_recalled : Int = 8
pub let const_actionlib_msgs_goalstatus_lost : Int = 9
pub let const_roscpp_transporthints_udp_unreliable : Int = 2
pub let const_std_msgs_duration_duration_wire_bytes : Int = 8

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
pub let domain_control_hz : Int = 200
pub let ros1_node_stopped : Int = 0
pub let ros1_node_spinning : Int = 1
pub let ros1_tcp_nodelay : Int = 1
pub let ros1_latch_true : Int = 1
pub let ros1_goal_pending : Int = 0
pub let ros1_goal_active : Int = 1
pub let ros1_goal_succeeded : Int = 3
pub let ros1_param_found : Int = 1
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

pub struct Ros1NodeLifecycleCmd {
  spin_mode_code : Int
  spin_rate_hz : Int
  tcp_nodelay_bit : Int
  param_cache_kb : Int
  master_poll_ms : Int
}
pub fn Ros1NodeLifecycleCmd::sample() -> Ros1NodeLifecycleCmd {
  { spin_mode_code: 1, spin_rate_hz: 100, tcp_nodelay_bit: 1, param_cache_kb: 64, master_poll_ms: 500 }
}
pub fn Ros1NodeLifecycleCmd::validate(self : Ros1NodeLifecycleCmd) -> Bool {
  if self.spin_mode_code < 0 || self.spin_mode_code > 2 { return false }
  if self.spin_rate_hz < 1 || self.spin_rate_hz > 1000 { return false }
  if self.tcp_nodelay_bit < 0 || self.tcp_nodelay_bit > 1 { return false }
  if self.param_cache_kb < 1 || self.param_cache_kb > 4096 { return false }
  if self.master_poll_ms < 10 || self.master_poll_ms > 10000 { return false }
  true
}
pub fn Ros1NodeLifecycleCmd::encode(self : Ros1NodeLifecycleCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998913)
  wros_push_i32_le(out, self.spin_mode_code)
  wros_push_i32_le(out, self.spin_rate_hz)
  wros_push_i32_le(out, self.tcp_nodelay_bit)
  wros_push_i32_le(out, self.param_cache_kb)
  wros_push_i32_le(out, self.master_poll_ms)
  Some(out)
}
pub fn Ros1NodeLifecycleCmd::decode(data : Array[Int]) -> Ros1NodeLifecycleCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998913 { return None }
  let rec : Ros1NodeLifecycleCmd = { spin_mode_code: wros_read_i32_le(data, 4), spin_rate_hz: wros_read_i32_le(data, 8), tcp_nodelay_bit: wros_read_i32_le(data, 12), param_cache_kb: wros_read_i32_le(data, 16), master_poll_ms: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct Ros1TopicPublishCmd {
  queue_size_msgs : Int
  latch_flag_bit : Int
  header_seq_num : Int
  stamp_sec : Int
  stamp_subsec_us : Int
}
pub fn Ros1TopicPublishCmd::sample() -> Ros1TopicPublishCmd {
  { queue_size_msgs: 10, latch_flag_bit: 0, header_seq_num: 42, stamp_sec: 1700000, stamp_subsec_us: 25000 }
}
pub fn Ros1TopicPublishCmd::validate(self : Ros1TopicPublishCmd) -> Bool {
  if self.queue_size_msgs < 1 || self.queue_size_msgs > 1024 { return false }
  if self.latch_flag_bit < 0 || self.latch_flag_bit > 1 { return false }
  if self.header_seq_num < 0 || self.header_seq_num > 10000000 { return false }
  if self.stamp_sec < 0 || self.stamp_sec > 10000000 { return false }
  if self.stamp_subsec_us < 0 || self.stamp_subsec_us > 999999 { return false }
  true
}
pub fn Ros1TopicPublishCmd::encode(self : Ros1TopicPublishCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998914)
  wros_push_i32_le(out, self.queue_size_msgs)
  wros_push_i32_le(out, self.latch_flag_bit)
  wros_push_i32_le(out, self.header_seq_num)
  wros_push_i32_le(out, self.stamp_sec)
  wros_push_i32_le(out, self.stamp_subsec_us)
  Some(out)
}
pub fn Ros1TopicPublishCmd::decode(data : Array[Int]) -> Ros1TopicPublishCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998914 { return None }
  let rec : Ros1TopicPublishCmd = { queue_size_msgs: wros_read_i32_le(data, 4), latch_flag_bit: wros_read_i32_le(data, 8), header_seq_num: wros_read_i32_le(data, 12), stamp_sec: wros_read_i32_le(data, 16), stamp_subsec_us: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct Ros1ServiceGoalCmd {
  rpc_kind_code : Int
  goal_id_num : Int
  wait_timeout_ms : Int
  persistent_bit : Int
  preempt_req_bit : Int
}
pub fn Ros1ServiceGoalCmd::sample() -> Ros1ServiceGoalCmd {
  { rpc_kind_code: 1, goal_id_num: 77, wait_timeout_ms: 2000, persistent_bit: 1, preempt_req_bit: 0 }
}
pub fn Ros1ServiceGoalCmd::validate(self : Ros1ServiceGoalCmd) -> Bool {
  if self.rpc_kind_code < 1 || self.rpc_kind_code > 2 { return false }
  if self.goal_id_num < 1 || self.goal_id_num > 999999 { return false }
  if self.wait_timeout_ms < 10 || self.wait_timeout_ms > 60000 { return false }
  if self.persistent_bit < 0 || self.persistent_bit > 1 { return false }
  if self.preempt_req_bit < 0 || self.preempt_req_bit > 1 { return false }
  true
}
pub fn Ros1ServiceGoalCmd::encode(self : Ros1ServiceGoalCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998915)
  wros_push_i32_le(out, self.rpc_kind_code)
  wros_push_i32_le(out, self.goal_id_num)
  wros_push_i32_le(out, self.wait_timeout_ms)
  wros_push_i32_le(out, self.persistent_bit)
  wros_push_i32_le(out, self.preempt_req_bit)
  Some(out)
}
pub fn Ros1ServiceGoalCmd::decode(data : Array[Int]) -> Ros1ServiceGoalCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998915 { return None }
  let rec : Ros1ServiceGoalCmd = { rpc_kind_code: wros_read_i32_le(data, 4), goal_id_num: wros_read_i32_le(data, 8), wait_timeout_ms: wros_read_i32_le(data, 12), persistent_bit: wros_read_i32_le(data, 16), preempt_req_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct Ros1MasterGraphTelemetry {
  node_state_code : Int
  time_sec : Int
  time_subsec_us : Int
  sub_count : Int
  dropped_msgs : Int
}
pub fn Ros1MasterGraphTelemetry::sample() -> Ros1MasterGraphTelemetry {
  { node_state_code: 1, time_sec: 1700000, time_subsec_us: 50000, sub_count: 4, dropped_msgs: 0 }
}
pub fn Ros1MasterGraphTelemetry::validate(self : Ros1MasterGraphTelemetry) -> Bool {
  if self.node_state_code < 0 || self.node_state_code > 2 { return false }
  if self.time_sec < 0 || self.time_sec > 10000000 { return false }
  if self.time_subsec_us < 0 || self.time_subsec_us > 999999 { return false }
  if self.sub_count < 0 || self.sub_count > 512 { return false }
  if self.dropped_msgs < 0 || self.dropped_msgs > 100000 { return false }
  true
}
pub fn Ros1MasterGraphTelemetry::encode(self : Ros1MasterGraphTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464998916)
  wros_push_i32_le(out, self.node_state_code)
  wros_push_i32_le(out, self.time_sec)
  wros_push_i32_le(out, self.time_subsec_us)
  wros_push_i32_le(out, self.sub_count)
  wros_push_i32_le(out, self.dropped_msgs)
  Some(out)
}
pub fn Ros1MasterGraphTelemetry::decode(data : Array[Int]) -> Ros1MasterGraphTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464998916 { return None }
  let rec : Ros1MasterGraphTelemetry = { node_state_code: wros_read_i32_le(data, 4), time_sec: wros_read_i32_le(data, 8), time_subsec_us: wros_read_i32_le(data, 12), sub_count: wros_read_i32_le(data, 16), dropped_msgs: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct Ros1NodeHandleClient {
  mut next_seq : UInt64
}
pub fn Ros1NodeHandleClient::new() -> Ros1NodeHandleClient { { next_seq: 1UL } }
pub fn Ros1NodeHandleClient::init_node_handle_and_rate(self : Ros1NodeHandleClient, cmd : Ros1NodeLifecycleCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn Ros1NodeHandleClient::init_node_handle_and_rate_submit(self : Ros1NodeHandleClient, cmd : Ros1NodeLifecycleCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.init_node_handle_and_rate(cmd) {
    None => (22, [])
    Some(req) => transport("ros1.command.submit", capability, memory_index, req)
  }
}

pub struct Ros1TopicPublisherClient {
  mut next_seq : UInt64
}
pub fn Ros1TopicPublisherClient::new() -> Ros1TopicPublisherClient { { next_seq: 1UL } }
pub fn Ros1TopicPublisherClient::publish_ros1_message(self : Ros1TopicPublisherClient, cmd : Ros1TopicPublishCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn Ros1TopicPublisherClient::publish_ros1_message_submit(self : Ros1TopicPublisherClient, cmd : Ros1TopicPublishCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.publish_ros1_message(cmd) {
    None => (22, [])
    Some(req) => transport("ros1.command.submit", capability, memory_index, req)
  }
}

pub struct Ros1ServiceActionClient {
  mut next_seq : UInt64
}
pub fn Ros1ServiceActionClient::new() -> Ros1ServiceActionClient { { next_seq: 1UL } }
pub fn Ros1ServiceActionClient::call_service_or_action_goal(self : Ros1ServiceActionClient, cmd : Ros1ServiceGoalCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn Ros1ServiceActionClient::call_service_or_action_goal_submit(self : Ros1ServiceActionClient, cmd : Ros1ServiceGoalCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.call_service_or_action_goal(cmd) {
    None => (22, [])
    Some(req) => transport("ros1.command.submit", capability, memory_index, req)
  }
}

pub struct Ros1GraphTelemetryClient {
  mut next_seq : UInt64
}
pub fn Ros1GraphTelemetryClient::new() -> Ros1GraphTelemetryClient { { next_seq: 1UL } }
pub fn Ros1GraphTelemetryClient::decode_ros1_time_and_stats(self : Ros1GraphTelemetryClient, cmd : Ros1MasterGraphTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn Ros1GraphTelemetryClient::decode_ros1_time_and_stats_submit(self : Ros1GraphTelemetryClient, cmd : Ros1MasterGraphTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_ros1_time_and_stats(cmd) {
    None => (22, [])
    Some(req) => transport("ros1.feedback.submit", capability, memory_index, req)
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
  "ros::init", "ros::NodeHandle::advertise", "ros::NodeHandle::subscribe",
  "ros::NodeHandle::serviceClient", "ros::NodeHandle::advertiseService", "ros::NodeHandle::getParam",
  "ros::NodeHandle::setParam", "ros::Publisher::publish", "ros::ServiceClient::call",
  "ros::Time::now", "ros::Rate::sleep", "ros::spinOnce",
  "actionlib::SimpleActionClient::sendGoal", "actionlib::SimpleActionClient::waitForResult", "ros::shutdown",
  "ros::Duration::sleep"
]
pub let native_group_list : Array[String] = [
  "roscpp", "std_msgs", "std_srvs",
  "actionlib_msgs"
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