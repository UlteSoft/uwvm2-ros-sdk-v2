// Complete wasi MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
fn check(data : Array[Int], len : Int) -> Unit {
  if read_bits_fs_filetype(data, len) != Some(4UL) { abort("fs_filetype") }
  if read_bits_fs_filetype(data, len - 1) != None { abort("trunc") }
  if read_bits_fs_flags(data, len) != Some(1UL) { abort("fs_flags") }
  if read_bits_fs_flags(data, len - 1) != None { abort("trunc") }
  if read_bits_fs_rights_base(data, len) != Some(66UL) { abort("fs_rights_base") }
  if read_bits_fs_rights_base(data, len - 1) != None { abort("trunc") }
  if read_bits_fs_rights_inheriting(data, len) != Some(4294967297UL) { abort("fs_rights_inheriting") }
  if read_bits_fs_rights_inheriting(data, len - 1) != None { abort("trunc") }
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
  let sub_verify_preopen_fd_stat = WasiCapabilityGrantClient::new()
  let cmd_verify_preopen_fd_stat = WasiRightsModeCmd::sample()
  let bad_verify_preopen_fd_stat : WasiRightsModeCmd = { fd_num: 99999, filetype_code: 3, fdflags_mask: 4, rights_base_mask: 8198, noinherit_env_bit: 1 }
  if !cmd_verify_preopen_fd_stat.validate() || bad_verify_preopen_fd_stat.validate() { abort("val_verify_preopen_fd_stat") }
  match bad_verify_preopen_fd_stat.encode() { Some(_) => abort("enc_bad_verify_preopen_fd_stat"); None => () }
  match sub_verify_preopen_fd_stat.verify_preopen_fd_stat(bad_verify_preopen_fd_stat) { Some(_) => abort("sub_bad_verify_preopen_fd_stat"); None => () }
  if sub_verify_preopen_fd_stat.next_seq != 1UL { abort("seq1_verify_preopen_fd_stat") }
  match sub_verify_preopen_fd_stat.verify_preopen_fd_stat(cmd_verify_preopen_fd_stat) {
    None => abort("sub_ok_verify_preopen_fd_stat")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_verify_preopen_fd_stat")
      Some((sq, py)) => if sq != 1UL { abort("sq_verify_preopen_fd_stat") } else { match WasiRightsModeCmd::decode(py) { None => abort("dec_verify_preopen_fd_stat"); Some(dr) => if dr.fd_num != cmd_verify_preopen_fd_stat.fd_num { abort("cmp_verify_preopen_fd_stat") } } }
    }
  }
  if sub_verify_preopen_fd_stat.next_seq != 2UL { abort("seq2_verify_preopen_fd_stat") }
  let sub_execute_bounded_fd_io = WasiDescriptorIoClient::new()
  let cmd_execute_bounded_fd_io = WasiFdReadWriteCmd::sample()
  let bad_execute_bounded_fd_io : WasiFdReadWriteCmd = { fd_num: 99999, io_op_code: 1, iov_len_bytes: 4096, seek_whence_code: 0, seek_offset: 0 }
  if !cmd_execute_bounded_fd_io.validate() || bad_execute_bounded_fd_io.validate() { abort("val_execute_bounded_fd_io") }
  match bad_execute_bounded_fd_io.encode() { Some(_) => abort("enc_bad_execute_bounded_fd_io"); None => () }
  match sub_execute_bounded_fd_io.execute_bounded_fd_io(bad_execute_bounded_fd_io) { Some(_) => abort("sub_bad_execute_bounded_fd_io"); None => () }
  if sub_execute_bounded_fd_io.next_seq != 1UL { abort("seq1_execute_bounded_fd_io") }
  match sub_execute_bounded_fd_io.execute_bounded_fd_io(cmd_execute_bounded_fd_io) {
    None => abort("sub_ok_execute_bounded_fd_io")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_execute_bounded_fd_io")
      Some((sq, py)) => if sq != 1UL { abort("sq_execute_bounded_fd_io") } else { match WasiFdReadWriteCmd::decode(py) { None => abort("dec_execute_bounded_fd_io"); Some(dr) => if dr.fd_num != cmd_execute_bounded_fd_io.fd_num { abort("cmp_execute_bounded_fd_io") } } }
    }
  }
  if sub_execute_bounded_fd_io.next_seq != 2UL { abort("seq2_execute_bounded_fd_io") }
  let sub_sample_clock_and_poll = WasiClockPollClient::new()
  let cmd_sample_clock_and_poll = WasiClockPollSubCmd::sample()
  let bad_sample_clock_and_poll : WasiClockPollSubCmd = { clock_id: 20, timeout_us: 10000, precision_us: 100, abs_time_bit: 0, sub_tag_id: 42 }
  if !cmd_sample_clock_and_poll.validate() || bad_sample_clock_and_poll.validate() { abort("val_sample_clock_and_poll") }
  match bad_sample_clock_and_poll.encode() { Some(_) => abort("enc_bad_sample_clock_and_poll"); None => () }
  match sub_sample_clock_and_poll.sample_clock_and_poll(bad_sample_clock_and_poll) { Some(_) => abort("sub_bad_sample_clock_and_poll"); None => () }
  if sub_sample_clock_and_poll.next_seq != 1UL { abort("seq1_sample_clock_and_poll") }
  match sub_sample_clock_and_poll.sample_clock_and_poll(cmd_sample_clock_and_poll) {
    None => abort("sub_ok_sample_clock_and_poll")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_sample_clock_and_poll")
      Some((sq, py)) => if sq != 1UL { abort("sq_sample_clock_and_poll") } else { match WasiClockPollSubCmd::decode(py) { None => abort("dec_sample_clock_and_poll"); Some(dr) => if dr.clock_id != cmd_sample_clock_and_poll.clock_id { abort("cmp_sample_clock_and_poll") } } }
    }
  }
  if sub_sample_clock_and_poll.next_seq != 2UL { abort("seq2_sample_clock_and_poll") }
  let sub_decode_fd_stat_struct = WasiFdStatTelemetryClient::new()
  let cmd_decode_fd_stat_struct = WasiFdStatTelemetry::sample()
  let bad_decode_fd_stat_struct : WasiFdStatTelemetry = { fs_filetype_code: 44, fs_flags_mask: 4, bytes_xferred: 4096, errno_code: 0, monotonic_ticks_us: 12500 }
  if !cmd_decode_fd_stat_struct.validate() || bad_decode_fd_stat_struct.validate() { abort("val_decode_fd_stat_struct") }
  match bad_decode_fd_stat_struct.encode() { Some(_) => abort("enc_bad_decode_fd_stat_struct"); None => () }
  match sub_decode_fd_stat_struct.decode_fd_stat_struct(bad_decode_fd_stat_struct) { Some(_) => abort("sub_bad_decode_fd_stat_struct"); None => () }
  if sub_decode_fd_stat_struct.next_seq != 1UL { abort("seq1_decode_fd_stat_struct") }
  match sub_decode_fd_stat_struct.decode_fd_stat_struct(cmd_decode_fd_stat_struct) {
    None => abort("sub_ok_decode_fd_stat_struct")
    Some(ev) => match driver_decode_feedback(ev) {
      None => abort("ev_decode_fd_stat_struct")
      Some((sq, py)) => if sq != 1UL { abort("sq_decode_fd_stat_struct") } else { match WasiFdStatTelemetry::decode(py) { None => abort("dec_decode_fd_stat_struct"); Some(dr) => if dr.fs_filetype_code != cmd_decode_fd_stat_struct.fs_filetype_code { abort("cmp_decode_fd_stat_struct") } } }
    }
  }
  if sub_decode_fd_stat_struct.next_seq != 2UL { abort("seq2_decode_fd_stat_struct") }
  match (WasiFdReadWriteCmd::sample().encode(), WasiFdStatTelemetry::sample().encode()) {
    (Some(w1), Some(w3)) => {
      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {
        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {
          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {
            if fl0 != 1U || tl0 != 48UL || off1 != 24U { abort("agp_hdr") }
            match (WasiFdReadWriteCmd::decode(pay0), WasiFdStatTelemetry::decode(pay1)) { (Some(_), Some(_)) => (); _ => abort("agp_pay") }
          }
          _ => abort("agp_dec")
        }
        _ => abort("agp_enc")
      }
    }
    _ => abort("batch")
  }
  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }
  if !has_native_method("wasi::args_get") || has_native_method("__wros_nonexistent__") { abort("nm") }
  if !has_native_group("wasi_snapshot_preview1") { abort("ng") }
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
