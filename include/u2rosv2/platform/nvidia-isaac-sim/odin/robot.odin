package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
DEFAULT_VERSION :: u32(262656)
DEFAULT_PROFILE_ID :: u32(3884460128)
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

PROFILE_ISAAC_SIM_4_2_0 :: u32(3884460128)
WIRE_TYPE_ROSGRAPH_MSGS_CLOCK :: u32(1)
CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED :: i32(0)
CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING :: i32(1)
CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED :: i32(2)
CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING :: i32(3)
CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE :: i32(1)
CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ :: i32(240)
CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED :: i32(1)
CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH :: i32(4)
CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING :: i32(4)
CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ :: i32(60)
CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED :: i32(1)
CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF :: i32(21)
CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH :: i32(4)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",rosgraph_msgs/Clock,Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock,rosgraph_msgs/msg/Clock,builtin_interfaces/msg/Time,simulation_interfaces/msg/SimulationState,simulation_interfaces/srv/SetSimulationState_Request,simulation_interfaces/srv/SetSimulationState_Response,simulation_interfaces/srv/StepSimulation_Request,simulation_interfaces/srv/StepSimulation_Response,simulation_interfaces/srv/GetEntityState_Request,simulation_interfaces/srv/GetEntityState_Response,sensor_msgs/msg/JointState,sensor_msgs/msg/Image,sensor_msgs/msg/PointCloud2,simulation_interfaces/srv/GetSimulationState_Request,simulation_interfaces/srv/GetSimulationState_Response,simulation_interfaces/srv/ResetSimulation_Request,simulation_interfaces/srv/ResetSimulation_Response,rosgraph_msgs/msg/TopicStatistics,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_isaac_sim/read,/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_isaac_sim/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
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
    clock_sec: i32,
    clock_nanosec: u32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        clock_sec = 5,
        clock_nanosec = 62500000,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_clock_sec, ok_clock_sec := read_clock_sec(data, &rec.positions[0])
    if !ok_clock_sec do return rec, false
    rec.clock_sec = v_clock_sec
    v_clock_nanosec, ok_clock_nanosec := read_clock_nanosec(data, &rec.positions[1])
    if !ok_clock_nanosec do return rec, false
    rec.clock_nanosec = v_clock_nanosec
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 4
    if at0 < 0 || at0 > size - 4 do return 0, false
    out[at0 + 0] = u8((u64(rec.clock_sec) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(rec.clock_sec) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(rec.clock_sec) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(rec.clock_sec) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at0+k], out[at0+3-k] = out[at0+3-k], out[at0+k]
        }
    }
    at1 := rec.positions[1] if rec.wire_len != 0 else 8
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.clock_nanosec) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.clock_nanosec) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.clock_nanosec) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.clock_nanosec) >> uint(24)) & 0xff)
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
DOMAIN_CONTROL_HZ :: 240
ISAAC_SIM_TIMELINE_STOP :: i32(0)
ISAAC_SIM_TIMELINE_PLAY :: i32(1)
ISAAC_SIM_TIMELINE_PAUSE :: i32(2)
ISAAC_SIM_CTRL_POSITION :: i32(1)
ISAAC_SIM_CTRL_VELOCITY :: i32(2)
ISAAC_SIM_SENSOR_RGBD :: i32(1)
ISAAC_SIM_PHYSX_GPU :: i32(1)
ISAAC_SIM_STEP_OK :: i32(0)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

IsaacSimStepModeCmd_MAGIC :: i32(1464997633)
IsaacSimStepModeCmd :: struct {
    timeline_state_code: i32,
    physx_gpu_bit: i32,
    physics_dt_us: i32,
    substeps_cnt: i32,
    step_frames_cnt: i32,
}
isaac_sim_step_mode_cmd_sample :: proc() -> IsaacSimStepModeCmd {
    return IsaacSimStepModeCmd{ timeline_state_code = 1, physx_gpu_bit = 1, physics_dt_us = 4166, substeps_cnt = 2, step_frames_cnt = 1 }
}
isaac_sim_step_mode_cmd_validate :: proc(r: IsaacSimStepModeCmd) -> bool {
    if r.timeline_state_code < 0 || r.timeline_state_code > 3 do return false
    if r.physx_gpu_bit < 0 || r.physx_gpu_bit > 1 do return false
    if r.physics_dt_us < 1000 || r.physics_dt_us > 50000 do return false
    if r.substeps_cnt < 1 || r.substeps_cnt > 32 do return false
    if r.step_frames_cnt < 0 || r.step_frames_cnt > 1000 do return false
    return true
}
isaac_sim_step_mode_cmd_encode :: proc(r: IsaacSimStepModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !isaac_sim_step_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, IsaacSimStepModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.timeline_state_code)
    wros_write_i32_le(out, 8, r.physx_gpu_bit)
    wros_write_i32_le(out, 12, r.physics_dt_us)
    wros_write_i32_le(out, 16, r.substeps_cnt)
    wros_write_i32_le(out, 20, r.step_frames_cnt)
    return 24, true
}
isaac_sim_step_mode_cmd_decode :: proc(data: []u8) -> (IsaacSimStepModeCmd, bool) {
    r: IsaacSimStepModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != IsaacSimStepModeCmd_MAGIC do return r, false
    r.timeline_state_code = wros_read_i32_le(data, 4)
    r.physx_gpu_bit = wros_read_i32_le(data, 8)
    r.physics_dt_us = wros_read_i32_le(data, 12)
    r.substeps_cnt = wros_read_i32_le(data, 16)
    r.step_frames_cnt = wros_read_i32_le(data, 20)
    return r, isaac_sim_step_mode_cmd_validate(r)
}

IsaacSimArticulationCmd_MAGIC :: i32(1464997634)
IsaacSimArticulationCmd :: struct {
    drive_mode_code: i32,
    joint_index: i32,
    target_pos_mrad: i32,
    target_vel_mrad_s: i32,
    max_effort_mnm: i32,
}
isaac_sim_articulation_cmd_sample :: proc() -> IsaacSimArticulationCmd {
    return IsaacSimArticulationCmd{ drive_mode_code = 1, joint_index = 3, target_pos_mrad = 785, target_vel_mrad_s = 1200, max_effort_mnm = 25000 }
}
isaac_sim_articulation_cmd_validate :: proc(r: IsaacSimArticulationCmd) -> bool {
    if r.drive_mode_code < 1 || r.drive_mode_code > 3 do return false
    if r.joint_index < 0 || r.joint_index > 31 do return false
    if r.target_pos_mrad < -3142 || r.target_pos_mrad > 3142 do return false
    if r.target_vel_mrad_s < -8000 || r.target_vel_mrad_s > 8000 do return false
    if r.max_effort_mnm < 0 || r.max_effort_mnm > 200000 do return false
    return true
}
isaac_sim_articulation_cmd_encode :: proc(r: IsaacSimArticulationCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !isaac_sim_articulation_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, IsaacSimArticulationCmd_MAGIC)
    wros_write_i32_le(out, 4, r.drive_mode_code)
    wros_write_i32_le(out, 8, r.joint_index)
    wros_write_i32_le(out, 12, r.target_pos_mrad)
    wros_write_i32_le(out, 16, r.target_vel_mrad_s)
    wros_write_i32_le(out, 20, r.max_effort_mnm)
    return 24, true
}
isaac_sim_articulation_cmd_decode :: proc(data: []u8) -> (IsaacSimArticulationCmd, bool) {
    r: IsaacSimArticulationCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != IsaacSimArticulationCmd_MAGIC do return r, false
    r.drive_mode_code = wros_read_i32_le(data, 4)
    r.joint_index = wros_read_i32_le(data, 8)
    r.target_pos_mrad = wros_read_i32_le(data, 12)
    r.target_vel_mrad_s = wros_read_i32_le(data, 16)
    r.max_effort_mnm = wros_read_i32_le(data, 20)
    return r, isaac_sim_articulation_cmd_validate(r)
}

IsaacSimSensorRigCmd_MAGIC :: i32(1464997635)
IsaacSimSensorRigCmd :: struct {
    rtx_lidar_enable: i32,
    rgbd_camera_enable: i32,
    render_width_px: i32,
    render_height_px: i32,
    publish_fps_hz: i32,
}
isaac_sim_sensor_rig_cmd_sample :: proc() -> IsaacSimSensorRigCmd {
    return IsaacSimSensorRigCmd{ rtx_lidar_enable = 1, rgbd_camera_enable = 1, render_width_px = 640, render_height_px = 480, publish_fps_hz = 30 }
}
isaac_sim_sensor_rig_cmd_validate :: proc(r: IsaacSimSensorRigCmd) -> bool {
    if r.rtx_lidar_enable < 0 || r.rtx_lidar_enable > 1 do return false
    if r.rgbd_camera_enable < 0 || r.rgbd_camera_enable > 1 do return false
    if r.render_width_px < 64 || r.render_width_px > 1920 do return false
    if r.render_height_px < 64 || r.render_height_px > 1080 do return false
    if r.publish_fps_hz < 5 || r.publish_fps_hz > 120 do return false
    return true
}
isaac_sim_sensor_rig_cmd_encode :: proc(r: IsaacSimSensorRigCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !isaac_sim_sensor_rig_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, IsaacSimSensorRigCmd_MAGIC)
    wros_write_i32_le(out, 4, r.rtx_lidar_enable)
    wros_write_i32_le(out, 8, r.rgbd_camera_enable)
    wros_write_i32_le(out, 12, r.render_width_px)
    wros_write_i32_le(out, 16, r.render_height_px)
    wros_write_i32_le(out, 20, r.publish_fps_hz)
    return 24, true
}
isaac_sim_sensor_rig_cmd_decode :: proc(data: []u8) -> (IsaacSimSensorRigCmd, bool) {
    r: IsaacSimSensorRigCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != IsaacSimSensorRigCmd_MAGIC do return r, false
    r.rtx_lidar_enable = wros_read_i32_le(data, 4)
    r.rgbd_camera_enable = wros_read_i32_le(data, 8)
    r.render_width_px = wros_read_i32_le(data, 12)
    r.render_height_px = wros_read_i32_le(data, 16)
    r.publish_fps_hz = wros_read_i32_le(data, 20)
    return r, isaac_sim_sensor_rig_cmd_validate(r)
}

IsaacSimPhysicsTelemetry_MAGIC :: i32(1464997636)
IsaacSimPhysicsTelemetry :: struct {
    timeline_state_code: i32,
    sim_sec: i32,
    sim_subsec_us: i32,
    physx_step_us: i32,
    active_contacts: i32,
}
isaac_sim_physics_telemetry_sample :: proc() -> IsaacSimPhysicsTelemetry {
    return IsaacSimPhysicsTelemetry{ timeline_state_code = 1, sim_sec = 42, sim_subsec_us = 50000, physx_step_us = 1250, active_contacts = 4 }
}
isaac_sim_physics_telemetry_validate :: proc(r: IsaacSimPhysicsTelemetry) -> bool {
    if r.timeline_state_code < 0 || r.timeline_state_code > 3 do return false
    if r.sim_sec < 0 || r.sim_sec > 8640000 do return false
    if r.sim_subsec_us < 0 || r.sim_subsec_us > 999999 do return false
    if r.physx_step_us < 10 || r.physx_step_us > 50000 do return false
    if r.active_contacts < 0 || r.active_contacts > 10000 do return false
    return true
}
isaac_sim_physics_telemetry_encode :: proc(r: IsaacSimPhysicsTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !isaac_sim_physics_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, IsaacSimPhysicsTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.timeline_state_code)
    wros_write_i32_le(out, 8, r.sim_sec)
    wros_write_i32_le(out, 12, r.sim_subsec_us)
    wros_write_i32_le(out, 16, r.physx_step_us)
    wros_write_i32_le(out, 20, r.active_contacts)
    return 24, true
}
isaac_sim_physics_telemetry_decode :: proc(data: []u8) -> (IsaacSimPhysicsTelemetry, bool) {
    r: IsaacSimPhysicsTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != IsaacSimPhysicsTelemetry_MAGIC do return r, false
    r.timeline_state_code = wros_read_i32_le(data, 4)
    r.sim_sec = wros_read_i32_le(data, 8)
    r.sim_subsec_us = wros_read_i32_le(data, 12)
    r.physx_step_us = wros_read_i32_le(data, 16)
    r.active_contacts = wros_read_i32_le(data, 20)
    return r, isaac_sim_physics_telemetry_validate(r)
}

IsaacSimTimelineClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
isaac_sim_timeline_client_init :: proc(client: RobotClient) -> IsaacSimTimelineClient {
    return IsaacSimTimelineClient{ client = client, next_seq = 1 }
}
isaac_sim_timeline_client_set_simulation_timeline :: proc(s: ^IsaacSimTimelineClient, cmd: IsaacSimStepModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := isaac_sim_step_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

IsaacSimArticulationClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
isaac_sim_articulation_client_init :: proc(client: RobotClient) -> IsaacSimArticulationClient {
    return IsaacSimArticulationClient{ client = client, next_seq = 1 }
}
isaac_sim_articulation_client_command_articulation_joints :: proc(s: ^IsaacSimArticulationClient, cmd: IsaacSimArticulationCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := isaac_sim_articulation_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

IsaacSimSensorCaptureClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
isaac_sim_sensor_capture_client_init :: proc(client: RobotClient) -> IsaacSimSensorCaptureClient {
    return IsaacSimSensorCaptureClient{ client = client, next_seq = 1 }
}
isaac_sim_sensor_capture_client_configure_rtx_sensor_rig :: proc(s: ^IsaacSimSensorCaptureClient, cmd: IsaacSimSensorRigCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := isaac_sim_sensor_rig_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

IsaacSimPhysicsTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
isaac_sim_physics_telemetry_client_init :: proc(client: RobotClient) -> IsaacSimPhysicsTelemetryClient {
    return IsaacSimPhysicsTelemetryClient{ client = client, next_seq = 1 }
}
isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry :: proc(s: ^IsaacSimPhysicsTelemetryClient, cmd: IsaacSimPhysicsTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := isaac_sim_physics_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,"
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
MUJOCO_MODEL :: "nv_humanoid.xml"
MUJOCO_JOINT :: "left_elbow"
MUJOCO_ACTUATOR :: "left_elbow"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 28
MUJOCO_NV :: 27
MUJOCO_NU :: 21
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
