// Complete ros2 MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_sec(data, len) != Some(4294967294UL) { abort("sec") }
  if read_bits_sec(data, len - 1) != None { abort("trunc") }
  if read_bits_nanosec(data, len) != Some(300000000UL) { abort("nanosec") }
  if read_bits_nanosec(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0]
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
  let sub_trigger_lifecycle_transition = Ros2LifecycleNodeClient::new()
  let cmd_trigger_lifecycle_transition = Ros2LifecycleTransitionCmd::sample()
  let bad_trigger_lifecycle_transition : Ros2LifecycleTransitionCmd = { transition_id: 99, target_state_id: 3, intra_process_bit: 1, executor_threads: 1, liveliness_ms: 500 }
  if !cmd_trigger_lifecycle_transition.validate() || bad_trigger_lifecycle_transition.validate() { abort("val_trigger_lifecycle_transition") }
  match bad_trigger_lifecycle_transition.encode() { Some(_) => abort("enc_bad_trigger_lifecycle_transition"); None => () }
  match sub_trigger_lifecycle_transition.trigger_lifecycle_transition(bad_trigger_lifecycle_transition) { Some(_) => abort("sub_bad_trigger_lifecycle_transition"); None => () }
  if sub_trigger_lifecycle_transition.next_seq != 1UL { abort("seq1_trigger_lifecycle_transition") }
  match sub_trigger_lifecycle_transition.trigger_lifecycle_transition(cmd_trigger_lifecycle_transition) {
    None => abort("sub_ok_trigger_lifecycle_transition")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_trigger_lifecycle_transition")
      Some((sq, py)) => if sq != 1UL { abort("sq_trigger_lifecycle_transition") } else { match Ros2LifecycleTransitionCmd::decode(py) { None => abort("dec_trigger_lifecycle_transition"); Some(dr) => if dr.transition_id != cmd_trigger_lifecycle_transition.transition_id { abort("cmp_trigger_lifecycle_transition") } } }
    }
  }
  if sub_trigger_lifecycle_transition.next_seq != 2UL { abort("seq2_trigger_lifecycle_transition") }
  let sub_publish_with_qos_profile = Ros2QosPublisherClient::new()
  let cmd_publish_with_qos_profile = Ros2QosPublishCmd::sample()
  let bad_publish_with_qos_profile : Ros2QosPublishCmd = { reliability_code: 19, durability_code: 1, history_depth: 10, deadline_ms: 20, duration_sec: 2 }
  if !cmd_publish_with_qos_profile.validate() || bad_publish_with_qos_profile.validate() { abort("val_publish_with_qos_profile") }
  match bad_publish_with_qos_profile.encode() { Some(_) => abort("enc_bad_publish_with_qos_profile"); None => () }
  match sub_publish_with_qos_profile.publish_with_qos_profile(bad_publish_with_qos_profile) { Some(_) => abort("sub_bad_publish_with_qos_profile"); None => () }
  if sub_publish_with_qos_profile.next_seq != 1UL { abort("seq1_publish_with_qos_profile") }
  match sub_publish_with_qos_profile.publish_with_qos_profile(cmd_publish_with_qos_profile) {
    None => abort("sub_ok_publish_with_qos_profile")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_with_qos_profile")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_with_qos_profile") } else { match Ros2QosPublishCmd::decode(py) { None => abort("dec_publish_with_qos_profile"); Some(dr) => if dr.reliability_code != cmd_publish_with_qos_profile.reliability_code { abort("cmp_publish_with_qos_profile") } } }
    }
  }
  if sub_publish_with_qos_profile.next_seq != 2UL { abort("seq2_publish_with_qos_profile") }
  let sub_send_goal_or_cancel_action = Ros2ActionServiceClient::new()
  let cmd_send_goal_or_cancel_action = Ros2ActionGoalCmd::sample()
  let bad_send_goal_or_cancel_action : Ros2ActionGoalCmd = { goal_op_code: 28, uuid_tag_hi: 2048, feedback_rate_hz: 50, timeout_ms: 5000, cancel_all_bit: 0 }
  if !cmd_send_goal_or_cancel_action.validate() || bad_send_goal_or_cancel_action.validate() { abort("val_send_goal_or_cancel_action") }
  match bad_send_goal_or_cancel_action.encode() { Some(_) => abort("enc_bad_send_goal_or_cancel_action"); None => () }
  match sub_send_goal_or_cancel_action.send_goal_or_cancel_action(bad_send_goal_or_cancel_action) { Some(_) => abort("sub_bad_send_goal_or_cancel_action"); None => () }
  if sub_send_goal_or_cancel_action.next_seq != 1UL { abort("seq1_send_goal_or_cancel_action") }
  match sub_send_goal_or_cancel_action.send_goal_or_cancel_action(cmd_send_goal_or_cancel_action) {
    None => abort("sub_ok_send_goal_or_cancel_action")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_send_goal_or_cancel_action")
      Some((sq, py)) => if sq != 1UL { abort("sq_send_goal_or_cancel_action") } else { match Ros2ActionGoalCmd::decode(py) { None => abort("dec_send_goal_or_cancel_action"); Some(dr) => if dr.goal_op_code != cmd_send_goal_or_cancel_action.goal_op_code { abort("cmp_send_goal_or_cancel_action") } } }
    }
  }
  if sub_send_goal_or_cancel_action.next_seq != 2UL { abort("seq2_send_goal_or_cancel_action") }
  let sub_read_duration_and_qos_metrics = Ros2ExecutorTelemetryClient::new()
  let cmd_read_duration_and_qos_metrics = Ros2ExecutorTelemetry::sample()
  let bad_read_duration_and_qos_metrics : Ros2ExecutorTelemetry = { lifecycle_state_id: 77, dur_sec: 4, dur_subsec_us: 50000, qos_deadline_missed: 0, executor_jitter_us: 42 }
  if !cmd_read_duration_and_qos_metrics.validate() || bad_read_duration_and_qos_metrics.validate() { abort("val_read_duration_and_qos_metrics") }
  match bad_read_duration_and_qos_metrics.encode() { Some(_) => abort("enc_bad_read_duration_and_qos_metrics"); None => () }
  match sub_read_duration_and_qos_metrics.read_duration_and_qos_metrics(bad_read_duration_and_qos_metrics) { Some(_) => abort("sub_bad_read_duration_and_qos_metrics"); None => () }
  if sub_read_duration_and_qos_metrics.next_seq != 1UL { abort("seq1_read_duration_and_qos_metrics") }
  match sub_read_duration_and_qos_metrics.read_duration_and_qos_metrics(cmd_read_duration_and_qos_metrics) {
    None => abort("sub_ok_read_duration_and_qos_metrics")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_read_duration_and_qos_metrics")
      Some((sq, py)) => if sq != 1UL { abort("sq_read_duration_and_qos_metrics") } else { match Ros2ExecutorTelemetry::decode(py) { None => abort("dec_read_duration_and_qos_metrics"); Some(dr) => if dr.lifecycle_state_id != cmd_read_duration_and_qos_metrics.lifecycle_state_id { abort("cmp_read_duration_and_qos_metrics") } } }
    }
  }
  if sub_read_duration_and_qos_metrics.next_seq != 2UL { abort("seq2_read_duration_and_qos_metrics") }
  match (Ros2QosPublishCmd::sample().encode(), Ros2ExecutorTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (Ros2QosPublishCmd::decode(pay0), Ros2ExecutorTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("rclcpp::Node::create_publisher") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("rclcpp") { abort("ng") }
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
