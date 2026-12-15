// Complete nvidia-isaac-ros MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_rank(data, len) != Some(2UL) { abort("rank") }
  if read_bits_rank(data, len - 1) != None { abort("trunc") }
  if read_bits_dims(data, len, 1) != Some(640UL) { abort("dims") }
  if read_bits_dims(data, len - 1, 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 128]
  check(be, be.length())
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
  let sub_activate_nitros_pipeline = NitrosGraphLifecycleClient::new()
  let cmd_activate_nitros_pipeline = NitrosGraphConfigCmd::sample()
  let bad_activate_nitros_pipeline : NitrosGraphConfigCmd = { graph_state_req: 99, zero_copy_gpu_bit: 1, pool_slots_cnt: 32, cuda_device_idx: 0, fps_target_hz: 60 }
  if !cmd_activate_nitros_pipeline.validate() || bad_activate_nitros_pipeline.validate() { abort("val_activate_nitros_pipeline") }
  match bad_activate_nitros_pipeline.encode() { Some(_) => abort("enc_bad_activate_nitros_pipeline"); None => () }
  match sub_activate_nitros_pipeline.activate_nitros_pipeline(bad_activate_nitros_pipeline) { Some(_) => abort("sub_bad_activate_nitros_pipeline"); None => () }
  if sub_activate_nitros_pipeline.next_seq != 1UL { abort("seq1_activate_nitros_pipeline") }
  match sub_activate_nitros_pipeline.activate_nitros_pipeline(cmd_activate_nitros_pipeline) {
    None => abort("sub_ok_activate_nitros_pipeline")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_activate_nitros_pipeline")
      Some((sq, py)) => if sq != 1UL { abort("sq_activate_nitros_pipeline") } else { match NitrosGraphConfigCmd::decode(py) { None => abort("dec_activate_nitros_pipeline"); Some(dr) => if dr.graph_state_req != cmd_activate_nitros_pipeline.graph_state_req { abort("cmp_activate_nitros_pipeline") } } }
    }
  }
  if sub_activate_nitros_pipeline.next_seq != 2UL { abort("seq2_activate_nitros_pipeline") }
  let sub_run_visual_slam_reset = VisualSlamTrackingClient::new()
  let cmd_run_visual_slam_reset = VisualSlamPoseQueryCmd::sample()
  let bad_run_visual_slam_reset : VisualSlamPoseQueryCmd = { tracking_op_code: 44, imu_fusion_bit: 1, init_x_mm: 0, init_y_mm: 0, init_yaw_mrad: 0 }
  if !cmd_run_visual_slam_reset.validate() || bad_run_visual_slam_reset.validate() { abort("val_run_visual_slam_reset") }
  match bad_run_visual_slam_reset.encode() { Some(_) => abort("enc_bad_run_visual_slam_reset"); None => () }
  match sub_run_visual_slam_reset.run_visual_slam_reset(bad_run_visual_slam_reset) { Some(_) => abort("sub_bad_run_visual_slam_reset"); None => () }
  if sub_run_visual_slam_reset.next_seq != 1UL { abort("seq1_run_visual_slam_reset") }
  match sub_run_visual_slam_reset.run_visual_slam_reset(cmd_run_visual_slam_reset) {
    None => abort("sub_ok_run_visual_slam_reset")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_run_visual_slam_reset")
      Some((sq, py)) => if sq != 1UL { abort("sq_run_visual_slam_reset") } else { match VisualSlamPoseQueryCmd::decode(py) { None => abort("dec_run_visual_slam_reset"); Some(dr) => if dr.tracking_op_code != cmd_run_visual_slam_reset.tracking_op_code { abort("cmp_run_visual_slam_reset") } } }
    }
  }
  if sub_run_visual_slam_reset.next_seq != 2UL { abort("seq2_run_visual_slam_reset") }
  let sub_update_nvblox_esdf_slice = NvbloxReconstructionClient::new()
  let cmd_update_nvblox_esdf_slice = NvbloxMeshSliceCmd::sample()
  let bad_update_nvblox_esdf_slice : NvbloxMeshSliceCmd = { esdf_slice_enable: 6, voxel_size_mm: 50, slice_height_mm: 450, clear_radius_mm: 8000, mesh_rate_hz: 10 }
  if !cmd_update_nvblox_esdf_slice.validate() || bad_update_nvblox_esdf_slice.validate() { abort("val_update_nvblox_esdf_slice") }
  match bad_update_nvblox_esdf_slice.encode() { Some(_) => abort("enc_bad_update_nvblox_esdf_slice"); None => () }
  match sub_update_nvblox_esdf_slice.update_nvblox_esdf_slice(bad_update_nvblox_esdf_slice) { Some(_) => abort("sub_bad_update_nvblox_esdf_slice"); None => () }
  if sub_update_nvblox_esdf_slice.next_seq != 1UL { abort("seq1_update_nvblox_esdf_slice") }
  match sub_update_nvblox_esdf_slice.update_nvblox_esdf_slice(cmd_update_nvblox_esdf_slice) {
    None => abort("sub_ok_update_nvblox_esdf_slice")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_update_nvblox_esdf_slice")
      Some((sq, py)) => if sq != 1UL { abort("sq_update_nvblox_esdf_slice") } else { match NvbloxMeshSliceCmd::decode(py) { None => abort("dec_update_nvblox_esdf_slice"); Some(dr) => if dr.esdf_slice_enable != cmd_update_nvblox_esdf_slice.esdf_slice_enable { abort("cmp_update_nvblox_esdf_slice") } } }
    }
  }
  if sub_update_nvblox_esdf_slice.next_seq != 2UL { abort("seq2_update_nvblox_esdf_slice") }
  let sub_decode_tensor_and_slam_metrics = NitrosPerfTelemetryClient::new()
  let cmd_decode_tensor_and_slam_metrics = NitrosPerfTelemetry::sample()
  let bad_decode_tensor_and_slam_metrics : NitrosPerfTelemetry = { vslam_state_code: 77, tracked_features: 420, tensor_height_px: 480, tensor_width_px: 640, pipeline_lat_us: 4800 }
  if !cmd_decode_tensor_and_slam_metrics.validate() || bad_decode_tensor_and_slam_metrics.validate() { abort("val_decode_tensor_and_slam_metrics") }
  match bad_decode_tensor_and_slam_metrics.encode() { Some(_) => abort("enc_bad_decode_tensor_and_slam_metrics"); None => () }
  match sub_decode_tensor_and_slam_metrics.decode_tensor_and_slam_metrics(bad_decode_tensor_and_slam_metrics) { Some(_) => abort("sub_bad_decode_tensor_and_slam_metrics"); None => () }
  if sub_decode_tensor_and_slam_metrics.next_seq != 1UL { abort("seq1_decode_tensor_and_slam_metrics") }
  match sub_decode_tensor_and_slam_metrics.decode_tensor_and_slam_metrics(cmd_decode_tensor_and_slam_metrics) {
    None => abort("sub_ok_decode_tensor_and_slam_metrics")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_tensor_and_slam_metrics")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_tensor_and_slam_metrics") } else { match NitrosPerfTelemetry::decode(py) { None => abort("dec_decode_tensor_and_slam_metrics"); Some(dr) => if dr.vslam_state_code != cmd_decode_tensor_and_slam_metrics.vslam_state_code { abort("cmp_decode_tensor_and_slam_metrics") } } }
    }
  }
  if sub_decode_tensor_and_slam_metrics.next_seq != 2UL { abort("seq2_decode_tensor_and_slam_metrics") }
  match (VisualSlamPoseQueryCmd::sample().encode(), NitrosPerfTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (VisualSlamPoseQueryCmd::decode(pay0), NitrosPerfTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("NitrosNode::onConfigure") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("isaac_ros_nitros") { abort("ng") }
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
