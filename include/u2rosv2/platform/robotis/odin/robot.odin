package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.robotis.v1"
DEFAULT_VERSION :: u32(66054)
DEFAULT_PROFILE_ID :: u32(169880558)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 2
OFFICIAL_RECORD_COUNT :: 18
OFFICIAL_CONSTANT_COUNT :: 16
ROUTE_COUNT :: 6
ROUTE_SAMPLE_COUNT :: 6
FEEDBACK_ROUTE_COUNT :: 2
COMMAND_ROUTE_COUNT :: 4
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_TURTLEBOT3_ROS2_2_2_6 :: u32(2017983292)
PROFILE_TURTLEBOT3_1_2_6 :: u32(169880558)
WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE :: u32(1)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD :: i32(1)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD :: i32(2)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF :: i32(1)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR :: i32(1)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION :: i32(1)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 :: i32(1)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 :: i32(2)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR :: i32(1)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR :: i32(2)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON :: i32(1)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF :: i32(2)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE :: i32(0)
CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE :: i32(1)
CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 :: i32(2)
CONST_DYNAMIXEL_SDK_COMM_SUCCESS :: i32(0)
CONST_DYNAMIXEL_SDK_COMM_TX_FAIL :: i32(-1001)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",turtlebot3_msgs/SensorState,turtlebot3_msgs/msg/SensorState,turtlebot3_msgs/msg/Sound,turtlebot3_msgs/msg/VersionInfo,turtlebot3_msgs/srv/Sound_Request,turtlebot3_msgs/srv/Sound_Response,dynamixel_sdk_custom_interfaces/msg/SetPosition,dynamixel_sdk_custom_interfaces/srv/GetPosition_Request,dynamixel_sdk_custom_interfaces/srv/GetPosition_Response,dynamixel_workbench_msgs/msg/DynamixelState,dynamixel_workbench_msgs/msg/DynamixelStateList,dynamixel_workbench_msgs/srv/DynamixelCommand_Request,dynamixel_workbench_msgs/srv/DynamixelCommand_Response,dynamixel_workbench_msgs/msg/XM,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response,turtlebot3_msgs/srv/TakePanorama_Request,turtlebot3_msgs/srv/TakePanorama_Response,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/robotis/read,/robotis/read,/robotis/call,/robotis/call,/robotis/publish,/robotis/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/robotis/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/robotis/call,/robotis/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.robotis.v1"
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
    bumper: u8,
    left_encoder: i32,
    right_encoder: i32,
    battery: f32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        bumper = 3,
        left_encoder = -105,
        right_encoder = 300,
        battery = 12.25,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_bumper, ok_bumper := read_bumper(data, &rec.positions[0])
    if !ok_bumper do return rec, false
    rec.bumper = v_bumper
    v_left_encoder, ok_left_encoder := read_left_encoder(data, &rec.positions[1])
    if !ok_left_encoder do return rec, false
    rec.left_encoder = v_left_encoder
    v_right_encoder, ok_right_encoder := read_right_encoder(data, &rec.positions[2])
    if !ok_right_encoder do return rec, false
    rec.right_encoder = v_right_encoder
    v_battery, ok_battery := read_battery(data, &rec.positions[3])
    if !ok_battery do return rec, false
    rec.battery = v_battery
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 21
    if at0 < 0 || at0 > size - 1 do return 0, false
    out[at0] = u8(rec.bumper)
    at1 := rec.positions[1] if rec.wire_len != 0 else 37
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.left_encoder) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.left_encoder) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.left_encoder) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.left_encoder) >> uint(24)) & 0xff)
    at2 := rec.positions[2] if rec.wire_len != 0 else 41
    if at2 < 0 || at2 > size - 4 do return 0, false
    out[at2 + 0] = u8((u64(rec.right_encoder) >> uint(0)) & 0xff)
    out[at2 + 1] = u8((u64(rec.right_encoder) >> uint(8)) & 0xff)
    out[at2 + 2] = u8((u64(rec.right_encoder) >> uint(16)) & 0xff)
    out[at2 + 3] = u8((u64(rec.right_encoder) >> uint(24)) & 0xff)
    at3 := rec.positions[3] if rec.wire_len != 0 else 45
    if at3 < 0 || at3 > size - 4 do return 0, false
    b_battery := transmute(u32)rec.battery
    out[at3 + 0] = u8((u64(b_battery) >> uint(0)) & 0xff)
    out[at3 + 1] = u8((u64(b_battery) >> uint(8)) & 0xff)
    out[at3 + 2] = u8((u64(b_battery) >> uint(16)) & 0xff)
    out[at3 + 3] = u8((u64(b_battery) >> uint(24)) & 0xff)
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
DXL_TORQUE_DISABLE :: i32(0)
DXL_TORQUE_ENABLE :: i32(1)
DXL_MODE_CURRENT :: i32(0)
DXL_MODE_VELOCITY :: i32(1)
DXL_MODE_POSITION :: i32(3)
DXL_MODE_EXT_POSITION :: i32(4)
TB3_BUMPER_NONE :: i32(0)
DXL_COMM_SUCCESS :: i32(0)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

DynamixelOperatingModeCmd_MAGIC :: i32(1464998401)
DynamixelOperatingModeCmd :: struct {
    dxl_motor_id: i32,
    operating_mode: i32,
    torque_enable_bit: i32,
    protocol_ver: i32,
    baudrate_code: i32,
}
dynamixel_operating_mode_cmd_sample :: proc() -> DynamixelOperatingModeCmd {
    return DynamixelOperatingModeCmd{ dxl_motor_id = 1, operating_mode = 3, torque_enable_bit = 1, protocol_ver = 2, baudrate_code = 3 }
}
dynamixel_operating_mode_cmd_validate :: proc(r: DynamixelOperatingModeCmd) -> bool {
    if r.dxl_motor_id < 1 || r.dxl_motor_id > 252 do return false
    if r.operating_mode < 0 || r.operating_mode > 16 do return false
    if r.torque_enable_bit < 0 || r.torque_enable_bit > 1 do return false
    if r.protocol_ver < 1 || r.protocol_ver > 2 do return false
    if r.baudrate_code < 0 || r.baudrate_code > 7 do return false
    return true
}
dynamixel_operating_mode_cmd_encode :: proc(r: DynamixelOperatingModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !dynamixel_operating_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, DynamixelOperatingModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.dxl_motor_id)
    wros_write_i32_le(out, 8, r.operating_mode)
    wros_write_i32_le(out, 12, r.torque_enable_bit)
    wros_write_i32_le(out, 16, r.protocol_ver)
    wros_write_i32_le(out, 20, r.baudrate_code)
    return 24, true
}
dynamixel_operating_mode_cmd_decode :: proc(data: []u8) -> (DynamixelOperatingModeCmd, bool) {
    r: DynamixelOperatingModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != DynamixelOperatingModeCmd_MAGIC do return r, false
    r.dxl_motor_id = wros_read_i32_le(data, 4)
    r.operating_mode = wros_read_i32_le(data, 8)
    r.torque_enable_bit = wros_read_i32_le(data, 12)
    r.protocol_ver = wros_read_i32_le(data, 16)
    r.baudrate_code = wros_read_i32_le(data, 20)
    return r, dynamixel_operating_mode_cmd_validate(r)
}

DynamixelSyncGoalCmd_MAGIC :: i32(1464998402)
DynamixelSyncGoalCmd :: struct {
    servo_count: i32,
    target_motor_id: i32,
    goal_tick_pos: i32,
    profile_vel_ticks: i32,
    goal_current_ma: i32,
}
dynamixel_sync_goal_cmd_sample :: proc() -> DynamixelSyncGoalCmd {
    return DynamixelSyncGoalCmd{ servo_count = 4, target_motor_id = 2, goal_tick_pos = 2048, profile_vel_ticks = 150, goal_current_ma = 600 }
}
dynamixel_sync_goal_cmd_validate :: proc(r: DynamixelSyncGoalCmd) -> bool {
    if r.servo_count < 1 || r.servo_count > 12 do return false
    if r.target_motor_id < 1 || r.target_motor_id > 252 do return false
    if r.goal_tick_pos < -1048575 || r.goal_tick_pos > 1048575 do return false
    if r.profile_vel_ticks < 0 || r.profile_vel_ticks > 32767 do return false
    if r.goal_current_ma < -5000 || r.goal_current_ma > 5000 do return false
    return true
}
dynamixel_sync_goal_cmd_encode :: proc(r: DynamixelSyncGoalCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !dynamixel_sync_goal_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, DynamixelSyncGoalCmd_MAGIC)
    wros_write_i32_le(out, 4, r.servo_count)
    wros_write_i32_le(out, 8, r.target_motor_id)
    wros_write_i32_le(out, 12, r.goal_tick_pos)
    wros_write_i32_le(out, 16, r.profile_vel_ticks)
    wros_write_i32_le(out, 20, r.goal_current_ma)
    return 24, true
}
dynamixel_sync_goal_cmd_decode :: proc(data: []u8) -> (DynamixelSyncGoalCmd, bool) {
    r: DynamixelSyncGoalCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != DynamixelSyncGoalCmd_MAGIC do return r, false
    r.servo_count = wros_read_i32_le(data, 4)
    r.target_motor_id = wros_read_i32_le(data, 8)
    r.goal_tick_pos = wros_read_i32_le(data, 12)
    r.profile_vel_ticks = wros_read_i32_le(data, 16)
    r.goal_current_ma = wros_read_i32_le(data, 20)
    return r, dynamixel_sync_goal_cmd_validate(r)
}

DynamixelRegisterIoCmd_MAGIC :: i32(1464998403)
DynamixelRegisterIoCmd :: struct {
    reg_addr: i32,
    reg_width_bytes: i32,
    reg_val: i32,
    tb3_sound_id: i32,
    led_status_bit: i32,
}
dynamixel_register_io_cmd_sample :: proc() -> DynamixelRegisterIoCmd {
    return DynamixelRegisterIoCmd{ reg_addr = 116, reg_width_bytes = 4, reg_val = 2048, tb3_sound_id = 1, led_status_bit = 1 }
}
dynamixel_register_io_cmd_validate :: proc(r: DynamixelRegisterIoCmd) -> bool {
    if r.reg_addr < 0 || r.reg_addr > 650 do return false
    if r.reg_width_bytes < 1 || r.reg_width_bytes > 4 do return false
    if r.reg_val < -1000000 || r.reg_val > 1000000 do return false
    if r.tb3_sound_id < 0 || r.tb3_sound_id > 6 do return false
    if r.led_status_bit < 0 || r.led_status_bit > 1 do return false
    return true
}
dynamixel_register_io_cmd_encode :: proc(r: DynamixelRegisterIoCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !dynamixel_register_io_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, DynamixelRegisterIoCmd_MAGIC)
    wros_write_i32_le(out, 4, r.reg_addr)
    wros_write_i32_le(out, 8, r.reg_width_bytes)
    wros_write_i32_le(out, 12, r.reg_val)
    wros_write_i32_le(out, 16, r.tb3_sound_id)
    wros_write_i32_le(out, 20, r.led_status_bit)
    return 24, true
}
dynamixel_register_io_cmd_decode :: proc(data: []u8) -> (DynamixelRegisterIoCmd, bool) {
    r: DynamixelRegisterIoCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != DynamixelRegisterIoCmd_MAGIC do return r, false
    r.reg_addr = wros_read_i32_le(data, 4)
    r.reg_width_bytes = wros_read_i32_le(data, 8)
    r.reg_val = wros_read_i32_le(data, 12)
    r.tb3_sound_id = wros_read_i32_le(data, 16)
    r.led_status_bit = wros_read_i32_le(data, 20)
    return r, dynamixel_register_io_cmd_validate(r)
}

DynamixelBusTelemetry_MAGIC :: i32(1464998404)
DynamixelBusTelemetry :: struct {
    bumper_state_mask: i32,
    batt_voltage_mv: i32,
    left_enc_ticks: i32,
    right_enc_ticks: i32,
    hw_err_status: i32,
}
dynamixel_bus_telemetry_sample :: proc() -> DynamixelBusTelemetry {
    return DynamixelBusTelemetry{ bumper_state_mask = 0, batt_voltage_mv = 11800, left_enc_ticks = 4096, right_enc_ticks = 4100, hw_err_status = 0 }
}
dynamixel_bus_telemetry_validate :: proc(r: DynamixelBusTelemetry) -> bool {
    if r.bumper_state_mask < 0 || r.bumper_state_mask > 15 do return false
    if r.batt_voltage_mv < 9500 || r.batt_voltage_mv > 13200 do return false
    if r.left_enc_ticks < -10000000 || r.left_enc_ticks > 10000000 do return false
    if r.right_enc_ticks < -10000000 || r.right_enc_ticks > 10000000 do return false
    if r.hw_err_status < 0 || r.hw_err_status > 255 do return false
    return true
}
dynamixel_bus_telemetry_encode :: proc(r: DynamixelBusTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !dynamixel_bus_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, DynamixelBusTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.bumper_state_mask)
    wros_write_i32_le(out, 8, r.batt_voltage_mv)
    wros_write_i32_le(out, 12, r.left_enc_ticks)
    wros_write_i32_le(out, 16, r.right_enc_ticks)
    wros_write_i32_le(out, 20, r.hw_err_status)
    return 24, true
}
dynamixel_bus_telemetry_decode :: proc(data: []u8) -> (DynamixelBusTelemetry, bool) {
    r: DynamixelBusTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != DynamixelBusTelemetry_MAGIC do return r, false
    r.bumper_state_mask = wros_read_i32_le(data, 4)
    r.batt_voltage_mv = wros_read_i32_le(data, 8)
    r.left_enc_ticks = wros_read_i32_le(data, 12)
    r.right_enc_ticks = wros_read_i32_le(data, 16)
    r.hw_err_status = wros_read_i32_le(data, 20)
    return r, dynamixel_bus_telemetry_validate(r)
}

DynamixelTorqueModeClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
dynamixel_torque_mode_client_init :: proc(client: RobotClient) -> DynamixelTorqueModeClient {
    return DynamixelTorqueModeClient{ client = client, next_seq = 1 }
}
dynamixel_torque_mode_client_set_operating_mode_and_torque :: proc(s: ^DynamixelTorqueModeClient, cmd: DynamixelOperatingModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := dynamixel_operating_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

DynamixelSyncWriteClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
dynamixel_sync_write_client_init :: proc(client: RobotClient) -> DynamixelSyncWriteClient {
    return DynamixelSyncWriteClient{ client = client, next_seq = 1 }
}
dynamixel_sync_write_client_group_sync_write_goal_positions :: proc(s: ^DynamixelSyncWriteClient, cmd: DynamixelSyncGoalCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := dynamixel_sync_goal_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

DynamixelControlTableClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
dynamixel_control_table_client_init :: proc(client: RobotClient) -> DynamixelControlTableClient {
    return DynamixelControlTableClient{ client = client, next_seq = 1 }
}
dynamixel_control_table_client_write_control_table_register :: proc(s: ^DynamixelControlTableClient, cmd: DynamixelRegisterIoCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := dynamixel_register_io_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

DynamixelBusTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
dynamixel_bus_telemetry_client_init :: proc(client: RobotClient) -> DynamixelBusTelemetryClient {
    return DynamixelBusTelemetryClient{ client = client, next_seq = 1 }
}
dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state :: proc(s: ^DynamixelBusTelemetryClient, cmd: DynamixelBusTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := dynamixel_bus_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",PortHandler::openPort,PortHandler::setBaudRate,PacketHandler::ping,PacketHandler::write1ByteTxRx,PacketHandler::write4ByteTxRx,PacketHandler::read4ByteTxRx,GroupSyncWrite::addParam,GroupSyncWrite::txPacket,GroupSyncRead::txRxPacket,GroupBulkWrite::txPacket,GroupBulkRead::txRxPacket,TurtleBot3::drive,TurtleBot3::setSound,TurtleBot3::getSensorState,PortHandler::closePort,PacketHandler::getRxPacketError,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,"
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
MUJOCO_JOINT :: "head_pan"
MUJOCO_ACTUATOR :: "head_pan_act"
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
