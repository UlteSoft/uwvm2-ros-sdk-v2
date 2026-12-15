// Complete ros MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_x(data, len) != Some(4602678819172646912UL) { abort("x") }
  if read_bits_x(data, len - 1) != None { abort("trunc") }
  if read_bits_y(data, len) != Some(13826050856027422720UL) { abort("y") }
  if read_bits_y(data, len - 1) != None { abort("trunc") }
  if read_bits_z(data, len) != Some(4602678819172646912UL) { abort("z") }
  if read_bits_z(data, len - 1) != None { abort("trunc") }
  if read_bits_w(data, len) != Some(4602678819172646912UL) { abort("w") }
  if read_bits_w(data, len - 1) != None { abort("trunc") }
}
fn main {
  check(sample_frame, sample_frame.length())
  let be : Array[Int] = [0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0]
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
  let sub_configure_bridge_direction = RosBridgeLifecycleClient::new()
  let cmd_configure_bridge_direction = RosBridgeRouteModeCmd::sample()
  let bad_configure_bridge_direction : RosBridgeRouteModeCmd = { bridge_dir_code: 25, qos_reliability: 1, latch_durability: 1, queue_depth: 16, bridge_channel_id: 1 }
  if !cmd_configure_bridge_direction.validate() || bad_configure_bridge_direction.validate() { abort("val_configure_bridge_direction") }
  match bad_configure_bridge_direction.encode() { Some(_) => abort("enc_bad_configure_bridge_direction"); None => () }
  match sub_configure_bridge_direction.configure_bridge_direction(bad_configure_bridge_direction) { Some(_) => abort("sub_bad_configure_bridge_direction"); None => () }
  if sub_configure_bridge_direction.next_seq != 1UL { abort("seq1_configure_bridge_direction") }
  match sub_configure_bridge_direction.configure_bridge_direction(cmd_configure_bridge_direction) {
    None => abort("sub_ok_configure_bridge_direction")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_configure_bridge_direction")
      Some((sq, py)) => if sq != 1UL { abort("sq_configure_bridge_direction") } else { match RosBridgeRouteModeCmd::decode(py) { None => abort("dec_configure_bridge_direction"); Some(dr) => if dr.bridge_dir_code != cmd_configure_bridge_direction.bridge_dir_code { abort("cmp_configure_bridge_direction") } } }
    }
  }
  if sub_configure_bridge_direction.next_seq != 2UL { abort("seq2_configure_bridge_direction") }
  let sub_broadcast_transform_quaternion = RosTf2TransformClient::new()
  let cmd_broadcast_transform_quaternion = RosTf2TransformFrameCmd::sample()
  let bad_broadcast_transform_quaternion : RosTf2TransformFrameCmd = { tf_static_bit: 9, quat_x_milli: 0, quat_y_milli: 0, quat_z_milli: 707, quat_w_milli: 707 }
  if !cmd_broadcast_transform_quaternion.validate() || bad_broadcast_transform_quaternion.validate() { abort("val_broadcast_transform_quaternion") }
  match bad_broadcast_transform_quaternion.encode() { Some(_) => abort("enc_bad_broadcast_transform_quaternion"); None => () }
  match sub_broadcast_transform_quaternion.broadcast_transform_quaternion(bad_broadcast_transform_quaternion) { Some(_) => abort("sub_bad_broadcast_transform_quaternion"); None => () }
  if sub_broadcast_transform_quaternion.next_seq != 1UL { abort("seq1_broadcast_transform_quaternion") }
  match sub_broadcast_transform_quaternion.broadcast_transform_quaternion(cmd_broadcast_transform_quaternion) {
    None => abort("sub_ok_broadcast_transform_quaternion")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_broadcast_transform_quaternion")
      Some((sq, py)) => if sq != 1UL { abort("sq_broadcast_transform_quaternion") } else { match RosTf2TransformFrameCmd::decode(py) { None => abort("dec_broadcast_transform_quaternion"); Some(dr) => if dr.tf_static_bit != cmd_broadcast_transform_quaternion.tf_static_bit { abort("cmp_broadcast_transform_quaternion") } } }
    }
  }
  if sub_broadcast_transform_quaternion.next_seq != 2UL { abort("seq2_broadcast_transform_quaternion") }
  let sub_transcode_and_relay_topic = RosRelayChannelClient::new()
  let cmd_transcode_and_relay_topic = RosRelayTopicCmd::sample()
  let bad_transcode_and_relay_topic : RosRelayTopicCmd = { topic_hash_mod: -5, payload_cap_bytes: 512, big_endian_bit: 0, rmw_wrap_bit: 1, throttle_hz: 50 }
  if !cmd_transcode_and_relay_topic.validate() || bad_transcode_and_relay_topic.validate() { abort("val_transcode_and_relay_topic") }
  match bad_transcode_and_relay_topic.encode() { Some(_) => abort("enc_bad_transcode_and_relay_topic"); None => () }
  match sub_transcode_and_relay_topic.transcode_and_relay_topic(bad_transcode_and_relay_topic) { Some(_) => abort("sub_bad_transcode_and_relay_topic"); None => () }
  if sub_transcode_and_relay_topic.next_seq != 1UL { abort("seq1_transcode_and_relay_topic") }
  match sub_transcode_and_relay_topic.transcode_and_relay_topic(cmd_transcode_and_relay_topic) {
    None => abort("sub_ok_transcode_and_relay_topic")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_transcode_and_relay_topic")
      Some((sq, py)) => if sq != 1UL { abort("sq_transcode_and_relay_topic") } else { match RosRelayTopicCmd::decode(py) { None => abort("dec_transcode_and_relay_topic"); Some(dr) => if dr.topic_hash_mod != cmd_transcode_and_relay_topic.topic_hash_mod { abort("cmp_transcode_and_relay_topic") } } }
    }
  }
  if sub_transcode_and_relay_topic.next_seq != 2UL { abort("seq2_transcode_and_relay_topic") }
  let sub_decode_bridge_health = RosBridgeTelemetryClient::new()
  let cmd_decode_bridge_health = RosBridgeTelemetry::sample()
  let bad_decode_bridge_health : RosBridgeTelemetry = { bridge_dir_code: 44, tx_msg_count: 1024, drop_count: 0, transcode_lat_us: 18, clock_skew_us: 4 }
  if !cmd_decode_bridge_health.validate() || bad_decode_bridge_health.validate() { abort("val_decode_bridge_health") }
  match bad_decode_bridge_health.encode() { Some(_) => abort("enc_bad_decode_bridge_health"); None => () }
  match sub_decode_bridge_health.decode_bridge_health(bad_decode_bridge_health) { Some(_) => abort("sub_bad_decode_bridge_health"); None => () }
  if sub_decode_bridge_health.next_seq != 1UL { abort("seq1_decode_bridge_health") }
  match sub_decode_bridge_health.decode_bridge_health(cmd_decode_bridge_health) {
    None => abort("sub_ok_decode_bridge_health")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_bridge_health")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_bridge_health") } else { match RosBridgeTelemetry::decode(py) { None => abort("dec_decode_bridge_health"); Some(dr) => if dr.bridge_dir_code != cmd_decode_bridge_health.bridge_dir_code { abort("cmp_decode_bridge_health") } } }
    }
  }
  if sub_decode_bridge_health.next_seq != 2UL { abort("seq2_decode_bridge_health") }
  match (RosTf2TransformFrameCmd::sample().encode(), RosBridgeTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (RosTf2TransformFrameCmd::decode(pay0), RosBridgeTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("BridgeFactory::create_bridge") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("geometry_msgs") { abort("ng") }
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
