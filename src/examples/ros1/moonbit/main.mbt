// Complete ros1 MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_data_sec(data, len) != Some(301UL) { abort("data_sec") }
  if read_bits_data_sec(data, len - 1) != None { abort("trunc") }
  if read_bits_data_nsec(data, len) != Some(750000000UL) { abort("data_nsec") }
  if read_bits_data_nsec(data, len - 1) != None { abort("trunc") }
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
  let sub_init_node_handle_and_rate = Ros1NodeHandleClient::new()
  let cmd_init_node_handle_and_rate = Ros1NodeLifecycleCmd::sample()
  let bad_init_node_handle_and_rate : Ros1NodeLifecycleCmd = { spin_mode_code: 18, spin_rate_hz: 100, tcp_nodelay_bit: 1, param_cache_kb: 64, master_poll_ms: 500 }
  if !cmd_init_node_handle_and_rate.validate() || bad_init_node_handle_and_rate.validate() { abort("val_init_node_handle_and_rate") }
  match bad_init_node_handle_and_rate.encode() { Some(_) => abort("enc_bad_init_node_handle_and_rate"); None => () }
  match sub_init_node_handle_and_rate.init_node_handle_and_rate(bad_init_node_handle_and_rate) { Some(_) => abort("sub_bad_init_node_handle_and_rate"); None => () }
  if sub_init_node_handle_and_rate.next_seq != 1UL { abort("seq1_init_node_handle_and_rate") }
  match sub_init_node_handle_and_rate.init_node_handle_and_rate(cmd_init_node_handle_and_rate) {
    None => abort("sub_ok_init_node_handle_and_rate")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_init_node_handle_and_rate")
      Some((sq, py)) => if sq != 1UL { abort("sq_init_node_handle_and_rate") } else { match Ros1NodeLifecycleCmd::decode(py) { None => abort("dec_init_node_handle_and_rate"); Some(dr) => if dr.spin_mode_code != cmd_init_node_handle_and_rate.spin_mode_code { abort("cmp_init_node_handle_and_rate") } } }
    }
  }
  if sub_init_node_handle_and_rate.next_seq != 2UL { abort("seq2_init_node_handle_and_rate") }
  let sub_publish_ros1_message = Ros1TopicPublisherClient::new()
  let cmd_publish_ros1_message = Ros1TopicPublishCmd::sample()
  let bad_publish_ros1_message : Ros1TopicPublishCmd = { queue_size_msgs: 20000, latch_flag_bit: 0, header_seq_num: 42, stamp_sec: 1700000, stamp_subsec_us: 25000 }
  if !cmd_publish_ros1_message.validate() || bad_publish_ros1_message.validate() { abort("val_publish_ros1_message") }
  match bad_publish_ros1_message.encode() { Some(_) => abort("enc_bad_publish_ros1_message"); None => () }
  match sub_publish_ros1_message.publish_ros1_message(bad_publish_ros1_message) { Some(_) => abort("sub_bad_publish_ros1_message"); None => () }
  if sub_publish_ros1_message.next_seq != 1UL { abort("seq1_publish_ros1_message") }
  match sub_publish_ros1_message.publish_ros1_message(cmd_publish_ros1_message) {
    None => abort("sub_ok_publish_ros1_message")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_publish_ros1_message")
      Some((sq, py)) => if sq != 1UL { abort("sq_publish_ros1_message") } else { match Ros1TopicPublishCmd::decode(py) { None => abort("dec_publish_ros1_message"); Some(dr) => if dr.queue_size_msgs != cmd_publish_ros1_message.queue_size_msgs { abort("cmp_publish_ros1_message") } } }
    }
  }
  if sub_publish_ros1_message.next_seq != 2UL { abort("seq2_publish_ros1_message") }
  let sub_call_service_or_action_goal = Ros1ServiceActionClient::new()
  let cmd_call_service_or_action_goal = Ros1ServiceGoalCmd::sample()
  let bad_call_service_or_action_goal : Ros1ServiceGoalCmd = { rpc_kind_code: 25, goal_id_num: 77, wait_timeout_ms: 2000, persistent_bit: 1, preempt_req_bit: 0 }
  if !cmd_call_service_or_action_goal.validate() || bad_call_service_or_action_goal.validate() { abort("val_call_service_or_action_goal") }
  match bad_call_service_or_action_goal.encode() { Some(_) => abort("enc_bad_call_service_or_action_goal"); None => () }
  match sub_call_service_or_action_goal.call_service_or_action_goal(bad_call_service_or_action_goal) { Some(_) => abort("sub_bad_call_service_or_action_goal"); None => () }
  if sub_call_service_or_action_goal.next_seq != 1UL { abort("seq1_call_service_or_action_goal") }
  match sub_call_service_or_action_goal.call_service_or_action_goal(cmd_call_service_or_action_goal) {
    None => abort("sub_ok_call_service_or_action_goal")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_call_service_or_action_goal")
      Some((sq, py)) => if sq != 1UL { abort("sq_call_service_or_action_goal") } else { match Ros1ServiceGoalCmd::decode(py) { None => abort("dec_call_service_or_action_goal"); Some(dr) => if dr.rpc_kind_code != cmd_call_service_or_action_goal.rpc_kind_code { abort("cmp_call_service_or_action_goal") } } }
    }
  }
  if sub_call_service_or_action_goal.next_seq != 2UL { abort("seq2_call_service_or_action_goal") }
  let sub_decode_ros1_time_and_stats = Ros1GraphTelemetryClient::new()
  let cmd_decode_ros1_time_and_stats = Ros1MasterGraphTelemetry::sample()
  let bad_decode_ros1_time_and_stats : Ros1MasterGraphTelemetry = { node_state_code: 77, time_sec: 1700000, time_subsec_us: 50000, sub_count: 4, dropped_msgs: 0 }
  if !cmd_decode_ros1_time_and_stats.validate() || bad_decode_ros1_time_and_stats.validate() { abort("val_decode_ros1_time_and_stats") }
  match bad_decode_ros1_time_and_stats.encode() { Some(_) => abort("enc_bad_decode_ros1_time_and_stats"); None => () }
  match sub_decode_ros1_time_and_stats.decode_ros1_time_and_stats(bad_decode_ros1_time_and_stats) { Some(_) => abort("sub_bad_decode_ros1_time_and_stats"); None => () }
  if sub_decode_ros1_time_and_stats.next_seq != 1UL { abort("seq1_decode_ros1_time_and_stats") }
  match sub_decode_ros1_time_and_stats.decode_ros1_time_and_stats(cmd_decode_ros1_time_and_stats) {
    None => abort("sub_ok_decode_ros1_time_and_stats")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_ros1_time_and_stats")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_ros1_time_and_stats") } else { match Ros1MasterGraphTelemetry::decode(py) { None => abort("dec_decode_ros1_time_and_stats"); Some(dr) => if dr.node_state_code != cmd_decode_ros1_time_and_stats.node_state_code { abort("cmp_decode_ros1_time_and_stats") } } }
    }
  }
  if sub_decode_ros1_time_and_stats.next_seq != 2UL { abort("seq2_decode_ros1_time_and_stats") }
  match (Ros1TopicPublishCmd::sample().encode(), Ros1MasterGraphTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (Ros1TopicPublishCmd::decode(pay0), Ros1MasterGraphTelemetry::decode(pay1)) { (Some(_), Some(_)) => (), _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("ros::init") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("roscpp") { abort("ng") }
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
