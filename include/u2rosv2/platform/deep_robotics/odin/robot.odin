package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.deep_robotics.v1"
DEFAULT_VERSION :: u32(65792)
DEFAULT_PROFILE_ID :: u32(247606524)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 44
PROFILE_COUNT :: 21
OFFICIAL_RECORD_COUNT :: 44
OFFICIAL_CONSTANT_COUNT :: 14
ROUTE_COUNT :: 435
ROUTE_SAMPLE_COUNT :: 16
FEEDBACK_ROUTE_COUNT :: 197
COMMAND_ROUTE_COUNT :: 238
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_DR02_MONITOR_1_0_0 :: u32(1560655757)
PROFILE_DR02_PRO_SIM_1_2_0 :: u32(4030549708)
PROFILE_DR02_PRO_1_4_0 :: u32(2278995488)
PROFILE_DR02_STD_SIM_1_2_0 :: u32(4005795130)
PROFILE_DR02_STD_1_3_0 :: u32(2332643467)
PROFILE_DRDDS_1_1_0 :: u32(247606524)
PROFILE_LITE3_TRANSFER_0_0_0 :: u32(3410881450)
PROFILE_LITE3_UDP_0_1_0 :: u32(2832499959)
PROFILE_LITE3_1_3_0 :: u32(3602970516)
PROFILE_M20_MONITOR_1_0_0 :: u32(2963382702)
PROFILE_M20_PRO_1_4_1 :: u32(2960084068)
PROFILE_M20_1_4_1 :: u32(1139889934)
PROFILE_M20S_MONITOR_1_0_0 :: u32(3213968151)
PROFILE_M20S_1_4_1 :: u32(13283751)
PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 :: u32(749285645)
PROFILE_S10_MONITOR_1_0_0 :: u32(3586260183)
PROFILE_S10_PIPER_1_0_0 :: u32(1476170863)
PROFILE_S10_1_4_1 :: u32(422194407)
PROFILE_X30_MONITOR_3_0_26 :: u32(4011931858)
PROFILE_X30_ROS1_4_0_0 :: u32(3741754872)
PROFILE_X30_UDP_2_2_90 :: u32(83968907)
WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD :: u32(6503542)
WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE :: u32(88451506)
WIRE_TYPE_DRDDS_MSG_NAVSAT :: u32(320355540)
WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 :: u32(330273489)
WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE :: u32(455343043)
WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT :: u32(500446598)
WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE :: u32(898730677)
WIRE_TYPE_STD_MSGS_MSG_HEADER :: u32(1051438685)
WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY :: u32(1169682312)
WIRE_TYPE_STD_MSGS_MSG_STRING :: u32(1195749121)
WIRE_TYPE_SENSOR_MSGS_MSG_IMU :: u32(1719955074)
WIRE_TYPE_DRDDS_MSG_IMUDATA :: u32(1833565664)
WIRE_TYPE_DRDDS_MSG_MOTIONINFO :: u32(2075917733)
WIRE_TYPE_DRDDS_MSG_GAITVALUE :: u32(2079150903)
WIRE_TYPE_DRDDS_MSG_STDMSGINT32 :: u32(2207489839)
WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE :: u32(2261145161)
WIRE_TYPE_DRDDS_MSG_JOINTSCMD :: u32(2305776406)
WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE :: u32(2431855057)
WIRE_TYPE_DRDDS_MSG_JOINTS :: u32(2447685958)
WIRE_TYPE_DRDDS_MSG_STEERVALUE :: u32(2508219293)
WIRE_TYPE_DRDDS_MSG_JOINTDATACMD :: u32(2528055727)
WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME :: u32(2749373673)
WIRE_TYPE_DRDDS_MSG_JOINTSDATA :: u32(2828764262)
WIRE_TYPE_DRDDS_MSG_STEER :: u32(2889427812)
WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 :: u32(2891988608)
WIRE_TYPE_DRDDS_MSG_BATTERYDATA :: u32(2960186268)
WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE :: u32(2985065866)
WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE :: u32(3040727479)
WIRE_TYPE_DRDDS_MSG_NAVSATVALUE :: u32(3047259309)
WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE :: u32(3090543092)
WIRE_TYPE_DRDDS_MSG_JOINTDATA :: u32(3199845825)
WIRE_TYPE_DRDDS_MSG_STDSTATUS :: u32(3224625190)
WIRE_TYPE_DRDDS_MSG_JOINTVALUE :: u32(3412194622)
WIRE_TYPE_DRDDS_MSG_NAVCMD :: u32(3535129880)
WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION :: u32(3542516987)
WIRE_TYPE_DRDDS_MSG_FAULTEVENT :: u32(3551257139)
WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE :: u32(3644397911)
WIRE_TYPE_DRDDS_MSG_GAIT :: u32(3723199382)
WIRE_TYPE_DRDDS_MSG_METATYPE :: u32(3852858626)
WIRE_TYPE_DRDDS_MSG_MOTIONSTATE :: u32(3862930198)
WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST :: u32(3865500445)
WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE :: u32(3920556359)
WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE :: u32(4030343271)
WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST :: u32(4082438254)
CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT :: i32(6)
CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL :: i32(5)
CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG :: i32(0)
CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG :: i32(7)
CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR :: i32(4)
CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO :: i32(1)
CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE :: i32(2)
CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN :: i32(3)
CONST_DRDDS_MSG_FAULTEVENT_TYPE_START :: i32(1)
CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP :: i32(2)
CONST_DRDDS_MSG_GAIT_GAIT_TROT :: i32(1)
CONST_DRDDS_MSG_GAIT_GAIT_PRONK :: i32(2)
CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND :: i32(1)
CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING :: i32(0)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.deep_robotics.v1"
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
    wire: [43]u8,
    positions: [4]int,
    wire_len: int,
    roll: f32,
    yaw: f32,
    omega_z: f32,
    acc_z: f32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        roll = 0.25,
        yaw = -0.75,
        omega_z = 1.5,
        acc_z = 9.5,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_roll, ok_roll := read_roll(data, &rec.positions[0])
    if !ok_roll do return rec, false
    rec.roll = v_roll
    v_yaw, ok_yaw := read_yaw(data, &rec.positions[1])
    if !ok_yaw do return rec, false
    rec.yaw = v_yaw
    v_omega_z, ok_omega_z := read_omega_z(data, &rec.positions[2])
    if !ok_omega_z do return rec, false
    rec.omega_z = v_omega_z
    v_acc_z, ok_acc_z := read_acc_z(data, &rec.positions[3])
    if !ok_acc_z do return rec, false
    rec.acc_z = v_acc_z
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 4
    if at0 < 0 || at0 > size - 4 do return 0, false
    b_roll := transmute(u32)rec.roll
    out[at0 + 0] = u8((u64(b_roll) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(b_roll) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(b_roll) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(b_roll) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at0+k], out[at0+3-k] = out[at0+3-k], out[at0+k]
        }
    }
    at1 := rec.positions[1] if rec.wire_len != 0 else 12
    if at1 < 0 || at1 > size - 4 do return 0, false
    b_yaw := transmute(u32)rec.yaw
    out[at1 + 0] = u8((u64(b_yaw) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(b_yaw) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(b_yaw) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(b_yaw) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at1+k], out[at1+3-k] = out[at1+3-k], out[at1+k]
        }
    }
    at2 := rec.positions[2] if rec.wire_len != 0 else 24
    if at2 < 0 || at2 > size - 4 do return 0, false
    b_omega_z := transmute(u32)rec.omega_z
    out[at2 + 0] = u8((u64(b_omega_z) >> uint(0)) & 0xff)
    out[at2 + 1] = u8((u64(b_omega_z) >> uint(8)) & 0xff)
    out[at2 + 2] = u8((u64(b_omega_z) >> uint(16)) & 0xff)
    out[at2 + 3] = u8((u64(b_omega_z) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at2+k], out[at2+3-k] = out[at2+3-k], out[at2+k]
        }
    }
    at3 := rec.positions[3] if rec.wire_len != 0 else 36
    if at3 < 0 || at3 > size - 4 do return 0, false
    b_acc_z := transmute(u32)rec.acc_z
    out[at3 + 0] = u8((u64(b_acc_z) >> uint(0)) & 0xff)
    out[at3 + 1] = u8((u64(b_acc_z) >> uint(8)) & 0xff)
    out[at3 + 2] = u8((u64(b_acc_z) >> uint(16)) & 0xff)
    out[at3 + 3] = u8((u64(b_acc_z) >> uint(24)) & 0xff)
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
    raw: [43]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 12
DOMAIN_CONTROL_HZ :: 1000
DR_MODE_PASSIVE :: i32(0)
DR_MODE_STAND_UP :: i32(1)
DR_MODE_TROT :: i32(2)
DR_MODE_JOINT_RT :: i32(4)
DR_GAIT_NORMAL :: i32(0)
DR_GAIT_STAIRS :: i32(1)
DR_PAYLOAD_POWER_ON :: i32(1)
DR_IMU_NOMINAL :: i32(0)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

DeepRoboticsGaitModeCmd_MAGIC :: i32(1464993537)
DeepRoboticsGaitModeCmd :: struct {
    robot_mode_code: i32,
    gait_type_code: i32,
    body_height_mm: i32,
    stand_enable_bit: i32,
    watchdog_ms: i32,
}
deep_robotics_gait_mode_cmd_sample :: proc() -> DeepRoboticsGaitModeCmd {
    return DeepRoboticsGaitModeCmd{ robot_mode_code = 2, gait_type_code = 1, body_height_mm = 320, stand_enable_bit = 1, watchdog_ms = 100 }
}
deep_robotics_gait_mode_cmd_validate :: proc(r: DeepRoboticsGaitModeCmd) -> bool {
    if r.robot_mode_code < 0 || r.robot_mode_code > 6 do return false
    if r.gait_type_code < 0 || r.gait_type_code > 4 do return false
    if r.body_height_mm < 180 || r.body_height_mm > 480 do return false
    if r.stand_enable_bit < 0 || r.stand_enable_bit > 1 do return false
    if r.watchdog_ms < 10 || r.watchdog_ms > 2000 do return false
    return true
}
deep_robotics_gait_mode_cmd_encode :: proc(r: DeepRoboticsGaitModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !deep_robotics_gait_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, DeepRoboticsGaitModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.robot_mode_code)
    wros_write_i32_le(out, 8, r.gait_type_code)
    wros_write_i32_le(out, 12, r.body_height_mm)
    wros_write_i32_le(out, 16, r.stand_enable_bit)
    wros_write_i32_le(out, 20, r.watchdog_ms)
    return 24, true
}
deep_robotics_gait_mode_cmd_decode :: proc(data: []u8) -> (DeepRoboticsGaitModeCmd, bool) {
    r: DeepRoboticsGaitModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != DeepRoboticsGaitModeCmd_MAGIC do return r, false
    r.robot_mode_code = wros_read_i32_le(data, 4)
    r.gait_type_code = wros_read_i32_le(data, 8)
    r.body_height_mm = wros_read_i32_le(data, 12)
    r.stand_enable_bit = wros_read_i32_le(data, 16)
    r.watchdog_ms = wros_read_i32_le(data, 20)
    return r, deep_robotics_gait_mode_cmd_validate(r)
}

DeepRoboticsJointTorqueCmd_MAGIC :: i32(1464993538)
DeepRoboticsJointTorqueCmd :: struct {
    leg_index: i32,
    joint_index: i32,
    pos_q_mrad: i32,
    vel_dq_mrad_s: i32,
    torque_ff_mnm: i32,
}
deep_robotics_joint_torque_cmd_sample :: proc() -> DeepRoboticsJointTorqueCmd {
    return DeepRoboticsJointTorqueCmd{ leg_index = 0, joint_index = 2, pos_q_mrad = -780, vel_dq_mrad_s = 1500, torque_ff_mnm = 12000 }
}
deep_robotics_joint_torque_cmd_validate :: proc(r: DeepRoboticsJointTorqueCmd) -> bool {
    if r.leg_index < 0 || r.leg_index > 3 do return false
    if r.joint_index < 0 || r.joint_index > 11 do return false
    if r.pos_q_mrad < -3142 || r.pos_q_mrad > 3142 do return false
    if r.vel_dq_mrad_s < -12000 || r.vel_dq_mrad_s > 12000 do return false
    if r.torque_ff_mnm < -80000 || r.torque_ff_mnm > 80000 do return false
    return true
}
deep_robotics_joint_torque_cmd_encode :: proc(r: DeepRoboticsJointTorqueCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !deep_robotics_joint_torque_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, DeepRoboticsJointTorqueCmd_MAGIC)
    wros_write_i32_le(out, 4, r.leg_index)
    wros_write_i32_le(out, 8, r.joint_index)
    wros_write_i32_le(out, 12, r.pos_q_mrad)
    wros_write_i32_le(out, 16, r.vel_dq_mrad_s)
    wros_write_i32_le(out, 20, r.torque_ff_mnm)
    return 24, true
}
deep_robotics_joint_torque_cmd_decode :: proc(data: []u8) -> (DeepRoboticsJointTorqueCmd, bool) {
    r: DeepRoboticsJointTorqueCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != DeepRoboticsJointTorqueCmd_MAGIC do return r, false
    r.leg_index = wros_read_i32_le(data, 4)
    r.joint_index = wros_read_i32_le(data, 8)
    r.pos_q_mrad = wros_read_i32_le(data, 12)
    r.vel_dq_mrad_s = wros_read_i32_le(data, 16)
    r.torque_ff_mnm = wros_read_i32_le(data, 20)
    return r, deep_robotics_joint_torque_cmd_validate(r)
}

DeepRoboticsPayloadIoCmd_MAGIC :: i32(1464993539)
DeepRoboticsPayloadIoCmd :: struct {
    payload_rail_bit: i32,
    lidar_power_bit: i32,
    headlight_pct: i32,
    gait_step_height_mm: i32,
    aux_port_idx: i32,
}
deep_robotics_payload_io_cmd_sample :: proc() -> DeepRoboticsPayloadIoCmd {
    return DeepRoboticsPayloadIoCmd{ payload_rail_bit = 1, lidar_power_bit = 1, headlight_pct = 75, gait_step_height_mm = 90, aux_port_idx = 1 }
}
deep_robotics_payload_io_cmd_validate :: proc(r: DeepRoboticsPayloadIoCmd) -> bool {
    if r.payload_rail_bit < 0 || r.payload_rail_bit > 1 do return false
    if r.lidar_power_bit < 0 || r.lidar_power_bit > 1 do return false
    if r.headlight_pct < 0 || r.headlight_pct > 100 do return false
    if r.gait_step_height_mm < 20 || r.gait_step_height_mm > 180 do return false
    if r.aux_port_idx < 0 || r.aux_port_idx > 7 do return false
    return true
}
deep_robotics_payload_io_cmd_encode :: proc(r: DeepRoboticsPayloadIoCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !deep_robotics_payload_io_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, DeepRoboticsPayloadIoCmd_MAGIC)
    wros_write_i32_le(out, 4, r.payload_rail_bit)
    wros_write_i32_le(out, 8, r.lidar_power_bit)
    wros_write_i32_le(out, 12, r.headlight_pct)
    wros_write_i32_le(out, 16, r.gait_step_height_mm)
    wros_write_i32_le(out, 20, r.aux_port_idx)
    return 24, true
}
deep_robotics_payload_io_cmd_decode :: proc(data: []u8) -> (DeepRoboticsPayloadIoCmd, bool) {
    r: DeepRoboticsPayloadIoCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != DeepRoboticsPayloadIoCmd_MAGIC do return r, false
    r.payload_rail_bit = wros_read_i32_le(data, 4)
    r.lidar_power_bit = wros_read_i32_le(data, 8)
    r.headlight_pct = wros_read_i32_le(data, 12)
    r.gait_step_height_mm = wros_read_i32_le(data, 16)
    r.aux_port_idx = wros_read_i32_le(data, 20)
    return r, deep_robotics_payload_io_cmd_validate(r)
}

DeepRoboticsStateTelemetry_MAGIC :: i32(1464993540)
DeepRoboticsStateTelemetry :: struct {
    robot_mode_code: i32,
    imu_roll_mrad: i32,
    foot_contact_mask: i32,
    batt_voltage_mv: i32,
    joint_temp_mc: i32,
}
deep_robotics_state_telemetry_sample :: proc() -> DeepRoboticsStateTelemetry {
    return DeepRoboticsStateTelemetry{ robot_mode_code = 2, imu_roll_mrad = 8, foot_contact_mask = 10, batt_voltage_mv = 49500, joint_temp_mc = 43000 }
}
deep_robotics_state_telemetry_validate :: proc(r: DeepRoboticsStateTelemetry) -> bool {
    if r.robot_mode_code < 0 || r.robot_mode_code > 6 do return false
    if r.imu_roll_mrad < -1570 || r.imu_roll_mrad > 1570 do return false
    if r.foot_contact_mask < 0 || r.foot_contact_mask > 15 do return false
    if r.batt_voltage_mv < 36000 || r.batt_voltage_mv > 58800 do return false
    if r.joint_temp_mc < -10000 || r.joint_temp_mc > 95000 do return false
    return true
}
deep_robotics_state_telemetry_encode :: proc(r: DeepRoboticsStateTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !deep_robotics_state_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, DeepRoboticsStateTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.robot_mode_code)
    wros_write_i32_le(out, 8, r.imu_roll_mrad)
    wros_write_i32_le(out, 12, r.foot_contact_mask)
    wros_write_i32_le(out, 16, r.batt_voltage_mv)
    wros_write_i32_le(out, 20, r.joint_temp_mc)
    return 24, true
}
deep_robotics_state_telemetry_decode :: proc(data: []u8) -> (DeepRoboticsStateTelemetry, bool) {
    r: DeepRoboticsStateTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != DeepRoboticsStateTelemetry_MAGIC do return r, false
    r.robot_mode_code = wros_read_i32_le(data, 4)
    r.imu_roll_mrad = wros_read_i32_le(data, 8)
    r.foot_contact_mask = wros_read_i32_le(data, 12)
    r.batt_voltage_mv = wros_read_i32_le(data, 16)
    r.joint_temp_mc = wros_read_i32_le(data, 20)
    return r, deep_robotics_state_telemetry_validate(r)
}

DeepRoboticsGaitModeClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
deep_robotics_gait_mode_client_init :: proc(client: RobotClient) -> DeepRoboticsGaitModeClient {
    return DeepRoboticsGaitModeClient{ client = client, next_seq = 1 }
}
deep_robotics_gait_mode_client_set_locomotion_gait :: proc(s: ^DeepRoboticsGaitModeClient, cmd: DeepRoboticsGaitModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := deep_robotics_gait_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

DeepRoboticsJointTorqueClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
deep_robotics_joint_torque_client_init :: proc(client: RobotClient) -> DeepRoboticsJointTorqueClient {
    return DeepRoboticsJointTorqueClient{ client = client, next_seq = 1 }
}
deep_robotics_joint_torque_client_send_leg_joint_command :: proc(s: ^DeepRoboticsJointTorqueClient, cmd: DeepRoboticsJointTorqueCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := deep_robotics_joint_torque_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

DeepRoboticsPayloadIoClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
deep_robotics_payload_io_client_init :: proc(client: RobotClient) -> DeepRoboticsPayloadIoClient {
    return DeepRoboticsPayloadIoClient{ client = client, next_seq = 1 }
}
deep_robotics_payload_io_client_configure_payload_rails :: proc(s: ^DeepRoboticsPayloadIoClient, cmd: DeepRoboticsPayloadIoCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := deep_robotics_payload_io_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

DeepRoboticsStateTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
deep_robotics_state_telemetry_client_init :: proc(client: RobotClient) -> DeepRoboticsStateTelemetryClient {
    return DeepRoboticsStateTelemetryClient{ client = client, next_seq = 1 }
}
deep_robotics_state_telemetry_client_decode_imu_and_contact :: proc(s: ^DeepRoboticsStateTelemetryClient, cmd: DeepRoboticsStateTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := deep_robotics_state_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",drdds,dr_sdk,"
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
MUJOCO_MODEL :: "Lite3.xml"
MUJOCO_JOINT :: "FL_HipX_joint"
MUJOCO_ACTUATOR :: "FL_HipX_joint_ctrl"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 19
MUJOCO_NV :: 18
MUJOCO_NU :: 12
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
