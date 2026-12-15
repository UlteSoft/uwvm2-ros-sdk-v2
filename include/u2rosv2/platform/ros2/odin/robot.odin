package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.ros2.v1"
DEFAULT_VERSION :: u32(131072)
DEFAULT_PROFILE_ID :: u32(1436092777)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 6
PROFILE_COUNT :: 4
OFFICIAL_RECORD_COUNT :: 21
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 17
ROUTE_SAMPLE_COUNT :: 12
FEEDBACK_ROUTE_COUNT :: 13
COMMAND_ROUTE_COUNT :: 4
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_HUMBLE_2_0_0 :: u32(3154917560)
PROFILE_JAZZY_2_0_0 :: u32(1436092777)
PROFILE_KHI_ROS2_1_0_0 :: u32(2383469745)
PROFILE_MELFA_ROS2_1_0_0 :: u32(1090713434)
WIRE_TYPE_BUILTIN_INTERFACES_DURATION :: u32(1)
WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT :: u32(391925530)
WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO :: u32(1673698667)
WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE :: u32(3875915072)
WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE :: u32(3450438218)
WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE :: u32(1865653082)
CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED :: i32(1)
CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE :: i32(2)
CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE :: i32(3)
CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED :: i32(4)
CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE :: i32(1)
CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE :: i32(3)
CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING :: i32(2)
CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED :: i32(4)
CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE :: i32(4)
CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP :: i32(2)
CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN :: i32(5)
CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN :: i32(0)
CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED :: i32(6)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",builtin_interfaces/Duration,khi_msgs/msg/ActualCurrent,khi_msgs/msg/ErrorInfo,melfa_msgs/msg/ControlMode,melfa_msgs/msg/ControllerType,melfa_msgs/msg/GpioState,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,unique_identifier_msgs/msg/UUID,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros2/read,/ros2/read,/ros2/publish,/ros2/publish,/ros2/call,/ros2/call,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros2/read,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/ros2/publish,/ros2/call,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.ros2.v1"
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
    wire: [15]u8,
    positions: [2]int,
    wire_len: int,
    sec: i32,
    nanosec: u32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        sec = -2,
        nanosec = 300000000,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_sec, ok_sec := read_sec(data, &rec.positions[0])
    if !ok_sec do return rec, false
    rec.sec = v_sec
    v_nanosec, ok_nanosec := read_nanosec(data, &rec.positions[1])
    if !ok_nanosec do return rec, false
    rec.nanosec = v_nanosec
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 4
    if at0 < 0 || at0 > size - 4 do return 0, false
    out[at0 + 0] = u8((u64(rec.sec) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(rec.sec) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(rec.sec) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(rec.sec) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at0+k], out[at0+3-k] = out[at0+3-k], out[at0+k]
        }
    }
    at1 := rec.positions[1] if rec.wire_len != 0 else 8
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.nanosec) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.nanosec) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.nanosec) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.nanosec) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at1+k], out[at1+3-k] = out[at1+3-k], out[at1+k]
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
    raw: [15]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 8
DOMAIN_CONTROL_HZ :: 500
ROS2_LC_UNCONFIGURED :: i32(1)
ROS2_LC_INACTIVE :: i32(2)
ROS2_LC_ACTIVE :: i32(3)
ROS2_LC_FINALIZED :: i32(4)
ROS2_QOS_SYSTEM_DEFAULT :: i32(0)
ROS2_QOS_SENSOR_DATA :: i32(1)
ROS2_QOS_RELIABLE :: i32(1)
ROS2_ACTION_EXECUTING :: i32(2)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

Ros2LifecycleTransitionCmd_MAGIC :: i32(1464999169)
Ros2LifecycleTransitionCmd :: struct {
    transition_id: i32,
    target_state_id: i32,
    intra_process_bit: i32,
    executor_threads: i32,
    liveliness_ms: i32,
}
ros2_lifecycle_transition_cmd_sample :: proc() -> Ros2LifecycleTransitionCmd {
    return Ros2LifecycleTransitionCmd{ transition_id = 3, target_state_id = 3, intra_process_bit = 1, executor_threads = 1, liveliness_ms = 500 }
}
ros2_lifecycle_transition_cmd_validate :: proc(r: Ros2LifecycleTransitionCmd) -> bool {
    if r.transition_id < 1 || r.transition_id > 7 do return false
    if r.target_state_id < 1 || r.target_state_id > 4 do return false
    if r.intra_process_bit < 0 || r.intra_process_bit > 1 do return false
    if r.executor_threads < 1 || r.executor_threads > 16 do return false
    if r.liveliness_ms < 10 || r.liveliness_ms > 10000 do return false
    return true
}
ros2_lifecycle_transition_cmd_encode :: proc(r: Ros2LifecycleTransitionCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros2_lifecycle_transition_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, Ros2LifecycleTransitionCmd_MAGIC)
    wros_write_i32_le(out, 4, r.transition_id)
    wros_write_i32_le(out, 8, r.target_state_id)
    wros_write_i32_le(out, 12, r.intra_process_bit)
    wros_write_i32_le(out, 16, r.executor_threads)
    wros_write_i32_le(out, 20, r.liveliness_ms)
    return 24, true
}
ros2_lifecycle_transition_cmd_decode :: proc(data: []u8) -> (Ros2LifecycleTransitionCmd, bool) {
    r: Ros2LifecycleTransitionCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != Ros2LifecycleTransitionCmd_MAGIC do return r, false
    r.transition_id = wros_read_i32_le(data, 4)
    r.target_state_id = wros_read_i32_le(data, 8)
    r.intra_process_bit = wros_read_i32_le(data, 12)
    r.executor_threads = wros_read_i32_le(data, 16)
    r.liveliness_ms = wros_read_i32_le(data, 20)
    return r, ros2_lifecycle_transition_cmd_validate(r)
}

Ros2QosPublishCmd_MAGIC :: i32(1464999170)
Ros2QosPublishCmd :: struct {
    reliability_code: i32,
    durability_code: i32,
    history_depth: i32,
    deadline_ms: i32,
    duration_sec: i32,
}
ros2_qos_publish_cmd_sample :: proc() -> Ros2QosPublishCmd {
    return Ros2QosPublishCmd{ reliability_code = 1, durability_code = 1, history_depth = 10, deadline_ms = 20, duration_sec = 2 }
}
ros2_qos_publish_cmd_validate :: proc(r: Ros2QosPublishCmd) -> bool {
    if r.reliability_code < 0 || r.reliability_code > 2 do return false
    if r.durability_code < 0 || r.durability_code > 2 do return false
    if r.history_depth < 1 || r.history_depth > 1024 do return false
    if r.deadline_ms < 1 || r.deadline_ms > 10000 do return false
    if r.duration_sec < 0 || r.duration_sec > 86400 do return false
    return true
}
ros2_qos_publish_cmd_encode :: proc(r: Ros2QosPublishCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros2_qos_publish_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, Ros2QosPublishCmd_MAGIC)
    wros_write_i32_le(out, 4, r.reliability_code)
    wros_write_i32_le(out, 8, r.durability_code)
    wros_write_i32_le(out, 12, r.history_depth)
    wros_write_i32_le(out, 16, r.deadline_ms)
    wros_write_i32_le(out, 20, r.duration_sec)
    return 24, true
}
ros2_qos_publish_cmd_decode :: proc(data: []u8) -> (Ros2QosPublishCmd, bool) {
    r: Ros2QosPublishCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != Ros2QosPublishCmd_MAGIC do return r, false
    r.reliability_code = wros_read_i32_le(data, 4)
    r.durability_code = wros_read_i32_le(data, 8)
    r.history_depth = wros_read_i32_le(data, 12)
    r.deadline_ms = wros_read_i32_le(data, 16)
    r.duration_sec = wros_read_i32_le(data, 20)
    return r, ros2_qos_publish_cmd_validate(r)
}

Ros2ActionGoalCmd_MAGIC :: i32(1464999171)
Ros2ActionGoalCmd :: struct {
    goal_op_code: i32,
    uuid_tag_hi: i32,
    feedback_rate_hz: i32,
    timeout_ms: i32,
    cancel_all_bit: i32,
}
ros2_action_goal_cmd_sample :: proc() -> Ros2ActionGoalCmd {
    return Ros2ActionGoalCmd{ goal_op_code = 1, uuid_tag_hi = 2048, feedback_rate_hz = 50, timeout_ms = 5000, cancel_all_bit = 0 }
}
ros2_action_goal_cmd_validate :: proc(r: Ros2ActionGoalCmd) -> bool {
    if r.goal_op_code < 1 || r.goal_op_code > 4 do return false
    if r.uuid_tag_hi < 1 || r.uuid_tag_hi > 999999 do return false
    if r.feedback_rate_hz < 1 || r.feedback_rate_hz > 500 do return false
    if r.timeout_ms < 10 || r.timeout_ms > 60000 do return false
    if r.cancel_all_bit < 0 || r.cancel_all_bit > 1 do return false
    return true
}
ros2_action_goal_cmd_encode :: proc(r: Ros2ActionGoalCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros2_action_goal_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, Ros2ActionGoalCmd_MAGIC)
    wros_write_i32_le(out, 4, r.goal_op_code)
    wros_write_i32_le(out, 8, r.uuid_tag_hi)
    wros_write_i32_le(out, 12, r.feedback_rate_hz)
    wros_write_i32_le(out, 16, r.timeout_ms)
    wros_write_i32_le(out, 20, r.cancel_all_bit)
    return 24, true
}
ros2_action_goal_cmd_decode :: proc(data: []u8) -> (Ros2ActionGoalCmd, bool) {
    r: Ros2ActionGoalCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != Ros2ActionGoalCmd_MAGIC do return r, false
    r.goal_op_code = wros_read_i32_le(data, 4)
    r.uuid_tag_hi = wros_read_i32_le(data, 8)
    r.feedback_rate_hz = wros_read_i32_le(data, 12)
    r.timeout_ms = wros_read_i32_le(data, 16)
    r.cancel_all_bit = wros_read_i32_le(data, 20)
    return r, ros2_action_goal_cmd_validate(r)
}

Ros2ExecutorTelemetry_MAGIC :: i32(1464999172)
Ros2ExecutorTelemetry :: struct {
    lifecycle_state_id: i32,
    dur_sec: i32,
    dur_subsec_us: i32,
    qos_deadline_missed: i32,
    executor_jitter_us: i32,
}
ros2_executor_telemetry_sample :: proc() -> Ros2ExecutorTelemetry {
    return Ros2ExecutorTelemetry{ lifecycle_state_id = 3, dur_sec = 4, dur_subsec_us = 50000, qos_deadline_missed = 0, executor_jitter_us = 42 }
}
ros2_executor_telemetry_validate :: proc(r: Ros2ExecutorTelemetry) -> bool {
    if r.lifecycle_state_id < 1 || r.lifecycle_state_id > 4 do return false
    if r.dur_sec < -1000000 || r.dur_sec > 1000000 do return false
    if r.dur_subsec_us < 0 || r.dur_subsec_us > 999999 do return false
    if r.qos_deadline_missed < 0 || r.qos_deadline_missed > 10000 do return false
    if r.executor_jitter_us < 0 || r.executor_jitter_us > 50000 do return false
    return true
}
ros2_executor_telemetry_encode :: proc(r: Ros2ExecutorTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ros2_executor_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, Ros2ExecutorTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.lifecycle_state_id)
    wros_write_i32_le(out, 8, r.dur_sec)
    wros_write_i32_le(out, 12, r.dur_subsec_us)
    wros_write_i32_le(out, 16, r.qos_deadline_missed)
    wros_write_i32_le(out, 20, r.executor_jitter_us)
    return 24, true
}
ros2_executor_telemetry_decode :: proc(data: []u8) -> (Ros2ExecutorTelemetry, bool) {
    r: Ros2ExecutorTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != Ros2ExecutorTelemetry_MAGIC do return r, false
    r.lifecycle_state_id = wros_read_i32_le(data, 4)
    r.dur_sec = wros_read_i32_le(data, 8)
    r.dur_subsec_us = wros_read_i32_le(data, 12)
    r.qos_deadline_missed = wros_read_i32_le(data, 16)
    r.executor_jitter_us = wros_read_i32_le(data, 20)
    return r, ros2_executor_telemetry_validate(r)
}

Ros2LifecycleNodeClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros2_lifecycle_node_client_init :: proc(client: RobotClient) -> Ros2LifecycleNodeClient {
    return Ros2LifecycleNodeClient{ client = client, next_seq = 1 }
}
ros2_lifecycle_node_client_trigger_lifecycle_transition :: proc(s: ^Ros2LifecycleNodeClient, cmd: Ros2LifecycleTransitionCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros2_lifecycle_transition_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

Ros2QosPublisherClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros2_qos_publisher_client_init :: proc(client: RobotClient) -> Ros2QosPublisherClient {
    return Ros2QosPublisherClient{ client = client, next_seq = 1 }
}
ros2_qos_publisher_client_publish_with_qos_profile :: proc(s: ^Ros2QosPublisherClient, cmd: Ros2QosPublishCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros2_qos_publish_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

Ros2ActionServiceClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros2_action_service_client_init :: proc(client: RobotClient) -> Ros2ActionServiceClient {
    return Ros2ActionServiceClient{ client = client, next_seq = 1 }
}
ros2_action_service_client_send_goal_or_cancel_action :: proc(s: ^Ros2ActionServiceClient, cmd: Ros2ActionGoalCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros2_action_goal_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

Ros2ExecutorTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ros2_executor_telemetry_client_init :: proc(client: RobotClient) -> Ros2ExecutorTelemetryClient {
    return Ros2ExecutorTelemetryClient{ client = client, next_seq = 1 }
}
ros2_executor_telemetry_client_read_duration_and_qos_metrics :: proc(s: ^Ros2ExecutorTelemetryClient, cmd: Ros2ExecutorTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ros2_executor_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,"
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
MUJOCO_ACTUATOR :: "act1"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 13
MUJOCO_NV :: 13
MUJOCO_NU :: 8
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
