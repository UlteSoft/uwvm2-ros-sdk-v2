package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.booster.v1"
DEFAULT_VERSION :: u32(0)
DEFAULT_PROFILE_ID :: u32(1381128135)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 44
PROFILE_COUNT :: 3
OFFICIAL_RECORD_COUNT :: 44
OFFICIAL_CONSTANT_COUNT :: 22
ROUTE_COUNT :: 256
ROUTE_SAMPLE_COUNT :: 16
FEEDBACK_ROUTE_COUNT :: 77
COMMAND_ROUTE_COUNT :: 179
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_DDS_0_1_0 :: u32(2156572553)
PROFILE_ROBOCUP_0_0_0 :: u32(3719475107)
PROFILE_ROS2_0_0_0 :: u32(1381128135)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER :: u32(133884411)
WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE :: u32(232456162)
WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 :: u32(330273489)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG :: u32(921379441)
WIRE_TYPE_STD_MSGS_MSG_HEADER :: u32(1051438685)
WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE :: u32(1212298560)
WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO :: u32(1264000006)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND :: u32(1328383740)
WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE :: u32(1403995258)
WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 :: u32(1505041768)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG :: u32(1539807115)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE :: u32(1566055396)
WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT :: u32(1571244019)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD :: u32(1574650312)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE :: u32(1590628540)
WIRE_TYPE_SENSOR_MSGS_MSG_IMU :: u32(1719955074)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD :: u32(1741710169)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG :: u32(1759816953)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID :: u32(1794595277)
WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE :: u32(1872740098)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS :: u32(1896550415)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE :: u32(1912194301)
WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY :: u32(1939916691)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS :: u32(2035415419)
WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST :: u32(2356305858)
WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST :: u32(2423911084)
WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE :: u32(2430634955)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG :: u32(2625770875)
WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST :: u32(2728878210)
WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME :: u32(2749373673)
WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE :: u32(2818941008)
WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST :: u32(2949663358)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG :: u32(3202059037)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE :: u32(3345205692)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM :: u32(3398891788)
WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD :: u32(3512663715)
WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION :: u32(3542516987)
WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE :: u32(3617021779)
WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM :: u32(3634546013)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE :: u32(3714408117)
WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED :: u32(3741478445)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE :: u32(3785134926)
WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE :: u32(3951959874)
WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG :: u32(4207518768)
CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK :: i32(1)
CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END :: i32(1)
CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD :: i32(0)
CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START :: i32(1)
CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN :: i32(0)
CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP :: i32(1)
CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK :: i32(0)
CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK :: i32(0)
CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN :: i32(2)
CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING :: i32(1)
CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP :: i32(3)
CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY :: i32(0)
CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL :: i32(0)
CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL :: i32(1)
CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 :: i32(7)
CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 :: i32(8)
CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 :: i32(3)
CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 :: i32(5)
CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 :: i32(1)
CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 :: i32(4)
CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 :: i32(6)
CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 :: i32(2)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",booster_interface/msg/BoosterApiReqMsg,booster_interface/msg/BoosterApiRespMsg,booster_interface/msg/ButtonEventMsg,booster_interface/msg/FallDownState,booster_interface/msg/HandActionStatus,booster_interface/msg/HandCommand,booster_interface/msg/HandDdsMsg,booster_interface/msg/HandParam,booster_interface/msg/ImuState,booster_interface/msg/LowCmd,booster_interface/msg/LowState,booster_interface/msg/MotorCmd,booster_interface/msg/MotorState,booster_interface/msg/Odometer,booster_interface/msg/ProneBodyControlStatus,booster_interface/msg/RawBytesMsg,booster_interface/msg/RemoteControllerState,booster_interface/msg/RobotReplayTrajID,booster_interface/msg/RobotStatesMsg,booster_interface/msg/Subtitle,booster_interface/srv/AgentService_Request,booster_interface/srv/AgentService_Response,booster_interface/srv/RpcService_Request,booster_interface/srv/RpcService_Response,builtin_interfaces/msg/Time,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistWithCovariance,geometry_msgs/msg/Vector3,nav_msgs/msg/Odometry,sensor_msgs/msg/CameraInfo,sensor_msgs/msg/Image,sensor_msgs/msg/Imu,sensor_msgs/msg/JointState,sensor_msgs/msg/PointCloud2,sensor_msgs/msg/PointField,sensor_msgs/msg/RegionOfInterest,std_msgs/msg/Header,tf2_msgs/msg/TFMessage,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,/CameraApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/HandEyeCalibApiTopic,/HandEyeCalibApiTopic,/booster_rpc_service,/booster_rpc_service,/booster_rpc_service,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ai_subtitle,/battery_state,/booster/audio/bluetooth_events,/booster/audio/errors,/booster/audio/events,/booster/audio/progress,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/CameraApiTopic,/HandEyeCalibApiTopic,/LightControlApiTopic,/booster_rpc_service,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.booster.v1"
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
    positions: [3]int,
    wire_len: int,
    rpy: f32,
    gyro: f32,
    acc: f32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        rpy = 0.25,
        gyro = -1.5,
        acc = 9.75,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_rpy, ok_rpy := read_rpy(data, 1, &rec.positions[0])
    if !ok_rpy do return rec, false
    rec.rpy = v_rpy
    v_gyro, ok_gyro := read_gyro(data, 1, &rec.positions[1])
    if !ok_gyro do return rec, false
    rec.gyro = v_gyro
    v_acc, ok_acc := read_acc(data, 1, &rec.positions[2])
    if !ok_acc do return rec, false
    rec.acc = v_acc
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 8
    if at0 < 0 || at0 > size - 4 do return 0, false
    b_rpy := transmute(u32)rec.rpy
    out[at0 + 0] = u8((u64(b_rpy) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(b_rpy) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(b_rpy) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(b_rpy) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at0+k], out[at0+3-k] = out[at0+3-k], out[at0+k]
        }
    }
    at1 := rec.positions[1] if rec.wire_len != 0 else 20
    if at1 < 0 || at1 > size - 4 do return 0, false
    b_gyro := transmute(u32)rec.gyro
    out[at1 + 0] = u8((u64(b_gyro) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(b_gyro) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(b_gyro) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(b_gyro) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at1+k], out[at1+3-k] = out[at1+3-k], out[at1+k]
        }
    }
    at2 := rec.positions[2] if rec.wire_len != 0 else 32
    if at2 < 0 || at2 > size - 4 do return 0, false
    b_acc := transmute(u32)rec.acc
    out[at2 + 0] = u8((u64(b_acc) >> uint(0)) & 0xff)
    out[at2 + 1] = u8((u64(b_acc) >> uint(8)) & 0xff)
    out[at2 + 2] = u8((u64(b_acc) >> uint(16)) & 0xff)
    out[at2 + 3] = u8((u64(b_acc) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at2+k], out[at2+3-k] = out[at2+3-k], out[at2+k]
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

DOMAIN_DOF :: 23
DOMAIN_CONTROL_HZ :: 500
BOOSTER_MODE_DAMPING :: i32(0)
BOOSTER_MODE_PREPARE :: i32(1)
BOOSTER_MODE_WALKING :: i32(2)
BOOSTER_MODE_CUSTOM :: i32(3)
BOOSTER_HAND_LEFT :: i32(0)
BOOSTER_HAND_RIGHT :: i32(1)
BOOSTER_LED_READY :: i32(2)
BOOSTER_SUBTITLE_EN :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

BoosterLocoModeCmd_MAGIC :: i32(1464992769)
BoosterLocoModeCmd :: struct {
    loco_mode_code: i32,
    prepare_height_mm: i32,
    gait_enable_bit: i32,
    recover_trigger_bit: i32,
    api_token_id: i32,
}
booster_loco_mode_cmd_sample :: proc() -> BoosterLocoModeCmd {
    return BoosterLocoModeCmd{ loco_mode_code = 2, prepare_height_mm = 680, gait_enable_bit = 1, recover_trigger_bit = 0, api_token_id = 2001 }
}
booster_loco_mode_cmd_validate :: proc(r: BoosterLocoModeCmd) -> bool {
    if r.loco_mode_code < 0 || r.loco_mode_code > 5 do return false
    if r.prepare_height_mm < 200 || r.prepare_height_mm > 900 do return false
    if r.gait_enable_bit < 0 || r.gait_enable_bit > 1 do return false
    if r.recover_trigger_bit < 0 || r.recover_trigger_bit > 1 do return false
    if r.api_token_id < 1000 || r.api_token_id > 9999 do return false
    return true
}
booster_loco_mode_cmd_encode :: proc(r: BoosterLocoModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !booster_loco_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, BoosterLocoModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.loco_mode_code)
    wros_write_i32_le(out, 8, r.prepare_height_mm)
    wros_write_i32_le(out, 12, r.gait_enable_bit)
    wros_write_i32_le(out, 16, r.recover_trigger_bit)
    wros_write_i32_le(out, 20, r.api_token_id)
    return 24, true
}
booster_loco_mode_cmd_decode :: proc(data: []u8) -> (BoosterLocoModeCmd, bool) {
    r: BoosterLocoModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != BoosterLocoModeCmd_MAGIC do return r, false
    r.loco_mode_code = wros_read_i32_le(data, 4)
    r.prepare_height_mm = wros_read_i32_le(data, 8)
    r.gait_enable_bit = wros_read_i32_le(data, 12)
    r.recover_trigger_bit = wros_read_i32_le(data, 16)
    r.api_token_id = wros_read_i32_le(data, 20)
    return r, booster_loco_mode_cmd_validate(r)
}

BoosterLowMotorCmd_MAGIC :: i32(1464992770)
BoosterLowMotorCmd :: struct {
    motor_slot_idx: i32,
    pos_q_mrad: i32,
    vel_dq_mrad_s: i32,
    kp_gain_milli: i32,
    kd_gain_milli: i32,
}
booster_low_motor_cmd_sample :: proc() -> BoosterLowMotorCmd {
    return BoosterLowMotorCmd{ motor_slot_idx = 4, pos_q_mrad = 350, vel_dq_mrad_s = 900, kp_gain_milli = 45000, kd_gain_milli = 2500 }
}
booster_low_motor_cmd_validate :: proc(r: BoosterLowMotorCmd) -> bool {
    if r.motor_slot_idx < 0 || r.motor_slot_idx > 22 do return false
    if r.pos_q_mrad < -3142 || r.pos_q_mrad > 3142 do return false
    if r.vel_dq_mrad_s < -8000 || r.vel_dq_mrad_s > 8000 do return false
    if r.kp_gain_milli < 0 || r.kp_gain_milli > 500000 do return false
    if r.kd_gain_milli < 0 || r.kd_gain_milli > 50000 do return false
    return true
}
booster_low_motor_cmd_encode :: proc(r: BoosterLowMotorCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !booster_low_motor_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, BoosterLowMotorCmd_MAGIC)
    wros_write_i32_le(out, 4, r.motor_slot_idx)
    wros_write_i32_le(out, 8, r.pos_q_mrad)
    wros_write_i32_le(out, 12, r.vel_dq_mrad_s)
    wros_write_i32_le(out, 16, r.kp_gain_milli)
    wros_write_i32_le(out, 20, r.kd_gain_milli)
    return 24, true
}
booster_low_motor_cmd_decode :: proc(data: []u8) -> (BoosterLowMotorCmd, bool) {
    r: BoosterLowMotorCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != BoosterLowMotorCmd_MAGIC do return r, false
    r.motor_slot_idx = wros_read_i32_le(data, 4)
    r.pos_q_mrad = wros_read_i32_le(data, 8)
    r.vel_dq_mrad_s = wros_read_i32_le(data, 12)
    r.kp_gain_milli = wros_read_i32_le(data, 16)
    r.kd_gain_milli = wros_read_i32_le(data, 20)
    return r, booster_low_motor_cmd_validate(r)
}

BoosterHeadHandAuxCmd_MAGIC :: i32(1464992771)
BoosterHeadHandAuxCmd :: struct {
    hand_side_code: i32,
    head_pitch_mrad: i32,
    head_yaw_mrad: i32,
    hand_close_permille: i32,
    led_pattern_code: i32,
}
booster_head_hand_aux_cmd_sample :: proc() -> BoosterHeadHandAuxCmd {
    return BoosterHeadHandAuxCmd{ hand_side_code = 0, head_pitch_mrad = 150, head_yaw_mrad = -100, hand_close_permille = 500, led_pattern_code = 2 }
}
booster_head_hand_aux_cmd_validate :: proc(r: BoosterHeadHandAuxCmd) -> bool {
    if r.hand_side_code < 0 || r.hand_side_code > 1 do return false
    if r.head_pitch_mrad < -600 || r.head_pitch_mrad > 600 do return false
    if r.head_yaw_mrad < -1200 || r.head_yaw_mrad > 1200 do return false
    if r.hand_close_permille < 0 || r.hand_close_permille > 1000 do return false
    if r.led_pattern_code < 0 || r.led_pattern_code > 7 do return false
    return true
}
booster_head_hand_aux_cmd_encode :: proc(r: BoosterHeadHandAuxCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !booster_head_hand_aux_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, BoosterHeadHandAuxCmd_MAGIC)
    wros_write_i32_le(out, 4, r.hand_side_code)
    wros_write_i32_le(out, 8, r.head_pitch_mrad)
    wros_write_i32_le(out, 12, r.head_yaw_mrad)
    wros_write_i32_le(out, 16, r.hand_close_permille)
    wros_write_i32_le(out, 20, r.led_pattern_code)
    return 24, true
}
booster_head_hand_aux_cmd_decode :: proc(data: []u8) -> (BoosterHeadHandAuxCmd, bool) {
    r: BoosterHeadHandAuxCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != BoosterHeadHandAuxCmd_MAGIC do return r, false
    r.hand_side_code = wros_read_i32_le(data, 4)
    r.head_pitch_mrad = wros_read_i32_le(data, 8)
    r.head_yaw_mrad = wros_read_i32_le(data, 12)
    r.hand_close_permille = wros_read_i32_le(data, 16)
    r.led_pattern_code = wros_read_i32_le(data, 20)
    return r, booster_head_hand_aux_cmd_validate(r)
}

BoosterDiagTelemetry_MAGIC :: i32(1464992772)
BoosterDiagTelemetry :: struct {
    loco_mode_code: i32,
    imu_pitch_mrad: i32,
    body_vx_mm_s: i32,
    batt_soc_pct: i32,
    temp_max_mc: i32,
}
booster_diag_telemetry_sample :: proc() -> BoosterDiagTelemetry {
    return BoosterDiagTelemetry{ loco_mode_code = 2, imu_pitch_mrad = 12, body_vx_mm_s = 800, batt_soc_pct = 89, temp_max_mc = 41200 }
}
booster_diag_telemetry_validate :: proc(r: BoosterDiagTelemetry) -> bool {
    if r.loco_mode_code < 0 || r.loco_mode_code > 5 do return false
    if r.imu_pitch_mrad < -1570 || r.imu_pitch_mrad > 1570 do return false
    if r.body_vx_mm_s < -2000 || r.body_vx_mm_s > 2500 do return false
    if r.batt_soc_pct < 0 || r.batt_soc_pct > 100 do return false
    if r.temp_max_mc < -10000 || r.temp_max_mc > 95000 do return false
    return true
}
booster_diag_telemetry_encode :: proc(r: BoosterDiagTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !booster_diag_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, BoosterDiagTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.loco_mode_code)
    wros_write_i32_le(out, 8, r.imu_pitch_mrad)
    wros_write_i32_le(out, 12, r.body_vx_mm_s)
    wros_write_i32_le(out, 16, r.batt_soc_pct)
    wros_write_i32_le(out, 20, r.temp_max_mc)
    return 24, true
}
booster_diag_telemetry_decode :: proc(data: []u8) -> (BoosterDiagTelemetry, bool) {
    r: BoosterDiagTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != BoosterDiagTelemetry_MAGIC do return r, false
    r.loco_mode_code = wros_read_i32_le(data, 4)
    r.imu_pitch_mrad = wros_read_i32_le(data, 8)
    r.body_vx_mm_s = wros_read_i32_le(data, 12)
    r.batt_soc_pct = wros_read_i32_le(data, 16)
    r.temp_max_mc = wros_read_i32_le(data, 20)
    return r, booster_diag_telemetry_validate(r)
}

BoosterLocoModeClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
booster_loco_mode_client_init :: proc(client: RobotClient) -> BoosterLocoModeClient {
    return BoosterLocoModeClient{ client = client, next_seq = 1 }
}
booster_loco_mode_client_change_locomotion_mode :: proc(s: ^BoosterLocoModeClient, cmd: BoosterLocoModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := booster_loco_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

BoosterLowMotorClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
booster_low_motor_client_init :: proc(client: RobotClient) -> BoosterLowMotorClient {
    return BoosterLowMotorClient{ client = client, next_seq = 1 }
}
booster_low_motor_client_publish_low_level_motor_cmd :: proc(s: ^BoosterLowMotorClient, cmd: BoosterLowMotorCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := booster_low_motor_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

BoosterHeadHandAuxClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
booster_head_hand_aux_client_init :: proc(client: RobotClient) -> BoosterHeadHandAuxClient {
    return BoosterHeadHandAuxClient{ client = client, next_seq = 1 }
}
booster_head_hand_aux_client_rotate_head_and_control_hand :: proc(s: ^BoosterHeadHandAuxClient, cmd: BoosterHeadHandAuxCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := booster_head_hand_aux_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

BoosterDiagTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
booster_diag_telemetry_client_init :: proc(client: RobotClient) -> BoosterDiagTelemetryClient {
    return BoosterDiagTelemetryClient{ client = client, next_seq = 1 }
}
booster_diag_telemetry_client_decode_imu_and_motor_diag :: proc(s: ^BoosterDiagTelemetryClient, cmd: BoosterDiagTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := booster_diag_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",booster_interface,booster_robotics_sdk,"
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
MUJOCO_JOINT :: "AAHead_yaw"
MUJOCO_ACTUATOR :: "AAHead_yaw"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 30
MUJOCO_NV :: 29
MUJOCO_NU :: 23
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
