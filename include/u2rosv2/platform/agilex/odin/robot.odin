package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.agilex.v1"
DEFAULT_VERSION :: u32(771)
DEFAULT_PROFILE_ID :: u32(3566125322)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 20
PROFILE_COUNT :: 14
OFFICIAL_RECORD_COUNT :: 20
OFFICIAL_CONSTANT_COUNT :: 14
ROUTE_COUNT :: 89
ROUTE_SAMPLE_COUNT :: 16
FEEDBACK_ROUTE_COUNT :: 66
COMMAND_ROUTE_COUNT :: 23
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_BUNKER_ROS2_0_1_0 :: u32(4088204024)
PROFILE_BUNKER_ROS_0_3_3 :: u32(1158266563)
PROFILE_HUNTER_ROS2_0_0_0 :: u32(602953770)
PROFILE_HUNTER_ROS_0_0_0 :: u32(2556491372)
PROFILE_LIMO_ROS2_0_0_1 :: u32(1803409470)
PROFILE_LIMO_ROS_0_0_0 :: u32(2011160489)
PROFILE_RANGER_ROS2_0_0_1 :: u32(3843848140)
PROFILE_RANGER_ROS_0_1_0 :: u32(1994716960)
PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 :: u32(3115481864)
PROFILE_SCOUT_ROS2_0_1_0 :: u32(2966649747)
PROFILE_SCOUT_ROS_0_3_3 :: u32(3566125322)
PROFILE_TITAN_ROS_0_1_0 :: u32(371417601)
PROFILE_TRACER_ROS2_0_1_0 :: u32(3984242740)
PROFILE_TRACER_ROS_0_0_0 :: u32(1704217659)
WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 :: u32(330273489)
WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS :: u32(756478153)
WIRE_TYPE_STD_MSGS_MSG_HEADER :: u32(1051438685)
WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE :: u32(1403995258)
WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS :: u32(1545351409)
WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT :: u32(1571244019)
WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE :: u32(1872740098)
WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE :: u32(1904982770)
WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY :: u32(1939916691)
WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE :: u32(2430634955)
WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST :: u32(2728878210)
WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME :: u32(2749373673)
WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE :: u32(3246500489)
WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD :: u32(3284720527)
WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION :: u32(3542516987)
WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE :: u32(3617021779)
WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM :: u32(3634546013)
WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED :: u32(3741478445)
WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE :: u32(3772078606)
WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS :: u32(4263365726)
CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH :: i32(2)
CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF :: i32(0)
CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON :: i32(1)
CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM :: i32(3)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT :: i32(0)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR :: i32(1)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT :: i32(1)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT :: i32(0)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT :: i32(3)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT :: i32(2)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL :: i32(0)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP :: i32(1)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC :: i32(0)
CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN :: i32(1)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,scout_msgs/msg/ScoutBmsStatus,scout_msgs/msg/ScoutDriverState,scout_msgs/msg/ScoutLightCmd,scout_msgs/msg/ScoutLightState,scout_msgs/msg/ScoutMotorState,scout_msgs/msg/ScoutRsStatus,scout_msgs/msg/ScoutStatus,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,/bunker_status,/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/scout_light_control,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,/cmd_vel,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/bunker_rc_state,/bunker_status,/odom,/tf,/bms_status_msg,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/reset_odom_integrator,/ranger_light_control,/scout_light_control,/light_control,/cmd_vel,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.agilex.v1"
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
    wire: [44]u8,
    positions: [4]int,
    wire_len: int,
    soc: f64,
    battery_voltage: f64,
    battery_current: f64,
    alarm_status_1: u8,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        soc = 73.5,
        battery_voltage = 48.25,
        battery_current = -1.5,
        alarm_status_1 = 2,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_soc, ok_soc := read_soc(data, &rec.positions[0])
    if !ok_soc do return rec, false
    rec.soc = v_soc
    v_battery_voltage, ok_battery_voltage := read_battery_voltage(data, &rec.positions[1])
    if !ok_battery_voltage do return rec, false
    rec.battery_voltage = v_battery_voltage
    v_battery_current, ok_battery_current := read_battery_current(data, &rec.positions[2])
    if !ok_battery_current do return rec, false
    rec.battery_current = v_battery_current
    v_alarm_status_1, ok_alarm_status_1 := read_alarm_status_1(data, &rec.positions[3])
    if !ok_alarm_status_1 do return rec, false
    rec.alarm_status_1 = v_alarm_status_1
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 0
    if at0 < 0 || at0 > size - 8 do return 0, false
    b_soc := transmute(u64)rec.soc
    out[at0 + 0] = u8((b_soc >> uint(0)) & 0xff)
    out[at0 + 1] = u8((b_soc >> uint(8)) & 0xff)
    out[at0 + 2] = u8((b_soc >> uint(16)) & 0xff)
    out[at0 + 3] = u8((b_soc >> uint(24)) & 0xff)
    out[at0 + 4] = u8((b_soc >> uint(32)) & 0xff)
    out[at0 + 5] = u8((b_soc >> uint(40)) & 0xff)
    out[at0 + 6] = u8((b_soc >> uint(48)) & 0xff)
    out[at0 + 7] = u8((b_soc >> uint(56)) & 0xff)
    at1 := rec.positions[1] if rec.wire_len != 0 else 16
    if at1 < 0 || at1 > size - 8 do return 0, false
    b_battery_voltage := transmute(u64)rec.battery_voltage
    out[at1 + 0] = u8((b_battery_voltage >> uint(0)) & 0xff)
    out[at1 + 1] = u8((b_battery_voltage >> uint(8)) & 0xff)
    out[at1 + 2] = u8((b_battery_voltage >> uint(16)) & 0xff)
    out[at1 + 3] = u8((b_battery_voltage >> uint(24)) & 0xff)
    out[at1 + 4] = u8((b_battery_voltage >> uint(32)) & 0xff)
    out[at1 + 5] = u8((b_battery_voltage >> uint(40)) & 0xff)
    out[at1 + 6] = u8((b_battery_voltage >> uint(48)) & 0xff)
    out[at1 + 7] = u8((b_battery_voltage >> uint(56)) & 0xff)
    at2 := rec.positions[2] if rec.wire_len != 0 else 24
    if at2 < 0 || at2 > size - 8 do return 0, false
    b_battery_current := transmute(u64)rec.battery_current
    out[at2 + 0] = u8((b_battery_current >> uint(0)) & 0xff)
    out[at2 + 1] = u8((b_battery_current >> uint(8)) & 0xff)
    out[at2 + 2] = u8((b_battery_current >> uint(16)) & 0xff)
    out[at2 + 3] = u8((b_battery_current >> uint(24)) & 0xff)
    out[at2 + 4] = u8((b_battery_current >> uint(32)) & 0xff)
    out[at2 + 5] = u8((b_battery_current >> uint(40)) & 0xff)
    out[at2 + 6] = u8((b_battery_current >> uint(48)) & 0xff)
    out[at2 + 7] = u8((b_battery_current >> uint(56)) & 0xff)
    at3 := rec.positions[3] if rec.wire_len != 0 else 40
    if at3 < 0 || at3 > size - 1 do return 0, false
    out[at3] = u8(rec.alarm_status_1)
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
    raw: [44]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 6
DOMAIN_CONTROL_HZ :: 200
AGILEX_CTRL_IDLE :: i32(0)
AGILEX_CTRL_CAN :: i32(1)
AGILEX_CTRL_RC :: i32(2)
AGILEX_LIGHT_CONST_ON :: i32(1)
AGILEX_LIGHT_BREATH :: i32(2)
AGILEX_PARK_OFF :: i32(0)
AGILEX_PARK_ON :: i32(1)
AGILEX_GRIPPER_ENABLE :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

AgilexChassisModeCmd_MAGIC :: i32(1464992513)
AgilexChassisModeCmd :: struct {
    ctrl_mode_code: i32,
    park_brake_flag: i32,
    can_bus_idx: i32,
    base_state_req: i32,
    watchdog_ms: i32,
}
agilex_chassis_mode_cmd_sample :: proc() -> AgilexChassisModeCmd {
    return AgilexChassisModeCmd{ ctrl_mode_code = 1, park_brake_flag = 0, can_bus_idx = 0, base_state_req = 1, watchdog_ms = 100 }
}
agilex_chassis_mode_cmd_validate :: proc(r: AgilexChassisModeCmd) -> bool {
    if r.ctrl_mode_code < 0 || r.ctrl_mode_code > 3 do return false
    if r.park_brake_flag < 0 || r.park_brake_flag > 1 do return false
    if r.can_bus_idx < 0 || r.can_bus_idx > 3 do return false
    if r.base_state_req < 0 || r.base_state_req > 4 do return false
    if r.watchdog_ms < 20 || r.watchdog_ms > 2000 do return false
    return true
}
agilex_chassis_mode_cmd_encode :: proc(r: AgilexChassisModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !agilex_chassis_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, AgilexChassisModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.ctrl_mode_code)
    wros_write_i32_le(out, 8, r.park_brake_flag)
    wros_write_i32_le(out, 12, r.can_bus_idx)
    wros_write_i32_le(out, 16, r.base_state_req)
    wros_write_i32_le(out, 20, r.watchdog_ms)
    return 24, true
}
agilex_chassis_mode_cmd_decode :: proc(data: []u8) -> (AgilexChassisModeCmd, bool) {
    r: AgilexChassisModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != AgilexChassisModeCmd_MAGIC do return r, false
    r.ctrl_mode_code = wros_read_i32_le(data, 4)
    r.park_brake_flag = wros_read_i32_le(data, 8)
    r.can_bus_idx = wros_read_i32_le(data, 12)
    r.base_state_req = wros_read_i32_le(data, 16)
    r.watchdog_ms = wros_read_i32_le(data, 20)
    return r, agilex_chassis_mode_cmd_validate(r)
}

AgilexTwistArmCmd_MAGIC :: i32(1464992514)
AgilexTwistArmCmd :: struct {
    drive_mode_code: i32,
    arm_joint_idx: i32,
    linear_x_mm_s: i32,
    angular_z_mrad_s: i32,
    joint_pos_mrad: i32,
}
agilex_twist_arm_cmd_sample :: proc() -> AgilexTwistArmCmd {
    return AgilexTwistArmCmd{ drive_mode_code = 1, arm_joint_idx = 0, linear_x_mm_s = 600, angular_z_mrad_s = 300, joint_pos_mrad = 420 }
}
agilex_twist_arm_cmd_validate :: proc(r: AgilexTwistArmCmd) -> bool {
    if r.drive_mode_code < 0 || r.drive_mode_code > 3 do return false
    if r.arm_joint_idx < 0 || r.arm_joint_idx > 5 do return false
    if r.linear_x_mm_s < -3000 || r.linear_x_mm_s > 3000 do return false
    if r.angular_z_mrad_s < -2500 || r.angular_z_mrad_s > 2500 do return false
    if r.joint_pos_mrad < -3142 || r.joint_pos_mrad > 3142 do return false
    return true
}
agilex_twist_arm_cmd_encode :: proc(r: AgilexTwistArmCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !agilex_twist_arm_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, AgilexTwistArmCmd_MAGIC)
    wros_write_i32_le(out, 4, r.drive_mode_code)
    wros_write_i32_le(out, 8, r.arm_joint_idx)
    wros_write_i32_le(out, 12, r.linear_x_mm_s)
    wros_write_i32_le(out, 16, r.angular_z_mrad_s)
    wros_write_i32_le(out, 20, r.joint_pos_mrad)
    return 24, true
}
agilex_twist_arm_cmd_decode :: proc(data: []u8) -> (AgilexTwistArmCmd, bool) {
    r: AgilexTwistArmCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != AgilexTwistArmCmd_MAGIC do return r, false
    r.drive_mode_code = wros_read_i32_le(data, 4)
    r.arm_joint_idx = wros_read_i32_le(data, 8)
    r.linear_x_mm_s = wros_read_i32_le(data, 12)
    r.angular_z_mrad_s = wros_read_i32_le(data, 16)
    r.joint_pos_mrad = wros_read_i32_le(data, 20)
    return r, agilex_twist_arm_cmd_validate(r)
}

AgilexPiperGripperCmd_MAGIC :: i32(1464992515)
AgilexPiperGripperCmd :: struct {
    gripper_enable_flag: i32,
    stroke_um: i32,
    effort_mn: i32,
    light_mode_code: i32,
    light_pct: i32,
}
agilex_piper_gripper_cmd_sample :: proc() -> AgilexPiperGripperCmd {
    return AgilexPiperGripperCmd{ gripper_enable_flag = 1, stroke_um = 35000, effort_mn = 15000, light_mode_code = 1, light_pct = 80 }
}
agilex_piper_gripper_cmd_validate :: proc(r: AgilexPiperGripperCmd) -> bool {
    if r.gripper_enable_flag < 0 || r.gripper_enable_flag > 1 do return false
    if r.stroke_um < 0 || r.stroke_um > 70000 do return false
    if r.effort_mn < 500 || r.effort_mn > 50000 do return false
    if r.light_mode_code < 0 || r.light_mode_code > 3 do return false
    if r.light_pct < 0 || r.light_pct > 100 do return false
    return true
}
agilex_piper_gripper_cmd_encode :: proc(r: AgilexPiperGripperCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !agilex_piper_gripper_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, AgilexPiperGripperCmd_MAGIC)
    wros_write_i32_le(out, 4, r.gripper_enable_flag)
    wros_write_i32_le(out, 8, r.stroke_um)
    wros_write_i32_le(out, 12, r.effort_mn)
    wros_write_i32_le(out, 16, r.light_mode_code)
    wros_write_i32_le(out, 20, r.light_pct)
    return 24, true
}
agilex_piper_gripper_cmd_decode :: proc(data: []u8) -> (AgilexPiperGripperCmd, bool) {
    r: AgilexPiperGripperCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != AgilexPiperGripperCmd_MAGIC do return r, false
    r.gripper_enable_flag = wros_read_i32_le(data, 4)
    r.stroke_um = wros_read_i32_le(data, 8)
    r.effort_mn = wros_read_i32_le(data, 12)
    r.light_mode_code = wros_read_i32_le(data, 16)
    r.light_pct = wros_read_i32_le(data, 20)
    return r, agilex_piper_gripper_cmd_validate(r)
}

AgilexPlatformTelemetry_MAGIC :: i32(1464992516)
AgilexPlatformTelemetry :: struct {
    ctrl_mode_code: i32,
    bms_voltage_mv: i32,
    bms_current_ma: i32,
    meas_vel_mm_s: i32,
    fault_code_word: i32,
}
agilex_platform_telemetry_sample :: proc() -> AgilexPlatformTelemetry {
    return AgilexPlatformTelemetry{ ctrl_mode_code = 1, bms_voltage_mv = 26400, bms_current_ma = 3200, meas_vel_mm_s = 595, fault_code_word = 0 }
}
agilex_platform_telemetry_validate :: proc(r: AgilexPlatformTelemetry) -> bool {
    if r.ctrl_mode_code < 0 || r.ctrl_mode_code > 3 do return false
    if r.bms_voltage_mv < 20000 || r.bms_voltage_mv > 30500 do return false
    if r.bms_current_ma < -50000 || r.bms_current_ma > 50000 do return false
    if r.meas_vel_mm_s < -3000 || r.meas_vel_mm_s > 3000 do return false
    if r.fault_code_word < 0 || r.fault_code_word > 65535 do return false
    return true
}
agilex_platform_telemetry_encode :: proc(r: AgilexPlatformTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !agilex_platform_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, AgilexPlatformTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.ctrl_mode_code)
    wros_write_i32_le(out, 8, r.bms_voltage_mv)
    wros_write_i32_le(out, 12, r.bms_current_ma)
    wros_write_i32_le(out, 16, r.meas_vel_mm_s)
    wros_write_i32_le(out, 20, r.fault_code_word)
    return 24, true
}
agilex_platform_telemetry_decode :: proc(data: []u8) -> (AgilexPlatformTelemetry, bool) {
    r: AgilexPlatformTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != AgilexPlatformTelemetry_MAGIC do return r, false
    r.ctrl_mode_code = wros_read_i32_le(data, 4)
    r.bms_voltage_mv = wros_read_i32_le(data, 8)
    r.bms_current_ma = wros_read_i32_le(data, 12)
    r.meas_vel_mm_s = wros_read_i32_le(data, 16)
    r.fault_code_word = wros_read_i32_le(data, 20)
    return r, agilex_platform_telemetry_validate(r)
}

AgilexChassisModeClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
agilex_chassis_mode_client_init :: proc(client: RobotClient) -> AgilexChassisModeClient {
    return AgilexChassisModeClient{ client = client, next_seq = 1 }
}
agilex_chassis_mode_client_enable_can_control_mode :: proc(s: ^AgilexChassisModeClient, cmd: AgilexChassisModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := agilex_chassis_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

AgilexMobilityArmClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
agilex_mobility_arm_client_init :: proc(client: RobotClient) -> AgilexMobilityArmClient {
    return AgilexMobilityArmClient{ client = client, next_seq = 1 }
}
agilex_mobility_arm_client_send_motion_twist_or_joint :: proc(s: ^AgilexMobilityArmClient, cmd: AgilexTwistArmCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := agilex_twist_arm_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

AgilexPiperGripperClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
agilex_piper_gripper_client_init :: proc(client: RobotClient) -> AgilexPiperGripperClient {
    return AgilexPiperGripperClient{ client = client, next_seq = 1 }
}
agilex_piper_gripper_client_set_gripper_and_lights :: proc(s: ^AgilexPiperGripperClient, cmd: AgilexPiperGripperCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := agilex_piper_gripper_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

AgilexPlatformTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
agilex_platform_telemetry_client_init :: proc(client: RobotClient) -> AgilexPlatformTelemetryClient {
    return AgilexPlatformTelemetryClient{ client = client, next_seq = 1 }
}
agilex_platform_telemetry_client_decode_bms_and_motion :: proc(s: ^AgilexPlatformTelemetryClient, cmd: AgilexPlatformTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := agilex_platform_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",ScoutBase::Connect,ScoutBase::EnableCommandedMode,ScoutBase::SetMotionCommand,ScoutBase::SetLightCommand,ScoutBase::GetRobotState,ScoutBase::GetActuatorState,ScoutBase::GetBmsStatus,ScoutBase::ResetErrorStatus,PiperInterface::EnableArm,PiperInterface::DisableArm,PiperInterface::JointCtrl,PiperInterface::EndPoseCtrl,PiperInterface::GripperCtrl,PiperInterface::EmergencyStop,PiperInterface::GetArmStatus,PiperInterface::GetJointFeedback,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",scout_msgs,piper_msgs,ugv_sdk,"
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
MUJOCO_ACTUATOR :: "joint1"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 8
MUJOCO_NV :: 8
MUJOCO_NU :: 7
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
