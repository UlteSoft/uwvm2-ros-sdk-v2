package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.limx.v1"
DEFAULT_VERSION :: u32(65536)
DEFAULT_PROFILE_ID :: u32(1313700722)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 2
OFFICIAL_RECORD_COUNT :: 18
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 6
ROUTE_SAMPLE_COUNT :: 6
FEEDBACK_ROUTE_COUNT :: 2
COMMAND_ROUTE_COUNT :: 4
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_LIMXSDK_ROS2_1_0_0 :: u32(3293243281)
PROFILE_LIMXSDK_1_0_0 :: u32(1313700722)
WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT :: u32(1)
CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO :: i32(0)
CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND :: i32(1)
CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK :: i32(2)
CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING :: i32(3)
CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK :: i32(0)
CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN :: i32(1)
CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR :: i32(2)
CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF :: i32(6)
CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION :: i32(4)
CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL :: i32(3)
CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF :: i32(31)
CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF :: i32(8)
CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ :: i32(500)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",limxsdk::msg::perception_msgs::HeightEstimateResult,limxsdk::msg::RobotCmd,limxsdk::msg::RobotState,limxsdk::msg::ImuData,limxsdk::msg::SensorJoy,limxsdk::msg::DiagnosticValue,limxsdk::msg::TwistCmd,limxsdk::msg::WheelState,limxsdk::msg::MotorControlParam,limxsdk::msg::SafetyLimit,limxsdk::msg::CalibrationRequest,limxsdk::msg::CalibrationResponse,limxsdk::srv::SetModeRequest,limxsdk::srv::SetModeResponse,limxsdk::srv::CalibrateImuRequest,limxsdk::srv::CalibrateImuResponse,limxsdk::msg::FootContactState,limxsdk::msg::PowerMetrics,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/limx/read,/limx/read,/limx/call,/limx/publish,/limx/publish,/limx/call,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/limx/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/limx/call,/limx/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.limx.v1"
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
    estimate_height: f64,
    header_seq: u32,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        estimate_height = 0.625,
        header_seq = 524,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_estimate_height, ok_estimate_height := read_estimate_height(data, &rec.positions[0])
    if !ok_estimate_height do return rec, false
    rec.estimate_height = v_estimate_height
    v_header_seq, ok_header_seq := read_header_seq(data, &rec.positions[1])
    if !ok_header_seq do return rec, false
    rec.header_seq = v_header_seq
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 21
    if at0 < 0 || at0 > size - 8 do return 0, false
    b_estimate_height := transmute(u64)rec.estimate_height
    out[at0 + 0] = u8((b_estimate_height >> uint(0)) & 0xff)
    out[at0 + 1] = u8((b_estimate_height >> uint(8)) & 0xff)
    out[at0 + 2] = u8((b_estimate_height >> uint(16)) & 0xff)
    out[at0 + 3] = u8((b_estimate_height >> uint(24)) & 0xff)
    out[at0 + 4] = u8((b_estimate_height >> uint(32)) & 0xff)
    out[at0 + 5] = u8((b_estimate_height >> uint(40)) & 0xff)
    out[at0 + 6] = u8((b_estimate_height >> uint(48)) & 0xff)
    out[at0 + 7] = u8((b_estimate_height >> uint(56)) & 0xff)
    at1 := rec.positions[1] if rec.wire_len != 0 else 0
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.header_seq) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.header_seq) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.header_seq) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.header_seq) >> uint(24)) & 0xff)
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

DOMAIN_DOF :: 12
DOMAIN_CONTROL_HZ :: 1000
LIMX_MODE_IDLE :: i32(0)
LIMX_MODE_STAND :: i32(1)
LIMX_MODE_WALK :: i32(2)
LIMX_MODE_DAMPING :: i32(3)
LIMX_MOTOR_KP_ACTIVE :: i32(1)
LIMX_PERCEPT_FLAT :: i32(0)
LIMX_PERCEPT_STAIRS :: i32(1)
LIMX_IMU_CALIB_OK :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

LimxLocomotionModeCmd_MAGIC :: i32(1464996609)
LimxLocomotionModeCmd :: struct {
    loco_mode_code: i32,
    percept_mode_code: i32,
    motor_enable_bit: i32,
    stand_height_mm: i32,
    watchdog_ms: i32,
}
limx_locomotion_mode_cmd_sample :: proc() -> LimxLocomotionModeCmd {
    return LimxLocomotionModeCmd{ loco_mode_code = 2, percept_mode_code = 1, motor_enable_bit = 1, stand_height_mm = 620, watchdog_ms = 50 }
}
limx_locomotion_mode_cmd_validate :: proc(r: LimxLocomotionModeCmd) -> bool {
    if r.loco_mode_code < 0 || r.loco_mode_code > 5 do return false
    if r.percept_mode_code < 0 || r.percept_mode_code > 3 do return false
    if r.motor_enable_bit < 0 || r.motor_enable_bit > 1 do return false
    if r.stand_height_mm < 350 || r.stand_height_mm > 850 do return false
    if r.watchdog_ms < 5 || r.watchdog_ms > 2000 do return false
    return true
}
limx_locomotion_mode_cmd_encode :: proc(r: LimxLocomotionModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !limx_locomotion_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, LimxLocomotionModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.loco_mode_code)
    wros_write_i32_le(out, 8, r.percept_mode_code)
    wros_write_i32_le(out, 12, r.motor_enable_bit)
    wros_write_i32_le(out, 16, r.stand_height_mm)
    wros_write_i32_le(out, 20, r.watchdog_ms)
    return 24, true
}
limx_locomotion_mode_cmd_decode :: proc(data: []u8) -> (LimxLocomotionModeCmd, bool) {
    r: LimxLocomotionModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != LimxLocomotionModeCmd_MAGIC do return r, false
    r.loco_mode_code = wros_read_i32_le(data, 4)
    r.percept_mode_code = wros_read_i32_le(data, 8)
    r.motor_enable_bit = wros_read_i32_le(data, 12)
    r.stand_height_mm = wros_read_i32_le(data, 16)
    r.watchdog_ms = wros_read_i32_le(data, 20)
    return r, limx_locomotion_mode_cmd_validate(r)
}

LimxPointFootMotorCmd_MAGIC :: i32(1464996610)
LimxPointFootMotorCmd :: struct {
    leg_slot_idx: i32,
    motor_idx: i32,
    q_des_mrad: i32,
    dq_des_mrad_s: i32,
    tau_ff_mnm: i32,
}
limx_point_foot_motor_cmd_sample :: proc() -> LimxPointFootMotorCmd {
    return LimxPointFootMotorCmd{ leg_slot_idx = 0, motor_idx = 2, q_des_mrad = -450, dq_des_mrad_s = 800, tau_ff_mnm = 9500 }
}
limx_point_foot_motor_cmd_validate :: proc(r: LimxPointFootMotorCmd) -> bool {
    if r.leg_slot_idx < 0 || r.leg_slot_idx > 1 do return false
    if r.motor_idx < 0 || r.motor_idx > 11 do return false
    if r.q_des_mrad < -3142 || r.q_des_mrad > 3142 do return false
    if r.dq_des_mrad_s < -12000 || r.dq_des_mrad_s > 12000 do return false
    if r.tau_ff_mnm < -80000 || r.tau_ff_mnm > 80000 do return false
    return true
}
limx_point_foot_motor_cmd_encode :: proc(r: LimxPointFootMotorCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !limx_point_foot_motor_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, LimxPointFootMotorCmd_MAGIC)
    wros_write_i32_le(out, 4, r.leg_slot_idx)
    wros_write_i32_le(out, 8, r.motor_idx)
    wros_write_i32_le(out, 12, r.q_des_mrad)
    wros_write_i32_le(out, 16, r.dq_des_mrad_s)
    wros_write_i32_le(out, 20, r.tau_ff_mnm)
    return 24, true
}
limx_point_foot_motor_cmd_decode :: proc(data: []u8) -> (LimxPointFootMotorCmd, bool) {
    r: LimxPointFootMotorCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != LimxPointFootMotorCmd_MAGIC do return r, false
    r.leg_slot_idx = wros_read_i32_le(data, 4)
    r.motor_idx = wros_read_i32_le(data, 8)
    r.q_des_mrad = wros_read_i32_le(data, 12)
    r.dq_des_mrad_s = wros_read_i32_le(data, 16)
    r.tau_ff_mnm = wros_read_i32_le(data, 20)
    return r, limx_point_foot_motor_cmd_validate(r)
}

LimxSensorCalibCmd_MAGIC :: i32(1464996611)
LimxSensorCalibCmd :: struct {
    calib_action_code: i32,
    height_grid_hz: i32,
    imu_rate_hz: i32,
    frame_width_cells: i32,
    diag_verbose_bit: i32,
}
limx_sensor_calib_cmd_sample :: proc() -> LimxSensorCalibCmd {
    return LimxSensorCalibCmd{ calib_action_code = 1, height_grid_hz = 30, imu_rate_hz = 500, frame_width_cells = 64, diag_verbose_bit = 1 }
}
limx_sensor_calib_cmd_validate :: proc(r: LimxSensorCalibCmd) -> bool {
    if r.calib_action_code < 0 || r.calib_action_code > 3 do return false
    if r.height_grid_hz < 5 || r.height_grid_hz > 100 do return false
    if r.imu_rate_hz < 100 || r.imu_rate_hz > 1000 do return false
    if r.frame_width_cells < 8 || r.frame_width_cells > 256 do return false
    if r.diag_verbose_bit < 0 || r.diag_verbose_bit > 1 do return false
    return true
}
limx_sensor_calib_cmd_encode :: proc(r: LimxSensorCalibCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !limx_sensor_calib_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, LimxSensorCalibCmd_MAGIC)
    wros_write_i32_le(out, 4, r.calib_action_code)
    wros_write_i32_le(out, 8, r.height_grid_hz)
    wros_write_i32_le(out, 12, r.imu_rate_hz)
    wros_write_i32_le(out, 16, r.frame_width_cells)
    wros_write_i32_le(out, 20, r.diag_verbose_bit)
    return 24, true
}
limx_sensor_calib_cmd_decode :: proc(data: []u8) -> (LimxSensorCalibCmd, bool) {
    r: LimxSensorCalibCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != LimxSensorCalibCmd_MAGIC do return r, false
    r.calib_action_code = wros_read_i32_le(data, 4)
    r.height_grid_hz = wros_read_i32_le(data, 8)
    r.imu_rate_hz = wros_read_i32_le(data, 12)
    r.frame_width_cells = wros_read_i32_le(data, 16)
    r.diag_verbose_bit = wros_read_i32_le(data, 20)
    return r, limx_sensor_calib_cmd_validate(r)
}

LimxDiagnosticTelemetry_MAGIC :: i32(1464996612)
LimxDiagnosticTelemetry :: struct {
    loco_mode_code: i32,
    est_height_mm: i32,
    imu_pitch_mrad: i32,
    batt_voltage_mv: i32,
    diag_fault_mask: i32,
}
limx_diagnostic_telemetry_sample :: proc() -> LimxDiagnosticTelemetry {
    return LimxDiagnosticTelemetry{ loco_mode_code = 2, est_height_mm = 615, imu_pitch_mrad = 10, batt_voltage_mv = 50400, diag_fault_mask = 0 }
}
limx_diagnostic_telemetry_validate :: proc(r: LimxDiagnosticTelemetry) -> bool {
    if r.loco_mode_code < 0 || r.loco_mode_code > 5 do return false
    if r.est_height_mm < 0 || r.est_height_mm > 1200 do return false
    if r.imu_pitch_mrad < -1570 || r.imu_pitch_mrad > 1570 do return false
    if r.batt_voltage_mv < 36000 || r.batt_voltage_mv > 58800 do return false
    if r.diag_fault_mask < 0 || r.diag_fault_mask > 255 do return false
    return true
}
limx_diagnostic_telemetry_encode :: proc(r: LimxDiagnosticTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !limx_diagnostic_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, LimxDiagnosticTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.loco_mode_code)
    wros_write_i32_le(out, 8, r.est_height_mm)
    wros_write_i32_le(out, 12, r.imu_pitch_mrad)
    wros_write_i32_le(out, 16, r.batt_voltage_mv)
    wros_write_i32_le(out, 20, r.diag_fault_mask)
    return 24, true
}
limx_diagnostic_telemetry_decode :: proc(data: []u8) -> (LimxDiagnosticTelemetry, bool) {
    r: LimxDiagnosticTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != LimxDiagnosticTelemetry_MAGIC do return r, false
    r.loco_mode_code = wros_read_i32_le(data, 4)
    r.est_height_mm = wros_read_i32_le(data, 8)
    r.imu_pitch_mrad = wros_read_i32_le(data, 12)
    r.batt_voltage_mv = wros_read_i32_le(data, 16)
    r.diag_fault_mask = wros_read_i32_le(data, 20)
    return r, limx_diagnostic_telemetry_validate(r)
}

LimxStandLifecycleClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
limx_stand_lifecycle_client_init :: proc(client: RobotClient) -> LimxStandLifecycleClient {
    return LimxStandLifecycleClient{ client = client, next_seq = 1 }
}
limx_stand_lifecycle_client_switch_locomotion_mode :: proc(s: ^LimxStandLifecycleClient, cmd: LimxLocomotionModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := limx_locomotion_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

LimxLowLevelMotorClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
limx_low_level_motor_client_init :: proc(client: RobotClient) -> LimxLowLevelMotorClient {
    return LimxLowLevelMotorClient{ client = client, next_seq = 1 }
}
limx_low_level_motor_client_publish_robot_cmd :: proc(s: ^LimxLowLevelMotorClient, cmd: LimxPointFootMotorCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := limx_point_foot_motor_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

LimxImuCalibrationClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
limx_imu_calibration_client_init :: proc(client: RobotClient) -> LimxImuCalibrationClient {
    return LimxImuCalibrationClient{ client = client, next_seq = 1 }
}
limx_imu_calibration_client_trigger_perception_and_calib :: proc(s: ^LimxImuCalibrationClient, cmd: LimxSensorCalibCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := limx_sensor_calib_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

LimxDiagnosticTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
limx_diagnostic_telemetry_client_init :: proc(client: RobotClient) -> LimxDiagnosticTelemetryClient {
    return LimxDiagnosticTelemetryClient{ client = client, next_seq = 1 }
}
limx_diagnostic_telemetry_client_decode_height_and_diag :: proc(s: ^LimxDiagnosticTelemetryClient, cmd: LimxDiagnosticTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := limx_diagnostic_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",PointFoot::getInstance,PointFoot::init,PointFoot::subscribeRobotState,PointFoot::publishRobotCmd,PointFoot::subscribeImuData,PointFoot::subscribeSensorJoy,PointFoot::subscribeDiagnosticValue,PointFoot::getMotorNumber,WheeledBiped::init,WheeledBiped::publishRobotCmd,WheeledBiped::subscribeRobotState,Humanoid::init,Humanoid::publishRobotCmd,Humanoid::subscribeRobotState,HeightEstimate::Subscribe,SafetyGuard::CheckLimits,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",limxsdk,limxsdk::msg::perception_msgs,"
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
MUJOCO_MODEL :: "xml/robot.xml"
MUJOCO_JOINT :: "hip_L_Joint"
MUJOCO_ACTUATOR :: "hip_L_Joint"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 13
MUJOCO_NV :: 12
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
