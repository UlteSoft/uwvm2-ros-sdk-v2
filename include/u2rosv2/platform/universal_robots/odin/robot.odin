package platform

EXTENSION_MODULE :: "uwvm_ros_v2.platform_extension.universal_robots.v1"
DEFAULT_VERSION :: u32(459520)
DEFAULT_PROFILE_ID :: u32(3501097133)
HAS_PROFILE :: true
HAS_RT :: false
BIG_ENDIAN_CDR_FLAG :: u64(1) << 32
RMW_BUFFER_FLAG :: u64(1) << 33
WIRE_TYPE_COUNT :: 3
PROFILE_COUNT :: 1
OFFICIAL_RECORD_COUNT :: 96
OFFICIAL_CONSTANT_COUNT :: 114
ROUTE_COUNT :: 3
ROUTE_SAMPLE_COUNT :: 3
FEEDBACK_ROUTE_COUNT :: 1
COMMAND_ROUTE_COUNT :: 2
RT_OP_COUNT :: 0
NATIVE_METHOD_COUNT :: 16

PROFILE_UR_ROS2_7_3_0 :: u32(3501097133)
WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS :: u32(1)
WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE :: u32(2)
WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE :: u32(3)
CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL :: "MANUAL"
CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC :: "AUTOMATIC"
CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT :: "DRAFT"
CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL :: "FINAL"
CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED :: "STOPPED"
CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING :: "PLAYING"
CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED :: "PAUSED"
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER :: i32(-1)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED :: i32(0)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY :: i32(1)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING :: i32(2)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF :: i32(3)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON :: i32(4)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE :: i32(5)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE :: i32(6)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING :: i32(7)
CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE :: i32(8)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL :: i32(1)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED :: i32(2)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP :: i32(3)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY :: i32(4)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP :: i32(5)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP :: i32(6)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP :: i32(7)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION :: i32(8)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT :: i32(9)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID :: i32(10)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE :: i32(11)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP :: i32(12)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP :: i32(13)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL :: i32(1)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED :: i32(2)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP :: i32(3)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY :: i32(4)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP :: i32(5)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP :: i32(6)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP :: i32(7)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION :: i32(8)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT :: i32(9)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID :: i32(10)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE :: i32(11)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP :: i32(12)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP :: i32(13)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP :: i32(14)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP :: i32(15)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP :: i32(16)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS :: i32(17)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP :: i32(18)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP :: i32(19)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP :: i32(20)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP :: i32(22)
CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP :: i32(23)
CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER :: "PROGRAMMER"
CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR :: "OPERATOR"
CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE :: "NONE"
CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED :: "LOCKED"
CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED :: "RESTRICTED"
CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER :: "controller"
CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE :: "software"
CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM :: "system"
CONST_UR_MSGS_MSG_ANALOG_CURRENT :: i32(0)
CONST_UR_MSGS_MSG_ANALOG_VOLTAGE :: i32(1)
CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT :: i32(0)
CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE :: i32(1)
CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE :: i32(249)
CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE :: i32(253)
CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE :: i32(255)
CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN :: i32(1)
CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM :: i32(2)
CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y :: i32(3)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 :: i32(0)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 :: i32(1)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 :: i32(0)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 :: i32(1)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 :: i32(2)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 :: i32(3)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 :: i32(4)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 :: i32(5)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 :: i32(6)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 :: i32(7)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 :: i32(8)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 :: i32(9)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 :: i32(10)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 :: i32(11)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 :: i32(12)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 :: i32(13)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 :: i32(14)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 :: i32(15)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 :: i32(16)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 :: i32(17)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 :: i32(18)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 :: i32(19)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 :: i32(20)
CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 :: i32(21)
CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT :: i32(1)
CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG :: i32(2)
CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT :: i32(3)
CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE :: i32(4)
CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 :: i32(5)
CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF :: i32(0)
CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON :: i32(1)
CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V :: i32(0)
CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V :: i32(12)
CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V :: i32(24)
CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V :: i32(48)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT :: i32(0)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL :: i32(0)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL :: i32(-1)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS :: i32(-2)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP :: i32(-3)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED :: i32(-4)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED :: i32(-5)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED :: i32(0)
CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED :: i32(1)

record_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,"
    case 1: return ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,"
    case 2: return ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,"
    }
    return ""
}
route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,"
    }
    return ""
}
feedback_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/universal_robots/read,"
    }
    return ""
}
command_route_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",/universal_robots/call,/universal_robots/publish,"
    }
    return ""
}
RECORD_CHUNK_COUNT :: 3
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

foreign import plat_ext "uwvm_ros_v2.platform_extension.universal_robots.v1"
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
    positions: [1]int,
    wire_len: int,
    status: i8,
}

observation_sample :: proc() -> ObservationRecord {
    return ObservationRecord{
        status = 3,
    }
}

observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {
    rec: ObservationRecord
    if len(data) > len(rec.wire) do return rec, false
    rec.wire_len = copy(rec.wire[:], data)
    v_status, ok_status := read_status(data, &rec.positions[0])
    if !ok_status do return rec, false
    rec.status = v_status
    return rec, true
}

observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {
    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)
    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false
    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]
    at0 := rec.positions[0] if rec.wire_len != 0 else 4
    if at0 < 0 || at0 > size - 1 do return 0, false
    out[at0] = u8(rec.status)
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

DOMAIN_DOF :: 6
DOMAIN_CONTROL_HZ :: 500
UR_MODE_POWER_OFF :: i32(3)
UR_MODE_IDLE :: i32(5)
UR_MODE_RUNNING :: i32(7)
UR_SAFETY_NORMAL :: i32(1)
UR_SAFETY_PROTECTIVE_STOP :: i32(3)
UR_PROG_STOPPED :: i32(0)
UR_PROG_PLAYING :: i32(1)
UR_TOOL_VOLTAGE_24V :: i32(24)

wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {
    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)
    return transmute(i32)u
}
wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {
    u := transmute(u32)v
    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)
    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)
}

UrDashboardModeCmd_MAGIC :: i32(1465000449)
UrDashboardModeCmd :: struct {
    dashboard_op_code: i32,
    robot_mode_target: i32,
    safety_reset_bit: i32,
    program_slot_id: i32,
    speed_slider_pct: i32,
}
ur_dashboard_mode_cmd_sample :: proc() -> UrDashboardModeCmd {
    return UrDashboardModeCmd{ dashboard_op_code = 1, robot_mode_target = 7, safety_reset_bit = 1, program_slot_id = 12, speed_slider_pct = 80 }
}
ur_dashboard_mode_cmd_validate :: proc(r: UrDashboardModeCmd) -> bool {
    if r.dashboard_op_code < 0 || r.dashboard_op_code > 8 do return false
    if r.robot_mode_target < 0 || r.robot_mode_target > 8 do return false
    if r.safety_reset_bit < 0 || r.safety_reset_bit > 1 do return false
    if r.program_slot_id < 0 || r.program_slot_id > 1024 do return false
    if r.speed_slider_pct < 1 || r.speed_slider_pct > 100 do return false
    return true
}
ur_dashboard_mode_cmd_encode :: proc(r: UrDashboardModeCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ur_dashboard_mode_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, UrDashboardModeCmd_MAGIC)
    wros_write_i32_le(out, 4, r.dashboard_op_code)
    wros_write_i32_le(out, 8, r.robot_mode_target)
    wros_write_i32_le(out, 12, r.safety_reset_bit)
    wros_write_i32_le(out, 16, r.program_slot_id)
    wros_write_i32_le(out, 20, r.speed_slider_pct)
    return 24, true
}
ur_dashboard_mode_cmd_decode :: proc(data: []u8) -> (UrDashboardModeCmd, bool) {
    r: UrDashboardModeCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != UrDashboardModeCmd_MAGIC do return r, false
    r.dashboard_op_code = wros_read_i32_le(data, 4)
    r.robot_mode_target = wros_read_i32_le(data, 8)
    r.safety_reset_bit = wros_read_i32_le(data, 12)
    r.program_slot_id = wros_read_i32_le(data, 16)
    r.speed_slider_pct = wros_read_i32_le(data, 20)
    return r, ur_dashboard_mode_cmd_validate(r)
}

UrRtdeServoJCmd_MAGIC :: i32(1465000450)
UrRtdeServoJCmd :: struct {
    axis_index: i32,
    q_des_mrad: i32,
    dq_des_mrad_s: i32,
    lookahead_ms: i32,
    gain_p: i32,
}
ur_rtde_servo_j_cmd_sample :: proc() -> UrRtdeServoJCmd {
    return UrRtdeServoJCmd{ axis_index = 2, q_des_mrad = 1570, dq_des_mrad_s = 900, lookahead_ms = 100, gain_p = 300 }
}
ur_rtde_servo_j_cmd_validate :: proc(r: UrRtdeServoJCmd) -> bool {
    if r.axis_index < 0 || r.axis_index > 5 do return false
    if r.q_des_mrad < -6283 || r.q_des_mrad > 6283 do return false
    if r.dq_des_mrad_s < -3300 || r.dq_des_mrad_s > 3300 do return false
    if r.lookahead_ms < 30 || r.lookahead_ms > 200 do return false
    if r.gain_p < 100 || r.gain_p > 2000 do return false
    return true
}
ur_rtde_servo_j_cmd_encode :: proc(r: UrRtdeServoJCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ur_rtde_servo_j_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, UrRtdeServoJCmd_MAGIC)
    wros_write_i32_le(out, 4, r.axis_index)
    wros_write_i32_le(out, 8, r.q_des_mrad)
    wros_write_i32_le(out, 12, r.dq_des_mrad_s)
    wros_write_i32_le(out, 16, r.lookahead_ms)
    wros_write_i32_le(out, 20, r.gain_p)
    return 24, true
}
ur_rtde_servo_j_cmd_decode :: proc(data: []u8) -> (UrRtdeServoJCmd, bool) {
    r: UrRtdeServoJCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != UrRtdeServoJCmd_MAGIC do return r, false
    r.axis_index = wros_read_i32_le(data, 4)
    r.q_des_mrad = wros_read_i32_le(data, 8)
    r.dq_des_mrad_s = wros_read_i32_le(data, 12)
    r.lookahead_ms = wros_read_i32_le(data, 16)
    r.gain_p = wros_read_i32_le(data, 20)
    return r, ur_rtde_servo_j_cmd_validate(r)
}

UrToolIoPayloadCmd_MAGIC :: i32(1465000451)
UrToolIoPayloadCmd :: struct {
    tool_voltage_v: i32,
    dout_pin_idx: i32,
    dout_level_bit: i32,
    payload_mass_g: i32,
    aout_permille: i32,
}
ur_tool_io_payload_cmd_sample :: proc() -> UrToolIoPayloadCmd {
    return UrToolIoPayloadCmd{ tool_voltage_v = 24, dout_pin_idx = 2, dout_level_bit = 1, payload_mass_g = 1250, aout_permille = 500 }
}
ur_tool_io_payload_cmd_validate :: proc(r: UrToolIoPayloadCmd) -> bool {
    if r.tool_voltage_v < 0 || r.tool_voltage_v > 24 do return false
    if r.dout_pin_idx < 0 || r.dout_pin_idx > 17 do return false
    if r.dout_level_bit < 0 || r.dout_level_bit > 1 do return false
    if r.payload_mass_g < 0 || r.payload_mass_g > 20000 do return false
    if r.aout_permille < 0 || r.aout_permille > 1000 do return false
    return true
}
ur_tool_io_payload_cmd_encode :: proc(r: UrToolIoPayloadCmd, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ur_tool_io_payload_cmd_validate(r) do return 0, false
    wros_write_i32_le(out, 0, UrToolIoPayloadCmd_MAGIC)
    wros_write_i32_le(out, 4, r.tool_voltage_v)
    wros_write_i32_le(out, 8, r.dout_pin_idx)
    wros_write_i32_le(out, 12, r.dout_level_bit)
    wros_write_i32_le(out, 16, r.payload_mass_g)
    wros_write_i32_le(out, 20, r.aout_permille)
    return 24, true
}
ur_tool_io_payload_cmd_decode :: proc(data: []u8) -> (UrToolIoPayloadCmd, bool) {
    r: UrToolIoPayloadCmd
    if len(data) != 24 || wros_read_i32_le(data, 0) != UrToolIoPayloadCmd_MAGIC do return r, false
    r.tool_voltage_v = wros_read_i32_le(data, 4)
    r.dout_pin_idx = wros_read_i32_le(data, 8)
    r.dout_level_bit = wros_read_i32_le(data, 12)
    r.payload_mass_g = wros_read_i32_le(data, 16)
    r.aout_permille = wros_read_i32_le(data, 20)
    return r, ur_tool_io_payload_cmd_validate(r)
}

UrRtdeReceiveTelemetry_MAGIC :: i32(1465000452)
UrRtdeReceiveTelemetry :: struct {
    robot_mode_code: i32,
    safety_mode_code: i32,
    program_running: i32,
    actual_q_mrad: i32,
    speed_scaling_pct: i32,
}
ur_rtde_receive_telemetry_sample :: proc() -> UrRtdeReceiveTelemetry {
    return UrRtdeReceiveTelemetry{ robot_mode_code = 7, safety_mode_code = 1, program_running = 1, actual_q_mrad = 1569, speed_scaling_pct = 80 }
}
ur_rtde_receive_telemetry_validate :: proc(r: UrRtdeReceiveTelemetry) -> bool {
    if r.robot_mode_code < 0 || r.robot_mode_code > 8 do return false
    if r.safety_mode_code < 1 || r.safety_mode_code > 11 do return false
    if r.program_running < 0 || r.program_running > 1 do return false
    if r.actual_q_mrad < -6283 || r.actual_q_mrad > 6283 do return false
    if r.speed_scaling_pct < 0 || r.speed_scaling_pct > 100 do return false
    return true
}
ur_rtde_receive_telemetry_encode :: proc(r: UrRtdeReceiveTelemetry, out: []u8) -> (int, bool) {
    if len(out) < 24 || !ur_rtde_receive_telemetry_validate(r) do return 0, false
    wros_write_i32_le(out, 0, UrRtdeReceiveTelemetry_MAGIC)
    wros_write_i32_le(out, 4, r.robot_mode_code)
    wros_write_i32_le(out, 8, r.safety_mode_code)
    wros_write_i32_le(out, 12, r.program_running)
    wros_write_i32_le(out, 16, r.actual_q_mrad)
    wros_write_i32_le(out, 20, r.speed_scaling_pct)
    return 24, true
}
ur_rtde_receive_telemetry_decode :: proc(data: []u8) -> (UrRtdeReceiveTelemetry, bool) {
    r: UrRtdeReceiveTelemetry
    if len(data) != 24 || wros_read_i32_le(data, 0) != UrRtdeReceiveTelemetry_MAGIC do return r, false
    r.robot_mode_code = wros_read_i32_le(data, 4)
    r.safety_mode_code = wros_read_i32_le(data, 8)
    r.program_running = wros_read_i32_le(data, 12)
    r.actual_q_mrad = wros_read_i32_le(data, 16)
    r.speed_scaling_pct = wros_read_i32_le(data, 20)
    return r, ur_rtde_receive_telemetry_validate(r)
}

UrDashboardClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ur_dashboard_client_init :: proc(client: RobotClient) -> UrDashboardClient {
    return UrDashboardClient{ client = client, next_seq = 1 }
}
ur_dashboard_client_power_on_and_release_brakes :: proc(s: ^UrDashboardClient, cmd: UrDashboardModeCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ur_dashboard_mode_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

UrRtdeControlClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ur_rtde_control_client_init :: proc(client: RobotClient) -> UrRtdeControlClient {
    return UrRtdeControlClient{ client = client, next_seq = 1 }
}
ur_rtde_control_client_send_rtde_servo_j :: proc(s: ^UrRtdeControlClient, cmd: UrRtdeServoJCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ur_rtde_servo_j_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

UrToolIoClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ur_tool_io_client_init :: proc(client: RobotClient) -> UrToolIoClient {
    return UrToolIoClient{ client = client, next_seq = 1 }
}
ur_tool_io_client_set_tool_voltage_and_payload :: proc(s: ^UrToolIoClient, cmd: UrToolIoPayloadCmd, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ur_tool_io_payload_cmd_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_command_seq(s.client, seq, wire[:], dst)
}

UrRtdeReceiveClient :: struct {
    client: RobotClient,
    next_seq: u64,
}
ur_rtde_receive_client_init :: proc(client: RobotClient) -> UrRtdeReceiveClient {
    return UrRtdeReceiveClient{ client = client, next_seq = 1 }
}
ur_rtde_receive_client_read_rtde_and_safety_status :: proc(s: ^UrRtdeReceiveClient, cmd: UrRtdeReceiveTelemetry, dst: []u8) -> (int, u32) {
    wire: [24]u8
    _, ok := ur_rtde_receive_telemetry_encode(cmd, wire[:])
    if !ok do return 0, 22
    seq := s.next_seq
    s.next_seq += 1
    return client_submit_feedback_seq(s.client, seq, wire[:], dst)
}

native_method_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,"
    }
    return ""
}
native_group_chunk :: proc(idx: int) -> string {
    switch idx {
    case 0: return ",ur_dashboard_msgs,ur_msgs,"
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
