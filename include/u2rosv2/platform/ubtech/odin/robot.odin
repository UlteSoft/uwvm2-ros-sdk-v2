package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.ubtech.v1"
DEFAULT_VERSION :: u32(65536)
DEFAULT_PROFILE_ID :: u32(4288009472)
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

PROFILE_TK_SDK_1_0_0 :: u32(4288009472)
WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE :: u32(1)
CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND :: i32(0)
CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK :: i32(1)
CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH :: i32(2)
CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT :: i32(0)
CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT :: i32(1)
CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION :: i32(1)
CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON :: i32(1)
CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED :: i32(1)
CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP :: i32(3)
CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY :: i32(2)
CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE :: i32(3)
CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF :: i32(0)
CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE :: i32(0)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",grab_demo_msgs/GraspCandidate,grab_demo_msgs/msg/GraspCandidate,walker_msgs/msg/JointState,walker_msgs/msg/JointCommand,walker_msgs/msg/WalkCommand,walker_msgs/msg/HandStatus,walker_msgs/msg/PowerState,walker_msgs/srv/TaskCall_Request,walker_msgs/srv/TaskCall_Response,walker_msgs/srv/GetGaitState_Request,walker_msgs/srv/GetGaitState_Response,walker_msgs/msg/BimanualPose,walker_msgs/msg/ImuFeedback,walker_msgs/srv/SetControlMode_Request,walker_msgs/srv/SetControlMode_Response,walker_msgs/msg/WalkStatus,walker_msgs/msg/DualArmTrajectory,walker_msgs/msg/GripperStatus,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ubtech/read,/ubtech/call,/ubtech/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ubtech/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ubtech/call,/ubtech/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.ubtech.v1"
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
    wire: [2048]u8,
    positions: [2]int,
    wire_len: int,
    confidence: f32,
    pose_pose_position_z: f64,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        confidence = 0.75,
        pose_pose_position_z = 0.125,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_confidence, ok_confidence := read_confidence(data, &rec.positions[0])
    if !ok_confidence do return rec, false
    rec.confidence = v_confidence
    v_pose_pose_position_z, ok_pose_pose_position_z := read_pose_pose_position_z(data, &rec.positions[1])
    if !ok_pose_pose_position_z do return rec, false
    rec.pose_pose_position_z = v_pose_pose_position_z
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 112
    if at0 < 0 || at0 > size - 4 do return 0, false
    b_confidence := transmute(u32)rec.confidence
    out[at0 + 0] = u8((u64(b_confidence) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(b_confidence) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(b_confidence) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(b_confidence) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at0+k], out[at0+3-k] = out[at0+3-k], out[at0+k]
        }
    }
    at1 := rec.positions[1] if rec.wire_len != 0 else 60
    if at1 < 0 || at1 > size - 8 do return 0, false
    b_pose_pose_position_z := transmute(u64)rec.pose_pose_position_z
    out[at1 + 0] = u8((b_pose_pose_position_z >> uint(0)) & 0xff)
    out[at1 + 1] = u8((b_pose_pose_position_z >> uint(8)) & 0xff)
    out[at1 + 2] = u8((b_pose_pose_position_z >> uint(16)) & 0xff)
    out[at1 + 3] = u8((b_pose_pose_position_z >> uint(24)) & 0xff)
    out[at1 + 4] = u8((b_pose_pose_position_z >> uint(32)) & 0xff)
    out[at1 + 5] = u8((b_pose_pose_position_z >> uint(40)) & 0xff)
    out[at1 + 6] = u8((b_pose_pose_position_z >> uint(48)) & 0xff)
    out[at1 + 7] = u8((b_pose_pose_position_z >> uint(56)) & 0xff)
    if out[1] == 0 {
        for k in 0..<4 {
            out[at1+k], out[at1+7-k] = out[at1+7-k], out[at1+k]
        }
    }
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
    raw: [2048]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 32
DOMAIN_CONTROL_HZ :: 500
WALKER_GAIT_STAND :: i32(0)
WALKER_GAIT_WALK :: i32(1)
WALKER_GAIT_CROUCH :: i32(2)
WALKER_LIMB_UPPER :: i32(1)
WALKER_LIMB_LOWER :: i32(2)
WALKER_HAND_LEFT :: i32(0)
WALKER_HAND_RIGHT :: i32(1)
WALKER_SERVO_ENABLED :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

WalkerGaitModeCmd_MAGIC :: i32(1464999681)
WalkerGaitModeCmd :: struct {
    gait_mode_code: i32,
    servo_power_bit: i32,
    walk_step_hz_x10: i32,
    step_length_mm: i32,
    watchdog_ms: i32,
}
walker_gait_mode_cmd_sample :: proc() -> WalkerGaitModeCmd {
    return WalkerGaitModeCmd{ gait_mode_code = 1, servo_power_bit = 1, walk_step_hz_x10 = 15, step_length_mm = 220, watchdog_ms = 100 }
}
walker_gait_mode_cmd_validate :: proc(r: WalkerGaitModeCmd) -> bool {
    if r.gait_mode_code < 0 || r.gait_mode_code > 5 do return false
    if r.servo_power_bit < 0 || r.servo_power_bit > 1 do return false
    if r.walk_step_hz_x10 < 5 || r.walk_step_hz_x10 > 30 do return false
    if r.step_length_mm < 0 || r.step_length_mm > 450 do return false
    if r.watchdog_ms < 10 || r.watchdog_ms > 5000 do return false
    return true
}
walker_gait_mode_cmd_encode :: proc(r: WalkerGaitModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !walker_gait_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, WalkerGaitModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.gait_mode_code)
    wros_write_i32_le(out, 8, r.servo_power_bit)
    wros_write_i32_le(out, 12, r.walk_step_hz_x10)
    wros_write_i32_le(out, 16, r.step_length_mm)
    wros_write_i32_le(out, 20, r.watchdog_ms)
    return 24, true
}
walker_gait_mode_cmd_decode :: proc(data: []u8) -> (WalkerGaitModeCmd, bool) {
    r: WalkerGaitModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != WalkerGaitModeCmd_MAGIC do return r, false
    r.gait_mode_code = wros_read_i32_le(data, 4)
    r.servo_power_bit = wros_read_i32_le(data, 8)
    r.walk_step_hz_x10 = wros_read_i32_le(data, 12)
    r.step_length_mm = wros_read_i32_le(data, 16)
    r.watchdog_ms = wros_read_i32_le(data, 20)
    return r, walker_gait_mode_cmd_validate(r)
}

WalkerLimbJointCmd_MAGIC :: i32(1464999682)
WalkerLimbJointCmd :: struct {
    limb_group_code: i32,
    joint_index: i32,
    pos_q_mrad: i32,
    vel_dq_mrad_s: i32,
    stiffness_permille: i32,
}
walker_limb_joint_cmd_sample :: proc() -> WalkerLimbJointCmd {
    return WalkerLimbJointCmd{ limb_group_code = 1, joint_index = 6, pos_q_mrad = 480, vel_dq_mrad_s = 950, stiffness_permille = 750 }
}
walker_limb_joint_cmd_validate :: proc(r: WalkerLimbJointCmd) -> bool {
    if r.limb_group_code < 1 || r.limb_group_code > 2 do return false
    if r.joint_index < 0 || r.joint_index > 31 do return false
    if r.pos_q_mrad < -3142 || r.pos_q_mrad > 3142 do return false
    if r.vel_dq_mrad_s < -6000 || r.vel_dq_mrad_s > 6000 do return false
    if r.stiffness_permille < 0 || r.stiffness_permille > 1000 do return false
    return true
}
walker_limb_joint_cmd_encode :: proc(r: WalkerLimbJointCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !walker_limb_joint_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, WalkerLimbJointCmd_MAGIC)
    wros_write_i32_le(out, 4, r.limb_group_code)
    wros_write_i32_le(out, 8, r.joint_index)
    wros_write_i32_le(out, 12, r.pos_q_mrad)
    wros_write_i32_le(out, 16, r.vel_dq_mrad_s)
    wros_write_i32_le(out, 20, r.stiffness_permille)
    return 24, true
}
walker_limb_joint_cmd_decode :: proc(data: []u8) -> (WalkerLimbJointCmd, bool) {
    r: WalkerLimbJointCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != WalkerLimbJointCmd_MAGIC do return r, false
    r.limb_group_code = wros_read_i32_le(data, 4)
    r.joint_index = wros_read_i32_le(data, 8)
    r.pos_q_mrad = wros_read_i32_le(data, 12)
    r.vel_dq_mrad_s = wros_read_i32_le(data, 16)
    r.stiffness_permille = wros_read_i32_le(data, 20)
    return r, walker_limb_joint_cmd_validate(r)
}

WalkerHandGraspCmd_MAGIC :: i32(1464999683)
WalkerHandGraspCmd :: struct {
    hand_side_code: i32,
    candidate_score_permille: i32,
    grasp_width_um: i32,
    grasp_force_mn: i32,
    object_class_id: i32,
}
walker_hand_grasp_cmd_sample :: proc() -> WalkerHandGraspCmd {
    return WalkerHandGraspCmd{ hand_side_code = 1, candidate_score_permille = 880, grasp_width_um = 48000, grasp_force_mn = 12000, object_class_id = 12 }
}
walker_hand_grasp_cmd_validate :: proc(r: WalkerHandGraspCmd) -> bool {
    if r.hand_side_code < 0 || r.hand_side_code > 1 do return false
    if r.candidate_score_permille < 0 || r.candidate_score_permille > 1000 do return false
    if r.grasp_width_um < 0 || r.grasp_width_um > 95000 do return false
    if r.grasp_force_mn < 500 || r.grasp_force_mn > 30000 do return false
    if r.object_class_id < 0 || r.object_class_id > 10000 do return false
    return true
}
walker_hand_grasp_cmd_encode :: proc(r: WalkerHandGraspCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !walker_hand_grasp_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, WalkerHandGraspCmd_MAGIC)
    wros_write_i32_le(out, 4, r.hand_side_code)
    wros_write_i32_le(out, 8, r.candidate_score_permille)
    wros_write_i32_le(out, 12, r.grasp_width_um)
    wros_write_i32_le(out, 16, r.grasp_force_mn)
    wros_write_i32_le(out, 20, r.object_class_id)
    return 24, true
}
walker_hand_grasp_cmd_decode :: proc(data: []u8) -> (WalkerHandGraspCmd, bool) {
    r: WalkerHandGraspCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != WalkerHandGraspCmd_MAGIC do return r, false
    r.hand_side_code = wros_read_i32_le(data, 4)
    r.candidate_score_permille = wros_read_i32_le(data, 8)
    r.grasp_width_um = wros_read_i32_le(data, 12)
    r.grasp_force_mn = wros_read_i32_le(data, 16)
    r.object_class_id = wros_read_i32_le(data, 20)
    return r, walker_hand_grasp_cmd_validate(r)
}

WalkerHumanoidTelemetry_MAGIC :: i32(1464999684)
WalkerHumanoidTelemetry :: struct {
    gait_mode_code: i32,
    batt_soc_pct: i32,
    joint_q_mrad: i32,
    servo_temp_mc: i32,
    grasp_contact_bit: i32,
}
walker_humanoid_telemetry_sample :: proc() -> WalkerHumanoidTelemetry {
    return WalkerHumanoidTelemetry{ gait_mode_code = 1, batt_soc_pct = 84, joint_q_mrad = 479, servo_temp_mc = 39500, grasp_contact_bit = 1 }
}
walker_humanoid_telemetry_validate :: proc(r: WalkerHumanoidTelemetry) -> bool {
    if r.gait_mode_code < 0 || r.gait_mode_code > 5 do return false
    if r.batt_soc_pct < 0 || r.batt_soc_pct > 100 do return false
    if r.joint_q_mrad < -3142 || r.joint_q_mrad > 3142 do return false
    if r.servo_temp_mc < 0 || r.servo_temp_mc > 90000 do return false
    if r.grasp_contact_bit < 0 || r.grasp_contact_bit > 1 do return false
    return true
}
walker_humanoid_telemetry_encode :: proc(r: WalkerHumanoidTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !walker_humanoid_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, WalkerHumanoidTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.gait_mode_code)
    wros_write_i32_le(out, 8, r.batt_soc_pct)
    wros_write_i32_le(out, 12, r.joint_q_mrad)
    wros_write_i32_le(out, 16, r.servo_temp_mc)
    wros_write_i32_le(out, 20, r.grasp_contact_bit)
    return 24, true
}
walker_humanoid_telemetry_decode :: proc(data: []u8) -> (WalkerHumanoidTelemetry, bool) {
    r: WalkerHumanoidTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != WalkerHumanoidTelemetry_MAGIC do return r, false
    r.gait_mode_code = wros_read_i32_le(data, 4)
    r.batt_soc_pct = wros_read_i32_le(data, 8)
    r.joint_q_mrad = wros_read_i32_le(data, 12)
    r.servo_temp_mc = wros_read_i32_le(data, 16)
    r.grasp_contact_bit = wros_read_i32_le(data, 20)
    return r, walker_humanoid_telemetry_validate(r)
}

WalkerGaitLifecycleClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
walker_gait_lifecycle_client_init :: proc(client: RobotClient) -> WalkerGaitLifecycleClient {
    return WalkerGaitLifecycleClient{ client = client, next_seq = 1 }
}
walker_gait_lifecycle_client_switch_walker_gait_mode :: proc(s: ^WalkerGaitLifecycleClient, cmd: WalkerGaitModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := walker_gait_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

WalkerLimbMotionClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
walker_limb_motion_client_init :: proc(client: RobotClient) -> WalkerLimbMotionClient {
    return WalkerLimbMotionClient{ client = client, next_seq = 1 }
}
walker_limb_motion_client_publish_limb_joint_target :: proc(s: ^WalkerLimbMotionClient, cmd: WalkerLimbJointCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := walker_limb_joint_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

WalkerHandGraspClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
walker_hand_grasp_client_init :: proc(client: RobotClient) -> WalkerHandGraspClient {
    return WalkerHandGraspClient{ client = client, next_seq = 1 }
}
walker_hand_grasp_client_execute_grasp_candidate :: proc(s: ^WalkerHandGraspClient, cmd: WalkerHandGraspCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := walker_hand_grasp_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

WalkerHumanoidTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
walker_humanoid_telemetry_client_init :: proc(client: RobotClient) -> WalkerHumanoidTelemetryClient {
    return WalkerHumanoidTelemetryClient{ client = client, next_seq = 1 }
}
walker_humanoid_telemetry_client_decode_walker_telemetry :: proc(s: ^WalkerHumanoidTelemetryClient, cmd: WalkerHumanoidTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := walker_humanoid_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",WalkerSdk::Connect,WalkerSdk::EnableServos,WalkerSdk::SwitchGaitMode,WalkerSdk::SendWalkVelocity,WalkerSdk::SendUpperLimbCmd,WalkerSdk::SendLowerLimbCmd,WalkerSdk::ExecuteGraspCandidate,WalkerSdk::OpenHand,WalkerSdk::CloseHand,WalkerSdk::GetJointState,WalkerSdk::GetImuFeedback,WalkerSdk::GetPowerState,WalkerSdk::Disconnect,WalkerSdk::GetGaitState,WalkerSdk::StopWalk,WalkerSdk::ResetEmergency,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",grab_demo_msgs,walker_msgs,tk_sdk,"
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
MUJOCO_MODEL :: "mjcf/tienkung.xml"
MUJOCO_JOINT :: "hip_roll_l_joint"
MUJOCO_ACTUATOR :: "hip_roll_l_joint1"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 27
MUJOCO_NV :: 26
MUJOCO_NU :: 20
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
