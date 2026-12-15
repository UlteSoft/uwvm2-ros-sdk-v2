package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
DEFAULT_VERSION :: u32(196864)
DEFAULT_PROFILE_ID :: u32(3259767355)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 1
OFFICIAL_RECORD_COUNT :: 18
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 3
ROUTE_SAMPLE_COUNT :: 3
FEEDBACK_ROUTE_COUNT :: 1
COMMAND_ROUTE_COUNT :: 2
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_ISAAC_ROS_3_1_0 :: u32(3259767355)
WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE :: u32(1)
CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN :: i32(0)
CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS :: i32(1)
CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED :: i32(2)
CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32 :: i32(9)
CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8 :: i32(2)
CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST :: i32(1000)
CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT :: i32(2)
CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED :: i32(1)
CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST :: i32(3)
CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64 :: i32(10)
CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32 :: i32(5)
CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED :: i32(0)
CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST :: i32(0)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",isaac_ros_tensor_list_interfaces/TensorShape,isaac_ros_tensor_list_interfaces/msg/TensorShape,isaac_ros_tensor_list_interfaces/msg/Tensor,isaac_ros_tensor_list_interfaces/msg/TensorList,isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus,isaac_ros_visual_slam_interfaces/srv/Reset_Request,isaac_ros_visual_slam_interfaces/srv/Reset_Response,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response,isaac_ros_apriltag_interfaces/msg/AprilTagDetection,isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray,nvblox_msgs/msg/DistanceMapSlice,nvblox_msgs/msg/Mesh,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response,nvblox_msgs/srv/FilePath_Request,nvblox_msgs/srv/FilePath_Response,isaac_ros_apriltag_interfaces/msg/AprilTagInfo,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_isaac_ros/read,/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_isaac_ros/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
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
    positions: [2]int,
    wire_len: int,
    rank: u8,
    dims: u32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        rank = 2,
        dims = 640,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_rank, ok_rank := read_rank(data, &rec.positions[0])
    if !ok_rank do return rec, false
    rec.rank = v_rank
    v_dims, ok_dims := read_dims(data, 1, &rec.positions[1])
    if !ok_dims do return rec, false
    rec.dims = v_dims
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 4
    if at0 < 0 || at0 > size - 1 do return 0, false
    out[at0] = u8(rec.rank)
    at1 := rec.positions[1] if rec.wire_len != 0 else 16
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.dims) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.dims) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.dims) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.dims) >> uint(24)) & 0xff)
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
    raw: [2048]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 8
DOMAIN_CONTROL_HZ :: 120
NITROS_GRAPH_UNCONFIGURED :: i32(1)
NITROS_GRAPH_ACTIVE :: i32(3)
NITROS_GPU_ZERO_COPY :: i32(1)
VSLAM_TRACKING_OK :: i32(1)
VSLAM_TRACKING_LOST :: i32(2)
NVBLOX_ESDF_READY :: i32(1)
APRILTAG_DETECTOR_ON :: i32(1)
ISAAC_ROS_SUCCESS :: i32(0)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

NitrosGraphConfigCmd_MAGIC :: i32(1464997377)
NitrosGraphConfigCmd :: struct {
    graph_state_req: i32,
    zero_copy_gpu_bit: i32,
    pool_slots_cnt: i32,
    cuda_device_idx: i32,
    fps_target_hz: i32,
}
nitros_graph_config_cmd_sample :: proc() -> NitrosGraphConfigCmd {
    return NitrosGraphConfigCmd{ graph_state_req = 3, zero_copy_gpu_bit = 1, pool_slots_cnt = 32, cuda_device_idx = 0, fps_target_hz = 60 }
}
nitros_graph_config_cmd_validate :: proc(r: NitrosGraphConfigCmd) -> bool {
    if r.graph_state_req < 1 || r.graph_state_req > 4 do return false
    if r.zero_copy_gpu_bit < 0 || r.zero_copy_gpu_bit > 1 do return false
    if r.pool_slots_cnt < 4 || r.pool_slots_cnt > 128 do return false
    if r.cuda_device_idx < 0 || r.cuda_device_idx > 7 do return false
    if r.fps_target_hz < 10 || r.fps_target_hz > 240 do return false
    return true
}
nitros_graph_config_cmd_encode :: proc(r: NitrosGraphConfigCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !nitros_graph_config_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, NitrosGraphConfigCmd_MAGIC)
    wros_write_i32_le(out, 4, r.graph_state_req)
    wros_write_i32_le(out, 8, r.zero_copy_gpu_bit)
    wros_write_i32_le(out, 12, r.pool_slots_cnt)
    wros_write_i32_le(out, 16, r.cuda_device_idx)
    wros_write_i32_le(out, 20, r.fps_target_hz)
    return 24, true
}
nitros_graph_config_cmd_decode :: proc(data: []u8) -> (NitrosGraphConfigCmd, bool) {
    r: NitrosGraphConfigCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != NitrosGraphConfigCmd_MAGIC do return r, false
    r.graph_state_req = wros_read_i32_le(data, 4)
    r.zero_copy_gpu_bit = wros_read_i32_le(data, 8)
    r.pool_slots_cnt = wros_read_i32_le(data, 12)
    r.cuda_device_idx = wros_read_i32_le(data, 16)
    r.fps_target_hz = wros_read_i32_le(data, 20)
    return r, nitros_graph_config_cmd_validate(r)
}

VisualSlamPoseQueryCmd_MAGIC :: i32(1464997378)
VisualSlamPoseQueryCmd :: struct {
    tracking_op_code: i32,
    imu_fusion_bit: i32,
    init_x_mm: i32,
    init_y_mm: i32,
    init_yaw_mrad: i32,
}
visual_slam_pose_query_cmd_sample :: proc() -> VisualSlamPoseQueryCmd {
    return VisualSlamPoseQueryCmd{ tracking_op_code = 1, imu_fusion_bit = 1, init_x_mm = 0, init_y_mm = 0, init_yaw_mrad = 0 }
}
visual_slam_pose_query_cmd_validate :: proc(r: VisualSlamPoseQueryCmd) -> bool {
    if r.tracking_op_code < 0 || r.tracking_op_code > 4 do return false
    if r.imu_fusion_bit < 0 || r.imu_fusion_bit > 1 do return false
    if r.init_x_mm < -100000 || r.init_x_mm > 100000 do return false
    if r.init_y_mm < -100000 || r.init_y_mm > 100000 do return false
    if r.init_yaw_mrad < -3142 || r.init_yaw_mrad > 3142 do return false
    return true
}
visual_slam_pose_query_cmd_encode :: proc(r: VisualSlamPoseQueryCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !visual_slam_pose_query_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, VisualSlamPoseQueryCmd_MAGIC)
    wros_write_i32_le(out, 4, r.tracking_op_code)
    wros_write_i32_le(out, 8, r.imu_fusion_bit)
    wros_write_i32_le(out, 12, r.init_x_mm)
    wros_write_i32_le(out, 16, r.init_y_mm)
    wros_write_i32_le(out, 20, r.init_yaw_mrad)
    return 24, true
}
visual_slam_pose_query_cmd_decode :: proc(data: []u8) -> (VisualSlamPoseQueryCmd, bool) {
    r: VisualSlamPoseQueryCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != VisualSlamPoseQueryCmd_MAGIC do return r, false
    r.tracking_op_code = wros_read_i32_le(data, 4)
    r.imu_fusion_bit = wros_read_i32_le(data, 8)
    r.init_x_mm = wros_read_i32_le(data, 12)
    r.init_y_mm = wros_read_i32_le(data, 16)
    r.init_yaw_mrad = wros_read_i32_le(data, 20)
    return r, visual_slam_pose_query_cmd_validate(r)
}

NvbloxMeshSliceCmd_MAGIC :: i32(1464997379)
NvbloxMeshSliceCmd :: struct {
    esdf_slice_enable: i32,
    voxel_size_mm: i32,
    slice_height_mm: i32,
    clear_radius_mm: i32,
    mesh_rate_hz: i32,
}
nvblox_mesh_slice_cmd_sample :: proc() -> NvbloxMeshSliceCmd {
    return NvbloxMeshSliceCmd{ esdf_slice_enable = 1, voxel_size_mm = 50, slice_height_mm = 450, clear_radius_mm = 8000, mesh_rate_hz = 10 }
}
nvblox_mesh_slice_cmd_validate :: proc(r: NvbloxMeshSliceCmd) -> bool {
    if r.esdf_slice_enable < 0 || r.esdf_slice_enable > 1 do return false
    if r.voxel_size_mm < 10 || r.voxel_size_mm > 500 do return false
    if r.slice_height_mm < -500 || r.slice_height_mm > 3000 do return false
    if r.clear_radius_mm < 500 || r.clear_radius_mm > 50000 do return false
    if r.mesh_rate_hz < 1 || r.mesh_rate_hz > 60 do return false
    return true
}
nvblox_mesh_slice_cmd_encode :: proc(r: NvbloxMeshSliceCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !nvblox_mesh_slice_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, NvbloxMeshSliceCmd_MAGIC)
    wros_write_i32_le(out, 4, r.esdf_slice_enable)
    wros_write_i32_le(out, 8, r.voxel_size_mm)
    wros_write_i32_le(out, 12, r.slice_height_mm)
    wros_write_i32_le(out, 16, r.clear_radius_mm)
    wros_write_i32_le(out, 20, r.mesh_rate_hz)
    return 24, true
}
nvblox_mesh_slice_cmd_decode :: proc(data: []u8) -> (NvbloxMeshSliceCmd, bool) {
    r: NvbloxMeshSliceCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != NvbloxMeshSliceCmd_MAGIC do return r, false
    r.esdf_slice_enable = wros_read_i32_le(data, 4)
    r.voxel_size_mm = wros_read_i32_le(data, 8)
    r.slice_height_mm = wros_read_i32_le(data, 12)
    r.clear_radius_mm = wros_read_i32_le(data, 16)
    r.mesh_rate_hz = wros_read_i32_le(data, 20)
    return r, nvblox_mesh_slice_cmd_validate(r)
}

NitrosPerfTelemetry_MAGIC :: i32(1464997380)
NitrosPerfTelemetry :: struct {
    vslam_state_code: i32,
    tracked_features: i32,
    tensor_height_px: i32,
    tensor_width_px: i32,
    pipeline_lat_us: i32,
}
nitros_perf_telemetry_sample :: proc() -> NitrosPerfTelemetry {
    return NitrosPerfTelemetry{ vslam_state_code = 1, tracked_features = 420, tensor_height_px = 480, tensor_width_px = 640, pipeline_lat_us = 4800 }
}
nitros_perf_telemetry_validate :: proc(r: NitrosPerfTelemetry) -> bool {
    if r.vslam_state_code < 0 || r.vslam_state_code > 4 do return false
    if r.tracked_features < 0 || r.tracked_features > 8192 do return false
    if r.tensor_height_px < 64 || r.tensor_height_px > 4096 do return false
    if r.tensor_width_px < 64 || r.tensor_width_px > 4096 do return false
    if r.pipeline_lat_us < 100 || r.pipeline_lat_us > 100000 do return false
    return true
}
nitros_perf_telemetry_encode :: proc(r: NitrosPerfTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !nitros_perf_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, NitrosPerfTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.vslam_state_code)
    wros_write_i32_le(out, 8, r.tracked_features)
    wros_write_i32_le(out, 12, r.tensor_height_px)
    wros_write_i32_le(out, 16, r.tensor_width_px)
    wros_write_i32_le(out, 20, r.pipeline_lat_us)
    return 24, true
}
nitros_perf_telemetry_decode :: proc(data: []u8) -> (NitrosPerfTelemetry, bool) {
    r: NitrosPerfTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != NitrosPerfTelemetry_MAGIC do return r, false
    r.vslam_state_code = wros_read_i32_le(data, 4)
    r.tracked_features = wros_read_i32_le(data, 8)
    r.tensor_height_px = wros_read_i32_le(data, 12)
    r.tensor_width_px = wros_read_i32_le(data, 16)
    r.pipeline_lat_us = wros_read_i32_le(data, 20)
    return r, nitros_perf_telemetry_validate(r)
}

NitrosGraphLifecycleClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
nitros_graph_lifecycle_client_init :: proc(client: RobotClient) -> NitrosGraphLifecycleClient {
    return NitrosGraphLifecycleClient{ client = client, next_seq = 1 }
}
nitros_graph_lifecycle_client_activate_nitros_pipeline :: proc(s: ^NitrosGraphLifecycleClient, cmd: NitrosGraphConfigCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := nitros_graph_config_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

VisualSlamTrackingClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
visual_slam_tracking_client_init :: proc(client: RobotClient) -> VisualSlamTrackingClient {
    return VisualSlamTrackingClient{ client = client, next_seq = 1 }
}
visual_slam_tracking_client_run_visual_slam_reset :: proc(s: ^VisualSlamTrackingClient, cmd: VisualSlamPoseQueryCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := visual_slam_pose_query_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

NvbloxReconstructionClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
nvblox_reconstruction_client_init :: proc(client: RobotClient) -> NvbloxReconstructionClient {
    return NvbloxReconstructionClient{ client = client, next_seq = 1 }
}
nvblox_reconstruction_client_update_nvblox_esdf_slice :: proc(s: ^NvbloxReconstructionClient, cmd: NvbloxMeshSliceCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := nvblox_mesh_slice_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

NitrosPerfTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
nitros_perf_telemetry_client_init :: proc(client: RobotClient) -> NitrosPerfTelemetryClient {
    return NitrosPerfTelemetryClient{ client = client, next_seq = 1 }
}
nitros_perf_telemetry_client_decode_tensor_and_slam_metrics :: proc(s: ^NitrosPerfTelemetryClient, cmd: NitrosPerfTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := nitros_perf_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",NitrosNode::onConfigure,NitrosNode::onActivate,NitrosNode::registerSupportedType,VisualSlamNode::RegisterImu,VisualSlamNode::SetOdometryPose,VisualSlamNode::CallbackStereoPair,VisualSlamNode::ResetTracker,NvbloxNode::ProcessDepthImage,NvbloxNode::PublishEsdfSlice,NvbloxNode::SavePlyMap,AprilTagNode::DetectTags,TensorRtNode::Infer,NitrosNode::onDeactivate,VisualSlamNode::GetAllPoses,NvbloxNode::ClearMap,AprilTagNode::GetDetections,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces,"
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
MUJOCO_JOINT :: "fr3_joint1"
MUJOCO_ACTUATOR :: "fr3_joint1"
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
