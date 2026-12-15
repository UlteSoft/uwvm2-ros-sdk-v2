// Complete nvidia-isaac-sim RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
pub let default_version : UInt = 262656U
pub let default_profile_id : UInt = 3884460128U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 19
pub let official_constant_count : Int = 13
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_isaac_sim_4_2_0 : UInt = 3884460128U
pub let wire_type_rosgraph_msgs_clock : UInt = 1U
pub let const_simulation_interfaces_msg_simulationstate_state_stopped : Int = 0
pub let const_simulation_interfaces_msg_simulationstate_state_playing : Int = 1
pub let const_simulation_interfaces_msg_simulationstate_state_paused : Int = 2
pub let const_simulation_interfaces_msg_simulationstate_state_quitting : Int = 3
pub let const_omni_isaac_ros2_bridge_physx_gpu_pipeline : Int = 1
pub let const_omni_isaac_ros2_bridge_default_physics_hz : Int = 240
pub let const_omni_isaac_ros2_bridge_rtx_lidar_enabled : Int = 1
pub let const_rosgraph_msgs_msg_clock_clock_sec_width : Int = 4
pub let const_simulation_interfaces_msg_simulationstate_state_stepping : Int = 4
pub let const_omni_isaac_ros2_bridge_default_render_hz : Int = 60
pub let const_omni_isaac_ros2_bridge_rtx_camera_enabled : Int = 1
pub let const_omni_isaac_ros2_bridge_isaac_humanoid_dof : Int = 21
pub let const_rosgraph_msgs_msg_clock_clock_nsec_width : Int = 4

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
pub let domain_control_hz : Int = 240
pub let isaac_sim_timeline_stop : Int = 0
pub let isaac_sim_timeline_play : Int = 1
pub let isaac_sim_timeline_pause : Int = 2
pub let isaac_sim_ctrl_position : Int = 1
pub let isaac_sim_ctrl_velocity : Int = 2
pub let isaac_sim_sensor_rgbd : Int = 1
pub let isaac_sim_physx_gpu : Int = 1
pub let isaac_sim_step_ok : Int = 0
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

pub struct IsaacSimStepModeCmd {
  timeline_state_code : Int
  physx_gpu_bit : Int
  physics_dt_us : Int
  substeps_cnt : Int
  step_frames_cnt : Int
}
pub fn IsaacSimStepModeCmd::sample() -> IsaacSimStepModeCmd {
  { timeline_state_code: 1, physx_gpu_bit: 1, physics_dt_us: 4166, substeps_cnt: 2, step_frames_cnt: 1 }
}
pub fn IsaacSimStepModeCmd::validate(self : IsaacSimStepModeCmd) -> Bool {
  if self.timeline_state_code < 0 || self.timeline_state_code > 3 { return false }
  if self.physx_gpu_bit < 0 || self.physx_gpu_bit > 1 { return false }
  if self.physics_dt_us < 1000 || self.physics_dt_us > 50000 { return false }
  if self.substeps_cnt < 1 || self.substeps_cnt > 32 { return false }
  if self.step_frames_cnt < 0 || self.step_frames_cnt > 1000 { return false }
  true
}
pub fn IsaacSimStepModeCmd::encode(self : IsaacSimStepModeCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997633)
  wros_push_i32_le(out, self.timeline_state_code)
  wros_push_i32_le(out, self.physx_gpu_bit)
  wros_push_i32_le(out, self.physics_dt_us)
  wros_push_i32_le(out, self.substeps_cnt)
  wros_push_i32_le(out, self.step_frames_cnt)
  Some(out)
}
pub fn IsaacSimStepModeCmd::decode(data : Array[Int]) -> IsaacSimStepModeCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997633 { return None }
  let rec : IsaacSimStepModeCmd = { timeline_state_code: wros_read_i32_le(data, 4), physx_gpu_bit: wros_read_i32_le(data, 8), physics_dt_us: wros_read_i32_le(data, 12), substeps_cnt: wros_read_i32_le(data, 16), step_frames_cnt: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct IsaacSimArticulationCmd {
  drive_mode_code : Int
  joint_index : Int
  target_pos_mrad : Int
  target_vel_mrad_s : Int
  max_effort_mnm : Int
}
pub fn IsaacSimArticulationCmd::sample() -> IsaacSimArticulationCmd {
  { drive_mode_code: 1, joint_index: 3, target_pos_mrad: 785, target_vel_mrad_s: 1200, max_effort_mnm: 25000 }
}
pub fn IsaacSimArticulationCmd::validate(self : IsaacSimArticulationCmd) -> Bool {
  if self.drive_mode_code < 1 || self.drive_mode_code > 3 { return false }
  if self.joint_index < 0 || self.joint_index > 31 { return false }
  if self.target_pos_mrad < -3142 || self.target_pos_mrad > 3142 { return false }
  if self.target_vel_mrad_s < -8000 || self.target_vel_mrad_s > 8000 { return false }
  if self.max_effort_mnm < 0 || self.max_effort_mnm > 200000 { return false }
  true
}
pub fn IsaacSimArticulationCmd::encode(self : IsaacSimArticulationCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997634)
  wros_push_i32_le(out, self.drive_mode_code)
  wros_push_i32_le(out, self.joint_index)
  wros_push_i32_le(out, self.target_pos_mrad)
  wros_push_i32_le(out, self.target_vel_mrad_s)
  wros_push_i32_le(out, self.max_effort_mnm)
  Some(out)
}
pub fn IsaacSimArticulationCmd::decode(data : Array[Int]) -> IsaacSimArticulationCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997634 { return None }
  let rec : IsaacSimArticulationCmd = { drive_mode_code: wros_read_i32_le(data, 4), joint_index: wros_read_i32_le(data, 8), target_pos_mrad: wros_read_i32_le(data, 12), target_vel_mrad_s: wros_read_i32_le(data, 16), max_effort_mnm: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct IsaacSimSensorRigCmd {
  rtx_lidar_enable : Int
  rgbd_camera_enable : Int
  render_width_px : Int
  render_height_px : Int
  publish_fps_hz : Int
}
pub fn IsaacSimSensorRigCmd::sample() -> IsaacSimSensorRigCmd {
  { rtx_lidar_enable: 1, rgbd_camera_enable: 1, render_width_px: 640, render_height_px: 480, publish_fps_hz: 30 }
}
pub fn IsaacSimSensorRigCmd::validate(self : IsaacSimSensorRigCmd) -> Bool {
  if self.rtx_lidar_enable < 0 || self.rtx_lidar_enable > 1 { return false }
  if self.rgbd_camera_enable < 0 || self.rgbd_camera_enable > 1 { return false }
  if self.render_width_px < 64 || self.render_width_px > 1920 { return false }
  if self.render_height_px < 64 || self.render_height_px > 1080 { return false }
  if self.publish_fps_hz < 5 || self.publish_fps_hz > 120 { return false }
  true
}
pub fn IsaacSimSensorRigCmd::encode(self : IsaacSimSensorRigCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997635)
  wros_push_i32_le(out, self.rtx_lidar_enable)
  wros_push_i32_le(out, self.rgbd_camera_enable)
  wros_push_i32_le(out, self.render_width_px)
  wros_push_i32_le(out, self.render_height_px)
  wros_push_i32_le(out, self.publish_fps_hz)
  Some(out)
}
pub fn IsaacSimSensorRigCmd::decode(data : Array[Int]) -> IsaacSimSensorRigCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997635 { return None }
  let rec : IsaacSimSensorRigCmd = { rtx_lidar_enable: wros_read_i32_le(data, 4), rgbd_camera_enable: wros_read_i32_le(data, 8), render_width_px: wros_read_i32_le(data, 12), render_height_px: wros_read_i32_le(data, 16), publish_fps_hz: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct IsaacSimPhysicsTelemetry {
  timeline_state_code : Int
  sim_sec : Int
  sim_subsec_us : Int
  physx_step_us : Int
  active_contacts : Int
}
pub fn IsaacSimPhysicsTelemetry::sample() -> IsaacSimPhysicsTelemetry {
  { timeline_state_code: 1, sim_sec: 42, sim_subsec_us: 50000, physx_step_us: 1250, active_contacts: 4 }
}
pub fn IsaacSimPhysicsTelemetry::validate(self : IsaacSimPhysicsTelemetry) -> Bool {
  if self.timeline_state_code < 0 || self.timeline_state_code > 3 { return false }
  if self.sim_sec < 0 || self.sim_sec > 8640000 { return false }
  if self.sim_subsec_us < 0 || self.sim_subsec_us > 999999 { return false }
  if self.physx_step_us < 10 || self.physx_step_us > 50000 { return false }
  if self.active_contacts < 0 || self.active_contacts > 10000 { return false }
  true
}
pub fn IsaacSimPhysicsTelemetry::encode(self : IsaacSimPhysicsTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997636)
  wros_push_i32_le(out, self.timeline_state_code)
  wros_push_i32_le(out, self.sim_sec)
  wros_push_i32_le(out, self.sim_subsec_us)
  wros_push_i32_le(out, self.physx_step_us)
  wros_push_i32_le(out, self.active_contacts)
  Some(out)
}
pub fn IsaacSimPhysicsTelemetry::decode(data : Array[Int]) -> IsaacSimPhysicsTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997636 { return None }
  let rec : IsaacSimPhysicsTelemetry = { timeline_state_code: wros_read_i32_le(data, 4), sim_sec: wros_read_i32_le(data, 8), sim_subsec_us: wros_read_i32_le(data, 12), physx_step_us: wros_read_i32_le(data, 16), active_contacts: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct IsaacSimTimelineClient {
  mut next_seq : UInt64
}
pub fn IsaacSimTimelineClient::new() -> IsaacSimTimelineClient { { next_seq: 1UL } }
pub fn IsaacSimTimelineClient::set_simulation_timeline(self : IsaacSimTimelineClient, cmd : IsaacSimStepModeCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn IsaacSimTimelineClient::set_simulation_timeline_submit(self : IsaacSimTimelineClient, cmd : IsaacSimStepModeCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.set_simulation_timeline(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_isaac_sim.command.submit", capability, memory_index, req)
  }
}

pub struct IsaacSimArticulationClient {
  mut next_seq : UInt64
}
pub fn IsaacSimArticulationClient::new() -> IsaacSimArticulationClient { { next_seq: 1UL } }
pub fn IsaacSimArticulationClient::command_articulation_joints(self : IsaacSimArticulationClient, cmd : IsaacSimArticulationCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn IsaacSimArticulationClient::command_articulation_joints_submit(self : IsaacSimArticulationClient, cmd : IsaacSimArticulationCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.command_articulation_joints(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_isaac_sim.command.submit", capability, memory_index, req)
  }
}

pub struct IsaacSimSensorCaptureClient {
  mut next_seq : UInt64
}
pub fn IsaacSimSensorCaptureClient::new() -> IsaacSimSensorCaptureClient { { next_seq: 1UL } }
pub fn IsaacSimSensorCaptureClient::configure_rtx_sensor_rig(self : IsaacSimSensorCaptureClient, cmd : IsaacSimSensorRigCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn IsaacSimSensorCaptureClient::configure_rtx_sensor_rig_submit(self : IsaacSimSensorCaptureClient, cmd : IsaacSimSensorRigCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.configure_rtx_sensor_rig(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_isaac_sim.command.submit", capability, memory_index, req)
  }
}

pub struct IsaacSimPhysicsTelemetryClient {
  mut next_seq : UInt64
}
pub fn IsaacSimPhysicsTelemetryClient::new() -> IsaacSimPhysicsTelemetryClient { { next_seq: 1UL } }
pub fn IsaacSimPhysicsTelemetryClient::decode_sim_clock_telemetry(self : IsaacSimPhysicsTelemetryClient, cmd : IsaacSimPhysicsTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn IsaacSimPhysicsTelemetryClient::decode_sim_clock_telemetry_submit(self : IsaacSimPhysicsTelemetryClient, cmd : IsaacSimPhysicsTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_sim_clock_telemetry(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_isaac_sim.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 28
pub let mujoco_nv : Int = 27
pub let mujoco_nu : Int = 21
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "SimulationContext::play", "SimulationContext::pause", "SimulationContext::step",
  "SimulationContext::reset", "Articulation::apply_action", "Articulation::get_joint_positions",
  "Articulation::get_joint_velocities", "Articulation::set_joint_gains", "RtxLidar::initialize",
  "RtxLidar::attach_ros2_publisher", "Camera::initialize", "OmniGraphRos2Clock::publish_sim_time",
  "SimulationContext::stop", "Articulation::get_applied_actions", "Articulation::set_joint_positions",
  "OmniGraphRos2Clock::reset"
]
pub let native_group_list : Array[String] = [
  "simulation_interfaces", "rosgraph_msgs", "omni.isaac.ros2_bridge"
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