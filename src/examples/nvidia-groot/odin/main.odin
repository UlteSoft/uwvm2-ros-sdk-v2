// Complete nvidia-groot Odin guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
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
    if actual.eef_9d != expected.eef_9d do panic("eef_9d")
    if actual.gripper_position != expected.gripper_position do panic("gripper_position")
    if actual.joint_position != expected.joint_position do panic("joint_position")
}

main :: proc() {
    s := platform.SAMPLE_FRAME
    check_obs(s[:])
    smp := platform.observation_sample()
    reenc: [68]u8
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
    ws_guest := [?]u8{ 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    ws_wire := [?]u8{ 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    ws_bad := [?]u8{ 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    gbuf: [132]u8
    wbuf: [132]u8
    gw, gst := platform.client_decode_wire(client, 1, false, ws_wire[:], gbuf[:])
    if gst != 0 || gw != len(ws_guest) || !bytes_eq(gbuf[:gw], ws_guest[:]) do panic("decode_wire")
    ww, wst := platform.client_encode_wire(client, 1, false, gbuf[:gw], wbuf[:])
    if wst != 0 || ww != len(ws_wire) || !bytes_eq(wbuf[:ww], ws_wire[:]) do panic("encode_wire")
    _, bst := platform.client_decode_wire(client, 1, false, ws_bad[:], gbuf[:])
    if bst == 0 do panic("bad_wire accepted")
    if platform.DOMAIN_DOF != 16 || platform.DOMAIN_CONTROL_HZ != 100 || platform.GROOT_POLICY_IDLE != 0 do panic("dom_meta")
    if platform.WIRE_TYPE_COUNT != 1 || platform.OFFICIAL_RECORD_COUNT != 18 || platform.ROUTE_COUNT != 3 do panic("parity")
    if platform.has_official_record("__wros_nonexistent__") || platform.has_route("/__wros_nonexistent__") do panic("neg_lookup")
    if !platform.has_official_record("DROID observation.state") do panic("rec_lookup")
    if !platform.has_route("/nvidia_groot/read") do panic("route_lookup")
    if !platform.has_native_method("Gr00tPolicy::load_from_pretrained") || platform.has_native_method("__wros_nonexistent__") do panic("nm_lookup")
    if !platform.has_native_group("gr00t.model.policy") do panic("ng_lookup")
    {
        sub := platform.groot_policy_lifecycle_client_init(client)
        cmd := platform.groot_policy_config_cmd_sample()
        bad := cmd; bad.policy_mode_code = 77
        w24: [24]u8; rb: [32]u8
        if platform.groot_policy_config_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.groot_policy_config_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.groot_policy_lifecycle_client_load_and_warmup_policy(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.groot_policy_config_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.groot_policy_config_cmd_decode(w24[:]); if !dok || drec.policy_mode_code != cmd.policy_mode_code do panic("cmd_dec")
        _, tok := platform.groot_policy_config_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.groot_policy_config_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.groot_policy_lifecycle_client_load_and_warmup_policy(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.groot_action_chunk_client_init(client)
        cmd := platform.groot_action_chunk_cmd_sample()
        bad := cmd; bad.horizon_step_idx = 64
        w24: [24]u8; rb: [32]u8
        if platform.groot_action_chunk_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.groot_action_chunk_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.groot_action_chunk_client_validate_and_dispatch_action_chunk(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.groot_action_chunk_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.groot_action_chunk_cmd_decode(w24[:]); if !dok || drec.horizon_step_idx != cmd.horizon_step_idx do panic("cmd_dec")
        _, tok := platform.groot_action_chunk_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.groot_action_chunk_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.groot_action_chunk_client_validate_and_dispatch_action_chunk(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.groot_observation_token_client_init(client)
        cmd := platform.groot_observation_token_cmd_sample()
        bad := cmd; bad.camera_rig_mask = 128
        w24: [24]u8; rb: [32]u8
        if platform.groot_observation_token_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.groot_observation_token_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.groot_observation_token_client_encode_multi_modal_observation(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.groot_observation_token_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.groot_observation_token_cmd_decode(w24[:]); if !dok || drec.camera_rig_mask != cmd.camera_rig_mask do panic("cmd_dec")
        _, tok := platform.groot_observation_token_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.groot_observation_token_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.groot_observation_token_client_encode_multi_modal_observation(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.groot_inference_telemetry_client_init(client)
        cmd := platform.groot_inference_telemetry_sample()
        bad := cmd; bad.policy_state_code = 66
        w24: [24]u8; rb: [32]u8
        if platform.groot_inference_telemetry_validate(bad) do panic("bad_val")
        _, bad_eok := platform.groot_inference_telemetry_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.groot_inference_telemetry_client_monitor_policy_latency(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.groot_inference_telemetry_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.groot_inference_telemetry_decode(w24[:]); if !dok || drec.policy_state_code != cmd.policy_state_code do panic("cmd_dec")
        _, tok := platform.groot_inference_telemetry_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.groot_inference_telemetry_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.groot_inference_telemetry_client_monitor_policy_latency(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    batch48: [48]u8; ap0: [48]u8; ap1: [48]u8; reasm: [48]u8
    b1 := platform.groot_action_chunk_cmd_sample(); b3 := platform.groot_inference_telemetry_sample()
    n1, ok1 := platform.groot_action_chunk_cmd_encode(b1, batch48[:24]); n3, ok3 := platform.groot_inference_telemetry_encode(b3, batch48[24:])
    if !ok1 || n1 != 24 || !ok3 || n3 != 24 do panic("batch48")
    if platform.agp_page_count(48, 24) != 2 do panic("agp_cnt")
    an0, aok0 := platform.agp_encode_page(1, 48, 0, batch48[:24], ap0[:]); if !aok0 || an0 != 48 do panic("ap0")
    an1, aok1 := platform.agp_encode_page(1, 48, 24, batch48[24:], ap1[:]); if !aok1 || an1 != 48 do panic("ap1")
    _, abok := platform.agp_encode_page(1, 48, 25, batch48[:24], ap0[:]); if abok do panic("ap_ovf")
    dp0, dok0 := platform.agp_decode_page(ap0[:]); dp1, dok1 := platform.agp_decode_page(ap1[:])
    if !dok0 || !dok1 || dp0.flags != 1 || dp0.total_len != 48 || len(dp0.payload) != 24 || dp1.page_offset != 24 do panic("ap_dec")
    copy(reasm[:24], dp0.payload); copy(reasm[24:], dp1.payload)
    d1, d1ok := platform.groot_action_chunk_cmd_decode(reasm[:24]); d3, d3ok := platform.groot_inference_telemetry_decode(reasm[24:])
    if !d1ok || !d3ok || d1.horizon_step_idx != b1.horizon_step_idx || d3.policy_state_code != b3.policy_state_code do panic("reasm")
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
