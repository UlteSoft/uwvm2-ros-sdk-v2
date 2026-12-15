package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.ros1.v1"
DEFAULT_VERSION :: u32(69376)
DEFAULT_PROFILE_ID :: u32(2787983830)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 1
OFFICIAL_RECORD_COUNT :: 20
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 3
ROUTE_SAMPLE_COUNT :: 3
FEEDBACK_ROUTE_COUNT :: 1
COMMAND_ROUTE_COUNT :: 2
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_NOETIC_1_15_0 :: u32(2787983830)
WIRE_TYPE_STD_MSGS_TIME :: u32(1)
CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING :: i32(0)
CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE :: i32(1)
CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED :: i32(2)
CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED :: i32(3)
CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED :: i32(4)
CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED :: i32(5)
CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY :: i32(1)
CONST_STD_MSGS_TIME_TIME_WIRE_BYTES :: i32(8)
CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING :: i32(7)
CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED :: i32(8)
CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST :: i32(9)
CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE :: i32(2)
CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES :: i32(8)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",std_msgs/Time,std_msgs/Duration,std_msgs/Header,std_msgs/String,std_msgs/Bool,std_msgs/Float64MultiArray,std_srvs/EmptyRequest,std_srvs/EmptyResponse,std_srvs/SetBoolRequest,std_srvs/SetBoolResponse,std_srvs/TriggerRequest,std_srvs/TriggerResponse,actionlib_msgs/GoalID,actionlib_msgs/GoalStatus,actionlib_msgs/GoalStatusArray,std_srvs/SetBool,std_srvs/Trigger,actionlib_msgs/GoalIDArray,rosgraph_msgs/Log,geometry_msgs/Twist,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros1/read,/ros1/call,/ros1/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros1/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros1/call,/ros1/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.ros1.v1"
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
    wire: [8]u8,
    positions: [2]int,
    wire_len: int,
    data_sec: u32,
    data_nsec: u32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        data_sec = 301,
        data_nsec = 750000000,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_data_sec, ok_data_sec := read_data_sec(data, &rec.positions[0])
    if !ok_data_sec do return rec, false
    rec.data_sec = v_data_sec
    v_data_nsec, ok_data_nsec := read_data_nsec(data, &rec.positions[1])
    if !ok_data_nsec do return rec, false
    rec.data_nsec = v_data_nsec
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 0
    if at0 < 0 || at0 > size - 4 do return 0, false
    out[at0 + 0] = u8((u64(rec.data_sec) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(rec.data_sec) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(rec.data_sec) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(rec.data_sec) >> uint(24)) & 0xff)
    at1 := rec.positions[1] if rec.wire_len != 0 else 4
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.data_nsec) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.data_nsec) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.data_nsec) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.data_nsec) >> uint(24)) & 0xff)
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
    raw: [8]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 8
DOMAIN_CONTROL_HZ :: 200
ROS1_NODE_STOPPED :: i32(0)
ROS1_NODE_SPINNING :: i32(1)
ROS1_TCP_NODELAY :: i32(1)
ROS1_LATCH_TRUE :: i32(1)
ROS1_GOAL_PENDING :: i32(0)
ROS1_GOAL_ACTIVE :: i32(1)
ROS1_GOAL_SUCCEEDED :: i32(3)
ROS1_PARAM_FOUND :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

Ros1NodeLifecycleCmd_MAGIC :: i32(1464998913)
Ros1NodeLifecycleCmd :: struct {
    spin_mode_code: i32,
    spin_rate_hz: i32,
    tcp_nodelay_bit: i32,
    param_cache_kb: i32,
    master_poll_ms: i32,
}
ros1_node_lifecycle_cmd_sample :: proc() -> Ros1NodeLifecycleCmd {
    return Ros1NodeLifecycleCmd{ spin_mode_code = 1, spin_rate_hz = 100, tcp_nodelay_bit = 1, param_cache_kb = 64, master_poll_ms = 500 }
}
ros1_node_lifecycle_cmd_validate :: proc(r: Ros1NodeLifecycleCmd) -> bool {
    if r.spin_mode_code < 0 || r.spin_mode_code > 2 do return false
    if r.spin_rate_hz < 1 || r.spin_rate_hz > 1000 do return false
    if r.tcp_nodelay_bit < 0 || r.tcp_nodelay_bit > 1 do return false
    if r.param_cache_kb < 1 || r.param_cache_kb > 4096 do return false
    if r.master_poll_ms < 10 || r.master_poll_ms > 10000 do return false
    return true
}
ros1_node_lifecycle_cmd_encode :: proc(r: Ros1NodeLifecycleCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros1_node_lifecycle_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, Ros1NodeLifecycleCmd_MAGIC)
    wros_write_i32_le(out, 4, r.spin_mode_code)
    wros_write_i32_le(out, 8, r.spin_rate_hz)
    wros_write_i32_le(out, 12, r.tcp_nodelay_bit)
    wros_write_i32_le(out, 16, r.param_cache_kb)
    wros_write_i32_le(out, 20, r.master_poll_ms)
    return 24, true
}
ros1_node_lifecycle_cmd_decode :: proc(data: []u8) -> (Ros1NodeLifecycleCmd, bool) {
    r: Ros1NodeLifecycleCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != Ros1NodeLifecycleCmd_MAGIC do return r, false
    r.spin_mode_code = wros_read_i32_le(data, 4)
    r.spin_rate_hz = wros_read_i32_le(data, 8)
    r.tcp_nodelay_bit = wros_read_i32_le(data, 12)
    r.param_cache_kb = wros_read_i32_le(data, 16)
    r.master_poll_ms = wros_read_i32_le(data, 20)
    return r, ros1_node_lifecycle_cmd_validate(r)
}

Ros1TopicPublishCmd_MAGIC :: i32(1464998914)
Ros1TopicPublishCmd :: struct {
    queue_size_msgs: i32,
    latch_flag_bit: i32,
    header_seq_num: i32,
    stamp_sec: i32,
    stamp_subsec_us: i32,
}
ros1_topic_publish_cmd_sample :: proc() -> Ros1TopicPublishCmd {
    return Ros1TopicPublishCmd{ queue_size_msgs = 10, latch_flag_bit = 0, header_seq_num = 42, stamp_sec = 1700000, stamp_subsec_us = 25000 }
}
ros1_topic_publish_cmd_validate :: proc(r: Ros1TopicPublishCmd) -> bool {
    if r.queue_size_msgs < 1 || r.queue_size_msgs > 1024 do return false
    if r.latch_flag_bit < 0 || r.latch_flag_bit > 1 do return false
    if r.header_seq_num < 0 || r.header_seq_num > 10000000 do return false
    if r.stamp_sec < 0 || r.stamp_sec > 10000000 do return false
    if r.stamp_subsec_us < 0 || r.stamp_subsec_us > 999999 do return false
    return true
}
ros1_topic_publish_cmd_encode :: proc(r: Ros1TopicPublishCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros1_topic_publish_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, Ros1TopicPublishCmd_MAGIC)
    wros_write_i32_le(out, 4, r.queue_size_msgs)
    wros_write_i32_le(out, 8, r.latch_flag_bit)
    wros_write_i32_le(out, 12, r.header_seq_num)
    wros_write_i32_le(out, 16, r.stamp_sec)
    wros_write_i32_le(out, 20, r.stamp_subsec_us)
    return 24, true
}
ros1_topic_publish_cmd_decode :: proc(data: []u8) -> (Ros1TopicPublishCmd, bool) {
    r: Ros1TopicPublishCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != Ros1TopicPublishCmd_MAGIC do return r, false
    r.queue_size_msgs = wros_read_i32_le(data, 4)
    r.latch_flag_bit = wros_read_i32_le(data, 8)
    r.header_seq_num = wros_read_i32_le(data, 12)
    r.stamp_sec = wros_read_i32_le(data, 16)
    r.stamp_subsec_us = wros_read_i32_le(data, 20)
    return r, ros1_topic_publish_cmd_validate(r)
}

Ros1ServiceGoalCmd_MAGIC :: i32(1464998915)
Ros1ServiceGoalCmd :: struct {
    rpc_kind_code: i32,
    goal_id_num: i32,
    wait_timeout_ms: i32,
    persistent_bit: i32,
    preempt_req_bit: i32,
}
ros1_service_goal_cmd_sample :: proc() -> Ros1ServiceGoalCmd {
    return Ros1ServiceGoalCmd{ rpc_kind_code = 1, goal_id_num = 77, wait_timeout_ms = 2000, persistent_bit = 1, preempt_req_bit = 0 }
}
ros1_service_goal_cmd_validate :: proc(r: Ros1ServiceGoalCmd) -> bool {
    if r.rpc_kind_code < 1 || r.rpc_kind_code > 2 do return false
    if r.goal_id_num < 1 || r.goal_id_num > 999999 do return false
    if r.wait_timeout_ms < 10 || r.wait_timeout_ms > 60000 do return false
    if r.persistent_bit < 0 || r.persistent_bit > 1 do return false
    if r.preempt_req_bit < 0 || r.preempt_req_bit > 1 do return false
    return true
}
ros1_service_goal_cmd_encode :: proc(r: Ros1ServiceGoalCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros1_service_goal_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, Ros1ServiceGoalCmd_MAGIC)
    wros_write_i32_le(out, 4, r.rpc_kind_code)
    wros_write_i32_le(out, 8, r.goal_id_num)
    wros_write_i32_le(out, 12, r.wait_timeout_ms)
    wros_write_i32_le(out, 16, r.persistent_bit)
    wros_write_i32_le(out, 20, r.preempt_req_bit)
    return 24, true
}
ros1_service_goal_cmd_decode :: proc(data: []u8) -> (Ros1ServiceGoalCmd, bool) {
    r: Ros1ServiceGoalCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != Ros1ServiceGoalCmd_MAGIC do return r, false
    r.rpc_kind_code = wros_read_i32_le(data, 4)
    r.goal_id_num = wros_read_i32_le(data, 8)
    r.wait_timeout_ms = wros_read_i32_le(data, 12)
    r.persistent_bit = wros_read_i32_le(data, 16)
    r.preempt_req_bit = wros_read_i32_le(data, 20)
    return r, ros1_service_goal_cmd_validate(r)
}

Ros1MasterGraphTelemetry_MAGIC :: i32(1464998916)
Ros1MasterGraphTelemetry :: struct {
    node_state_code: i32,
    time_sec: i32,
    time_subsec_us: i32,
    sub_count: i32,
    dropped_msgs: i32,
}
ros1_master_graph_telemetry_sample :: proc() -> Ros1MasterGraphTelemetry {
    return Ros1MasterGraphTelemetry{ node_state_code = 1, time_sec = 1700000, time_subsec_us = 50000, sub_count = 4, dropped_msgs = 0 }
}
ros1_master_graph_telemetry_validate :: proc(r: Ros1MasterGraphTelemetry) -> bool {
    if r.node_state_code < 0 || r.node_state_code > 2 do return false
    if r.time_sec < 0 || r.time_sec > 10000000 do return false
    if r.time_subsec_us < 0 || r.time_subsec_us > 999999 do return false
    if r.sub_count < 0 || r.sub_count > 512 do return false
    if r.dropped_msgs < 0 || r.dropped_msgs > 100000 do return false
    return true
}
ros1_master_graph_telemetry_encode :: proc(r: Ros1MasterGraphTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros1_master_graph_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, Ros1MasterGraphTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.node_state_code)
    wros_write_i32_le(out, 8, r.time_sec)
    wros_write_i32_le(out, 12, r.time_subsec_us)
    wros_write_i32_le(out, 16, r.sub_count)
    wros_write_i32_le(out, 20, r.dropped_msgs)
    return 24, true
}
ros1_master_graph_telemetry_decode :: proc(data: []u8) -> (Ros1MasterGraphTelemetry, bool) {
    r: Ros1MasterGraphTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != Ros1MasterGraphTelemetry_MAGIC do return r, false
    r.node_state_code = wros_read_i32_le(data, 4)
    r.time_sec = wros_read_i32_le(data, 8)
    r.time_subsec_us = wros_read_i32_le(data, 12)
    r.sub_count = wros_read_i32_le(data, 16)
    r.dropped_msgs = wros_read_i32_le(data, 20)
    return r, ros1_master_graph_telemetry_validate(r)
}

Ros1NodeHandleClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros1_node_handle_client_init :: proc(client: RobotClient) -> Ros1NodeHandleClient {
    return Ros1NodeHandleClient{ client = client, next_seq = 1 }
}
ros1_node_handle_client_init_node_handle_and_rate :: proc(s: ^Ros1NodeHandleClient, cmd: Ros1NodeLifecycleCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros1_node_lifecycle_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

Ros1TopicPublisherClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros1_topic_publisher_client_init :: proc(client: RobotClient) -> Ros1TopicPublisherClient {
    return Ros1TopicPublisherClient{ client = client, next_seq = 1 }
}
ros1_topic_publisher_client_publish_ros1_message :: proc(s: ^Ros1TopicPublisherClient, cmd: Ros1TopicPublishCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros1_topic_publish_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

Ros1ServiceActionClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros1_service_action_client_init :: proc(client: RobotClient) -> Ros1ServiceActionClient {
    return Ros1ServiceActionClient{ client = client, next_seq = 1 }
}
ros1_service_action_client_call_service_or_action_goal :: proc(s: ^Ros1ServiceActionClient, cmd: Ros1ServiceGoalCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros1_service_goal_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

Ros1GraphTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros1_graph_telemetry_client_init :: proc(client: RobotClient) -> Ros1GraphTelemetryClient {
    return Ros1GraphTelemetryClient{ client = client, next_seq = 1 }
}
ros1_graph_telemetry_client_decode_ros1_time_and_stats :: proc(s: ^Ros1GraphTelemetryClient, cmd: Ros1MasterGraphTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros1_master_graph_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",ros::init,ros::NodeHandle::advertise,ros::NodeHandle::subscribe,ros::NodeHandle::serviceClient,ros::NodeHandle::advertiseService,ros::NodeHandle::getParam,ros::NodeHandle::setParam,ros::Publisher::publish,ros::ServiceClient::call,ros::Time::now,ros::Rate::sleep,ros::spinOnce,actionlib::SimpleActionClient::sendGoal,actionlib::SimpleActionClient::waitForResult,ros::shutdown,ros::Duration::sleep,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",roscpp,std_msgs,std_srvs,actionlib_msgs,"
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
MUJOCO_JOINT :: "shoulder_pan_joint"
MUJOCO_ACTUATOR :: "shoulder_pan"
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
