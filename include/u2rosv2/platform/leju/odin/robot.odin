package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.leju.v1"
DEFAULT_VERSION :: u32(65536)
DEFAULT_PROFILE_ID :: u32(1738202912)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 1
PROFILE_COUNT :: 2
OFFICIAL_RECORD_COUNT :: 17
OFFICIAL_CONSTANT_COUNT :: 13
ROUTE_COUNT :: 6
ROUTE_SAMPLE_COUNT :: 6
FEEDBACK_ROUTE_COUNT :: 2
COMMAND_ROUTE_COUNT :: 4
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_KUAVO_ROS2_1_0_0 :: u32(3019308907)
PROFILE_KUAVO_1_0_0 :: u32(1738202912)
WIRE_TYPE_KUAVO_MSGS_BATTERYINFO :: u32(1)
CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP :: i32(0)
CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO :: i32(1)
CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN :: i32(2)
CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING :: i32(0)
CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING :: i32(1)
CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT :: i32(0)
CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT :: i32(1)
CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT :: i32(2)
CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE :: i32(0)
CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK :: i32(1)
CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ :: i32(500)
CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL :: i32(3)
CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK :: i32(0)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",kuavo_msgs/BatteryInfo,kuavo_msgs/msg/BatteryInfo,kuavo_msgs/msg/sensorsData,kuavo_msgs/msg/jointCmd,kuavo_msgs/msg/jointData,kuavo_msgs/msg/imuData,kuavo_msgs/msg/endEffectorData,kuavo_msgs/msg/robotHandPosition,kuavo_msgs/msg/robotHeadMotionData,kuavo_msgs/msg/gaitTimeName,kuavo_msgs/msg/footPose,kuavo_msgs/srv/changeArmCtrlMode_Request,kuavo_msgs/srv/changeArmCtrlMode_Response,kuavo_msgs/srv/changeTorsoCtrlMode_Request,kuavo_msgs/srv/changeTorsoCtrlMode_Response,kuavo_msgs/srv/fkSrv_Request,kuavo_msgs/srv/fkSrv_Response,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/leju/read,/leju/read,/leju/publish,/leju/call,/leju/call,/leju/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/leju/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/leju/publish,/leju/call,"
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.leju.v1"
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
    voltage: u32,
    current: i32,
    percentage: u8,
    temperatures: i16,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        voltage = 48750,
        current = -2100,
        percentage = 65,
        temperatures = -3,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_voltage, ok_voltage := read_voltage(data, &rec.positions[0])
    if !ok_voltage do return rec, false
    rec.voltage = v_voltage
    v_current, ok_current := read_current(data, &rec.positions[1])
    if !ok_current do return rec, false
    rec.current = v_current
    v_percentage, ok_percentage := read_percentage(data, &rec.positions[2])
    if !ok_percentage do return rec, false
    rec.percentage = v_percentage
    v_temperatures, ok_temperatures := read_temperatures(data, 1, &rec.positions[3])
    if !ok_temperatures do return rec, false
    rec.temperatures = v_temperatures
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 1
    if at0 < 0 || at0 > size - 4 do return 0, false
    out[at0 + 0] = u8((u64(rec.voltage) >> uint(0)) & 0xff)
    out[at0 + 1] = u8((u64(rec.voltage) >> uint(8)) & 0xff)
    out[at0 + 2] = u8((u64(rec.voltage) >> uint(16)) & 0xff)
    out[at0 + 3] = u8((u64(rec.voltage) >> uint(24)) & 0xff)
    at1 := rec.positions[1] if rec.wire_len != 0 else 5
    if at1 < 0 || at1 > size - 4 do return 0, false
    out[at1 + 0] = u8((u64(rec.current) >> uint(0)) & 0xff)
    out[at1 + 1] = u8((u64(rec.current) >> uint(8)) & 0xff)
    out[at1 + 2] = u8((u64(rec.current) >> uint(16)) & 0xff)
    out[at1 + 3] = u8((u64(rec.current) >> uint(24)) & 0xff)
    at2 := rec.positions[2] if rec.wire_len != 0 else 17
    if at2 < 0 || at2 > size - 1 do return 0, false
    out[at2] = u8(rec.percentage)
    at3 := rec.positions[3] if rec.wire_len != 0 else 26
    if at3 < 0 || at3 > size - 2 do return 0, false
    out[at3 + 0] = u8((u64(rec.temperatures) >> uint(0)) & 0xff)
    out[at3 + 1] = u8((u64(rec.temperatures) >> uint(8)) & 0xff)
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

DOMAIN_DOF :: 28
DOMAIN_CONTROL_HZ :: 500
KUAVO_PHASE_PASSIVE :: i32(0)
KUAVO_PHASE_STAND :: i32(1)
KUAVO_PHASE_TROT_WALK :: i32(2)
KUAVO_PHASE_ARM_TRAJ :: i32(3)
KUAVO_ARM_MODE_AUTO :: i32(2)
KUAVO_HAND_SIDE_LEFT :: i32(0)
KUAVO_HAND_SIDE_RIGHT :: i32(1)
KUAVO_BMS_NORMAL :: i32(1)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

KuavoPhaseModeCmd_MAGIC :: i32(1464996353)
KuavoPhaseModeCmd :: struct {
    gait_phase_code: i32,
    arm_ctrl_mode: i32,
    chassis_enable_bit: i32,
    calib_zero_bit: i32,
    watchdog_ms: i32,
}
kuavo_phase_mode_cmd_sample :: proc() -> KuavoPhaseModeCmd {
    return KuavoPhaseModeCmd{ gait_phase_code = 2, arm_ctrl_mode = 2, chassis_enable_bit = 1, calib_zero_bit = 0, watchdog_ms = 100 }
}
kuavo_phase_mode_cmd_validate :: proc(r: KuavoPhaseModeCmd) -> bool {
    if r.gait_phase_code < 0 || r.gait_phase_code > 6 do return false
    if r.arm_ctrl_mode < 0 || r.arm_ctrl_mode > 3 do return false
    if r.chassis_enable_bit < 0 || r.chassis_enable_bit > 1 do return false
    if r.calib_zero_bit < 0 || r.calib_zero_bit > 1 do return false
    if r.watchdog_ms < 10 || r.watchdog_ms > 5000 do return false
    return true
}
kuavo_phase_mode_cmd_encode :: proc(r: KuavoPhaseModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !kuavo_phase_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, KuavoPhaseModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.gait_phase_code)
    wros_write_i32_le(out, 8, r.arm_ctrl_mode)
    wros_write_i32_le(out, 12, r.chassis_enable_bit)
    wros_write_i32_le(out, 16, r.calib_zero_bit)
    wros_write_i32_le(out, 20, r.watchdog_ms)
    return 24, true
}
kuavo_phase_mode_cmd_decode :: proc(data: []u8) -> (KuavoPhaseModeCmd, bool) {
    r: KuavoPhaseModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != KuavoPhaseModeCmd_MAGIC do return r, false
    r.gait_phase_code = wros_read_i32_le(data, 4)
    r.arm_ctrl_mode = wros_read_i32_le(data, 8)
    r.chassis_enable_bit = wros_read_i32_le(data, 12)
    r.calib_zero_bit = wros_read_i32_le(data, 16)
    r.watchdog_ms = wros_read_i32_le(data, 20)
    return r, kuavo_phase_mode_cmd_validate(r)
}

KuavoWholeBodyJointCmd_MAGIC :: i32(1464996354)
KuavoWholeBodyJointCmd :: struct {
    joint_slot_idx: i32,
    q_des_mrad: i32,
    dq_des_mrad_s: i32,
    cmd_vx_mm_s: i32,
    cmd_wz_mrad_s: i32,
}
kuavo_whole_body_joint_cmd_sample :: proc() -> KuavoWholeBodyJointCmd {
    return KuavoWholeBodyJointCmd{ joint_slot_idx = 4, q_des_mrad = 320, dq_des_mrad_s = 600, cmd_vx_mm_s = 450, cmd_wz_mrad_s = 0 }
}
kuavo_whole_body_joint_cmd_validate :: proc(r: KuavoWholeBodyJointCmd) -> bool {
    if r.joint_slot_idx < 0 || r.joint_slot_idx > 27 do return false
    if r.q_des_mrad < -3142 || r.q_des_mrad > 3142 do return false
    if r.dq_des_mrad_s < -8000 || r.dq_des_mrad_s > 8000 do return false
    if r.cmd_vx_mm_s < -1200 || r.cmd_vx_mm_s > 1500 do return false
    if r.cmd_wz_mrad_s < -1200 || r.cmd_wz_mrad_s > 1200 do return false
    return true
}
kuavo_whole_body_joint_cmd_encode :: proc(r: KuavoWholeBodyJointCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !kuavo_whole_body_joint_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, KuavoWholeBodyJointCmd_MAGIC)
    wros_write_i32_le(out, 4, r.joint_slot_idx)
    wros_write_i32_le(out, 8, r.q_des_mrad)
    wros_write_i32_le(out, 12, r.dq_des_mrad_s)
    wros_write_i32_le(out, 16, r.cmd_vx_mm_s)
    wros_write_i32_le(out, 20, r.cmd_wz_mrad_s)
    return 24, true
}
kuavo_whole_body_joint_cmd_decode :: proc(data: []u8) -> (KuavoWholeBodyJointCmd, bool) {
    r: KuavoWholeBodyJointCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != KuavoWholeBodyJointCmd_MAGIC do return r, false
    r.joint_slot_idx = wros_read_i32_le(data, 4)
    r.q_des_mrad = wros_read_i32_le(data, 8)
    r.dq_des_mrad_s = wros_read_i32_le(data, 12)
    r.cmd_vx_mm_s = wros_read_i32_le(data, 16)
    r.cmd_wz_mrad_s = wros_read_i32_le(data, 20)
    return r, kuavo_whole_body_joint_cmd_validate(r)
}

KuavoDexHandHeadCmd_MAGIC :: i32(1464996355)
KuavoDexHandHeadCmd :: struct {
    hand_side_code: i32,
    finger_mask: i32,
    grasp_permille: i32,
    head_yaw_mrad: i32,
    head_pitch_mrad: i32,
}
kuavo_dex_hand_head_cmd_sample :: proc() -> KuavoDexHandHeadCmd {
    return KuavoDexHandHeadCmd{ hand_side_code = 1, finger_mask = 31, grasp_permille = 700, head_yaw_mrad = 100, head_pitch_mrad = -150 }
}
kuavo_dex_hand_head_cmd_validate :: proc(r: KuavoDexHandHeadCmd) -> bool {
    if r.hand_side_code < 0 || r.hand_side_code > 1 do return false
    if r.finger_mask < 0 || r.finger_mask > 63 do return false
    if r.grasp_permille < 0 || r.grasp_permille > 1000 do return false
    if r.head_yaw_mrad < -1200 || r.head_yaw_mrad > 1200 do return false
    if r.head_pitch_mrad < -600 || r.head_pitch_mrad > 600 do return false
    return true
}
kuavo_dex_hand_head_cmd_encode :: proc(r: KuavoDexHandHeadCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !kuavo_dex_hand_head_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, KuavoDexHandHeadCmd_MAGIC)
    wros_write_i32_le(out, 4, r.hand_side_code)
    wros_write_i32_le(out, 8, r.finger_mask)
    wros_write_i32_le(out, 12, r.grasp_permille)
    wros_write_i32_le(out, 16, r.head_yaw_mrad)
    wros_write_i32_le(out, 20, r.head_pitch_mrad)
    return 24, true
}
kuavo_dex_hand_head_cmd_decode :: proc(data: []u8) -> (KuavoDexHandHeadCmd, bool) {
    r: KuavoDexHandHeadCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != KuavoDexHandHeadCmd_MAGIC do return r, false
    r.hand_side_code = wros_read_i32_le(data, 4)
    r.finger_mask = wros_read_i32_le(data, 8)
    r.grasp_permille = wros_read_i32_le(data, 12)
    r.head_yaw_mrad = wros_read_i32_le(data, 16)
    r.head_pitch_mrad = wros_read_i32_le(data, 20)
    return r, kuavo_dex_hand_head_cmd_validate(r)
}

KuavoHumanoidTelemetry_MAGIC :: i32(1464996356)
KuavoHumanoidTelemetry :: struct {
    gait_phase_code: i32,
    pack_voltage_mv: i32,
    batt_soc_pct: i32,
    joint_q_mrad: i32,
    temp_max_mc: i32,
}
kuavo_humanoid_telemetry_sample :: proc() -> KuavoHumanoidTelemetry {
    return KuavoHumanoidTelemetry{ gait_phase_code = 2, pack_voltage_mv = 51200, batt_soc_pct = 86, joint_q_mrad = 318, temp_max_mc = 38500 }
}
kuavo_humanoid_telemetry_validate :: proc(r: KuavoHumanoidTelemetry) -> bool {
    if r.gait_phase_code < 0 || r.gait_phase_code > 6 do return false
    if r.pack_voltage_mv < 38000 || r.pack_voltage_mv > 58800 do return false
    if r.batt_soc_pct < 0 || r.batt_soc_pct > 100 do return false
    if r.joint_q_mrad < -3142 || r.joint_q_mrad > 3142 do return false
    if r.temp_max_mc < -10000 || r.temp_max_mc > 90000 do return false
    return true
}
kuavo_humanoid_telemetry_encode :: proc(r: KuavoHumanoidTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !kuavo_humanoid_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, KuavoHumanoidTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.gait_phase_code)
    wros_write_i32_le(out, 8, r.pack_voltage_mv)
    wros_write_i32_le(out, 12, r.batt_soc_pct)
    wros_write_i32_le(out, 16, r.joint_q_mrad)
    wros_write_i32_le(out, 20, r.temp_max_mc)
    return 24, true
}
kuavo_humanoid_telemetry_decode :: proc(data: []u8) -> (KuavoHumanoidTelemetry, bool) {
    r: KuavoHumanoidTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != KuavoHumanoidTelemetry_MAGIC do return r, false
    r.gait_phase_code = wros_read_i32_le(data, 4)
    r.pack_voltage_mv = wros_read_i32_le(data, 8)
    r.batt_soc_pct = wros_read_i32_le(data, 12)
    r.joint_q_mrad = wros_read_i32_le(data, 16)
    r.temp_max_mc = wros_read_i32_le(data, 20)
    return r, kuavo_humanoid_telemetry_validate(r)
}

KuavoPhaseLifecycleClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
kuavo_phase_lifecycle_client_init :: proc(client: RobotClient) -> KuavoPhaseLifecycleClient {
    return KuavoPhaseLifecycleClient{ client = client, next_seq = 1 }
}
kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode :: proc(s: ^KuavoPhaseLifecycleClient, cmd: KuavoPhaseModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := kuavo_phase_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

KuavoWholeBodyMotionClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
kuavo_whole_body_motion_client_init :: proc(client: RobotClient) -> KuavoWholeBodyMotionClient {
    return KuavoWholeBodyMotionClient{ client = client, next_seq = 1 }
}
kuavo_whole_body_motion_client_publish_whole_body_cmd :: proc(s: ^KuavoWholeBodyMotionClient, cmd: KuavoWholeBodyJointCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := kuavo_whole_body_joint_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

KuavoDexHandHeadClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
kuavo_dex_hand_head_client_init :: proc(client: RobotClient) -> KuavoDexHandHeadClient {
    return KuavoDexHandHeadClient{ client = client, next_seq = 1 }
}
kuavo_dex_hand_head_client_control_dex_hand_and_head :: proc(s: ^KuavoDexHandHeadClient, cmd: KuavoDexHandHeadCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := kuavo_dex_hand_head_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

KuavoHumanoidTelemetryClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
kuavo_humanoid_telemetry_client_init :: proc(client: RobotClient) -> KuavoHumanoidTelemetryClient {
    return KuavoHumanoidTelemetryClient{ client = client, next_seq = 1 }
}
kuavo_humanoid_telemetry_client_read_battery_and_sensors :: proc(s: ^KuavoHumanoidTelemetryClient, cmd: KuavoHumanoidTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := kuavo_humanoid_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",kuavo_msgs,kuavo_sdk,"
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
MUJOCO_MODEL :: "kuavo_solver/robot-descriptions/waists/biped_waist_7gen/mjcf/biped_waist.xml"
MUJOCO_JOINT :: "waist_yaw_joint"
MUJOCO_ACTUATOR :: "waist_yaw_motor"
MUJOCO_ACTUATION :: "actuator"
MUJOCO_NQ :: 15
MUJOCO_NV :: 13
MUJOCO_NU :: 3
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
