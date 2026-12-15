package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.realman.v1"
DEFAULT_VERSION :: u32(131584)
DEFAULT_PROFILE_ID :: u32(1788676199)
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

PROFILE_RM_ROS2_2_2_0 :: u32(1788676199)
WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE :: u32(1)
CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65 :: i32(6)
CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75 :: i32(7)
CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT :: i32(100)
CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE :: i32(350)
CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN :: i32(1)
CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP :: i32(2)
CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2 :: i32(2)
CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT :: i32(1)
CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT :: i32(20)
CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED :: i32(500)
CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5 :: i32(5)
CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10 :: i32(10)
CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP :: i32(0)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",rm_ros_interfaces/Jointerrorcode,rm_ros_interfaces/msg/Jointerrorcode,rm_ros_interfaces/msg/Movej,rm_ros_interfaces/msg/Movel,rm_ros_interfaces/msg/Movec,rm_ros_interfaces/msg/Jointpos,rm_ros_interfaces/msg/Gripperpick,rm_ros_interfaces/msg/Gripperset,rm_ros_interfaces/msg/Handposture,rm_ros_interfaces/msg/Sixforce,rm_ros_interfaces/msg/Armcurrentstate,rm_ros_interfaces/msg/Setrealtimepush,rm_ros_interfaces/msg/Stop,rm_ros_interfaces/msg/Jointspeed,rm_ros_interfaces/msg/Cartepos,rm_ros_interfaces/msg/Liftstate,rm_ros_interfaces/srv/Getarmstate_Request,rm_ros_interfaces/srv/Getarmstate_Response,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/realman/read,/realman/call,/realman/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/realman/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/realman/call,/realman/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.realman.v1"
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
    joint_error: u16,
    dof: u8,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        joint_error = 258,
        dof = 2,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_joint_error, ok_joint_error := read_joint_error(data, 1, &rec.positions[0])
    if !ok_joint_error do return rec, false
    rec.joint_error = v_joint_error
    v_dof, ok_dof := read_dof(data, &rec.positions[1])
    if !ok_dof do return rec, false
    rec.dof = v_dof
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 10
    if at0 < 0 || at0 > size - 2 do return 0, false
    out[at0 + 0] = u8((u64(rec.joint_error) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(rec.joint_error) >> uint(8)) & 0xff)
    if out[1] == 0 {
        for k in 0..<1 {
            out[at0+k], out[at0+1-k] = out[at0+1-k], out[at0+k]
        }
    }
    at1 := rec.positions[1] if rec.wire_len != 0 else 12
    if at1 < 0 || at1 > size - 1 do return 0, false
    out[at1] = u8(rec.dof)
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

DOMAIN_DOF :: 7
DOMAIN_CONTROL_HZ :: 500
REALMAN_ARM_DISABLED :: i32(0)
REALMAN_ARM_ENABLED :: i32(1)
REALMAN_MOVE_JOINT :: i32(1)
REALMAN_MOVE_CANFD :: i32(2)
REALMAN_GRIPPER_RELEASE :: i32(0)
REALMAN_GRIPPER_PICK :: i32(1)
REALMAN_COLLISION_STAGE_2 :: i32(2)
REALMAN_ERR_NONE :: i32(0)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

RealmanArmEnableCmd_MAGIC :: i32(1464998145)
RealmanArmEnableCmd :: struct {
    arm_enable_bit: i32,
    clear_err_bit: i32,
    collision_stage: i32,
    work_frame_idx: i32,
    tool_frame_idx: i32,
}
realman_arm_enable_cmd_sample :: proc() -> RealmanArmEnableCmd {
    return RealmanArmEnableCmd{ arm_enable_bit = 1, clear_err_bit = 1, collision_stage = 3, work_frame_idx = 0, tool_frame_idx = 1 }
}
realman_arm_enable_cmd_validate :: proc(r: RealmanArmEnableCmd) -> bool {
    if r.arm_enable_bit < 0 || r.arm_enable_bit > 1 do return false
    if r.clear_err_bit < 0 || r.clear_err_bit > 1 do return false
    if r.collision_stage < 0 || r.collision_stage > 8 do return false
    if r.work_frame_idx < 0 || r.work_frame_idx > 10 do return false
    if r.tool_frame_idx < 0 || r.tool_frame_idx > 10 do return false
    return true
}
realman_arm_enable_cmd_encode :: proc(r: RealmanArmEnableCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !realman_arm_enable_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, RealmanArmEnableCmd_MAGIC)
    wros_write_i32_le(out, 4, r.arm_enable_bit)
    wros_write_i32_le(out, 8, r.clear_err_bit)
    wros_write_i32_le(out, 12, r.collision_stage)
    wros_write_i32_le(out, 16, r.work_frame_idx)
    wros_write_i32_le(out, 20, r.tool_frame_idx)
    return 24, true
}
realman_arm_enable_cmd_decode :: proc(data: []u8) -> (RealmanArmEnableCmd, bool) {
    r: RealmanArmEnableCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != RealmanArmEnableCmd_MAGIC do return r, false
    r.arm_enable_bit = wros_read_i32_le(data, 4)
    r.clear_err_bit = wros_read_i32_le(data, 8)
    r.collision_stage = wros_read_i32_le(data, 12)
    r.work_frame_idx = wros_read_i32_le(data, 16)
    r.tool_frame_idx = wros_read_i32_le(data, 20)
    return r, realman_arm_enable_cmd_validate(r)
}

RealmanMoveJServoCmd_MAGIC :: i32(1464998146)
RealmanMoveJServoCmd :: struct {
    cmd_kind_code: i32,
    joint_idx: i32,
    angle_mdeg: i32,
    speed_pct: i32,
    follow_flag_bit: i32,
}
realman_move_j_servo_cmd_sample :: proc() -> RealmanMoveJServoCmd {
    return RealmanMoveJServoCmd{ cmd_kind_code = 2, joint_idx = 2, angle_mdeg = 45000, speed_pct = 40, follow_flag_bit = 1 }
}
realman_move_j_servo_cmd_validate :: proc(r: RealmanMoveJServoCmd) -> bool {
    if r.cmd_kind_code < 1 || r.cmd_kind_code > 3 do return false
    if r.joint_idx < 0 || r.joint_idx > 6 do return false
    if r.angle_mdeg < -360000 || r.angle_mdeg > 360000 do return false
    if r.speed_pct < 1 || r.speed_pct > 100 do return false
    if r.follow_flag_bit < 0 || r.follow_flag_bit > 1 do return false
    return true
}
realman_move_j_servo_cmd_encode :: proc(r: RealmanMoveJServoCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !realman_move_j_servo_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, RealmanMoveJServoCmd_MAGIC)
    wros_write_i32_le(out, 4, r.cmd_kind_code)
    wros_write_i32_le(out, 8, r.joint_idx)
    wros_write_i32_le(out, 12, r.angle_mdeg)
    wros_write_i32_le(out, 16, r.speed_pct)
    wros_write_i32_le(out, 20, r.follow_flag_bit)
    return 24, true
}
realman_move_j_servo_cmd_decode :: proc(data: []u8) -> (RealmanMoveJServoCmd, bool) {
    r: RealmanMoveJServoCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != RealmanMoveJServoCmd_MAGIC do return r, false
    r.cmd_kind_code = wros_read_i32_le(data, 4)
    r.joint_idx = wros_read_i32_le(data, 8)
    r.angle_mdeg = wros_read_i32_le(data, 12)
    r.speed_pct = wros_read_i32_le(data, 16)
    r.follow_flag_bit = wros_read_i32_le(data, 20)
    return r, realman_move_j_servo_cmd_validate(r)
}

RealmanForceGripperCmd_MAGIC :: i32(1464998147)
RealmanForceGripperCmd :: struct {
    effector_op_code: i32,
    gripper_speed_u16: i32,
    gripper_force_u16: i32,
    force_zero_bit: i32,
    hand_posture_idx: i32,
}
realman_force_gripper_cmd_sample :: proc() -> RealmanForceGripperCmd {
    return RealmanForceGripperCmd{ effector_op_code = 1, gripper_speed_u16 = 500, gripper_force_u16 = 350, force_zero_bit = 1, hand_posture_idx = 2 }
}
realman_force_gripper_cmd_validate :: proc(r: RealmanForceGripperCmd) -> bool {
    if r.effector_op_code < 0 || r.effector_op_code > 3 do return false
    if r.gripper_speed_u16 < 1 || r.gripper_speed_u16 > 1000 do return false
    if r.gripper_force_u16 < 50 || r.gripper_force_u16 > 1000 do return false
    if r.force_zero_bit < 0 || r.force_zero_bit > 1 do return false
    if r.hand_posture_idx < 0 || r.hand_posture_idx > 40 do return false
    return true
}
realman_force_gripper_cmd_encode :: proc(r: RealmanForceGripperCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !realman_force_gripper_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, RealmanForceGripperCmd_MAGIC)
    wros_write_i32_le(out, 4, r.effector_op_code)
    wros_write_i32_le(out, 8, r.gripper_speed_u16)
    wros_write_i32_le(out, 12, r.gripper_force_u16)
    wros_write_i32_le(out, 16, r.force_zero_bit)
    wros_write_i32_le(out, 20, r.hand_posture_idx)
    return 24, true
}
realman_force_gripper_cmd_decode :: proc(data: []u8) -> (RealmanForceGripperCmd, bool) {
    r: RealmanForceGripperCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != RealmanForceGripperCmd_MAGIC do return r, false
    r.effector_op_code = wros_read_i32_le(data, 4)
    r.gripper_speed_u16 = wros_read_i32_le(data, 8)
    r.gripper_force_u16 = wros_read_i32_le(data, 12)
    r.force_zero_bit = wros_read_i32_le(data, 16)
    r.hand_posture_idx = wros_read_i32_le(data, 20)
    return r, realman_force_gripper_cmd_validate(r)
}

RealmanArmTelemetry_MAGIC :: i32(1464998148)
RealmanArmTelemetry :: struct {
    arm_err_code: i32,
    joint_err_mask: i32,
    meas_angle_mdeg: i32,
    joint_current_ma: i32,
    force_fz_mn: i32,
}
realman_arm_telemetry_sample :: proc() -> RealmanArmTelemetry {
    return RealmanArmTelemetry{ arm_err_code = 0, joint_err_mask = 0, meas_angle_mdeg = 44990, joint_current_ma = 1600, force_fz_mn = 2400 }
}
realman_arm_telemetry_validate :: proc(r: RealmanArmTelemetry) -> bool {
    if r.arm_err_code < 0 || r.arm_err_code > 65535 do return false
    if r.joint_err_mask < 0 || r.joint_err_mask > 255 do return false
    if r.meas_angle_mdeg < -360000 || r.meas_angle_mdeg > 360000 do return false
    if r.joint_current_ma < -20000 || r.joint_current_ma > 20000 do return false
    if r.force_fz_mn < -200000 || r.force_fz_mn > 200000 do return false
    return true
}
realman_arm_telemetry_encode :: proc(r: RealmanArmTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !realman_arm_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, RealmanArmTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.arm_err_code)
    wros_write_i32_le(out, 8, r.joint_err_mask)
    wros_write_i32_le(out, 12, r.meas_angle_mdeg)
    wros_write_i32_le(out, 16, r.joint_current_ma)
    wros_write_i32_le(out, 20, r.force_fz_mn)
    return 24, true
}
realman_arm_telemetry_decode :: proc(data: []u8) -> (RealmanArmTelemetry, bool) {
    r: RealmanArmTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != RealmanArmTelemetry_MAGIC do return r, false
    r.arm_err_code = wros_read_i32_le(data, 4)
    r.joint_err_mask = wros_read_i32_le(data, 8)
    r.meas_angle_mdeg = wros_read_i32_le(data, 12)
    r.joint_current_ma = wros_read_i32_le(data, 16)
    r.force_fz_mn = wros_read_i32_le(data, 20)
    return r, realman_arm_telemetry_validate(r)
}

RealmanArmStateClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
realman_arm_state_client_init :: proc(client: RobotClient) -> RealmanArmStateClient {
    return RealmanArmStateClient{ client = client, next_seq = 1 }
}
realman_arm_state_client_set_arm_power_and_collision :: proc(s: ^RealmanArmStateClient, cmd: RealmanArmEnableCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := realman_arm_enable_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

RealmanCanfdMoveClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
realman_canfd_move_client_init :: proc(client: RobotClient) -> RealmanCanfdMoveClient {
    return RealmanCanfdMoveClient{ client = client, next_seq = 1 }
}
realman_canfd_move_client_send_movej_canfd :: proc(s: ^RealmanCanfdMoveClient, cmd: RealmanMoveJServoCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := realman_move_j_servo_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

RealmanForceGripperClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
realman_force_gripper_client_init :: proc(client: RobotClient) -> RealmanForceGripperClient {
    return RealmanForceGripperClient{ client = client, next_seq = 1 }
}
realman_force_gripper_client_pick_gripper_and_zero_force :: proc(s: ^RealmanForceGripperClient, cmd: RealmanForceGripperCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := realman_force_gripper_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

RealmanRealtimeTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
realman_realtime_telemetry_client_init :: proc(client: RobotClient) -> RealmanRealtimeTelemetryClient {
    return RealmanRealtimeTelemetryClient{ client = client, next_seq = 1 }
}
realman_realtime_telemetry_client_decode_joint_error_and_state :: proc(s: ^RealmanRealtimeTelemetryClient, cmd: RealmanArmTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := realman_arm_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",rm_ros_interfaces,rm_driver,rm_control,"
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
MUJOCO_MODEL :: "urdf/rm_65.urdf"
MUJOCO_JOINT :: "joint1"
MUJOCO_ACTUATOR :: ""
MUJOCO_ACTUATION :: "urdf-joint-effort"
MUJOCO_NQ :: 6
MUJOCO_NV :: 6
MUJOCO_NU :: 0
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
