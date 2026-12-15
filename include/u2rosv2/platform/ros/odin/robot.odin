package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.ros.v1"
DEFAULT_VERSION :: u32(131072)
DEFAULT_PROFILE_ID :: u32(2483816442)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 2
OFFICIAL_RECORD_COUNT :: 16
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 6
ROUTE_SAMPLE_COUNT :: 6
FEEDBACK_ROUTE_COUNT :: 2
COMMAND_ROUTE_COUNT :: 4
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_COMMON_2_0_0 :: u32(2483816442)
PROFILE_ROS1_1_15_0 :: u32(3097326217)
WIRE_TYPE_GEOMETRY_MSGS_QUATERNION :: u32(1)
CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2 :: i32(1)
CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1 :: i32(2)
CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL :: i32(3)
CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES :: i32(32)
CONST_TF2_ROS_TF_STATIC_TRUE :: i32(1)
CONST_TF2_ROS_TF_STATIC_FALSE :: i32(0)
CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING :: i32(1)
CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE :: i32(1)
CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES :: i32(56)
CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES :: i32(56)
CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING :: i32(2)
CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL :: i32(4)
CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE :: i32(0)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",geometry_msgs/Quaternion,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/WrenchStamped,tf2_msgs/msg/TFMessage,tf2_msgs/srv/FrameGraph_Request,tf2_msgs/srv/FrameGraph_Response,sensor_msgs/msg/JointState,nav_msgs/msg/Odometry,std_msgs/msg/Header,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros/read,/ros/read,/ros/publish,/ros/call,/ros/publish,/ros/call,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros/publish,/ros/call,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.ros.v1"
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
    wire: [39]u8,
    positions: [4]int,
    wire_len: int,
    x: f64,
    y: f64,
    z: f64,
    w: f64,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        x = 0.5,
        y = -0.5,
        z = 0.5,
        w = 0.5,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_x, ok_x := read_x(data, &rec.positions[0])
    if !ok_x do return rec, false
    rec.x = v_x
    v_y, ok_y := read_y(data, &rec.positions[1])
    if !ok_y do return rec, false
    rec.y = v_y
    v_z, ok_z := read_z(data, &rec.positions[2])
    if !ok_z do return rec, false
    rec.z = v_z
    v_w, ok_w := read_w(data, &rec.positions[3])
    if !ok_w do return rec, false
    rec.w = v_w
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 4
    if at0 < 0 || at0 > size - 8 do return 0, false
    b_x := transmute(u64)rec.x
    out[at0 + 0] = u8((b_x >> uint(0)) & 0xff)
    out[at0 + 1] = u8((b_x >> uint(8)) & 0xff)
    out[at0 + 2] = u8((b_x >> uint(16)) & 0xff)
    out[at0 + 3] = u8((b_x >> uint(24)) & 0xff)
    out[at0 + 4] = u8((b_x >> uint(32)) & 0xff)
    out[at0 + 5] = u8((b_x >> uint(40)) & 0xff)
    out[at0 + 6] = u8((b_x >> uint(48)) & 0xff)
    out[at0 + 7] = u8((b_x >> uint(56)) & 0xff)
    if size != 32 && out[1] == 0 {
        for k in 0..<4 {
            out[at0+k], out[at0+7-k] = out[at0+7-k], out[at0+k]
        }
    }
    at1 := rec.positions[1] if rec.wire_len != 0 else 12
    if at1 < 0 || at1 > size - 8 do return 0, false
    b_y := transmute(u64)rec.y
    out[at1 + 0] = u8((b_y >> uint(0)) & 0xff)
    out[at1 + 1] = u8((b_y >> uint(8)) & 0xff)
    out[at1 + 2] = u8((b_y >> uint(16)) & 0xff)
    out[at1 + 3] = u8((b_y >> uint(24)) & 0xff)
    out[at1 + 4] = u8((b_y >> uint(32)) & 0xff)
    out[at1 + 5] = u8((b_y >> uint(40)) & 0xff)
    out[at1 + 6] = u8((b_y >> uint(48)) & 0xff)
    out[at1 + 7] = u8((b_y >> uint(56)) & 0xff)
    if size != 32 && out[1] == 0 {
        for k in 0..<4 {
            out[at1+k], out[at1+7-k] = out[at1+7-k], out[at1+k]
        }
    }
    at2 := rec.positions[2] if rec.wire_len != 0 else 20
    if at2 < 0 || at2 > size - 8 do return 0, false
    b_z := transmute(u64)rec.z
    out[at2 + 0] = u8((b_z >> uint(0)) & 0xff)
    out[at2 + 1] = u8((b_z >> uint(8)) & 0xff)
    out[at2 + 2] = u8((b_z >> uint(16)) & 0xff)
    out[at2 + 3] = u8((b_z >> uint(24)) & 0xff)
    out[at2 + 4] = u8((b_z >> uint(32)) & 0xff)
    out[at2 + 5] = u8((b_z >> uint(40)) & 0xff)
    out[at2 + 6] = u8((b_z >> uint(48)) & 0xff)
    out[at2 + 7] = u8((b_z >> uint(56)) & 0xff)
    if size != 32 && out[1] == 0 {
        for k in 0..<4 {
            out[at2+k], out[at2+7-k] = out[at2+7-k], out[at2+k]
        }
    }
    at3 := rec.positions[3] if rec.wire_len != 0 else 28
    if at3 < 0 || at3 > size - 8 do return 0, false
    b_w := transmute(u64)rec.w
    out[at3 + 0] = u8((b_w >> uint(0)) & 0xff)
    out[at3 + 1] = u8((b_w >> uint(8)) & 0xff)
    out[at3 + 2] = u8((b_w >> uint(16)) & 0xff)
    out[at3 + 3] = u8((b_w >> uint(24)) & 0xff)
    out[at3 + 4] = u8((b_w >> uint(32)) & 0xff)
    out[at3 + 5] = u8((b_w >> uint(40)) & 0xff)
    out[at3 + 6] = u8((b_w >> uint(48)) & 0xff)
    out[at3 + 7] = u8((b_w >> uint(56)) & 0xff)
    if size != 32 && out[1] == 0 {
        for k in 0..<4 {
            out[at3+k], out[at3+7-k] = out[at3+7-k], out[at3+k]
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
    raw: [39]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 8
DOMAIN_CONTROL_HZ :: 200
ROS_BRIDGE_INACTIVE :: i32(0)
ROS_BRIDGE_ROS1_TO_ROS2 :: i32(1)
ROS_BRIDGE_ROS2_TO_ROS1 :: i32(2)
ROS_BRIDGE_BIDIRECTIONAL :: i32(3)
ROS_QOS_RELIABLE :: i32(1)
ROS_QOS_BEST_EFFORT :: i32(2)
ROS_TF_STATIC :: i32(1)
ROS_TF_DYNAMIC :: i32(0)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

RosBridgeRouteModeCmd_MAGIC :: i32(1464998657)
RosBridgeRouteModeCmd :: struct {
    bridge_dir_code: i32,
    qos_reliability: i32,
    latch_durability: i32,
    queue_depth: i32,
    bridge_channel_id: i32,
}
ros_bridge_route_mode_cmd_sample :: proc() -> RosBridgeRouteModeCmd {
    return RosBridgeRouteModeCmd{ bridge_dir_code = 3, qos_reliability = 1, latch_durability = 1, queue_depth = 16, bridge_channel_id = 1 }
}
ros_bridge_route_mode_cmd_validate :: proc(r: RosBridgeRouteModeCmd) -> bool {
    if r.bridge_dir_code < 0 || r.bridge_dir_code > 3 do return false
    if r.qos_reliability < 1 || r.qos_reliability > 2 do return false
    if r.latch_durability < 0 || r.latch_durability > 2 do return false
    if r.queue_depth < 1 || r.queue_depth > 1024 do return false
    if r.bridge_channel_id < 1 || r.bridge_channel_id > 4096 do return false
    return true
}
ros_bridge_route_mode_cmd_encode :: proc(r: RosBridgeRouteModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros_bridge_route_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, RosBridgeRouteModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.bridge_dir_code)
    wros_write_i32_le(out, 8, r.qos_reliability)
    wros_write_i32_le(out, 12, r.latch_durability)
    wros_write_i32_le(out, 16, r.queue_depth)
    wros_write_i32_le(out, 20, r.bridge_channel_id)
    return 24, true
}
ros_bridge_route_mode_cmd_decode :: proc(data: []u8) -> (RosBridgeRouteModeCmd, bool) {
    r: RosBridgeRouteModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != RosBridgeRouteModeCmd_MAGIC do return r, false
    r.bridge_dir_code = wros_read_i32_le(data, 4)
    r.qos_reliability = wros_read_i32_le(data, 8)
    r.latch_durability = wros_read_i32_le(data, 12)
    r.queue_depth = wros_read_i32_le(data, 16)
    r.bridge_channel_id = wros_read_i32_le(data, 20)
    return r, ros_bridge_route_mode_cmd_validate(r)
}

RosTf2TransformFrameCmd_MAGIC :: i32(1464998658)
RosTf2TransformFrameCmd :: struct {
    tf_static_bit: i32,
    quat_x_milli: i32,
    quat_y_milli: i32,
    quat_z_milli: i32,
    quat_w_milli: i32,
}
ros_tf2_transform_frame_cmd_sample :: proc() -> RosTf2TransformFrameCmd {
    return RosTf2TransformFrameCmd{ tf_static_bit = 0, quat_x_milli = 0, quat_y_milli = 0, quat_z_milli = 707, quat_w_milli = 707 }
}
ros_tf2_transform_frame_cmd_validate :: proc(r: RosTf2TransformFrameCmd) -> bool {
    if r.tf_static_bit < 0 || r.tf_static_bit > 1 do return false
    if r.quat_x_milli < -1000 || r.quat_x_milli > 1000 do return false
    if r.quat_y_milli < -1000 || r.quat_y_milli > 1000 do return false
    if r.quat_z_milli < -1000 || r.quat_z_milli > 1000 do return false
    if r.quat_w_milli < -1000 || r.quat_w_milli > 1000 do return false
    return true
}
ros_tf2_transform_frame_cmd_encode :: proc(r: RosTf2TransformFrameCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros_tf2_transform_frame_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, RosTf2TransformFrameCmd_MAGIC)
    wros_write_i32_le(out, 4, r.tf_static_bit)
    wros_write_i32_le(out, 8, r.quat_x_milli)
    wros_write_i32_le(out, 12, r.quat_y_milli)
    wros_write_i32_le(out, 16, r.quat_z_milli)
    wros_write_i32_le(out, 20, r.quat_w_milli)
    return 24, true
}
ros_tf2_transform_frame_cmd_decode :: proc(data: []u8) -> (RosTf2TransformFrameCmd, bool) {
    r: RosTf2TransformFrameCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != RosTf2TransformFrameCmd_MAGIC do return r, false
    r.tf_static_bit = wros_read_i32_le(data, 4)
    r.quat_x_milli = wros_read_i32_le(data, 8)
    r.quat_y_milli = wros_read_i32_le(data, 12)
    r.quat_z_milli = wros_read_i32_le(data, 16)
    r.quat_w_milli = wros_read_i32_le(data, 20)
    return r, ros_tf2_transform_frame_cmd_validate(r)
}

RosRelayTopicCmd_MAGIC :: i32(1464998659)
RosRelayTopicCmd :: struct {
    topic_hash_mod: i32,
    payload_cap_bytes: i32,
    big_endian_bit: i32,
    rmw_wrap_bit: i32,
    throttle_hz: i32,
}
ros_relay_topic_cmd_sample :: proc() -> RosRelayTopicCmd {
    return RosRelayTopicCmd{ topic_hash_mod = 1042, payload_cap_bytes = 512, big_endian_bit = 0, rmw_wrap_bit = 1, throttle_hz = 50 }
}
ros_relay_topic_cmd_validate :: proc(r: RosRelayTopicCmd) -> bool {
    if r.topic_hash_mod < 1 || r.topic_hash_mod > 999999 do return false
    if r.payload_cap_bytes < 8 || r.payload_cap_bytes > 65536 do return false
    if r.big_endian_bit < 0 || r.big_endian_bit > 1 do return false
    if r.rmw_wrap_bit < 0 || r.rmw_wrap_bit > 1 do return false
    if r.throttle_hz < 1 || r.throttle_hz > 1000 do return false
    return true
}
ros_relay_topic_cmd_encode :: proc(r: RosRelayTopicCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros_relay_topic_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, RosRelayTopicCmd_MAGIC)
    wros_write_i32_le(out, 4, r.topic_hash_mod)
    wros_write_i32_le(out, 8, r.payload_cap_bytes)
    wros_write_i32_le(out, 12, r.big_endian_bit)
    wros_write_i32_le(out, 16, r.rmw_wrap_bit)
    wros_write_i32_le(out, 20, r.throttle_hz)
    return 24, true
}
ros_relay_topic_cmd_decode :: proc(data: []u8) -> (RosRelayTopicCmd, bool) {
    r: RosRelayTopicCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != RosRelayTopicCmd_MAGIC do return r, false
    r.topic_hash_mod = wros_read_i32_le(data, 4)
    r.payload_cap_bytes = wros_read_i32_le(data, 8)
    r.big_endian_bit = wros_read_i32_le(data, 12)
    r.rmw_wrap_bit = wros_read_i32_le(data, 16)
    r.throttle_hz = wros_read_i32_le(data, 20)
    return r, ros_relay_topic_cmd_validate(r)
}

RosBridgeTelemetry_MAGIC :: i32(1464998660)
RosBridgeTelemetry :: struct {
    bridge_dir_code: i32,
    tx_msg_count: i32,
    drop_count: i32,
    transcode_lat_us: i32,
    clock_skew_us: i32,
}
ros_bridge_telemetry_sample :: proc() -> RosBridgeTelemetry {
    return RosBridgeTelemetry{ bridge_dir_code = 3, tx_msg_count = 1024, drop_count = 0, transcode_lat_us = 18, clock_skew_us = 4 }
}
ros_bridge_telemetry_validate :: proc(r: RosBridgeTelemetry) -> bool {
    if r.bridge_dir_code < 0 || r.bridge_dir_code > 3 do return false
    if r.tx_msg_count < 0 || r.tx_msg_count > 10000000 do return false
    if r.drop_count < 0 || r.drop_count > 100000 do return false
    if r.transcode_lat_us < 1 || r.transcode_lat_us > 50000 do return false
    if r.clock_skew_us < -100000 || r.clock_skew_us > 100000 do return false
    return true
}
ros_bridge_telemetry_encode :: proc(r: RosBridgeTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros_bridge_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, RosBridgeTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.bridge_dir_code)
    wros_write_i32_le(out, 8, r.tx_msg_count)
    wros_write_i32_le(out, 12, r.drop_count)
    wros_write_i32_le(out, 16, r.transcode_lat_us)
    wros_write_i32_le(out, 20, r.clock_skew_us)
    return 24, true
}
ros_bridge_telemetry_decode :: proc(data: []u8) -> (RosBridgeTelemetry, bool) {
    r: RosBridgeTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != RosBridgeTelemetry_MAGIC do return r, false
    r.bridge_dir_code = wros_read_i32_le(data, 4)
    r.tx_msg_count = wros_read_i32_le(data, 8)
    r.drop_count = wros_read_i32_le(data, 12)
    r.transcode_lat_us = wros_read_i32_le(data, 16)
    r.clock_skew_us = wros_read_i32_le(data, 20)
    return r, ros_bridge_telemetry_validate(r)
}

RosBridgeLifecycleClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros_bridge_lifecycle_client_init :: proc(client: RobotClient) -> RosBridgeLifecycleClient {
    return RosBridgeLifecycleClient{ client = client, next_seq = 1 }
}
ros_bridge_lifecycle_client_configure_bridge_direction :: proc(s: ^RosBridgeLifecycleClient, cmd: RosBridgeRouteModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros_bridge_route_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

RosTf2TransformClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros_tf2_transform_client_init :: proc(client: RobotClient) -> RosTf2TransformClient {
    return RosTf2TransformClient{ client = client, next_seq = 1 }
}
ros_tf2_transform_client_broadcast_transform_quaternion :: proc(s: ^RosTf2TransformClient, cmd: RosTf2TransformFrameCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros_tf2_transform_frame_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

RosRelayChannelClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros_relay_channel_client_init :: proc(client: RobotClient) -> RosRelayChannelClient {
    return RosRelayChannelClient{ client = client, next_seq = 1 }
}
ros_relay_channel_client_transcode_and_relay_topic :: proc(s: ^RosRelayChannelClient, cmd: RosRelayTopicCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros_relay_topic_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

RosBridgeTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros_bridge_telemetry_client_init :: proc(client: RobotClient) -> RosBridgeTelemetryClient {
    return RosBridgeTelemetryClient{ client = client, next_seq = 1 }
}
ros_bridge_telemetry_client_decode_bridge_health :: proc(s: ^RosBridgeTelemetryClient, cmd: RosBridgeTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros_bridge_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",BridgeFactory::create_bridge,BridgeFactory::convert_ros1_to_ros2,BridgeFactory::convert_ros2_to_ros1,TransformBroadcaster::sendTransform,StaticTransformBroadcaster::sendTransform,BufferCore::lookupTransform,Quaternion::normalize,Quaternion::toMatrix,Header::stampNow,Header::setFrameId,Odometry::getPose,BridgeStats::getDroppedCount,BufferCore::canTransform,TransformBroadcaster::sendTransforms,Quaternion::fromRPY,BridgeFactory::destroy_bridge,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",geometry_msgs,tf2_msgs,sensor_msgs,ros1_bridge,"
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
MUJOCO_JOINT :: "right_j0"
MUJOCO_ACTUATOR :: "a0"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 7
MUJOCO_NV :: 7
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
