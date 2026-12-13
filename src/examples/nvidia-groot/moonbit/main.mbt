// Complete nvidia-groot MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_eef_9d(data, len, 1) != Some(1040187392UL) { abort("eef_9d") }
  if read_bits_eef_9d(data, len - 1, 1) != None { abort("trunc") }
  if read_bits_gripper_position(data, len) != Some(1061158912UL) { abort("gripper_position") }
  if read_bits_gripper_position(data, len - 1) != None { abort("trunc") }
  if read_bits_joint_position(data, len, 1) != Some(3196059648UL) { abort("joint_position") }
  if read_bits_joint_position(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let env = driver_encode_command(42UL, [0x11, 0x22, 0x33, 0x44])
  match driver_decode_feedback(env) {
    None => abort("env")
    Some((seq, payload)) => if seq != 42UL || payload != [0x11, 0x22, 0x33, 0x44] { abort("fb") }
  }
  if client_version() != default_version { abort("ver") }
  if client_profile() != default_profile_id { abort("prof") }
  if !verify_robot_client() { abort("robot") }
  if !verify_agp() || !verify_parity() { abort("parity") }
  if domain_dof_query().to_int() != domain_dof || domain_hz_query().to_int() != domain_control_hz { abort("dom_meta") }
  let sub_load_and_warmup_policy = GrootPolicyLifecycleClient::new()
  let cmd_load_and_warmup_policy = GrootPolicyConfigCmd::sample()
  let bad_load_and_warmup_policy : GrootPolicyConfigCmd = { policy_mode_code: 77, embodiment_id: 1, denoising_steps: 4, action_horizon: 16, safety_clamp_bit: 1 }
  if !cmd_load_and_warmup_policy.validate() || bad_load_and_warmup_policy.validate() { abort("val_load_and_warmup_policy") }
  match bad_load_and_warmup_policy.encode() { Some(_) => abort("enc_bad_load_and_warmup_policy"); None => () }
  match sub_load_and_warmup_policy.load_and_warmup_policy(bad_load_and_warmup_policy) { Some(_) => abort("sub_bad_load_and_warmup_policy"); None => () }
  if sub_load_and_warmup_policy.next_seq != 1UL { abort("seq1_load_and_warmup_policy") }
  match sub_load_and_warmup_policy.load_and_warmup_policy(cmd_load_and_warmup_policy) {
    None => abort("sub_ok_load_and_warmup_policy")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_load_and_warmup_policy")
      Some((sq, py)) => if sq != 1UL { abort("sq_load_and_warmup_policy") } else { match GrootPolicyConfigCmd::decode(py) { None => abort("dec_load_and_warmup_policy"); Some(dr) => if dr.policy_mode_code != cmd_load_and_warmup_policy.policy_mode_code { abort("cmp_load_and_warmup_policy") } } }
    }
  }
  if sub_load_and_warmup_policy.next_seq != 2UL { abort("seq2_load_and_warmup_policy") }
  let sub_validate_and_dispatch_action_chunk = GrootActionChunkClient::new()
  let cmd_validate_and_dispatch_action_chunk = GrootActionChunkCmd::sample()
  let bad_validate_and_dispatch_action_chunk : GrootActionChunkCmd = { horizon_step_idx: 64, dof_channel_idx: 2, delta_q_mrad: 85, eef_vel_mm_s: 220, confidence_permille: 940 }
  if !cmd_validate_and_dispatch_action_chunk.validate() || bad_validate_and_dispatch_action_chunk.validate() { abort("val_validate_and_dispatch_action_chunk") }
  match bad_validate_and_dispatch_action_chunk.encode() { Some(_) => abort("enc_bad_validate_and_dispatch_action_chunk"); None => () }
  match sub_validate_and_dispatch_action_chunk.validate_and_dispatch_action_chunk(bad_validate_and_dispatch_action_chunk) { Some(_) => abort("sub_bad_validate_and_dispatch_action_chunk"); None => () }
  if sub_validate_and_dispatch_action_chunk.next_seq != 1UL { abort("seq1_validate_and_dispatch_action_chunk") }
  match sub_validate_and_dispatch_action_chunk.validate_and_dispatch_action_chunk(cmd_validate_and_dispatch_action_chunk) {
    None => abort("sub_ok_validate_and_dispatch_action_chunk")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_validate_and_dispatch_action_chunk")
      Some((sq, py)) => if sq != 1UL { abort("sq_validate_and_dispatch_action_chunk") } else { match GrootActionChunkCmd::decode(py) { None => abort("dec_validate_and_dispatch_action_chunk"); Some(dr) => if dr.horizon_step_idx != cmd_validate_and_dispatch_action_chunk.horizon_step_idx { abort("cmp_validate_and_dispatch_action_chunk") } } }
    }
  }
  if sub_validate_and_dispatch_action_chunk.next_seq != 2UL { abort("seq2_validate_and_dispatch_action_chunk") }
  let sub_encode_multi_modal_observation = GrootObservationTokenClient::new()
  let cmd_encode_multi_modal_observation = GrootObservationTokenCmd::sample()
  let bad_encode_multi_modal_observation : GrootObservationTokenCmd = { camera_rig_mask: 128, img_width_px: 224, img_height_px: 224, proprio_dim: 17, prompt_hash_id: 4201 }
  if !cmd_encode_multi_modal_observation.validate() || bad_encode_multi_modal_observation.validate() { abort("val_encode_multi_modal_observation") }
  match bad_encode_multi_modal_observation.encode() { Some(_) => abort("enc_bad_encode_multi_modal_observation"); None => () }
  match sub_encode_multi_modal_observation.encode_multi_modal_observation(bad_encode_multi_modal_observation) { Some(_) => abort("sub_bad_encode_multi_modal_observation"); None => () }
  if sub_encode_multi_modal_observation.next_seq != 1UL { abort("seq1_encode_multi_modal_observation") }
  match sub_encode_multi_modal_observation.encode_multi_modal_observation(cmd_encode_multi_modal_observation) {
    None => abort("sub_ok_encode_multi_modal_observation")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_encode_multi_modal_observation")
      Some((sq, py)) => if sq != 1UL { abort("sq_encode_multi_modal_observation") } else { match GrootObservationTokenCmd::decode(py) { None => abort("dec_encode_multi_modal_observation"); Some(dr) => if dr.camera_rig_mask != cmd_encode_multi_modal_observation.camera_rig_mask { abort("cmp_encode_multi_modal_observation") } } }
    }
  }
  if sub_encode_multi_modal_observation.next_seq != 2UL { abort("seq2_encode_multi_modal_observation") }
  let sub_monitor_policy_latency = GrootInferenceTelemetryClient::new()
  let cmd_monitor_policy_latency = GrootInferenceTelemetry::sample()
  let bad_monitor_policy_latency : GrootInferenceTelemetry = { policy_state_code: 66, infer_latency_us: 14500, active_horizon_len: 16, proprio_q_mrad: 410, clamp_triggered_bit: 0 }
  if !cmd_monitor_policy_latency.validate() || bad_monitor_policy_latency.validate() { abort("val_monitor_policy_latency") }
  match bad_monitor_policy_latency.encode() { Some(_) => abort("enc_bad_monitor_policy_latency"); None => () }
  match sub_monitor_policy_latency.monitor_policy_latency(bad_monitor_policy_latency) { Some(_) => abort("sub_bad_monitor_policy_latency"); None => () }
  if sub_monitor_policy_latency.next_seq != 1UL { abort("seq1_monitor_policy_latency") }
  match sub_monitor_policy_latency.monitor_policy_latency(cmd_monitor_policy_latency) {
    None => abort("sub_ok_monitor_policy_latency")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_monitor_policy_latency")
      Some((sq, py)) => if sq != 1UL { abort("sq_monitor_policy_latency") } else { match GrootInferenceTelemetry::decode(py) { None => abort("dec_monitor_policy_latency"); Some(dr) => if dr.policy_state_code != cmd_monitor_policy_latency.policy_state_code { abort("cmp_monitor_policy_latency") } } }
    }
  }
  if sub_monitor_policy_latency.next_seq != 2UL { abort("seq2_monitor_policy_latency") }
  match (GrootActionChunkCmd::sample().encode(), GrootInferenceTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (GrootActionChunkCmd::decode(pay0), GrootInferenceTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("Gr00tPolicy::load_from_pretrained") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("gr00t.model.policy") { abort("ng") }
  if mujoco_submit_bytes != 288 || mujoco_result_bytes != 40 || !mujoco_admit_target_mrad(500) || mujoco_admit_target_mrad(2000) { abort("mj_meta") }
  if mujoco_compute_pd_milli(500, 100, 200) != 780 || mujoco_compute_pd_milli(-500, 100, 200) != -1000 { abort("mj_pd") }
  match mujoco_encode_driver_submit(7UL, 1000000UL, 500) {
    None => abort("mj_enc")
    Some(mb) => if mb.length() != 288 || mb[262] != 0xe0 || mb[263] != 0x3f { abort("mj_f64") }
  }
  match mujoco_encode_driver_submit(7UL, 1000000UL, 2000) { Some(_) => abort("mj_rej"); None => () }
  let mj_r40 = [0,0,0,0,0,0,0,0, 16,0,0,0,0,0,0,0, 7,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0]
  match mujoco_decode_driver_result(mj_r40) {
    None => abort("mj_dec")
    Some((st, bl, sq)) => if st != 0UL || bl != 16UL || sq != 7UL { abort("mj_dec_v") }
  }
}
