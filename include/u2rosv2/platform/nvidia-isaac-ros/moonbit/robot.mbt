// Complete nvidia-isaac-ros RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
pub let default_version : UInt = 196864U
pub let default_profile_id : UInt = 3259767355U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 18
pub let official_constant_count : Int = 13
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_isaac_ros_3_1_0 : UInt = 3259767355U
pub let wire_type_isaac_ros_tensor_list_interfaces_tensorshape : UInt = 1U
pub let const_isaac_ros_visual_slam_interfaces_msg_visualslamstatus_vo_unknown : Int = 0
pub let const_isaac_ros_visual_slam_interfaces_msg_visualslamstatus_vo_success : Int = 1
pub let const_isaac_ros_visual_slam_interfaces_msg_visualslamstatus_vo_failed : Int = 2
pub let const_isaac_ros_tensor_list_interfaces_msg_tensor_float32 : Int = 9
pub let const_isaac_ros_tensor_list_interfaces_msg_tensor_uint8 : Int = 2
pub let const_nvblox_msgs_msg_distancemapslice_unknown_cost : Int = 1000
pub let const_nvidia_isaac_ros_nitros_nitros_rank_default : Int = 2
pub let const_nvidia_isaac_ros_nitros_nitros_zero_copy_enabled : Int = 1
pub let const_isaac_ros_visual_slam_interfaces_msg_visualslamstatus_vo_tracking_lost : Int = 3
pub let const_isaac_ros_tensor_list_interfaces_msg_tensor_float64 : Int = 10
pub let const_isaac_ros_tensor_list_interfaces_msg_tensor_int32 : Int = 5
pub let const_nvidia_isaac_ros_nitros_nitros_zero_copy_disabled : Int = 0
pub let const_nvblox_msgs_msg_distancemapslice_free_cost : Int = 0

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
pub let domain_control_hz : Int = 120
pub let nitros_graph_unconfigured : Int = 1
pub let nitros_graph_active : Int = 3
pub let nitros_gpu_zero_copy : Int = 1
pub let vslam_tracking_ok : Int = 1
pub let vslam_tracking_lost : Int = 2
pub let nvblox_esdf_ready : Int = 1
pub let apriltag_detector_on : Int = 1
pub let isaac_ros_success : Int = 0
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

pub struct NitrosGraphConfigCmd {
  graph_state_req : Int
  zero_copy_gpu_bit : Int
  pool_slots_cnt : Int
  cuda_device_idx : Int
  fps_target_hz : Int
}
pub fn NitrosGraphConfigCmd::sample() -> NitrosGraphConfigCmd {
  { graph_state_req: 3, zero_copy_gpu_bit: 1, pool_slots_cnt: 32, cuda_device_idx: 0, fps_target_hz: 60 }
}
pub fn NitrosGraphConfigCmd::validate(self : NitrosGraphConfigCmd) -> Bool {
  if self.graph_state_req < 1 || self.graph_state_req > 4 { return false }
  if self.zero_copy_gpu_bit < 0 || self.zero_copy_gpu_bit > 1 { return false }
  if self.pool_slots_cnt < 4 || self.pool_slots_cnt > 128 { return false }
  if self.cuda_device_idx < 0 || self.cuda_device_idx > 7 { return false }
  if self.fps_target_hz < 10 || self.fps_target_hz > 240 { return false }
  true
}
pub fn NitrosGraphConfigCmd::encode(self : NitrosGraphConfigCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997377)
  wros_push_i32_le(out, self.graph_state_req)
  wros_push_i32_le(out, self.zero_copy_gpu_bit)
  wros_push_i32_le(out, self.pool_slots_cnt)
  wros_push_i32_le(out, self.cuda_device_idx)
  wros_push_i32_le(out, self.fps_target_hz)
  Some(out)
}
pub fn NitrosGraphConfigCmd::decode(data : Array[Int]) -> NitrosGraphConfigCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997377 { return None }
  let rec : NitrosGraphConfigCmd = { graph_state_req: wros_read_i32_le(data, 4), zero_copy_gpu_bit: wros_read_i32_le(data, 8), pool_slots_cnt: wros_read_i32_le(data, 12), cuda_device_idx: wros_read_i32_le(data, 16), fps_target_hz: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct VisualSlamPoseQueryCmd {
  tracking_op_code : Int
  imu_fusion_bit : Int
  init_x_mm : Int
  init_y_mm : Int
  init_yaw_mrad : Int
}
pub fn VisualSlamPoseQueryCmd::sample() -> VisualSlamPoseQueryCmd {
  { tracking_op_code: 1, imu_fusion_bit: 1, init_x_mm: 0, init_y_mm: 0, init_yaw_mrad: 0 }
}
pub fn VisualSlamPoseQueryCmd::validate(self : VisualSlamPoseQueryCmd) -> Bool {
  if self.tracking_op_code < 0 || self.tracking_op_code > 4 { return false }
  if self.imu_fusion_bit < 0 || self.imu_fusion_bit > 1 { return false }
  if self.init_x_mm < -100000 || self.init_x_mm > 100000 { return false }
  if self.init_y_mm < -100000 || self.init_y_mm > 100000 { return false }
  if self.init_yaw_mrad < -3142 || self.init_yaw_mrad > 3142 { return false }
  true
}
pub fn VisualSlamPoseQueryCmd::encode(self : VisualSlamPoseQueryCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997378)
  wros_push_i32_le(out, self.tracking_op_code)
  wros_push_i32_le(out, self.imu_fusion_bit)
  wros_push_i32_le(out, self.init_x_mm)
  wros_push_i32_le(out, self.init_y_mm)
  wros_push_i32_le(out, self.init_yaw_mrad)
  Some(out)
}
pub fn VisualSlamPoseQueryCmd::decode(data : Array[Int]) -> VisualSlamPoseQueryCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997378 { return None }
  let rec : VisualSlamPoseQueryCmd = { tracking_op_code: wros_read_i32_le(data, 4), imu_fusion_bit: wros_read_i32_le(data, 8), init_x_mm: wros_read_i32_le(data, 12), init_y_mm: wros_read_i32_le(data, 16), init_yaw_mrad: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct NvbloxMeshSliceCmd {
  esdf_slice_enable : Int
  voxel_size_mm : Int
  slice_height_mm : Int
  clear_radius_mm : Int
  mesh_rate_hz : Int
}
pub fn NvbloxMeshSliceCmd::sample() -> NvbloxMeshSliceCmd {
  { esdf_slice_enable: 1, voxel_size_mm: 50, slice_height_mm: 450, clear_radius_mm: 8000, mesh_rate_hz: 10 }
}
pub fn NvbloxMeshSliceCmd::validate(self : NvbloxMeshSliceCmd) -> Bool {
  if self.esdf_slice_enable < 0 || self.esdf_slice_enable > 1 { return false }
  if self.voxel_size_mm < 10 || self.voxel_size_mm > 500 { return false }
  if self.slice_height_mm < -500 || self.slice_height_mm > 3000 { return false }
  if self.clear_radius_mm < 500 || self.clear_radius_mm > 50000 { return false }
  if self.mesh_rate_hz < 1 || self.mesh_rate_hz > 60 { return false }
  true
}
pub fn NvbloxMeshSliceCmd::encode(self : NvbloxMeshSliceCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997379)
  wros_push_i32_le(out, self.esdf_slice_enable)
  wros_push_i32_le(out, self.voxel_size_mm)
  wros_push_i32_le(out, self.slice_height_mm)
  wros_push_i32_le(out, self.clear_radius_mm)
  wros_push_i32_le(out, self.mesh_rate_hz)
  Some(out)
}
pub fn NvbloxMeshSliceCmd::decode(data : Array[Int]) -> NvbloxMeshSliceCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997379 { return None }
  let rec : NvbloxMeshSliceCmd = { esdf_slice_enable: wros_read_i32_le(data, 4), voxel_size_mm: wros_read_i32_le(data, 8), slice_height_mm: wros_read_i32_le(data, 12), clear_radius_mm: wros_read_i32_le(data, 16), mesh_rate_hz: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct NitrosPerfTelemetry {
  vslam_state_code : Int
  tracked_features : Int
  tensor_height_px : Int
  tensor_width_px : Int
  pipeline_lat_us : Int
}
pub fn NitrosPerfTelemetry::sample() -> NitrosPerfTelemetry {
  { vslam_state_code: 1, tracked_features: 420, tensor_height_px: 480, tensor_width_px: 640, pipeline_lat_us: 4800 }
}
pub fn NitrosPerfTelemetry::validate(self : NitrosPerfTelemetry) -> Bool {
  if self.vslam_state_code < 0 || self.vslam_state_code > 4 { return false }
  if self.tracked_features < 0 || self.tracked_features > 8192 { return false }
  if self.tensor_height_px < 64 || self.tensor_height_px > 4096 { return false }
  if self.tensor_width_px < 64 || self.tensor_width_px > 4096 { return false }
  if self.pipeline_lat_us < 100 || self.pipeline_lat_us > 100000 { return false }
  true
}
pub fn NitrosPerfTelemetry::encode(self : NitrosPerfTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997380)
  wros_push_i32_le(out, self.vslam_state_code)
  wros_push_i32_le(out, self.tracked_features)
  wros_push_i32_le(out, self.tensor_height_px)
  wros_push_i32_le(out, self.tensor_width_px)
  wros_push_i32_le(out, self.pipeline_lat_us)
  Some(out)
}
pub fn NitrosPerfTelemetry::decode(data : Array[Int]) -> NitrosPerfTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997380 { return None }
  let rec : NitrosPerfTelemetry = { vslam_state_code: wros_read_i32_le(data, 4), tracked_features: wros_read_i32_le(data, 8), tensor_height_px: wros_read_i32_le(data, 12), tensor_width_px: wros_read_i32_le(data, 16), pipeline_lat_us: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct NitrosGraphLifecycleClient {
  mut next_seq : UInt64
}
pub fn NitrosGraphLifecycleClient::new() -> NitrosGraphLifecycleClient { { next_seq: 1UL } }
pub fn NitrosGraphLifecycleClient::activate_nitros_pipeline(self : NitrosGraphLifecycleClient, cmd : NitrosGraphConfigCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn NitrosGraphLifecycleClient::activate_nitros_pipeline_submit(self : NitrosGraphLifecycleClient, cmd : NitrosGraphConfigCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.activate_nitros_pipeline(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_isaac_ros.command.submit", capability, memory_index, req)
  }
}

pub struct VisualSlamTrackingClient {
  mut next_seq : UInt64
}
pub fn VisualSlamTrackingClient::new() -> VisualSlamTrackingClient { { next_seq: 1UL } }
pub fn VisualSlamTrackingClient::run_visual_slam_reset(self : VisualSlamTrackingClient, cmd : VisualSlamPoseQueryCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn VisualSlamTrackingClient::run_visual_slam_reset_submit(self : VisualSlamTrackingClient, cmd : VisualSlamPoseQueryCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.run_visual_slam_reset(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_isaac_ros.command.submit", capability, memory_index, req)
  }
}

pub struct NvbloxReconstructionClient {
  mut next_seq : UInt64
}
pub fn NvbloxReconstructionClient::new() -> NvbloxReconstructionClient { { next_seq: 1UL } }
pub fn NvbloxReconstructionClient::update_nvblox_esdf_slice(self : NvbloxReconstructionClient, cmd : NvbloxMeshSliceCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn NvbloxReconstructionClient::update_nvblox_esdf_slice_submit(self : NvbloxReconstructionClient, cmd : NvbloxMeshSliceCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.update_nvblox_esdf_slice(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_isaac_ros.command.submit", capability, memory_index, req)
  }
}

pub struct NitrosPerfTelemetryClient {
  mut next_seq : UInt64
}
pub fn NitrosPerfTelemetryClient::new() -> NitrosPerfTelemetryClient { { next_seq: 1UL } }
pub fn NitrosPerfTelemetryClient::decode_tensor_and_slam_metrics(self : NitrosPerfTelemetryClient, cmd : NitrosPerfTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn NitrosPerfTelemetryClient::decode_tensor_and_slam_metrics_submit(self : NitrosPerfTelemetryClient, cmd : NitrosPerfTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.decode_tensor_and_slam_metrics(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_isaac_ros.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 7
pub let mujoco_nv : Int = 7
pub let mujoco_nu : Int = 7
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "NitrosNode::onConfigure", "NitrosNode::onActivate", "NitrosNode::registerSupportedType",
  "VisualSlamNode::RegisterImu", "VisualSlamNode::SetOdometryPose", "VisualSlamNode::CallbackStereoPair",
  "VisualSlamNode::ResetTracker", "NvbloxNode::ProcessDepthImage", "NvbloxNode::PublishEsdfSlice",
  "NvbloxNode::SavePlyMap", "AprilTagNode::DetectTags", "TensorRtNode::Infer",
  "NitrosNode::onDeactivate", "VisualSlamNode::GetAllPoses", "NvbloxNode::ClearMap",
  "AprilTagNode::GetDetections"
]
pub let native_group_list : Array[String] = [
  "isaac_ros_nitros", "isaac_ros_visual_slam", "nvblox_ros",
  "isaac_ros_tensor_list_interfaces"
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