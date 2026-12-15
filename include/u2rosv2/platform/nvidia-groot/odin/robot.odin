package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
DEFAULT_VERSION :: u32(65536)
DEFAULT_PROFILE_ID :: u32(3366076661)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 1
OFFICIAL_RECORD_COUNT :: 18
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 3
ROUTE_SAMPLE_COUNT :: 3
FEEDBACK_ROUTE_COUNT :: 1
COMMAND_ROUTE_COUNT :: 2
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_GROOT_1_0_0 :: u32(3366076661)
WIRE_TYPE_DROID_OBSERVATION_STATE :: u32(1)
CONST_GR00T_EMBODIMENTTAG_GR1 :: i32(1)
CONST_GR00T_EMBODIMENTTAG_OXE_DROID :: i32(2)
CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT :: i32(31)
CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON :: i32(16)
CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST :: i32(4)
CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES :: i32(68)
CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE :: i32(1)
CONST_GR00T_ACTIONCHUNK_MAX_DOF :: i32(32)
CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID :: i32(24)
CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 :: i32(28)
CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS :: i32(16)
CONST_GR00T_POLICYMETADATA_INFERENCE_HZ :: i32(50)
CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE :: i32(0)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_groot/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_groot/publish,/nvidia_groot/call,"
    }
    return ""
}
RECORD_CHUNK_COUNT :: 1
ROUTE_CHUNK_COUNT :: 1
FEEDBACK_ROUTE_CHUNK_COUNT :: 1
COMMAND_ROUTE_CHUNK_COUNT :: 1

chunk_contains :: proc(nchunks: int, getter: proc(int) -> string, name: string) -> bool {
    nlen := len(name)
    if nlen == 0 do return false
    for k := 0; k < nlen; k += 1 { if name[k] == ',' do return false }
    for c := 0; c < nchunks; c += 1 {
        ch := getter(c)
        if len(ch) < nlen + 2 do continue
        limit := len(ch) - nlen - 1
        for pos := 0; pos < limit; pos += 1 {
            if ch[pos] == ',' && ch[pos + 1 + nlen] == ',' && ch[pos + 1 : pos + 1 + nlen] == name { return true }
        }
    }
    return false
}

has_official_record :: proc(name: string) -> bool { return chunk_contains(RECORD_CHUNK_COUNT, record_chunk, name) }
has_route :: proc(endpoint: string) -> bool { return chunk_contains(ROUTE_CHUNK_COUNT, route_chunk, endpoint) }
route_role :: proc(endpoint: string) -> string { if chunk_contains(FEEDBACK_ROUTE_CHUNK_COUNT, feedback_route_chunk, endpoint) do return "feedback"; if chunk_contains(COMMAND_ROUTE_CHUNK_COUNT, command_route_chunk, endpoint) do return "command"; return "" }
agp_page_count :: proc(total_len: u64, page_cap: u32) -> u64 { if total_len == 0 || page_cap == 0 do return 0; c := u64(page_cap); return (total_len - 1) / c + 1 }

rt_op_name :: proc(type_id: u32) -> (string, bool) {
    return "", false
}

AgpPage :: struct {
    flags: u32,
    total_len: u64,
    page_offset: u32,
    page_len: u32,
    payload: []u8,
}

agp_encode_page :: proc(flags: u32, total_len: u64, page_offset: u32, payload: []u8, out: []u8) -> (int, bool) {
    if u64(len(payload)) > 0xffffffff do return 0, false
    if u64(page_offset) + u64(len(payload)) > total_len do return 0, false
    if u64(len(out)) < 24 + u64(len(payload)) do return 0, false
    out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01
    for i := 0; i < 4; i += 1 do out[4 + i] = u8((flags >> uint(8 * i)) & 0xff)
    for i := 0; i < 8; i += 1 do out[8 + i] = u8((total_len >> uint(8 * i)) & 0xff)
    for i := 0; i < 4; i += 1 do out[16 + i] = u8((page_offset >> uint(8 * i)) & 0xff)
    plen := u32(len(payload))
    for i := 0; i < 4; i += 1 do out[20 + i] = u8((plen >> uint(8 * i)) & 0xff)
    for i := 0; i < len(payload); i += 1 do out[24 + i] = payload[i]
    return 24 + len(payload), true
}

agp_decode_page :: proc(frame: []u8) -> (AgpPage, bool) {
    res: AgpPage
    if len(frame) < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 do return res, false
    flags: u32 = 0; total_len: u64 = 0; off: u32 = 0; plen: u32 = 0
    for i := 0; i < 4; i += 1 do flags |= u32(frame[4 + i]) << uint(8 * i)
    for i := 0; i < 8; i += 1 do total_len |= u64(frame[8 + i]) << uint(8 * i)
    for i := 0; i < 4; i += 1 do off |= u32(frame[16 + i]) << uint(8 * i)
    for i := 0; i < 4; i += 1 do plen |= u32(frame[20 + i]) << uint(8 * i)
    if 24 + u64(plen) != u64(len(frame)) do return res, false
    if u64(off) + u64(plen) > total_len do return res, false
    res = AgpPage{ flags = flags, total_len = total_len, page_offset = off, page_len = plen, payload = frame[24:] }
    return res, true
}

foreign import plat_ext "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
foreign plat_ext {
    @(link_name="version")
    host_version :: proc "c" () -> u32 ---
    @(link_name="profile")
    host_profile :: proc "c" () -> u32 ---
    @(link_name="wire.encode")
    host_encode :: proc "c" (selector: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="wire.decode")
    host_decode :: proc "c" (selector: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="feedback.submit")
    host_feedback_submit :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="feedback.take")
    host_feedback_take :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="command.submit")
    host_command_submit :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
    @(link_name="command.result")
    host_command_result :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---
}

ObservationRecord :: struct {
    wire: [68]u8,
    positions: [3]int,
    wire_len: int,
    eef_9d: f32,
    gripper_position: f32,
    joint_position: f32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        eef_9d = 0.125,
        gripper_position = 0.75,
        joint_position = -0.25,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_eef_9d, ok_eef_9d := read_eef_9d(data, 1, &rec.positions[0])
    if !ok_eef_9d do return rec, false
    rec.eef_9d = v_eef_9d
    v_gripper_position, ok_gripper_position := read_gripper_position(data, &rec.positions[1])
    if !ok_gripper_position do return rec, false
    rec.gripper_position = v_gripper_position
    v_joint_position, ok_joint_position := read_joint_position(data, 1, &rec.positions[2])
    if !ok_joint_position do return rec, false
    rec.joint_position = v_joint_position
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 4
    if at0 < 0 || at0 > size - 4 do return 0, false
    b_eef_9d := transmute(u32)rec.eef_9d
    out[at0 + 0] = u8((u64(b_eef_9d) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(b_eef_9d) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(b_eef_9d) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(b_eef_9d) >> uint(24)) & 0xff)
    at1 := rec.positions[1] if rec.wire_len != 0 else 36
    if at1 < 0 || at1 > size - 4 do return 0, false
    b_gripper_position := transmute(u32)rec.gripper_position
    out[at1 + 0] = u8((u64(b_gripper_position) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(b_gripper_position) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(b_gripper_position) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(b_gripper_position) >> uint(24)) & 0xff)
    at2 := rec.positions[2] if rec.wire_len != 0 else 44
    if at2 < 0 || at2 > size - 4 do return 0, false
    b_joint_position := transmute(u32)rec.joint_position
    out[at2 + 0] = u8((u64(b_joint_position) >> uint(0)) & 0xff)
    out[at2 + 1] = u8((u64(b_joint_position) >> uint(8)) & 0xff)
    out[at2 + 2] = u8((u64(b_joint_position) >> uint(16)) & 0xff)
    out[at2 + 3] = u8((u64(b_joint_position) >> uint(24)) & 0xff)
    return size, true
}

driver_encode_command :: proc(sequence: u64, payload: []u8, out: []u8) -> (int, bool) {
    if len(out) < 8 || len(payload) > len(out) - 8 do return 0, false
    for i := 0; i < 8; i += 1 do out[i] = u8((sequence >> uint(8 * i)) & 0xff)
    for i := 0; i < len(payload); i += 1 do out[8 + i] = payload[i]
    return 8 + len(payload), true
}

driver_decode_feedback :: proc(frame: []u8) -> (u64, []u8, bool) {
    if len(frame) < 8 do return 0, frame[:0], false
    seq: u64 = 0
    for i := 0; i < 8; i += 1 do seq |= u64(frame[i]) << uint(8 * i)
    return seq, frame[8:], true
}

RobotClient :: struct {
    memory_index: u32,
    capability: u64,
}

client_init :: proc(memory_index: u32 = 0, capability: u64 = 0) -> RobotClient {
    return RobotClient{ memory_index = memory_index, capability = capability }
}

client_version :: proc(c: RobotClient) -> u32 {
    return host_version()
}

client_profile :: proc(c: RobotClient) -> u32 {
    return host_profile()
}

client_encode_wire :: proc(c: RobotClient, type_id: u32, big_endian: bool, src: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&src[0])) if len(src) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    sel := u64(type_id) | (BIG_ENDIAN_CDR_FLAG if big_endian else u64(0))
    if c.memory_index != 0 do return 0, 22
    st := host_encode(sel, c.memory_index, sp, u64(len(src)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_decode_wire :: proc(c: RobotClient, type_id: u32, rmw_buffer: bool, src: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&src[0])) if len(src) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    sel := u64(type_id) | (RMW_BUFFER_FLAG if rmw_buffer else u64(0))
    if c.memory_index != 0 do return 0, 22
    st := host_decode(sel, c.memory_index, sp, u64(len(src)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_feedback_submit :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    if c.memory_index != 0 do return 0, 22
    st := host_feedback_submit(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_feedback_take :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    if c.memory_index != 0 do return 0, 22
    st := host_feedback_take(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_command_submit :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    if c.memory_index != 0 do return 0, 22
    st := host_command_submit(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_command_result :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {
    dummy := [1]u8{0}
    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))
    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))
    written: u64 = 0
    if c.memory_index != 0 do return 0, 22
    st := host_command_result(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))
    return int(written), st
}

client_submit_command_seq :: proc(c: RobotClient, seq: u64, payload: []u8, dst: []u8) -> (int, u32) {
    env: [520]u8
    n, ok := driver_encode_command(seq, payload, env[:])
    if !ok do return 0, 22
    return client_command_submit(c, env[:n], dst)
}

client_submit_feedback_seq :: proc(c: RobotClient, seq: u64, payload: []u8, dst: []u8) -> (int, u32) {
    env: [520]u8
    n, ok := driver_encode_command(seq, payload, env[:])
    if !ok do return 0, 22
    return client_feedback_submit(c, env[:n], dst)
}

client_encode_observation_wire :: proc(c: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) -> (int, u32) {
    raw: [68]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 16
DOMAIN_CONTROL_HZ :: 100
GROOT_POLICY_IDLE :: i32(0)
GROOT_POLICY_WARMUP :: i32(1)
GROOT_POLICY_INFER :: i32(2)
GROOT_EMBODIMENT_GR1 :: i32(1)
GROOT_EMBODIMENT_FRANKA :: i32(2)
GROOT_DIFFUSION_STEPS_4 :: i32(4)
GROOT_CHUNK_READY :: i32(1)
GROOT_SAFETY_CLAMP_ON :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

GrootPolicyConfigCmd_MAGIC :: i32(1464997121)
GrootPolicyConfigCmd :: struct {
    policy_mode_code: i32,
    embodiment_id: i32,
    denoising_steps: i32,
    action_horizon: i32,
    safety_clamp_bit: i32,
}
groot_policy_config_cmd_sample :: proc() -> GrootPolicyConfigCmd {
    return GrootPolicyConfigCmd{ policy_mode_code = 2, embodiment_id = 1, denoising_steps = 4, action_horizon = 16, safety_clamp_bit = 1 }
}
groot_policy_config_cmd_validate :: proc(r: GrootPolicyConfigCmd) -> bool {
    if r.policy_mode_code < 0 || r.policy_mode_code > 3 do return false
    if r.embodiment_id < 1 || r.embodiment_id > 16 do return false
    if r.denoising_steps < 1 || r.denoising_steps > 16 do return false
    if r.action_horizon < 1 || r.action_horizon > 32 do return false
    if r.safety_clamp_bit < 0 || r.safety_clamp_bit > 1 do return false
    return true
}
groot_policy_config_cmd_encode :: proc(r: GrootPolicyConfigCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !groot_policy_config_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, GrootPolicyConfigCmd_MAGIC)
    wros_write_i32_le(out, 4, r.policy_mode_code)
    wros_write_i32_le(out, 8, r.embodiment_id)
    wros_write_i32_le(out, 12, r.denoising_steps)
    wros_write_i32_le(out, 16, r.action_horizon)
    wros_write_i32_le(out, 20, r.safety_clamp_bit)
    return 24, true
}
groot_policy_config_cmd_decode :: proc(data: []u8) -> (GrootPolicyConfigCmd, bool) {
    r: GrootPolicyConfigCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != GrootPolicyConfigCmd_MAGIC do return r, false
    r.policy_mode_code = wros_read_i32_le(data, 4)
    r.embodiment_id = wros_read_i32_le(data, 8)
    r.denoising_steps = wros_read_i32_le(data, 12)
    r.action_horizon = wros_read_i32_le(data, 16)
    r.safety_clamp_bit = wros_read_i32_le(data, 20)
    return r, groot_policy_config_cmd_validate(r)
}

GrootActionChunkCmd_MAGIC :: i32(1464997122)
GrootActionChunkCmd :: struct {
    horizon_step_idx: i32,
    dof_channel_idx: i32,
    delta_q_mrad: i32,
    eef_vel_mm_s: i32,
    confidence_permille: i32,
}
groot_action_chunk_cmd_sample :: proc() -> GrootActionChunkCmd {
    return GrootActionChunkCmd{ horizon_step_idx = 0, dof_channel_idx = 2, delta_q_mrad = 85, eef_vel_mm_s = 220, confidence_permille = 940 }
}
groot_action_chunk_cmd_validate :: proc(r: GrootActionChunkCmd) -> bool {
    if r.horizon_step_idx < 0 || r.horizon_step_idx > 15 do return false
    if r.dof_channel_idx < 0 || r.dof_channel_idx > 15 do return false
    if r.delta_q_mrad < -500 || r.delta_q_mrad > 500 do return false
    if r.eef_vel_mm_s < -800 || r.eef_vel_mm_s > 800 do return false
    if r.confidence_permille < 100 || r.confidence_permille > 1000 do return false
    return true
}
groot_action_chunk_cmd_encode :: proc(r: GrootActionChunkCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !groot_action_chunk_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, GrootActionChunkCmd_MAGIC)
    wros_write_i32_le(out, 4, r.horizon_step_idx)
    wros_write_i32_le(out, 8, r.dof_channel_idx)
    wros_write_i32_le(out, 12, r.delta_q_mrad)
    wros_write_i32_le(out, 16, r.eef_vel_mm_s)
    wros_write_i32_le(out, 20, r.confidence_permille)
    return 24, true
}
groot_action_chunk_cmd_decode :: proc(data: []u8) -> (GrootActionChunkCmd, bool) {
    r: GrootActionChunkCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != GrootActionChunkCmd_MAGIC do return r, false
    r.horizon_step_idx = wros_read_i32_le(data, 4)
    r.dof_channel_idx = wros_read_i32_le(data, 8)
    r.delta_q_mrad = wros_read_i32_le(data, 12)
    r.eef_vel_mm_s = wros_read_i32_le(data, 16)
    r.confidence_permille = wros_read_i32_le(data, 20)
    return r, groot_action_chunk_cmd_validate(r)
}

GrootObservationTokenCmd_MAGIC :: i32(1464997123)
GrootObservationTokenCmd :: struct {
    camera_rig_mask: i32,
    img_width_px: i32,
    img_height_px: i32,
    proprio_dim: i32,
    prompt_hash_id: i32,
}
groot_observation_token_cmd_sample :: proc() -> GrootObservationTokenCmd {
    return GrootObservationTokenCmd{ camera_rig_mask = 3, img_width_px = 224, img_height_px = 224, proprio_dim = 17, prompt_hash_id = 4201 }
}
groot_observation_token_cmd_validate :: proc(r: GrootObservationTokenCmd) -> bool {
    if r.camera_rig_mask < 1 || r.camera_rig_mask > 15 do return false
    if r.img_width_px < 64 || r.img_width_px > 1280 do return false
    if r.img_height_px < 64 || r.img_height_px > 720 do return false
    if r.proprio_dim < 7 || r.proprio_dim > 64 do return false
    if r.prompt_hash_id < 1 || r.prompt_hash_id > 999999 do return false
    return true
}
groot_observation_token_cmd_encode :: proc(r: GrootObservationTokenCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !groot_observation_token_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, GrootObservationTokenCmd_MAGIC)
    wros_write_i32_le(out, 4, r.camera_rig_mask)
    wros_write_i32_le(out, 8, r.img_width_px)
    wros_write_i32_le(out, 12, r.img_height_px)
    wros_write_i32_le(out, 16, r.proprio_dim)
    wros_write_i32_le(out, 20, r.prompt_hash_id)
    return 24, true
}
groot_observation_token_cmd_decode :: proc(data: []u8) -> (GrootObservationTokenCmd, bool) {
    r: GrootObservationTokenCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != GrootObservationTokenCmd_MAGIC do return r, false
    r.camera_rig_mask = wros_read_i32_le(data, 4)
    r.img_width_px = wros_read_i32_le(data, 8)
    r.img_height_px = wros_read_i32_le(data, 12)
    r.proprio_dim = wros_read_i32_le(data, 16)
    r.prompt_hash_id = wros_read_i32_le(data, 20)
    return r, groot_observation_token_cmd_validate(r)
}

GrootInferenceTelemetry_MAGIC :: i32(1464997124)
GrootInferenceTelemetry :: struct {
    policy_state_code: i32,
    infer_latency_us: i32,
    active_horizon_len: i32,
    proprio_q_mrad: i32,
    clamp_triggered_bit: i32,
}
groot_inference_telemetry_sample :: proc() -> GrootInferenceTelemetry {
    return GrootInferenceTelemetry{ policy_state_code = 2, infer_latency_us = 14500, active_horizon_len = 16, proprio_q_mrad = 410, clamp_triggered_bit = 0 }
}
groot_inference_telemetry_validate :: proc(r: GrootInferenceTelemetry) -> bool {
    if r.policy_state_code < 0 || r.policy_state_code > 3 do return false
    if r.infer_latency_us < 100 || r.infer_latency_us > 100000 do return false
    if r.active_horizon_len < 1 || r.active_horizon_len > 32 do return false
    if r.proprio_q_mrad < -3142 || r.proprio_q_mrad > 3142 do return false
    if r.clamp_triggered_bit < 0 || r.clamp_triggered_bit > 1 do return false
    return true
}
groot_inference_telemetry_encode :: proc(r: GrootInferenceTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !groot_inference_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, GrootInferenceTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.policy_state_code)
    wros_write_i32_le(out, 8, r.infer_latency_us)
    wros_write_i32_le(out, 12, r.active_horizon_len)
    wros_write_i32_le(out, 16, r.proprio_q_mrad)
    wros_write_i32_le(out, 20, r.clamp_triggered_bit)
    return 24, true
}
groot_inference_telemetry_decode :: proc(data: []u8) -> (GrootInferenceTelemetry, bool) {
    r: GrootInferenceTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != GrootInferenceTelemetry_MAGIC do return r, false
    r.policy_state_code = wros_read_i32_le(data, 4)
    r.infer_latency_us = wros_read_i32_le(data, 8)
    r.active_horizon_len = wros_read_i32_le(data, 12)
    r.proprio_q_mrad = wros_read_i32_le(data, 16)
    r.clamp_triggered_bit = wros_read_i32_le(data, 20)
    return r, groot_inference_telemetry_validate(r)
}

GrootPolicyLifecycleClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
groot_policy_lifecycle_client_init :: proc(client: RobotClient) -> GrootPolicyLifecycleClient {
    return GrootPolicyLifecycleClient{ client = client, next_seq = 1 }
}
groot_policy_lifecycle_client_load_and_warmup_policy :: proc(s: ^GrootPolicyLifecycleClient, cmd: GrootPolicyConfigCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := groot_policy_config_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

GrootActionChunkClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
groot_action_chunk_client_init :: proc(client: RobotClient) -> GrootActionChunkClient {
    return GrootActionChunkClient{ client = client, next_seq = 1 }
}
groot_action_chunk_client_validate_and_dispatch_action_chunk :: proc(s: ^GrootActionChunkClient, cmd: GrootActionChunkCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := groot_action_chunk_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

GrootObservationTokenClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
groot_observation_token_client_init :: proc(client: RobotClient) -> GrootObservationTokenClient {
    return GrootObservationTokenClient{ client = client, next_seq = 1 }
}
groot_observation_token_client_encode_multi_modal_observation :: proc(s: ^GrootObservationTokenClient, cmd: GrootObservationTokenCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := groot_observation_token_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

GrootInferenceTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
groot_inference_telemetry_client_init :: proc(client: RobotClient) -> GrootInferenceTelemetryClient {
    return GrootInferenceTelemetryClient{ client = client, next_seq = 1 }
}
groot_inference_telemetry_client_monitor_policy_latency :: proc(s: ^GrootInferenceTelemetryClient, cmd: GrootInferenceTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := groot_inference_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",gr00t.model.policy,gr00t.eval.service,DROID,"
    }
    return ""
}
NATIVE_METHOD_CHUNK_COUNT :: 1
NATIVE_GROUP_CHUNK_COUNT :: 1
has_native_method :: proc(name: string) -> bool { return chunk_contains(NATIVE_METHOD_CHUNK_COUNT, native_method_chunk, name) }
has_native_group :: proc(name: string) -> bool { return chunk_contains(NATIVE_GROUP_CHUNK_COUNT, native_group_chunk, name) }
MUJOCO_SUBMIT_BYTES :: 288
MUJOCO_RESULT_BYTES :: 40
MUJOCO_STATUS_OUT_OF_RANGE :: u64(13)
MUJOCO_MODEL :: "scene.xml"
MUJOCO_JOINT :: "left_hip_pitch_joint"
MUJOCO_ACTUATOR :: "left_hip_pitch_joint"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 36
MUJOCO_NV :: 35
MUJOCO_NU :: 29
MUJOCO_DIRECT_STEPS :: 128

wros_write_u64_le :: proc(b: []u8, off: int, v: u64) {
    for i := 0; i < 8; i += 1 { b[off + i] = u8((v >> uint(8 * i)) & 0xff) }
}
wros_read_u64_le :: proc(b: []u8, off: int) -> u64 {
    r: u64 = 0
    for i := 0; i < 8; i += 1 { r |= (u64(b[off + i]) << uint(8 * i)) }
    return r
}
mujoco_admit_target_mrad :: proc(angle_mrad: i32) -> bool {
    return angle_mrad >= -1000 && angle_mrad <= 1000
}
mujoco_compute_pd_milli :: proc(target_mrad, qpos_mrad, qvel_mrad_s: i32) -> i32 {
    diff := i64(target_mrad) - i64(qpos_mrad)
    num := i64(2000) * diff - i64(100) * i64(qvel_mrad_s)
    q := num / i64(1000)
    if q > 1000 do return 1000
    if q < -1000 do return -1000
    return i32(q)
}
mujoco_encode_driver_submit :: proc(seq, deadline_ns: u64, angle_mrad: i32, out: []u8) -> (int, bool) {
    if len(out) < 288 || !mujoco_admit_target_mrad(angle_mrad) do return 0, false
    tmpl := [288]u8{
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
        0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
        0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
        0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
        0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
        0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
        0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
        0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
        0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    }
    for i := 0; i < 288; i += 1 { out[i] = tmpl[i] }
    wros_write_u64_le(out, 0, seq)
    wros_write_u64_le(out, 8, deadline_ns)
    wros_write_u64_le(out, 32, seq)
    abits := transmute(u64)(f64(angle_mrad) / 1000.0)
    wros_write_u64_le(out, 256, abits)
    wros_write_u64_le(out, 280, deadline_ns)
    return 288, true
}
MujocoDriverResult :: struct {
    remote_status: u64,
    body_len: u64,
    echoed_seq: u64,
}
mujoco_decode_driver_result :: proc(frame: []u8) -> (MujocoDriverResult, bool) {
    var_res: MujocoDriverResult
    if len(frame) < 24 do return var_res, false
    var_res.remote_status = wros_read_u64_le(frame, 0)
    var_res.body_len = wros_read_u64_le(frame, 8)
    var_res.echoed_seq = wros_read_u64_le(frame, 16)
    return var_res, true
}
