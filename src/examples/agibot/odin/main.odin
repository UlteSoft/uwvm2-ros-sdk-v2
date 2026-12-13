// Complete agibot Odin guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.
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
    if actual.position != expected.position do panic("position")
    if actual.velocity != expected.velocity do panic("velocity")
    if actual.effort != expected.effort do panic("effort")
    if actual.error_code != expected.error_code do panic("error_code")
}

main :: proc() {
    s := platform.SAMPLE_FRAME
    check_obs(s[:])
    be := [?]u8{ 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01 }
    check_obs(be[:])
    smp := platform.observation_sample()
    reenc: [46]u8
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
    if platform.client_profile(client) != 0 do panic("profile")
    ws_guest := [?]u8{ 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    ws_wire := [?]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    ws_bad := [?]u8{ 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x6f, 0x6b, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00 }
    gbuf: [89]u8
    wbuf: [96]u8
    gw, gst := platform.client_decode_wire(client, 29535449, false, ws_wire[:], gbuf[:])
    if gst != 0 || gw != len(ws_guest) || !bytes_eq(gbuf[:gw], ws_guest[:]) do panic("decode_wire")
    ww, wst := platform.client_encode_wire(client, 29535449, false, gbuf[:gw], wbuf[:])
    if wst != 0 || ww != len(ws_wire) || !bytes_eq(wbuf[:ww], ws_wire[:]) do panic("encode_wire")
    _, bst := platform.client_decode_wire(client, 29535449, false, ws_bad[:], gbuf[:])
    if bst == 0 do panic("bad_wire accepted")
    if platform.DOMAIN_DOF != 32 || platform.DOMAIN_CONTROL_HZ != 500 || platform.AIMDK_ACTION_IDLE != 0 do panic("dom_meta")
    if platform.WIRE_TYPE_COUNT != 133 || platform.OFFICIAL_RECORD_COUNT != 133 || platform.ROUTE_COUNT != 358 do panic("parity")
    if platform.has_official_record("__wros_nonexistent__") || platform.has_route("/__wros_nonexistent__") do panic("neg_lookup")
    if !platform.has_official_record("aimdk_msgs/msg/AgentProperties") do panic("rec_lookup")
    if !platform.has_route("/agent/process_audio_output") do panic("route_lookup")
    if !platform.has_native_method("AimdkClient::GetMcAction") || platform.has_native_method("__wros_nonexistent__") do panic("nm_lookup")
    if !platform.has_native_group("aimdk_msgs") do panic("ng_lookup")
    {
        sub := platform.aimdk_lifecycle_client_init(client)
        cmd := platform.aimdk_lifecycle_cmd_sample()
        bad := cmd; bad.action_mode_code = 99
        w24: [24]u8; rb: [32]u8
        if platform.aimdk_lifecycle_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.aimdk_lifecycle_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.aimdk_lifecycle_client_transition_mc_action(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.aimdk_lifecycle_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.aimdk_lifecycle_cmd_decode(w24[:]); if !dok || drec.action_mode_code != cmd.action_mode_code do panic("cmd_dec")
        _, tok := platform.aimdk_lifecycle_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.aimdk_lifecycle_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.aimdk_lifecycle_client_transition_mc_action(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.aimdk_whole_body_motion_client_init(client)
        cmd := platform.aimdk_whole_body_joint_cmd_sample()
        bad := cmd; bad.limb_group_idx = 20
        w24: [24]u8; rb: [32]u8
        if platform.aimdk_whole_body_joint_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.aimdk_whole_body_joint_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.aimdk_whole_body_motion_client_publish_whole_body_joints(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.aimdk_whole_body_joint_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.aimdk_whole_body_joint_cmd_decode(w24[:]); if !dok || drec.limb_group_idx != cmd.limb_group_idx do panic("cmd_dec")
        _, tok := platform.aimdk_whole_body_joint_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.aimdk_whole_body_joint_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.aimdk_whole_body_motion_client_publish_whole_body_joints(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.aimdk_dex_hand_effector_client_init(client)
        cmd := platform.aimdk_dex_hand_cmd_sample()
        bad := cmd; bad.hand_side_code = 7
        w24: [24]u8; rb: [32]u8
        if platform.aimdk_dex_hand_cmd_validate(bad) do panic("bad_val")
        _, bad_eok := platform.aimdk_dex_hand_cmd_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.aimdk_dex_hand_effector_client_set_dex_hand_grasp(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.aimdk_dex_hand_cmd_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.aimdk_dex_hand_cmd_decode(w24[:]); if !dok || drec.hand_side_code != cmd.hand_side_code do panic("cmd_dec")
        _, tok := platform.aimdk_dex_hand_cmd_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.aimdk_dex_hand_cmd_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.aimdk_dex_hand_effector_client_set_dex_hand_grasp(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    {
        sub := platform.aimdk_system_telemetry_client_init(client)
        cmd := platform.aimdk_system_telemetry_sample()
        bad := cmd; bad.system_state_code = 77
        w24: [24]u8; rb: [32]u8
        if platform.aimdk_system_telemetry_validate(bad) do panic("bad_val")
        _, bad_eok := platform.aimdk_system_telemetry_encode(bad, w24[:]); if bad_eok do panic("bad_enc")
        _, bst := platform.aimdk_system_telemetry_client_decode_system_telemetry(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")
        wn, wok := platform.aimdk_system_telemetry_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")
        drec, dok := platform.aimdk_system_telemetry_decode(w24[:]); if !dok || drec.system_state_code != cmd.system_state_code do panic("cmd_dec")
        _, tok := platform.aimdk_system_telemetry_decode(w24[:23]); if tok do panic("trunc24")
        w24[0] ~= 0xff
        _, mok := platform.aimdk_system_telemetry_decode(w24[:]); if mok do panic("magic24")
        _, ost := platform.aimdk_system_telemetry_client_decode_system_telemetry(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")
    }
    batch48: [48]u8; ap0: [48]u8; ap1: [48]u8; reasm: [48]u8
    b1 := platform.aimdk_whole_body_joint_cmd_sample(); b3 := platform.aimdk_system_telemetry_sample()
    n1, ok1 := platform.aimdk_whole_body_joint_cmd_encode(b1, batch48[:24]); n3, ok3 := platform.aimdk_system_telemetry_encode(b3, batch48[24:])
    if !ok1 || n1 != 24 || !ok3 || n3 != 24 do panic("batch48")
    if platform.agp_page_count(48, 24) != 2 do panic("agp_cnt")
    an0, aok0 := platform.agp_encode_page(1, 48, 0, batch48[:24], ap0[:]); if !aok0 || an0 != 48 do panic("ap0")
    an1, aok1 := platform.agp_encode_page(1, 48, 24, batch48[24:], ap1[:]); if !aok1 || an1 != 48 do panic("ap1")
    _, abok := platform.agp_encode_page(1, 48, 25, batch48[:24], ap0[:]); if abok do panic("ap_ovf")
    dp0, dok0 := platform.agp_decode_page(ap0[:]); dp1, dok1 := platform.agp_decode_page(ap1[:])
    if !dok0 || !dok1 || dp0.flags != 1 || dp0.total_len != 48 || len(dp0.payload) != 24 || dp1.page_offset != 24 do panic("ap_dec")
    copy(reasm[:24], dp0.payload); copy(reasm[24:], dp1.payload)
    d1, d1ok := platform.aimdk_whole_body_joint_cmd_decode(reasm[:24]); d3, d3ok := platform.aimdk_system_telemetry_decode(reasm[24:])
    if !d1ok || !d3ok || d1.limb_group_idx != b1.limb_group_idx || d3.system_state_code != b3.system_state_code do panic("reasm")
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
