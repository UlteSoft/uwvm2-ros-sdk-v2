package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.yaskawa.v1"
DEFAULT_VERSION :: u32(512)
DEFAULT_PROFILE_ID :: u32(2733954916)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 1
OFFICIAL_RECORD_COUNT :: 19
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 3
ROUTE_SAMPLE_COUNT :: 3
FEEDBACK_ROUTE_COUNT :: 1
COMMAND_ROUTE_COUNT :: 2
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_MOTOROS2_0_2_0 :: u32(2733954916)
WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO :: u32(1)
CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY :: i32(0)
CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED :: i32(1)
CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM :: i32(2)
CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD :: i32(4)
CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS :: i32(0)
CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY :: i32(1)
CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE :: i32(1027)
CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK :: i32(0)
CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP :: i32(8)
CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF :: i32(16)
CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA :: i32(2)
CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME :: i32(1028)
CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY :: i32(1)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",motoros2_interfaces/ErrorInfo,motoros2_interfaces/msg/ErrorInfo,motoros2_interfaces/msg/MotionReady,motoros2_interfaces/msg/QueueResultEnum,motoros2_interfaces/srv/StartTrajMode_Request,motoros2_interfaces/srv/StartTrajMode_Response,motoros2_interfaces/srv/StopTrajMode_Request,motoros2_interfaces/srv/StopTrajMode_Response,motoros2_interfaces/srv/ReadSingleIO_Request,motoros2_interfaces/srv/ReadSingleIO_Response,motoros2_interfaces/srv/WriteSingleIO_Request,motoros2_interfaces/srv/WriteSingleIO_Response,motoros2_interfaces/srv/ResetError_Request,motoros2_interfaces/srv/ResetError_Response,motoros2_interfaces/msg/LogItem,motoros2_interfaces/srv/StartPointQueueMode_Request,motoros2_interfaces/srv/StartPointQueueMode_Response,motoros2_interfaces/srv/SelectTool_Request,motoros2_interfaces/srv/SelectTool_Response,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/yaskawa/read,/yaskawa/publish,/yaskawa/call,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/yaskawa/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/yaskawa/publish,/yaskawa/call,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.yaskawa.v1"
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
    positions: [4]int,
    wire_len: int,
    number: u32,
    sub_code: i32,
    datetime_sec: i32,
    datetime_nanosec: u32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        number = 1027,
        sub_code = -2,
        datetime_sec = -1,
        datetime_nanosec = 1000,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_number, ok_number := read_number(data, &rec.positions[0])
    if !ok_number do return rec, false
    rec.number = v_number
    v_sub_code, ok_sub_code := read_sub_code(data, &rec.positions[1])
    if !ok_sub_code do return rec, false
    rec.sub_code = v_sub_code
    v_datetime_sec, ok_datetime_sec := read_datetime_sec(data, &rec.positions[2])
    if !ok_datetime_sec do return rec, false
    rec.datetime_sec = v_datetime_sec
    v_datetime_nanosec, ok_datetime_nanosec := read_datetime_nanosec(data, &rec.positions[3])
    if !ok_datetime_nanosec do return rec, false
    rec.datetime_nanosec = v_datetime_nanosec
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 4
    if at0 < 0 || at0 > size - 4 do return 0, false
    out[at0 + 0] = u8((u64(rec.number) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(rec.number) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(rec.number) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(rec.number) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at0+k], out[at0+3-k] = out[at0+3-k], out[at0+k]
        }
    }
    at1 := rec.positions[1] if rec.wire_len != 0 else 20
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.sub_code) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.sub_code) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.sub_code) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.sub_code) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at1+k], out[at1+3-k] = out[at1+3-k], out[at1+k]
        }
    }
    at2 := rec.positions[2] if rec.wire_len != 0 else 24
    if at2 < 0 || at2 > size - 4 do return 0, false
    out[at2 + 0] = u8((u64(rec.datetime_sec) >> uint(0)) & 0xff)
    out[at2 + 1] = u8((u64(rec.datetime_sec) >> uint(8)) & 0xff)
    out[at2 + 2] = u8((u64(rec.datetime_sec) >> uint(16)) & 0xff)
    out[at2 + 3] = u8((u64(rec.datetime_sec) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at2+k], out[at2+3-k] = out[at2+3-k], out[at2+k]
        }
    }
    at3 := rec.positions[3] if rec.wire_len != 0 else 28
    if at3 < 0 || at3 > size - 4 do return 0, false
    out[at3 + 0] = u8((u64(rec.datetime_nanosec) >> uint(0)) & 0xff)
    out[at3 + 1] = u8((u64(rec.datetime_nanosec) >> uint(8)) & 0xff)
    out[at3 + 2] = u8((u64(rec.datetime_nanosec) >> uint(16)) & 0xff)
    out[at3 + 3] = u8((u64(rec.datetime_nanosec) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at3+k], out[at3+3-k] = out[at3+3-k], out[at3+k]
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

DOMAIN_DOF :: 6
DOMAIN_CONTROL_HZ :: 250
MOTOROS2_READY_CODE :: i32(0)
MOTOROS2_SERVOS_ON :: i32(1)
MOTOROS2_TRAJ_ACTIVE :: i32(1)
MOTOROS2_TRAJ_ABORT :: i32(2)
MOTOROS2_ERR_NOT_READY :: i32(1027)
MOTOROS2_IO_INPUT :: i32(0)
MOTOROS2_IO_OUTPUT :: i32(1)
MOTOROS2_GROUP_R1 :: i32(0)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

MotoRos2TrajModeCmd_MAGIC :: i32(1465000961)
MotoRos2TrajModeCmd :: struct {
    traj_mode_op: i32,
    servo_enable_bit: i32,
    motion_group_idx: i32,
    clear_alarm_bit: i32,
    watchdog_ms: i32,
}
moto_ros2_traj_mode_cmd_sample :: proc() -> MotoRos2TrajModeCmd {
    return MotoRos2TrajModeCmd{ traj_mode_op = 1, servo_enable_bit = 1, motion_group_idx = 0, clear_alarm_bit = 1, watchdog_ms = 100 }
}
moto_ros2_traj_mode_cmd_validate :: proc(r: MotoRos2TrajModeCmd) -> bool {
    if r.traj_mode_op < 0 || r.traj_mode_op > 3 do return false
    if r.servo_enable_bit < 0 || r.servo_enable_bit > 1 do return false
    if r.motion_group_idx < 0 || r.motion_group_idx > 3 do return false
    if r.clear_alarm_bit < 0 || r.clear_alarm_bit > 1 do return false
    if r.watchdog_ms < 10 || r.watchdog_ms > 5000 do return false
    return true
}
moto_ros2_traj_mode_cmd_encode :: proc(r: MotoRos2TrajModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !moto_ros2_traj_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, MotoRos2TrajModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.traj_mode_op)
    wros_write_i32_le(out, 8, r.servo_enable_bit)
    wros_write_i32_le(out, 12, r.motion_group_idx)
    wros_write_i32_le(out, 16, r.clear_alarm_bit)
    wros_write_i32_le(out, 20, r.watchdog_ms)
    return 24, true
}
moto_ros2_traj_mode_cmd_decode :: proc(data: []u8) -> (MotoRos2TrajModeCmd, bool) {
    r: MotoRos2TrajModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != MotoRos2TrajModeCmd_MAGIC do return r, false
    r.traj_mode_op = wros_read_i32_le(data, 4)
    r.servo_enable_bit = wros_read_i32_le(data, 8)
    r.motion_group_idx = wros_read_i32_le(data, 12)
    r.clear_alarm_bit = wros_read_i32_le(data, 16)
    r.watchdog_ms = wros_read_i32_le(data, 20)
    return r, moto_ros2_traj_mode_cmd_validate(r)
}

MotoRos2JointTrajPtCmd_MAGIC :: i32(1465000962)
MotoRos2JointTrajPtCmd :: struct {
    group_idx: i32,
    joint_idx: i32,
    pos_mrad: i32,
    vel_mrad_s: i32,
    time_from_start_ms: i32,
}
moto_ros2_joint_traj_pt_cmd_sample :: proc() -> MotoRos2JointTrajPtCmd {
    return MotoRos2JointTrajPtCmd{ group_idx = 0, joint_idx = 2, pos_mrad = 523, vel_mrad_s = 800, time_from_start_ms = 40 }
}
moto_ros2_joint_traj_pt_cmd_validate :: proc(r: MotoRos2JointTrajPtCmd) -> bool {
    if r.group_idx < 0 || r.group_idx > 3 do return false
    if r.joint_idx < 0 || r.joint_idx > 5 do return false
    if r.pos_mrad < -3142 || r.pos_mrad > 3142 do return false
    if r.vel_mrad_s < -4000 || r.vel_mrad_s > 4000 do return false
    if r.time_from_start_ms < 4 || r.time_from_start_ms > 30000 do return false
    return true
}
moto_ros2_joint_traj_pt_cmd_encode :: proc(r: MotoRos2JointTrajPtCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !moto_ros2_joint_traj_pt_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, MotoRos2JointTrajPtCmd_MAGIC)
    wros_write_i32_le(out, 4, r.group_idx)
    wros_write_i32_le(out, 8, r.joint_idx)
    wros_write_i32_le(out, 12, r.pos_mrad)
    wros_write_i32_le(out, 16, r.vel_mrad_s)
    wros_write_i32_le(out, 20, r.time_from_start_ms)
    return 24, true
}
moto_ros2_joint_traj_pt_cmd_decode :: proc(data: []u8) -> (MotoRos2JointTrajPtCmd, bool) {
    r: MotoRos2JointTrajPtCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != MotoRos2JointTrajPtCmd_MAGIC do return r, false
    r.group_idx = wros_read_i32_le(data, 4)
    r.joint_idx = wros_read_i32_le(data, 8)
    r.pos_mrad = wros_read_i32_le(data, 12)
    r.vel_mrad_s = wros_read_i32_le(data, 16)
    r.time_from_start_ms = wros_read_i32_le(data, 20)
    return r, moto_ros2_joint_traj_pt_cmd_validate(r)
}

MotoRos2SingleIoCmd_MAGIC :: i32(1465000963)
MotoRos2SingleIoCmd :: struct {
    io_write_bit: i32,
    io_address: i32,
    io_byte_val: i32,
    group_io_width: i32,
    register_val: i32,
}
moto_ros2_single_io_cmd_sample :: proc() -> MotoRos2SingleIoCmd {
    return MotoRos2SingleIoCmd{ io_write_bit = 1, io_address = 1001, io_byte_val = 1, group_io_width = 8, register_val = 42 }
}
moto_ros2_single_io_cmd_validate :: proc(r: MotoRos2SingleIoCmd) -> bool {
    if r.io_write_bit < 0 || r.io_write_bit > 1 do return false
    if r.io_address < 1 || r.io_address > 4096 do return false
    if r.io_byte_val < 0 || r.io_byte_val > 255 do return false
    if r.group_io_width < 1 || r.group_io_width > 16 do return false
    if r.register_val < 0 || r.register_val > 65535 do return false
    return true
}
moto_ros2_single_io_cmd_encode :: proc(r: MotoRos2SingleIoCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !moto_ros2_single_io_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, MotoRos2SingleIoCmd_MAGIC)
    wros_write_i32_le(out, 4, r.io_write_bit)
    wros_write_i32_le(out, 8, r.io_address)
    wros_write_i32_le(out, 12, r.io_byte_val)
    wros_write_i32_le(out, 16, r.group_io_width)
    wros_write_i32_le(out, 20, r.register_val)
    return 24, true
}
moto_ros2_single_io_cmd_decode :: proc(data: []u8) -> (MotoRos2SingleIoCmd, bool) {
    r: MotoRos2SingleIoCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != MotoRos2SingleIoCmd_MAGIC do return r, false
    r.io_write_bit = wros_read_i32_le(data, 4)
    r.io_address = wros_read_i32_le(data, 8)
    r.io_byte_val = wros_read_i32_le(data, 12)
    r.group_io_width = wros_read_i32_le(data, 16)
    r.register_val = wros_read_i32_le(data, 20)
    return r, moto_ros2_single_io_cmd_validate(r)
}

MotoRos2ControllerTelemetry_MAGIC :: i32(1465000964)
MotoRos2ControllerTelemetry :: struct {
    motion_ready_bit: i32,
    error_code: i32,
    servos_on_bit: i32,
    meas_q_mrad: i32,
    teach_pendant_mode: i32,
}
moto_ros2_controller_telemetry_sample :: proc() -> MotoRos2ControllerTelemetry {
    return MotoRos2ControllerTelemetry{ motion_ready_bit = 1, error_code = 1027, servos_on_bit = 1, meas_q_mrad = 522, teach_pendant_mode = 2 }
}
moto_ros2_controller_telemetry_validate :: proc(r: MotoRos2ControllerTelemetry) -> bool {
    if r.motion_ready_bit < 0 || r.motion_ready_bit > 1 do return false
    if r.error_code < 0 || r.error_code > 9999 do return false
    if r.servos_on_bit < 0 || r.servos_on_bit > 1 do return false
    if r.meas_q_mrad < -3142 || r.meas_q_mrad > 3142 do return false
    if r.teach_pendant_mode < 0 || r.teach_pendant_mode > 2 do return false
    return true
}
moto_ros2_controller_telemetry_encode :: proc(r: MotoRos2ControllerTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !moto_ros2_controller_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, MotoRos2ControllerTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.motion_ready_bit)
    wros_write_i32_le(out, 8, r.error_code)
    wros_write_i32_le(out, 12, r.servos_on_bit)
    wros_write_i32_le(out, 16, r.meas_q_mrad)
    wros_write_i32_le(out, 20, r.teach_pendant_mode)
    return 24, true
}
moto_ros2_controller_telemetry_decode :: proc(data: []u8) -> (MotoRos2ControllerTelemetry, bool) {
    r: MotoRos2ControllerTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != MotoRos2ControllerTelemetry_MAGIC do return r, false
    r.motion_ready_bit = wros_read_i32_le(data, 4)
    r.error_code = wros_read_i32_le(data, 8)
    r.servos_on_bit = wros_read_i32_le(data, 12)
    r.meas_q_mrad = wros_read_i32_le(data, 16)
    r.teach_pendant_mode = wros_read_i32_le(data, 20)
    return r, moto_ros2_controller_telemetry_validate(r)
}

MotoRos2ServoModeClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
moto_ros2_servo_mode_client_init :: proc(client: RobotClient) -> MotoRos2ServoModeClient {
    return MotoRos2ServoModeClient{ client = client, next_seq = 1 }
}
moto_ros2_servo_mode_client_start_trajectory_mode :: proc(s: ^MotoRos2ServoModeClient, cmd: MotoRos2TrajModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := moto_ros2_traj_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

MotoRos2TrajQueueClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
moto_ros2_traj_queue_client_init :: proc(client: RobotClient) -> MotoRos2TrajQueueClient {
    return MotoRos2TrajQueueClient{ client = client, next_seq = 1 }
}
moto_ros2_traj_queue_client_send_joint_trajectory_point :: proc(s: ^MotoRos2TrajQueueClient, cmd: MotoRos2JointTrajPtCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := moto_ros2_joint_traj_pt_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

MotoRos2IoRegisterClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
moto_ros2_io_register_client_init :: proc(client: RobotClient) -> MotoRos2IoRegisterClient {
    return MotoRos2IoRegisterClient{ client = client, next_seq = 1 }
}
moto_ros2_io_register_client_write_single_io_address :: proc(s: ^MotoRos2IoRegisterClient, cmd: MotoRos2SingleIoCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := moto_ros2_single_io_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

MotoRos2StatusTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
moto_ros2_status_telemetry_client_init :: proc(client: RobotClient) -> MotoRos2StatusTelemetryClient {
    return MotoRos2StatusTelemetryClient{ client = client, next_seq = 1 }
}
moto_ros2_status_telemetry_client_decode_error_info_and_status :: proc(s: ^MotoRos2StatusTelemetryClient, cmd: MotoRos2ControllerTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := moto_ros2_controller_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",MotoRos2::Init,MotoRos2::StartTrajMode,MotoRos2::StopTrajMode,MotoRos2::ResetError,MotoRos2::StartPointQueueMode,MotoRos2::QueueTrajPoint,MotoRos2::ReadSingleIO,MotoRos2::WriteSingleIO,MotoRos2::ReadGroupIO,MotoRos2::WriteGroupIO,MotoRos2::ReadMRegister,MotoRos2::WriteMRegister,MotoRos2::GetMotionReady,MotoRos2::GetErrorInfo,MotoRos2::SelectTool,MotoRos2::StopPointQueueMode,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",motoros2_interfaces,motoros2_client_interface,"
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
MUJOCO_MODEL :: "urdf/sia10d.urdf"
MUJOCO_JOINT :: "joint_s"
MUJOCO_ACTUATOR :: ""
MUJOCO_ACTUATION :: "urdf-joint-effort"
MUJOCO_NQ :: 7
MUJOCO_NV :: 7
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
