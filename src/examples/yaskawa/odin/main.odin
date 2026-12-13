// Complete yaskawa Odin guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
package main
import "wros:platform"

bytes_eq :: proc(a: []u8, b: []u8) -> bool {
    if len(a) != len(b) do return false
    for i := 0; i < len(a); i += 1 do if a[i] != b[i] do return false
    return true
}

check_obs :: proc(frame: []u8) {
    expected := platform.observation_sample()
    actual, ok := platform.observation_decode(frame)
    if !ok do panic("decode")
    _, bad := platform.observation_decode(frame[:len(frame)-1])
    if bad do panic("trunc")
    if actual.number != expected.number do panic("number")
    if actual.sub_code != expected.sub_code do panic("sub_code")
    if actual.datetime_sec != expected.datetime_sec do panic("datetime_sec")
    if actual.datetime_nanosec != expected.datetime_nanosec do panic("datetime_nanosec")
}

main :: proc() {
    s := platform.SAMPLE_FRAME
    check_obs(s[:])
    be := [?]u8{ 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8 }
    check_obs(be[:])
    smp := platform.observation_sample()
    reenc: [32]u8
    rn, rok := platform.observation_encode(smp, reenc[:])
    if !rok || rn != len(s) || !bytes_eq(reenc[:rn], s[:]) do panic("encode")

    payload := [?]u8{ 0x11, 0x22, 0x33, 0x44 }
    env: [12]u8
    elen, eok := platform.driver_encode_command(42, payload[:], env[:])
    if !eok || elen != 12 do panic("env encode")
    seq, back, fb_ok := platform.driver_decode_feedback(env[:elen])
    if !fb_ok || seq != 42 || !bytes_eq(back, payload[:]) do panic("env decode")
    _, _, bad_fb := platform.driver_decode_feedback(env[:7])
    if bad_fb do panic("short env")

    client := platform.client_init(0, 0)
    if platform.client_version(client) != platform.DEFAULT_VERSION do panic("version")
    if platform.client_profile(client) != platform.DEFAULT_PROFILE_ID do panic("profile")
    ws_guest := [?]u8{ 0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    ws_wire := [?]u8{ 0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    ws_bad := [?]u8{ 0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    gbuf: [87]u8
    wbuf: [92]u8
    gw, gst := platform.client_decode_wire(client, 1, false, ws_wire[:], gbuf[:])
    if gst != 0 || gw != len(ws_guest) || !bytes_eq(gbuf[:gw], ws_guest[:]) do panic("decode_wire")
    ww, wst := platform.client_encode_wire(client, 1, false, gbuf[:gw], wbuf[:])
    if wst != 0 || ww != len(ws_wire) || !bytes_eq(wbuf[:ww], ws_wire[:]) do panic("encode_wire")
    _, bst := platform.client_decode_wire(client, 1, false, ws_bad[:], gbuf[:])
    if bst == 0 do panic("bad_wire accepted")
    if platform.DOMAIN_DOF != 6 || platform.DOMAIN_CONTROL_HZ != 250 || platform.MOTOROS2_READY_CODE != 0 do panic("dom_meta")
    if platform.WIRE_TYPE_COUNT != 1 || platform.OFFICIAL_RECORD_COUNT != 19 || platform.ROUTE_COUNT != 3 do panic("parity")
    if platform.has_official_record("__wros_nonexistent__") || platform.has_route("/__wros_nonexistent__") do panic("neg_lookup")
    if !platform.has_official_record("motoros2_interfaces/ErrorInfo") do panic("rec_lookup")
    if !platform.has_route("/yaskawa/read") do panic("route_lookup")
    if !platform.has_native_method("MotoRos2::Init") || platform.has_native_method("__wros_nonexistent__") do panic("nm_lookup")
    if !platform.has_native_group("motoros2_interfaces") do panic("ng_lookup")
    {
        sub := platform.moto_ros2_servo_mode_client_init(client)
        cmd := platform.moto_ros2_traj_mode_cmd_sample()
        bad := cmd; bad.traj_mode_op = 25
        w24: [24]u8; rb: [32]u8
        if platform.moto_ros2_traj_mode_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.moto_ros2_traj_mode_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.moto_ros2_servo_mode_client_start_trajectory_mode(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.moto_ros2_traj_mode_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.moto_ros2_traj_mode_cmd_decode(w24[:]); if !dok || drec.traj_mode_op != cmd.traj_mode_op do panic("cmd_dec")
        _, tok := platform.moto_ros2_traj_mode_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.moto_ros2_traj_mode_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.moto_ros2_servo_mode_client_start_trajectory_mode(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.moto_ros2_traj_queue_client_init(client)
        cmd := platform.moto_ros2_joint_traj_pt_cmd_sample()
        bad := cmd; bad.group_idx = 12
        w24: [24]u8; rb: [32]u8
        if platform.moto_ros2_joint_traj_pt_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.moto_ros2_joint_traj_pt_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.moto_ros2_traj_queue_client_send_joint_trajectory_point(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.moto_ros2_joint_traj_pt_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.moto_ros2_joint_traj_pt_cmd_decode(w24[:]); if !dok || drec.group_idx != cmd.group_idx do panic("cmd_dec")
        _, tok := platform.moto_ros2_joint_traj_pt_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.moto_ros2_joint_traj_pt_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.moto_ros2_traj_queue_client_send_joint_trajectory_point(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.moto_ros2_io_register_client_init(client)
        cmd := platform.moto_ros2_single_io_cmd_sample()
        bad := cmd; bad.io_write_bit = 7
        w24: [24]u8; rb: [32]u8
        if platform.moto_ros2_single_io_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.moto_ros2_single_io_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.moto_ros2_io_register_client_write_single_io_address(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.moto_ros2_single_io_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.moto_ros2_single_io_cmd_decode(w24[:]); if !dok || drec.io_write_bit != cmd.io_write_bit do panic("cmd_dec")
        _, tok := platform.moto_ros2_single_io_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.moto_ros2_single_io_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.moto_ros2_io_register_client_write_single_io_address(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.moto_ros2_status_telemetry_client_init(client)
        cmd := platform.moto_ros2_controller_telemetry_sample()
        bad := cmd; bad.motion_ready_bit = 8
        w24: [24]u8; rb: [32]u8
        if platform.moto_ros2_controller_telemetry_validate(bad) do panic("bad_val")
        _, bad_eok := platform.moto_ros2_controller_telemetry_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.moto_ros2_status_telemetry_client_decode_error_info_and_status(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.moto_ros2_controller_telemetry_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.moto_ros2_controller_telemetry_decode(w24[:]); if !dok || drec.motion_ready_bit != cmd.motion_ready_bit do panic("cmd_dec")
        _, tok := platform.moto_ros2_controller_telemetry_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.moto_ros2_controller_telemetry_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.moto_ros2_status_telemetry_client_decode_error_info_and_status(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    batch48: [48]u8; ap0: [48]u8; ap1: [48]u8; reasm: [48]u8
    b1 := platform.moto_ros2_joint_traj_pt_cmd_sample(); b3 := platform.moto_ros2_controller_telemetry_sample()
    n1, ok1 := platform.moto_ros2_joint_traj_pt_cmd_encode(b1, batch48[:24]); n3, ok3 := platform.moto_ros2_controller_telemetry_encode(b3, batch48[24:])
    if !ok1 || n1 != 24 || !ok3 || n3 != 24 do panic("batch48")
    if platform.agp_page_count(48, 24) != 2 do panic("agp_cnt")
    an0, aok0 := platform.agp_encode_page(1, 48, 0, batch48[:24], ap0[:]); if !aok0 || an0 != 48 do panic("ap0")
    an1, aok1 := platform.agp_encode_page(1, 48, 24, batch48[24:], ap1[:]); if !aok1 || an1 != 48 do panic("ap1")
    _, abok := platform.agp_encode_page(1, 48, 25, batch48[:24], ap0[:]); if abok do panic("ap_ovf")
    dp0, dok0 := platform.agp_decode_page(ap0[:]); dp1, dok1 := platform.agp_decode_page(ap1[:])
    if !dok0 || !dok1 || dp0.flags != 1 || dp0.total_len != 48 || len(dp0.payload) != 24 || dp1.page_offset != 24 do panic("ap_dec")
    copy(reasm[:24], dp0.payload); copy(reasm[24:], dp1.payload)
    d1, d1ok := platform.moto_ros2_joint_traj_pt_cmd_decode(reasm[:24]); d3, d3ok := platform.moto_ros2_controller_telemetry_decode(reasm[24:])
    if !d1ok || !d3ok || d1.group_idx != b1.group_idx || d3.motion_ready_bit != b3.motion_ready_bit do panic("reasm")
    _, asok := platform.agp_decode_page(ap0[:23]); if asok do panic("agp short")
    ap0[0] = 0x42
    _, amok := platform.agp_decode_page(ap0[:]); if amok do panic("agp magic")
    if platform.MUJOCO_SUBMIT_BYTES != 288 || platform.MUJOCO_RESULT_BYTES != 40 || !platform.mujoco_admit_target_mrad(500) || platform.mujoco_admit_target_mrad(2000) do panic("mj_meta")
    if platform.mujoco_compute_pd_milli(500, 100, 200) != 780 || platform.mujoco_compute_pd_milli(-500, 100, 200) != -1000 do panic("mj_pd")
    mj_buf: [288]u8
    _, mj_rej := platform.mujoco_encode_driver_submit(7, 1000000, 2000, mj_buf[:]); if mj_rej do panic("mj_rej")
    mj_n, mj_ok := platform.mujoco_encode_driver_submit(7, 1000000, 500, mj_buf[:]); if !mj_ok || mj_n != 288 || mj_buf[262] != 0xe0 || mj_buf[263] != 0x3f do panic("mj_enc")
    mj_r40: [40]u8; mj_r40[8] = 16; mj_r40[16] = 7
    mj_dec, mj_dok := platform.mujoco_decode_driver_result(mj_r40[:]); if !mj_dok || mj_dec.remote_status != 0 || mj_dec.body_len != 16 || mj_dec.echoed_seq != 7 do panic("mj_dec")
    _, mj_sok := platform.mujoco_decode_driver_result(mj_r40[:23]); if mj_sok do panic("mj_short")
}
