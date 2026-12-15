package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.unitree.v1"
DEFAULT_VERSION :: u32(131072)
DEFAULT_PROFILE_ID :: u32(3146355910)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 3
PROFILE_COUNT :: 1
OFFICIAL_RECORD_COUNT :: 43
OFFICIAL_CONSTANT_COUNT :: 12
ROUTE_COUNT :: 3
ROUTE_SAMPLE_COUNT :: 3
FEEDBACK_ROUTE_COUNT :: 1
COMMAND_ROUTE_COUNT :: 2
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_UNITREE_ROS2_2_0_0 :: u32(3146355910)
WIRE_TYPE_UNITREE_GO_BMSSTATE :: u32(1)
WIRE_TYPE_UNITREE_GO_IMUSTATE :: u32(2)
WIRE_TYPE_UNITREE_GO_AUXFLOAT32 :: u32(3)
CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES :: i32(1054)
CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES :: i32(44)
CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT :: i32(20)
CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES :: i32(1987)
CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP :: i32(1001)
CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND :: i32(1002)
CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP :: i32(1004)
CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN :: i32(1005)
CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE :: i32(1008)
CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT :: i32(1009)
CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT :: i32(20)
CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT :: i32(8)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",unitree_api/msg/Request,unitree_api/msg/RequestHeader,unitree_api/msg/RequestIdentity,unitree_api/msg/RequestLease,unitree_api/msg/RequestPolicy,unitree_api/msg/Response,unitree_api/msg/ResponseHeader,unitree_api/msg/ResponseStatus,unitree_go/msg/AudioData,unitree_go/msg/BmsCmd,unitree_go/msg/BmsState,unitree_go/msg/Error,unitree_go/msg/Go2FrontVideoData,unitree_go/msg/HeightMap,unitree_go/msg/IMUState,unitree_go/msg/InterfaceConfig,unitree_go/msg/LidarState,unitree_go/msg/LowCmd,unitree_go/msg/LowState,unitree_go/msg/MotorCmd,unitree_go/msg/MotorCmds,unitree_go/msg/MotorState,unitree_go/msg/MotorStates,unitree_go/msg/PathPoint,unitree_go/msg/Req,unitree_go/msg/Res,unitree_go/msg/SportModeCmd,unitree_go/msg/SportModeState,unitree_go/msg/TimeSpec,unitree_go/msg/UwbState,unitree_go/msg/UwbSwitch,unitree_go/msg/WirelessController,unitree_hg/msg/BmsCmd,unitree_hg/msg/BmsState,unitree_hg/msg/HandCmd,unitree_hg/msg/HandState,unitree_hg/msg/IMUState,unitree_hg/msg/LowCmd,unitree_hg/msg/LowState,unitree_hg/msg/MainBoardState,unitree_hg/msg/MotorCmd,unitree_hg/msg/MotorState,unitree_hg/msg/PressSensorState,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/unitree/read,/unitree/call,/unitree/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/unitree/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/unitree/call,/unitree/publish,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.unitree.v1"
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
    wire: [51]u8,
    positions: [4]int,
    wire_len: int,
    soc: u8,
    current: i32,
    cycle: u16,
    cell_vol: u16,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        soc = 85,
        current = -1250,
        cycle = 42,
        cell_vol = 3980,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_soc, ok_soc := read_soc(data, &rec.positions[0])
    if !ok_soc do return rec, false
    rec.soc = v_soc
    v_current, ok_current := read_current(data, &rec.positions[1])
    if !ok_current do return rec, false
    rec.current = v_current
    v_cycle, ok_cycle := read_cycle(data, &rec.positions[2])
    if !ok_cycle do return rec, false
    rec.cycle = v_cycle
    v_cell_vol, ok_cell_vol := read_cell_vol(data, 1, &rec.positions[3])
    if !ok_cell_vol do return rec, false
    rec.cell_vol = v_cell_vol
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 7
    if at0 < 0 || at0 > size - 1 do return 0, false
    out[at0] = u8(rec.soc)
    at1 := rec.positions[1] if rec.wire_len != 0 else 8
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.current) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.current) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.current) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.current) >> uint(24)) & 0xff)
    if out[1] == 0 {
        for k in 0..<2 {
            out[at1+k], out[at1+3-k] = out[at1+3-k], out[at1+k]
        }
    }
    at2 := rec.positions[2] if rec.wire_len != 0 else 12
    if at2 < 0 || at2 > size - 2 do return 0, false
    out[at2 + 0] = u8((u64(rec.cycle) >> uint(0)) & 0xff)
    out[at2 + 1] = u8((u64(rec.cycle) >> uint(8)) & 0xff)
    if out[1] == 0 {
        for k in 0..<1 {
            out[at2+k], out[at2+1-k] = out[at2+1-k], out[at2+k]
        }
    }
    at3 := rec.positions[3] if rec.wire_len != 0 else 20
    if at3 < 0 || at3 > size - 2 do return 0, false
    out[at3 + 0] = u8((u64(rec.cell_vol) >> uint(0)) & 0xff)
    out[at3 + 1] = u8((u64(rec.cell_vol) >> uint(8)) & 0xff)
    if out[1] == 0 {
        for k in 0..<1 {
            out[at3+k], out[at3+1-k] = out[at3+1-k], out[at3+k]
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
    raw: [51]u8
    n, ok := observation_encode(rec, raw[:])
    if !ok do return 0, 22
    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)
}

DOMAIN_DOF :: 20
DOMAIN_CONTROL_HZ :: 1000
UNITREE_SPORT_DAMP :: i32(1001)
UNITREE_SPORT_BALANCE_STAND :: i32(1002)
UNITREE_SPORT_STAND_UP :: i32(1004)
UNITREE_SPORT_SIT :: i32(1009)
UNITREE_SPORT_SPEED_LEVEL :: i32(1015)
UNITREE_MOTOR_POS_STOP :: i32(21460000)
UNITREE_VUI_GREEN :: i32(2)
UNITREE_BMS_ACTIVE :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

UnitreeSportModeCmd_MAGIC :: i32(1465000193)
UnitreeSportModeCmd :: struct {
    sport_api_id: i32,
    speed_level: i32,
    vx_mm_s: i32,
    vy_mm_s: i32,
    vyaw_mrad_s: i32,
}
unitree_sport_mode_cmd_sample :: proc() -> UnitreeSportModeCmd {
    return UnitreeSportModeCmd{ sport_api_id = 1004, speed_level = 1, vx_mm_s = 800, vy_mm_s = 0, vyaw_mrad_s = 500 }
}
unitree_sport_mode_cmd_validate :: proc(r: UnitreeSportModeCmd) -> bool {
    if r.sport_api_id < 1001 || r.sport_api_id > 1050 do return false
    if r.speed_level < -1 || r.speed_level > 1 do return false
    if r.vx_mm_s < -2500 || r.vx_mm_s > 3500 do return false
    if r.vy_mm_s < -1500 || r.vy_mm_s > 1500 do return false
    if r.vyaw_mrad_s < -4000 || r.vyaw_mrad_s > 4000 do return false
    return true
}
unitree_sport_mode_cmd_encode :: proc(r: UnitreeSportModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !unitree_sport_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, UnitreeSportModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.sport_api_id)
    wros_write_i32_le(out, 8, r.speed_level)
    wros_write_i32_le(out, 12, r.vx_mm_s)
    wros_write_i32_le(out, 16, r.vy_mm_s)
    wros_write_i32_le(out, 20, r.vyaw_mrad_s)
    return 24, true
}
unitree_sport_mode_cmd_decode :: proc(data: []u8) -> (UnitreeSportModeCmd, bool) {
    r: UnitreeSportModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != UnitreeSportModeCmd_MAGIC do return r, false
    r.sport_api_id = wros_read_i32_le(data, 4)
    r.speed_level = wros_read_i32_le(data, 8)
    r.vx_mm_s = wros_read_i32_le(data, 12)
    r.vy_mm_s = wros_read_i32_le(data, 16)
    r.vyaw_mrad_s = wros_read_i32_le(data, 20)
    return r, unitree_sport_mode_cmd_validate(r)
}

UnitreeLowMotorCmd_MAGIC :: i32(1465000194)
UnitreeLowMotorCmd :: struct {
    motor_index: i32,
    q_mrad: i32,
    dq_mrad_s: i32,
    tau_mnm: i32,
    kp_milli: i32,
}
unitree_low_motor_cmd_sample :: proc() -> UnitreeLowMotorCmd {
    return UnitreeLowMotorCmd{ motor_index = 0, q_mrad = 125, dq_mrad_s = 600, tau_mnm = 3200, kp_milli = 20000 }
}
unitree_low_motor_cmd_validate :: proc(r: UnitreeLowMotorCmd) -> bool {
    if r.motor_index < 0 || r.motor_index > 19 do return false
    if r.q_mrad < -3142 || r.q_mrad > 3142 do return false
    if r.dq_mrad_s < -12000 || r.dq_mrad_s > 12000 do return false
    if r.tau_mnm < -45000 || r.tau_mnm > 45000 do return false
    if r.kp_milli < 0 || r.kp_milli > 200000 do return false
    return true
}
unitree_low_motor_cmd_encode :: proc(r: UnitreeLowMotorCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !unitree_low_motor_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, UnitreeLowMotorCmd_MAGIC)
    wros_write_i32_le(out, 4, r.motor_index)
    wros_write_i32_le(out, 8, r.q_mrad)
    wros_write_i32_le(out, 12, r.dq_mrad_s)
    wros_write_i32_le(out, 16, r.tau_mnm)
    wros_write_i32_le(out, 20, r.kp_milli)
    return 24, true
}
unitree_low_motor_cmd_decode :: proc(data: []u8) -> (UnitreeLowMotorCmd, bool) {
    r: UnitreeLowMotorCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != UnitreeLowMotorCmd_MAGIC do return r, false
    r.motor_index = wros_read_i32_le(data, 4)
    r.q_mrad = wros_read_i32_le(data, 8)
    r.dq_mrad_s = wros_read_i32_le(data, 12)
    r.tau_mnm = wros_read_i32_le(data, 16)
    r.kp_milli = wros_read_i32_le(data, 20)
    return r, unitree_low_motor_cmd_validate(r)
}

UnitreeVuiAvoidCmd_MAGIC :: i32(1465000195)
UnitreeVuiAvoidCmd :: struct {
    vui_volume_lvl: i32,
    led_brightness: i32,
    led_color_code: i32,
    avoid_enable_bit: i32,
    radar_freq_hz: i32,
}
unitree_vui_avoid_cmd_sample :: proc() -> UnitreeVuiAvoidCmd {
    return UnitreeVuiAvoidCmd{ vui_volume_lvl = 6, led_brightness = 8, led_color_code = 2, avoid_enable_bit = 1, radar_freq_hz = 15 }
}
unitree_vui_avoid_cmd_validate :: proc(r: UnitreeVuiAvoidCmd) -> bool {
    if r.vui_volume_lvl < 0 || r.vui_volume_lvl > 10 do return false
    if r.led_brightness < 0 || r.led_brightness > 10 do return false
    if r.led_color_code < 0 || r.led_color_code > 6 do return false
    if r.avoid_enable_bit < 0 || r.avoid_enable_bit > 1 do return false
    if r.radar_freq_hz < 5 || r.radar_freq_hz > 30 do return false
    return true
}
unitree_vui_avoid_cmd_encode :: proc(r: UnitreeVuiAvoidCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !unitree_vui_avoid_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, UnitreeVuiAvoidCmd_MAGIC)
    wros_write_i32_le(out, 4, r.vui_volume_lvl)
    wros_write_i32_le(out, 8, r.led_brightness)
    wros_write_i32_le(out, 12, r.led_color_code)
    wros_write_i32_le(out, 16, r.avoid_enable_bit)
    wros_write_i32_le(out, 20, r.radar_freq_hz)
    return 24, true
}
unitree_vui_avoid_cmd_decode :: proc(data: []u8) -> (UnitreeVuiAvoidCmd, bool) {
    r: UnitreeVuiAvoidCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != UnitreeVuiAvoidCmd_MAGIC do return r, false
    r.vui_volume_lvl = wros_read_i32_le(data, 4)
    r.led_brightness = wros_read_i32_le(data, 8)
    r.led_color_code = wros_read_i32_le(data, 12)
    r.avoid_enable_bit = wros_read_i32_le(data, 16)
    r.radar_freq_hz = wros_read_i32_le(data, 20)
    return r, unitree_vui_avoid_cmd_validate(r)
}

UnitreeBmsSportTelemetry_MAGIC :: i32(1465000196)
UnitreeBmsSportTelemetry :: struct {
    bms_soc_pct: i32,
    bms_current_ma: i32,
    bms_cycle_cnt: i32,
    cell_temp_c: i32,
    tick_ms: i32,
}
unitree_bms_sport_telemetry_sample :: proc() -> UnitreeBmsSportTelemetry {
    return UnitreeBmsSportTelemetry{ bms_soc_pct = 92, bms_current_ma = -4200, bms_cycle_cnt = 38, cell_temp_c = 29, tick_ms = 41347 }
}
unitree_bms_sport_telemetry_validate :: proc(r: UnitreeBmsSportTelemetry) -> bool {
    if r.bms_soc_pct < 0 || r.bms_soc_pct > 100 do return false
    if r.bms_current_ma < -60000 || r.bms_current_ma > 60000 do return false
    if r.bms_cycle_cnt < 0 || r.bms_cycle_cnt > 5000 do return false
    if r.cell_temp_c < -20 || r.cell_temp_c > 80 do return false
    if r.tick_ms < 0 || r.tick_ms > 10000000 do return false
    return true
}
unitree_bms_sport_telemetry_encode :: proc(r: UnitreeBmsSportTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !unitree_bms_sport_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, UnitreeBmsSportTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.bms_soc_pct)
    wros_write_i32_le(out, 8, r.bms_current_ma)
    wros_write_i32_le(out, 12, r.bms_cycle_cnt)
    wros_write_i32_le(out, 16, r.cell_temp_c)
    wros_write_i32_le(out, 20, r.tick_ms)
    return 24, true
}
unitree_bms_sport_telemetry_decode :: proc(data: []u8) -> (UnitreeBmsSportTelemetry, bool) {
    r: UnitreeBmsSportTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != UnitreeBmsSportTelemetry_MAGIC do return r, false
    r.bms_soc_pct = wros_read_i32_le(data, 4)
    r.bms_current_ma = wros_read_i32_le(data, 8)
    r.bms_cycle_cnt = wros_read_i32_le(data, 12)
    r.cell_temp_c = wros_read_i32_le(data, 16)
    r.tick_ms = wros_read_i32_le(data, 20)
    return r, unitree_bms_sport_telemetry_validate(r)
}

UnitreeSportClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
unitree_sport_client_init :: proc(client: RobotClient) -> UnitreeSportClient {
    return UnitreeSportClient{ client = client, next_seq = 1 }
}
unitree_sport_client_call_sport_api_command :: proc(s: ^UnitreeSportClient, cmd: UnitreeSportModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := unitree_sport_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

UnitreeLowLevelMotorClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
unitree_low_level_motor_client_init :: proc(client: RobotClient) -> UnitreeLowLevelMotorClient {
    return UnitreeLowLevelMotorClient{ client = client, next_seq = 1 }
}
unitree_low_level_motor_client_publish_low_cmd_motor :: proc(s: ^UnitreeLowLevelMotorClient, cmd: UnitreeLowMotorCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := unitree_low_motor_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

UnitreeVuiObstacleClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
unitree_vui_obstacle_client_init :: proc(client: RobotClient) -> UnitreeVuiObstacleClient {
    return UnitreeVuiObstacleClient{ client = client, next_seq = 1 }
}
unitree_vui_obstacle_client_configure_vui_and_avoidance :: proc(s: ^UnitreeVuiObstacleClient, cmd: UnitreeVuiAvoidCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := unitree_vui_avoid_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

UnitreeBmsTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
unitree_bms_telemetry_client_init :: proc(client: RobotClient) -> UnitreeBmsTelemetryClient {
    return UnitreeBmsTelemetryClient{ client = client, next_seq = 1 }
}
unitree_bms_telemetry_client_decode_bms_and_sport_state :: proc(s: ^UnitreeBmsTelemetryClient, cmd: UnitreeBmsSportTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := unitree_bms_sport_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",SportClient::Init,SportClient::Damp,SportClient::BalanceStand,SportClient::StandUp,SportClient::StandDown,SportClient::Move,SportClient::Sit,SportClient::RecoveryStand,SportClient::SpeedLevel,VuiClient::SetBrightness,VuiClient::SetVolume,ObstaclesAvoidClient::SwitchSet,LowClient::PublishLowCmd,LowStateSubscriber::Read,BmsStateSubscriber::Read,ImuStateSubscriber::Read,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",unitree_api,unitree_go,unitree_hg,"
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
MUJOCO_JOINT :: "FR_hip_joint"
MUJOCO_ACTUATOR :: "FR_hip"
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
