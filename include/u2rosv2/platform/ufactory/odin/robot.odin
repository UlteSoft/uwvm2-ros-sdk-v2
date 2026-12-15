package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.ufactory.v1"
DEFAULT_VERSION :: u32(65536)
DEFAULT_PROFILE_ID :: u32(740312003)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 2
OFFICIAL_RECORD_COUNT :: 20
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 6
ROUTE_SAMPLE_COUNT :: 6
FEEDBACK_ROUTE_COUNT :: 2
COMMAND_ROUTE_COUNT :: 4
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_XARM_ROS2_2_0_0 :: u32(2924500240)
PROFILE_XARM_ROS_1_0_0 :: u32(740312003)
WIRE_TYPE_XARM_MSGS_IOSTATE :: u32(1)
CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ :: i32(0)
CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J :: i32(1)
CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J :: i32(2)
CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL :: i32(5)
CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT :: i32(1)
CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY :: i32(2)
CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP :: i32(4)
CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT :: i32(8)
CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE :: i32(3)
CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR :: i32(5)
CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR :: i32(4)
CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG :: i32(6)
CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT :: i32(16)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",xarm_msgs/IOState,xarm_msgs/msg/IOState,xarm_msgs/msg/RobotMsg,xarm_msgs/msg/CIOState,xarm_msgs/msg/MoveVelocity,xarm_msgs/srv/MoveJoint_Request,xarm_msgs/srv/MoveJoint_Response,xarm_msgs/srv/MoveCartesian_Request,xarm_msgs/srv/MoveCartesian_Response,xarm_msgs/srv/SetInt16_Request,xarm_msgs/srv/SetInt16_Response,xarm_msgs/srv/GripperMove_Request,xarm_msgs/srv/GripperMove_Response,xarm_msgs/srv/SetDigitalIO_Request,xarm_msgs/srv/SetDigitalIO_Response,xarm_msgs/msg/FtcSnapshot,xarm_msgs/srv/SetFloat32_Request,xarm_msgs/srv/SetFloat32_Response,xarm_msgs/srv/Call_Request,xarm_msgs/srv/Call_Response,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ufactory/read,/ufactory/read,/ufactory/call,/ufactory/publish,/ufactory/call,/ufactory/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ufactory/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ufactory/call,/ufactory/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.ufactory.v1"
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
    wire: [16]u8,
    positions: [4]int,
    wire_len: int,
    digital_1: i32,
    digital_2: i32,
    analog_1: f32,
    analog_2: f32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        digital_1 = 1,
        digital_2 = 0,
        analog_1 = 1.25,
        analog_2 = 3.5,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_digital_1, ok_digital_1 := read_digital_1(data, &rec.positions[0])
    if !ok_digital_1 do return rec, false
    rec.digital_1 = v_digital_1
    v_digital_2, ok_digital_2 := read_digital_2(data, &rec.positions[1])
    if !ok_digital_2 do return rec, false
    rec.digital_2 = v_digital_2
    v_analog_1, ok_analog_1 := read_analog_1(data, &rec.positions[2])
    if !ok_analog_1 do return rec, false
    rec.analog_1 = v_analog_1
    v_analog_2, ok_analog_2 := read_analog_2(data, &rec.positions[3])
    if !ok_analog_2 do return rec, false
    rec.analog_2 = v_analog_2
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 0
    if at0 < 0 || at0 > size - 4 do return 0, false
    out[at0 + 0] = u8((u64(rec.digital_1) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(rec.digital_1) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(rec.digital_1) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(rec.digital_1) >> uint(24)) & 0xff)
    at1 := rec.positions[1] if rec.wire_len != 0 else 4
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.digital_2) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.digital_2) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.digital_2) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.digital_2) >> uint(24)) & 0xff)
    at2 := rec.positions[2] if rec.wire_len != 0 else 8
    if at2 < 0 || at2 > size - 4 do return 0, false
    b_analog_1 := transmute(u32)rec.analog_1
    out[at2 + 0] = u8((u64(b_analog_1) >> uint(0)) & 0xff)
    out[at2 + 1] = u8((u64(b_analog_1) >> uint(8)) & 0xff)
    out[at2 + 2] = u8((u64(b_analog_1) >> uint(16)) & 0xff)
    out[at2 + 3] = u8((u64(b_analog_1) >> uint(24)) & 0xff)
    at3 := rec.positions[3] if rec.wire_len != 0 else 12
    if at3 < 0 || at3 > size - 4 do return 0, false
    b_analog_2 := transmute(u32)rec.analog_2
    out[at3 + 0] = u8((u64(b_analog_2) >> uint(0)) & 0xff)
    out[at3 + 1] = u8((u64(b_analog_2) >> uint(8)) & 0xff)
    out[at3 + 2] = u8((u64(b_analog_2) >> uint(16)) & 0xff)
    out[at3 + 3] = u8((u64(b_analog_2) >> uint(24)) & 0xff)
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
    raw: [16]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 7
DOMAIN_CONTROL_HZ :: 250
XARM_MODE_POS_TRAJ :: i32(0)
XARM_MODE_SERVO_J :: i32(1)
XARM_MODE_JOINT_TEACH :: i32(2)
XARM_MODE_CART_VEL :: i32(5)
XARM_STATE_SPORT :: i32(1)
XARM_STATE_READY :: i32(2)
XARM_STATE_STOP :: i32(4)
XARM_ERR_NONE :: i32(0)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

XArmAxisStateModeCmd_MAGIC :: i32(1464999937)
XArmAxisStateModeCmd :: struct {
    motion_enable_bit: i32,
    ctrl_mode_code: i32,
    robot_state_req: i32,
    clean_error_bit: i32,
    axis_dof_cnt: i32,
}
x_arm_axis_state_mode_cmd_sample :: proc() -> XArmAxisStateModeCmd {
    return XArmAxisStateModeCmd{ motion_enable_bit = 1, ctrl_mode_code = 1, robot_state_req = 0, clean_error_bit = 1, axis_dof_cnt = 7 }
}
x_arm_axis_state_mode_cmd_validate :: proc(r: XArmAxisStateModeCmd) -> bool {
    if r.motion_enable_bit < 0 || r.motion_enable_bit > 1 do return false
    if r.ctrl_mode_code < 0 || r.ctrl_mode_code > 7 do return false
    if r.robot_state_req < 0 || r.robot_state_req > 5 do return false
    if r.clean_error_bit < 0 || r.clean_error_bit > 1 do return false
    if r.axis_dof_cnt < 5 || r.axis_dof_cnt > 7 do return false
    return true
}
x_arm_axis_state_mode_cmd_encode :: proc(r: XArmAxisStateModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !x_arm_axis_state_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, XArmAxisStateModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.motion_enable_bit)
    wros_write_i32_le(out, 8, r.ctrl_mode_code)
    wros_write_i32_le(out, 12, r.robot_state_req)
    wros_write_i32_le(out, 16, r.clean_error_bit)
    wros_write_i32_le(out, 20, r.axis_dof_cnt)
    return 24, true
}
x_arm_axis_state_mode_cmd_decode :: proc(data: []u8) -> (XArmAxisStateModeCmd, bool) {
    r: XArmAxisStateModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != XArmAxisStateModeCmd_MAGIC do return r, false
    r.motion_enable_bit = wros_read_i32_le(data, 4)
    r.ctrl_mode_code = wros_read_i32_le(data, 8)
    r.robot_state_req = wros_read_i32_le(data, 12)
    r.clean_error_bit = wros_read_i32_le(data, 16)
    r.axis_dof_cnt = wros_read_i32_le(data, 20)
    return r, x_arm_axis_state_mode_cmd_validate(r)
}

XArmServoJointCmd_MAGIC :: i32(1464999938)
XArmServoJointCmd :: struct {
    servo_stream_bit: i32,
    axis_index: i32,
    angle_mdeg: i32,
    speed_mdeg_s: i32,
    acc_mdeg_s2: i32,
}
x_arm_servo_joint_cmd_sample :: proc() -> XArmServoJointCmd {
    return XArmServoJointCmd{ servo_stream_bit = 1, axis_index = 2, angle_mdeg = 45000, speed_mdeg_s = 30000, acc_mdeg_s2 = 60000 }
}
x_arm_servo_joint_cmd_validate :: proc(r: XArmServoJointCmd) -> bool {
    if r.servo_stream_bit < 0 || r.servo_stream_bit > 1 do return false
    if r.axis_index < 0 || r.axis_index > 6 do return false
    if r.angle_mdeg < -360000 || r.angle_mdeg > 360000 do return false
    if r.speed_mdeg_s < 100 || r.speed_mdeg_s > 180000 do return false
    if r.acc_mdeg_s2 < 100 || r.acc_mdeg_s2 > 500000 do return false
    return true
}
x_arm_servo_joint_cmd_encode :: proc(r: XArmServoJointCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !x_arm_servo_joint_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, XArmServoJointCmd_MAGIC)
    wros_write_i32_le(out, 4, r.servo_stream_bit)
    wros_write_i32_le(out, 8, r.axis_index)
    wros_write_i32_le(out, 12, r.angle_mdeg)
    wros_write_i32_le(out, 16, r.speed_mdeg_s)
    wros_write_i32_le(out, 20, r.acc_mdeg_s2)
    return 24, true
}
x_arm_servo_joint_cmd_decode :: proc(data: []u8) -> (XArmServoJointCmd, bool) {
    r: XArmServoJointCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != XArmServoJointCmd_MAGIC do return r, false
    r.servo_stream_bit = wros_read_i32_le(data, 4)
    r.axis_index = wros_read_i32_le(data, 8)
    r.angle_mdeg = wros_read_i32_le(data, 12)
    r.speed_mdeg_s = wros_read_i32_le(data, 16)
    r.acc_mdeg_s2 = wros_read_i32_le(data, 20)
    return r, x_arm_servo_joint_cmd_validate(r)
}

XArmGripperIoCmd_MAGIC :: i32(1464999939)
XArmGripperIoCmd :: struct {
    gripper_enable_bit: i32,
    gripper_pos_ticks: i32,
    gripper_speed_ticks: i32,
    tgpio_do_mask: i32,
    cgpio_do_mask: i32,
}
x_arm_gripper_io_cmd_sample :: proc() -> XArmGripperIoCmd {
    return XArmGripperIoCmd{ gripper_enable_bit = 1, gripper_pos_ticks = 450, gripper_speed_ticks = 1500, tgpio_do_mask = 1, cgpio_do_mask = 2 }
}
x_arm_gripper_io_cmd_validate :: proc(r: XArmGripperIoCmd) -> bool {
    if r.gripper_enable_bit < 0 || r.gripper_enable_bit > 1 do return false
    if r.gripper_pos_ticks < 0 || r.gripper_pos_ticks > 850 do return false
    if r.gripper_speed_ticks < 100 || r.gripper_speed_ticks > 5000 do return false
    if r.tgpio_do_mask < 0 || r.tgpio_do_mask > 3 do return false
    if r.cgpio_do_mask < 0 || r.cgpio_do_mask > 255 do return false
    return true
}
x_arm_gripper_io_cmd_encode :: proc(r: XArmGripperIoCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !x_arm_gripper_io_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, XArmGripperIoCmd_MAGIC)
    wros_write_i32_le(out, 4, r.gripper_enable_bit)
    wros_write_i32_le(out, 8, r.gripper_pos_ticks)
    wros_write_i32_le(out, 12, r.gripper_speed_ticks)
    wros_write_i32_le(out, 16, r.tgpio_do_mask)
    wros_write_i32_le(out, 20, r.cgpio_do_mask)
    return 24, true
}
x_arm_gripper_io_cmd_decode :: proc(data: []u8) -> (XArmGripperIoCmd, bool) {
    r: XArmGripperIoCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != XArmGripperIoCmd_MAGIC do return r, false
    r.gripper_enable_bit = wros_read_i32_le(data, 4)
    r.gripper_pos_ticks = wros_read_i32_le(data, 8)
    r.gripper_speed_ticks = wros_read_i32_le(data, 12)
    r.tgpio_do_mask = wros_read_i32_le(data, 16)
    r.cgpio_do_mask = wros_read_i32_le(data, 20)
    return r, x_arm_gripper_io_cmd_validate(r)
}

XArmRealtimeTelemetry_MAGIC :: i32(1464999940)
XArmRealtimeTelemetry :: struct {
    err_code: i32,
    warn_code: i32,
    digital_io_word: i32,
    meas_q_mdeg: i32,
    collision_sens: i32,
}
x_arm_realtime_telemetry_sample :: proc() -> XArmRealtimeTelemetry {
    return XArmRealtimeTelemetry{ err_code = 0, warn_code = 0, digital_io_word = 1, meas_q_mdeg = 44990, collision_sens = 3 }
}
x_arm_realtime_telemetry_validate :: proc(r: XArmRealtimeTelemetry) -> bool {
    if r.err_code < 0 || r.err_code > 255 do return false
    if r.warn_code < 0 || r.warn_code > 255 do return false
    if r.digital_io_word < 0 || r.digital_io_word > 65535 do return false
    if r.meas_q_mdeg < -360000 || r.meas_q_mdeg > 360000 do return false
    if r.collision_sens < 0 || r.collision_sens > 5 do return false
    return true
}
x_arm_realtime_telemetry_encode :: proc(r: XArmRealtimeTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !x_arm_realtime_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, XArmRealtimeTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.err_code)
    wros_write_i32_le(out, 8, r.warn_code)
    wros_write_i32_le(out, 12, r.digital_io_word)
    wros_write_i32_le(out, 16, r.meas_q_mdeg)
    wros_write_i32_le(out, 20, r.collision_sens)
    return 24, true
}
x_arm_realtime_telemetry_decode :: proc(data: []u8) -> (XArmRealtimeTelemetry, bool) {
    r: XArmRealtimeTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != XArmRealtimeTelemetry_MAGIC do return r, false
    r.err_code = wros_read_i32_le(data, 4)
    r.warn_code = wros_read_i32_le(data, 8)
    r.digital_io_word = wros_read_i32_le(data, 12)
    r.meas_q_mdeg = wros_read_i32_le(data, 16)
    r.collision_sens = wros_read_i32_le(data, 20)
    return r, x_arm_realtime_telemetry_validate(r)
}

XArmMotionStateClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
x_arm_motion_state_client_init :: proc(client: RobotClient) -> XArmMotionStateClient {
    return XArmMotionStateClient{ client = client, next_seq = 1 }
}
x_arm_motion_state_client_enable_and_configure_mode :: proc(s: ^XArmMotionStateClient, cmd: XArmAxisStateModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := x_arm_axis_state_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

XArmServoMotionClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
x_arm_servo_motion_client_init :: proc(client: RobotClient) -> XArmServoMotionClient {
    return XArmServoMotionClient{ client = client, next_seq = 1 }
}
x_arm_servo_motion_client_send_servo_joint_setpoint :: proc(s: ^XArmServoMotionClient, cmd: XArmServoJointCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := x_arm_servo_joint_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

XArmGripperCioClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
x_arm_gripper_cio_client_init :: proc(client: RobotClient) -> XArmGripperCioClient {
    return XArmGripperCioClient{ client = client, next_seq = 1 }
}
x_arm_gripper_cio_client_control_gripper_and_gpio :: proc(s: ^XArmGripperCioClient, cmd: XArmGripperIoCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := x_arm_gripper_io_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

XArmRealtimeTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
x_arm_realtime_telemetry_client_init :: proc(client: RobotClient) -> XArmRealtimeTelemetryClient {
    return XArmRealtimeTelemetryClient{ client = client, next_seq = 1 }
}
x_arm_realtime_telemetry_client_decode_io_and_error_state :: proc(s: ^XArmRealtimeTelemetryClient, cmd: XArmRealtimeTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := x_arm_realtime_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",XArmAPI::motion_enable,XArmAPI::set_mode,XArmAPI::set_state,XArmAPI::clean_error,XArmAPI::clean_warn,XArmAPI::set_servo_angle,XArmAPI::set_servo_angle_j,XArmAPI::set_position,XArmAPI::set_servo_cartesian,XArmAPI::set_gripper_enable,XArmAPI::set_gripper_position,XArmAPI::set_tgpio_digital,XArmAPI::set_cgpio_digital,XArmAPI::get_state,XArmAPI::get_err_warn_code,XArmAPI::emergency_stop,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",xarm_msgs,xarm_api,XArmAPI,"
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
MUJOCO_JOINT :: "joint1"
MUJOCO_ACTUATOR :: ""
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 6
MUJOCO_NV :: 6
MUJOCO_NU :: 6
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
