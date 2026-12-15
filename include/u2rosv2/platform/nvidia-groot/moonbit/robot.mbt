// Complete nvidia-groot RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit
pub let extension_module : String = "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
pub let default_version : UInt = 65536U
pub let default_profile_id : UInt = 3366076661U
pub let profile_count : Int = 1
pub let wire_type_count : Int = 1
pub let official_record_count : Int = 18
pub let official_constant_count : Int = 13
pub let route_count : Int = 3
pub let feedback_route_count : Int = 1
pub let command_route_count : Int = 2
pub let rt_op_count : Int = 0
pub let native_method_count : Int = 16
pub let profile_groot_1_0_0 : UInt = 3366076661U
pub let wire_type_droid_observation_state : UInt = 1U
pub let const_gr00t_embodimenttag_gr1 : Int = 1
pub let const_gr00t_embodimenttag_oxe_droid : Int = 2
pub let const_gr00t_embodimenttag_new_embodiment : Int = 31
pub let const_gr00t_policymetadata_default_horizon : Int = 16
pub let const_gr00t_policymetadata_denoising_steps_fast : Int = 4
pub let const_gr00t_policymetadata_droid_obs_bytes : Int = 68
pub let const_gr00t_safetyactionclamp_clamp_active : Int = 1
pub let const_gr00t_actionchunk_max_dof : Int = 32
pub let const_gr00t_embodimenttag_b1k_humanoid : Int = 24
pub let const_gr00t_embodimenttag_unitree_g1 : Int = 28
pub let const_gr00t_actionchunk_default_chunk_steps : Int = 16
pub let const_gr00t_policymetadata_inference_hz : Int = 50
pub let const_gr00t_safetyactionclamp_clamp_none : Int = 0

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

pub let domain_dof : Int = 16
pub let domain_control_hz : Int = 100
pub let groot_policy_idle : Int = 0
pub let groot_policy_warmup : Int = 1
pub let groot_policy_infer : Int = 2
pub let groot_embodiment_gr1 : Int = 1
pub let groot_embodiment_franka : Int = 2
pub let groot_diffusion_steps_4 : Int = 4
pub let groot_chunk_ready : Int = 1
pub let groot_safety_clamp_on : Int = 1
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

pub struct GrootPolicyConfigCmd {
  policy_mode_code : Int
  embodiment_id : Int
  denoising_steps : Int
  action_horizon : Int
  safety_clamp_bit : Int
}
pub fn GrootPolicyConfigCmd::sample() -> GrootPolicyConfigCmd {
  { policy_mode_code: 2, embodiment_id: 1, denoising_steps: 4, action_horizon: 16, safety_clamp_bit: 1 }
}
pub fn GrootPolicyConfigCmd::validate(self : GrootPolicyConfigCmd) -> Bool {
  if self.policy_mode_code < 0 || self.policy_mode_code > 3 { return false }
  if self.embodiment_id < 1 || self.embodiment_id > 16 { return false }
  if self.denoising_steps < 1 || self.denoising_steps > 16 { return false }
  if self.action_horizon < 1 || self.action_horizon > 32 { return false }
  if self.safety_clamp_bit < 0 || self.safety_clamp_bit > 1 { return false }
  true
}
pub fn GrootPolicyConfigCmd::encode(self : GrootPolicyConfigCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997121)
  wros_push_i32_le(out, self.policy_mode_code)
  wros_push_i32_le(out, self.embodiment_id)
  wros_push_i32_le(out, self.denoising_steps)
  wros_push_i32_le(out, self.action_horizon)
  wros_push_i32_le(out, self.safety_clamp_bit)
  Some(out)
}
pub fn GrootPolicyConfigCmd::decode(data : Array[Int]) -> GrootPolicyConfigCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997121 { return None }
  let rec : GrootPolicyConfigCmd = { policy_mode_code: wros_read_i32_le(data, 4), embodiment_id: wros_read_i32_le(data, 8), denoising_steps: wros_read_i32_le(data, 12), action_horizon: wros_read_i32_le(data, 16), safety_clamp_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct GrootActionChunkCmd {
  horizon_step_idx : Int
  dof_channel_idx : Int
  delta_q_mrad : Int
  eef_vel_mm_s : Int
  confidence_permille : Int
}
pub fn GrootActionChunkCmd::sample() -> GrootActionChunkCmd {
  { horizon_step_idx: 0, dof_channel_idx: 2, delta_q_mrad: 85, eef_vel_mm_s: 220, confidence_permille: 940 }
}
pub fn GrootActionChunkCmd::validate(self : GrootActionChunkCmd) -> Bool {
  if self.horizon_step_idx < 0 || self.horizon_step_idx > 15 { return false }
  if self.dof_channel_idx < 0 || self.dof_channel_idx > 15 { return false }
  if self.delta_q_mrad < -500 || self.delta_q_mrad > 500 { return false }
  if self.eef_vel_mm_s < -800 || self.eef_vel_mm_s > 800 { return false }
  if self.confidence_permille < 100 || self.confidence_permille > 1000 { return false }
  true
}
pub fn GrootActionChunkCmd::encode(self : GrootActionChunkCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997122)
  wros_push_i32_le(out, self.horizon_step_idx)
  wros_push_i32_le(out, self.dof_channel_idx)
  wros_push_i32_le(out, self.delta_q_mrad)
  wros_push_i32_le(out, self.eef_vel_mm_s)
  wros_push_i32_le(out, self.confidence_permille)
  Some(out)
}
pub fn GrootActionChunkCmd::decode(data : Array[Int]) -> GrootActionChunkCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997122 { return None }
  let rec : GrootActionChunkCmd = { horizon_step_idx: wros_read_i32_le(data, 4), dof_channel_idx: wros_read_i32_le(data, 8), delta_q_mrad: wros_read_i32_le(data, 12), eef_vel_mm_s: wros_read_i32_le(data, 16), confidence_permille: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct GrootObservationTokenCmd {
  camera_rig_mask : Int
  img_width_px : Int
  img_height_px : Int
  proprio_dim : Int
  prompt_hash_id : Int
}
pub fn GrootObservationTokenCmd::sample() -> GrootObservationTokenCmd {
  { camera_rig_mask: 3, img_width_px: 224, img_height_px: 224, proprio_dim: 17, prompt_hash_id: 4201 }
}
pub fn GrootObservationTokenCmd::validate(self : GrootObservationTokenCmd) -> Bool {
  if self.camera_rig_mask < 1 || self.camera_rig_mask > 15 { return false }
  if self.img_width_px < 64 || self.img_width_px > 1280 { return false }
  if self.img_height_px < 64 || self.img_height_px > 720 { return false }
  if self.proprio_dim < 7 || self.proprio_dim > 64 { return false }
  if self.prompt_hash_id < 1 || self.prompt_hash_id > 999999 { return false }
  true
}
pub fn GrootObservationTokenCmd::encode(self : GrootObservationTokenCmd) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997123)
  wros_push_i32_le(out, self.camera_rig_mask)
  wros_push_i32_le(out, self.img_width_px)
  wros_push_i32_le(out, self.img_height_px)
  wros_push_i32_le(out, self.proprio_dim)
  wros_push_i32_le(out, self.prompt_hash_id)
  Some(out)
}
pub fn GrootObservationTokenCmd::decode(data : Array[Int]) -> GrootObservationTokenCmd? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997123 { return None }
  let rec : GrootObservationTokenCmd = { camera_rig_mask: wros_read_i32_le(data, 4), img_width_px: wros_read_i32_le(data, 8), img_height_px: wros_read_i32_le(data, 12), proprio_dim: wros_read_i32_le(data, 16), prompt_hash_id: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct GrootInferenceTelemetry {
  policy_state_code : Int
  infer_latency_us : Int
  active_horizon_len : Int
  proprio_q_mrad : Int
  clamp_triggered_bit : Int
}
pub fn GrootInferenceTelemetry::sample() -> GrootInferenceTelemetry {
  { policy_state_code: 2, infer_latency_us: 14500, active_horizon_len: 16, proprio_q_mrad: 410, clamp_triggered_bit: 0 }
}
pub fn GrootInferenceTelemetry::validate(self : GrootInferenceTelemetry) -> Bool {
  if self.policy_state_code < 0 || self.policy_state_code > 3 { return false }
  if self.infer_latency_us < 100 || self.infer_latency_us > 100000 { return false }
  if self.active_horizon_len < 1 || self.active_horizon_len > 32 { return false }
  if self.proprio_q_mrad < -3142 || self.proprio_q_mrad > 3142 { return false }
  if self.clamp_triggered_bit < 0 || self.clamp_triggered_bit > 1 { return false }
  true
}
pub fn GrootInferenceTelemetry::encode(self : GrootInferenceTelemetry) -> Array[Int]? {
  if !self.validate() { return None }
  let out : Array[Int] = []
  wros_push_i32_le(out, 1464997124)
  wros_push_i32_le(out, self.policy_state_code)
  wros_push_i32_le(out, self.infer_latency_us)
  wros_push_i32_le(out, self.active_horizon_len)
  wros_push_i32_le(out, self.proprio_q_mrad)
  wros_push_i32_le(out, self.clamp_triggered_bit)
  Some(out)
}
pub fn GrootInferenceTelemetry::decode(data : Array[Int]) -> GrootInferenceTelemetry? {
  if data.length() != 24 { return None }
  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }
  if wros_read_i32_le(data, 0) != 1464997124 { return None }
  let rec : GrootInferenceTelemetry = { policy_state_code: wros_read_i32_le(data, 4), infer_latency_us: wros_read_i32_le(data, 8), active_horizon_len: wros_read_i32_le(data, 12), proprio_q_mrad: wros_read_i32_le(data, 16), clamp_triggered_bit: wros_read_i32_le(data, 20) }
  if rec.validate() { Some(rec) } else { None }
}

pub struct GrootPolicyLifecycleClient {
  mut next_seq : UInt64
}
pub fn GrootPolicyLifecycleClient::new() -> GrootPolicyLifecycleClient { { next_seq: 1UL } }
pub fn GrootPolicyLifecycleClient::load_and_warmup_policy(self : GrootPolicyLifecycleClient, cmd : GrootPolicyConfigCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn GrootPolicyLifecycleClient::load_and_warmup_policy_submit(self : GrootPolicyLifecycleClient, cmd : GrootPolicyConfigCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.load_and_warmup_policy(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_groot.command.submit", capability, memory_index, req)
  }
}

pub struct GrootActionChunkClient {
  mut next_seq : UInt64
}
pub fn GrootActionChunkClient::new() -> GrootActionChunkClient { { next_seq: 1UL } }
pub fn GrootActionChunkClient::validate_and_dispatch_action_chunk(self : GrootActionChunkClient, cmd : GrootActionChunkCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn GrootActionChunkClient::validate_and_dispatch_action_chunk_submit(self : GrootActionChunkClient, cmd : GrootActionChunkCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.validate_and_dispatch_action_chunk(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_groot.command.submit", capability, memory_index, req)
  }
}

pub struct GrootObservationTokenClient {
  mut next_seq : UInt64
}
pub fn GrootObservationTokenClient::new() -> GrootObservationTokenClient { { next_seq: 1UL } }
pub fn GrootObservationTokenClient::encode_multi_modal_observation(self : GrootObservationTokenClient, cmd : GrootObservationTokenCmd) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn GrootObservationTokenClient::encode_multi_modal_observation_submit(self : GrootObservationTokenClient, cmd : GrootObservationTokenCmd, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.encode_multi_modal_observation(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_groot.command.submit", capability, memory_index, req)
  }
}

pub struct GrootInferenceTelemetryClient {
  mut next_seq : UInt64
}
pub fn GrootInferenceTelemetryClient::new() -> GrootInferenceTelemetryClient { { next_seq: 1UL } }
pub fn GrootInferenceTelemetryClient::monitor_policy_latency(self : GrootInferenceTelemetryClient, cmd : GrootInferenceTelemetry) -> Array[Int]? {
  match cmd.encode() {
    None => None
    Some(wire) => {
      let seq = self.next_seq
      self.next_seq = seq + 1UL
      Some(driver_encode_command(seq, wire))
    }
  }
}
pub fn GrootInferenceTelemetryClient::monitor_policy_latency_submit(self : GrootInferenceTelemetryClient, cmd : GrootInferenceTelemetry, capability : UInt64, memory_index : UInt,
  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {
  match self.monitor_policy_latency(cmd) {
    None => (22, [])
    Some(req) => transport("nvidia_groot.feedback.submit", capability, memory_index, req)
  }
}

pub let mujoco_submit_bytes : Int = 288
pub let mujoco_result_bytes : Int = 40
pub let mujoco_status_out_of_range : UInt64 = 13UL
pub let mujoco_nq : Int = 36
pub let mujoco_nv : Int = 35
pub let mujoco_nu : Int = 29
pub let mujoco_direct_steps : Int = 128
pub let native_method_list : Array[String] = [
  "Gr00tPolicy::load_from_pretrained", "Gr00tPolicy::get_action", "Gr00tPolicy::reset",
  "Gr00tPolicy::get_modality_config", "RobotInferenceServer::start", "RobotInferenceClient::get_action",
  "ObservationEncoder::encode_video", "ObservationEncoder::encode_state", "ObservationEncoder::encode_language",
  "ActionHead::denoise_step", "ActionHead::unnormalize_action", "SafetyFilter::clamp_joint_deltas",
  "Gr00tPolicy::eval_action", "RobotInferenceClient::ping", "RobotInferenceServer::stop",
  "ActionHead::sample_action"
]
pub let native_group_list : Array[String] = [
  "gr00t.model.policy", "gr00t.eval.service", "DROID"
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