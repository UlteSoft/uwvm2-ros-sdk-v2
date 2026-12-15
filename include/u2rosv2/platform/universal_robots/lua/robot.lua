-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for universal_robots.
local obs = require("uwrosv2/platform/universal_robots/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.universal_robots.v1"
M.DEFAULT_VERSION = 459520
M.DEFAULT_PROFILE_ID = 3501097133
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 1
M.WIRE_TYPE_COUNT = 3
M.OFFICIAL_RECORD_COUNT = 96
M.OFFICIAL_CONSTANT_COUNT = 114
M.ROUTE_COUNT = 3
M.ROUTE_SAMPLE_COUNT = 3
M.FEEDBACK_ROUTE_COUNT = 1
M.COMMAND_ROUTE_COUNT = 2
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "universal_robots.version", "universal_robots.profile", "universal_robots.wire.decode", "universal_robots.wire.encode",
    "universal_robots.feedback.submit", "universal_robots.feedback.take", "universal_robots.command.submit", "universal_robots.command.result"
}
M.PROFILES = {
    PROFILE_UR_ROS2_7_3_0 = 3501097133,
}
M.WIRE_TYPES = {
    WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS = 1,
    WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE = 2,
    WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE = 3,
}
M.OFFICIAL_CONSTANTS = {
    CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL = "MANUAL",
    CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC = "AUTOMATIC",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT = "DRAFT",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL = "FINAL",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED = "STOPPED",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING = "PLAYING",
    CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED = "PAUSED",
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER = -1,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED = 0,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY = 1,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING = 2,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF = 3,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON = 4,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE = 5,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE = 6,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING = 7,
    CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE = 8,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL = 1,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED = 2,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP = 3,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY = 4,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP = 5,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP = 6,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP = 7,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION = 8,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT = 9,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID = 10,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE = 11,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP = 12,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP = 13,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL = 1,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED = 2,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP = 3,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY = 4,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP = 5,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP = 6,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP = 7,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION = 8,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT = 9,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID = 10,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE = 11,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP = 12,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP = 13,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP = 14,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP = 15,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP = 16,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS = 17,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP = 18,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP = 19,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP = 20,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP = 22,
    CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP = 23,
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER = "PROGRAMMER",
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR = "OPERATOR",
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE = "NONE",
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED = "LOCKED",
    CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED = "RESTRICTED",
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER = "controller",
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE = "software",
    CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM = "system",
    CONST_UR_MSGS_MSG_ANALOG_CURRENT = 0,
    CONST_UR_MSGS_MSG_ANALOG_VOLTAGE = 1,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT = 0,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE = 1,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE = 249,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE = 253,
    CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE = 255,
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN = 1,
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM = 2,
    CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y = 3,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 = 0,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 = 1,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 = 0,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 = 1,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 = 2,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 = 3,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 = 4,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 = 5,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 = 6,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 = 7,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 = 8,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 = 9,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 = 10,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 = 11,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 = 12,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 = 13,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 = 14,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 = 15,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 = 16,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 = 17,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 = 18,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 = 19,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 = 20,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 = 21,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT = 1,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG = 2,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT = 3,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE = 4,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 = 5,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF = 0,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON = 1,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V = 0,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V = 12,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V = 24,
    CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V = 48,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT = 0,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL = 0,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL = -1,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS = -2,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP = -3,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED = -4,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED = -5,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED = 0,
    CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED = 1,
}
M.OFFICIAL_RECORDS = {
    "ur_dashboard_msgs/msg/OperationalMode", "ur_dashboard_msgs/msg/ProgramInformation", "ur_dashboard_msgs/msg/ProgramState", "ur_dashboard_msgs/msg/RobotMode",
    "ur_dashboard_msgs/msg/SafetyMode", "ur_dashboard_msgs/msg/SafetyStatus", "ur_dashboard_msgs/msg/UserRole", "ur_dashboard_msgs/msg/VersionInformation",
    "ur_dashboard_msgs/srv/AddToLog_Request", "ur_dashboard_msgs/srv/AddToLog_Response", "ur_dashboard_msgs/srv/DownloadProgram_Request", "ur_dashboard_msgs/srv/DownloadProgram_Response",
    "ur_dashboard_msgs/srv/DownloadSupportFile_Request", "ur_dashboard_msgs/srv/DownloadSupportFile_Response", "ur_dashboard_msgs/srv/GenerateFlightReport_Request", "ur_dashboard_msgs/srv/GenerateFlightReport_Response",
    "ur_dashboard_msgs/srv/GenerateSupportFile_Request", "ur_dashboard_msgs/srv/GenerateSupportFile_Response", "ur_dashboard_msgs/srv/GetLoadedProgram_Request", "ur_dashboard_msgs/srv/GetLoadedProgram_Response",
    "ur_dashboard_msgs/srv/GetOperationalMode_Request", "ur_dashboard_msgs/srv/GetOperationalMode_Response", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Request", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Response",
    "ur_dashboard_msgs/srv/GetProgramState_Request", "ur_dashboard_msgs/srv/GetProgramState_Response", "ur_dashboard_msgs/srv/GetPrograms_Request", "ur_dashboard_msgs/srv/GetPrograms_Response",
    "ur_dashboard_msgs/srv/GetRobotMode_Request", "ur_dashboard_msgs/srv/GetRobotMode_Response", "ur_dashboard_msgs/srv/GetRobotModel_Request", "ur_dashboard_msgs/srv/GetRobotModel_Response",
    "ur_dashboard_msgs/srv/GetSafetyMode_Request", "ur_dashboard_msgs/srv/GetSafetyMode_Response", "ur_dashboard_msgs/srv/GetSafetyStatus_Request", "ur_dashboard_msgs/srv/GetSafetyStatus_Response",
    "ur_dashboard_msgs/srv/GetSerialNumber_Request", "ur_dashboard_msgs/srv/GetSerialNumber_Response", "ur_dashboard_msgs/srv/GetUserRole_Request", "ur_dashboard_msgs/srv/GetUserRole_Response",
    "ur_dashboard_msgs/srv/IsInRemoteControl_Request", "ur_dashboard_msgs/srv/IsInRemoteControl_Response", "ur_dashboard_msgs/srv/IsProgramRunning_Request", "ur_dashboard_msgs/srv/IsProgramRunning_Response",
    "ur_dashboard_msgs/srv/IsProgramSaved_Request", "ur_dashboard_msgs/srv/IsProgramSaved_Response", "ur_dashboard_msgs/srv/Load_Request", "ur_dashboard_msgs/srv/Load_Response",
    "ur_dashboard_msgs/srv/Popup_Request", "ur_dashboard_msgs/srv/Popup_Response", "ur_dashboard_msgs/srv/RawRequest_Request", "ur_dashboard_msgs/srv/RawRequest_Response",
    "ur_dashboard_msgs/srv/SetOperationalMode_Request", "ur_dashboard_msgs/srv/SetOperationalMode_Response", "ur_dashboard_msgs/srv/SetUserRole_Request", "ur_dashboard_msgs/srv/SetUserRole_Response",
    "ur_dashboard_msgs/srv/UploadProgram_Request", "ur_dashboard_msgs/srv/UploadProgram_Response", "ur_dashboard_msgs/action/SetMode_Goal", "ur_dashboard_msgs/action/SetMode_Result",
    "ur_dashboard_msgs/action/SetMode_Feedback", "ur_msgs/msg/Analog", "ur_msgs/msg/Digital", "ur_msgs/msg/FrictionModelParameters",
    "ur_msgs/msg/IOStates", "ur_msgs/msg/MasterboardDataMsg", "ur_msgs/msg/RobotModeDataMsg", "ur_msgs/msg/RobotStateRTMsg",
    "ur_msgs/msg/ToolDataMsg", "ur_msgs/msg/ToolDataT1Msg", "ur_msgs/msg/ToolDataT2Msg", "ur_msgs/srv/GetRobotSoftwareVersion_Request",
    "ur_msgs/srv/GetRobotSoftwareVersion_Response", "ur_msgs/srv/SetAnalogOutput_Request", "ur_msgs/srv/SetAnalogOutput_Response", "ur_msgs/srv/SetForceMode_Request",
    "ur_msgs/srv/SetForceMode_Response", "ur_msgs/srv/SetFrictionModelParameters_Request", "ur_msgs/srv/SetFrictionModelParameters_Response", "ur_msgs/srv/SetGravity_Request",
    "ur_msgs/srv/SetGravity_Response", "ur_msgs/srv/SetIO_Request", "ur_msgs/srv/SetIO_Response", "ur_msgs/srv/SetPayload_Request",
    "ur_msgs/srv/SetPayload_Response", "ur_msgs/srv/SetSpeedSliderFraction_Request", "ur_msgs/srv/SetSpeedSliderFraction_Response", "ur_msgs/action/FollowJointTrajectoryUntil_Goal",
    "ur_msgs/action/FollowJointTrajectoryUntil_Result", "ur_msgs/action/FollowJointTrajectoryUntil_Feedback", "ur_msgs/action/SendScript_Goal", "ur_msgs/action/SendScript_Result",
    "ur_msgs/action/SendScript_Feedback", "ur_msgs/action/ToolContact_Goal", "ur_msgs/action/ToolContact_Result", "ur_msgs/action/ToolContact_Feedback"
}
M.ROUTES = {
    "/universal_robots/read", "/universal_robots/call", "/universal_robots/publish"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/universal_robots/read"] = 'feedback',
    ["/universal_robots/call"] = 'command',
    ["/universal_robots/publish"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 0, 1, 0, 0, 3 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "status", num = 0, idx = 0, off = 5, w = 1, big = false, sample = { 3 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 1, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("universal_robots.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("universal_robots.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("universal_robots.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("universal_robots.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("universal_robots.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("universal_robots.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("universal_robots.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("universal_robots.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 6
M.DOMAIN_CONTROL_HZ = 500
M.DOMAIN_ENUMS = {
    UR_MODE_POWER_OFF = 3,
    UR_MODE_IDLE = 5,
    UR_MODE_RUNNING = 7,
    UR_SAFETY_NORMAL = 1,
    UR_SAFETY_PROTECTIVE_STOP = 3,
    UR_PROG_STOPPED = 0,
    UR_PROG_PLAYING = 1,
    UR_TOOL_VOLTAGE_24V = 24,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.ur_dashboard_mode_cmd_sample()
    return { dashboard_op_code = 1, robot_mode_target = 7, safety_reset_bit = 1, program_slot_id = 12, speed_slider_pct = 80 }
end
function M.ur_dashboard_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.dashboard_op_code, 0, 8) then return false end
    if not is_int_in(r.robot_mode_target, 0, 8) then return false end
    if not is_int_in(r.safety_reset_bit, 0, 1) then return false end
    if not is_int_in(r.program_slot_id, 0, 1024) then return false end
    if not is_int_in(r.speed_slider_pct, 1, 100) then return false end
    return true
end
function M.ur_dashboard_mode_cmd_encode(r)
    if not M.ur_dashboard_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1465000449)
    push_i32_le(out, r.dashboard_op_code)
    push_i32_le(out, r.robot_mode_target)
    push_i32_le(out, r.safety_reset_bit)
    push_i32_le(out, r.program_slot_id)
    push_i32_le(out, r.speed_slider_pct)
    return out
end
function M.ur_dashboard_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1465000449 then return nil end
    local r = { dashboard_op_code = read_i32_le(b, 5), robot_mode_target = read_i32_le(b, 9), safety_reset_bit = read_i32_le(b, 13), program_slot_id = read_i32_le(b, 17), speed_slider_pct = read_i32_le(b, 21) }
    if M.ur_dashboard_mode_cmd_validate(r) then return r end
    return nil
end
M.UrDashboardModeCmd = { sample = M.ur_dashboard_mode_cmd_sample, validate = M.ur_dashboard_mode_cmd_validate, encode = M.ur_dashboard_mode_cmd_encode, decode = M.ur_dashboard_mode_cmd_decode }
function M.ur_rtde_servo_j_cmd_sample()
    return { axis_index = 2, q_des_mrad = 1570, dq_des_mrad_s = 900, lookahead_ms = 100, gain_p = 300 }
end
function M.ur_rtde_servo_j_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.axis_index, 0, 5) then return false end
    if not is_int_in(r.q_des_mrad, -6283, 6283) then return false end
    if not is_int_in(r.dq_des_mrad_s, -3300, 3300) then return false end
    if not is_int_in(r.lookahead_ms, 30, 200) then return false end
    if not is_int_in(r.gain_p, 100, 2000) then return false end
    return true
end
function M.ur_rtde_servo_j_cmd_encode(r)
    if not M.ur_rtde_servo_j_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1465000450)
    push_i32_le(out, r.axis_index)
    push_i32_le(out, r.q_des_mrad)
    push_i32_le(out, r.dq_des_mrad_s)
    push_i32_le(out, r.lookahead_ms)
    push_i32_le(out, r.gain_p)
    return out
end
function M.ur_rtde_servo_j_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1465000450 then return nil end
    local r = { axis_index = read_i32_le(b, 5), q_des_mrad = read_i32_le(b, 9), dq_des_mrad_s = read_i32_le(b, 13), lookahead_ms = read_i32_le(b, 17), gain_p = read_i32_le(b, 21) }
    if M.ur_rtde_servo_j_cmd_validate(r) then return r end
    return nil
end
M.UrRtdeServoJCmd = { sample = M.ur_rtde_servo_j_cmd_sample, validate = M.ur_rtde_servo_j_cmd_validate, encode = M.ur_rtde_servo_j_cmd_encode, decode = M.ur_rtde_servo_j_cmd_decode }
function M.ur_tool_io_payload_cmd_sample()
    return { tool_voltage_v = 24, dout_pin_idx = 2, dout_level_bit = 1, payload_mass_g = 1250, aout_permille = 500 }
end
function M.ur_tool_io_payload_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.tool_voltage_v, 0, 24) then return false end
    if not is_int_in(r.dout_pin_idx, 0, 17) then return false end
    if not is_int_in(r.dout_level_bit, 0, 1) then return false end
    if not is_int_in(r.payload_mass_g, 0, 20000) then return false end
    if not is_int_in(r.aout_permille, 0, 1000) then return false end
    return true
end
function M.ur_tool_io_payload_cmd_encode(r)
    if not M.ur_tool_io_payload_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1465000451)
    push_i32_le(out, r.tool_voltage_v)
    push_i32_le(out, r.dout_pin_idx)
    push_i32_le(out, r.dout_level_bit)
    push_i32_le(out, r.payload_mass_g)
    push_i32_le(out, r.aout_permille)
    return out
end
function M.ur_tool_io_payload_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1465000451 then return nil end
    local r = { tool_voltage_v = read_i32_le(b, 5), dout_pin_idx = read_i32_le(b, 9), dout_level_bit = read_i32_le(b, 13), payload_mass_g = read_i32_le(b, 17), aout_permille = read_i32_le(b, 21) }
    if M.ur_tool_io_payload_cmd_validate(r) then return r end
    return nil
end
M.UrToolIoPayloadCmd = { sample = M.ur_tool_io_payload_cmd_sample, validate = M.ur_tool_io_payload_cmd_validate, encode = M.ur_tool_io_payload_cmd_encode, decode = M.ur_tool_io_payload_cmd_decode }
function M.ur_rtde_receive_telemetry_sample()
    return { robot_mode_code = 7, safety_mode_code = 1, program_running = 1, actual_q_mrad = 1569, speed_scaling_pct = 80 }
end
function M.ur_rtde_receive_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.robot_mode_code, 0, 8) then return false end
    if not is_int_in(r.safety_mode_code, 1, 11) then return false end
    if not is_int_in(r.program_running, 0, 1) then return false end
    if not is_int_in(r.actual_q_mrad, -6283, 6283) then return false end
    if not is_int_in(r.speed_scaling_pct, 0, 100) then return false end
    return true
end
function M.ur_rtde_receive_telemetry_encode(r)
    if not M.ur_rtde_receive_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1465000452)
    push_i32_le(out, r.robot_mode_code)
    push_i32_le(out, r.safety_mode_code)
    push_i32_le(out, r.program_running)
    push_i32_le(out, r.actual_q_mrad)
    push_i32_le(out, r.speed_scaling_pct)
    return out
end
function M.ur_rtde_receive_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1465000452 then return nil end
    local r = { robot_mode_code = read_i32_le(b, 5), safety_mode_code = read_i32_le(b, 9), program_running = read_i32_le(b, 13), actual_q_mrad = read_i32_le(b, 17), speed_scaling_pct = read_i32_le(b, 21) }
    if M.ur_rtde_receive_telemetry_validate(r) then return r end
    return nil
end
M.UrRtdeReceiveTelemetry = { sample = M.ur_rtde_receive_telemetry_sample, validate = M.ur_rtde_receive_telemetry_validate, encode = M.ur_rtde_receive_telemetry_encode, decode = M.ur_rtde_receive_telemetry_decode }
function M.new_ur_dashboard_client(client)
    local s = { client = client, next_seq = 1 }
    function s:power_on_and_release_brakes(cmd)
        local wire = M.ur_dashboard_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.UrDashboardClient = M.new_ur_dashboard_client
function M.new_ur_rtde_control_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_rtde_servo_j(cmd)
        local wire = M.ur_rtde_servo_j_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.UrRtdeControlClient = M.new_ur_rtde_control_client
function M.new_ur_tool_io_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_tool_voltage_and_payload(cmd)
        local wire = M.ur_tool_io_payload_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.UrToolIoClient = M.new_ur_tool_io_client
function M.new_ur_rtde_receive_client(client)
    local s = { client = client, next_seq = 1 }
    function s:read_rtde_and_safety_status(cmd)
        local wire = M.ur_rtde_receive_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.UrRtdeReceiveClient = M.new_ur_rtde_receive_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 6
M.MUJOCO_NV = 6
M.MUJOCO_NU = 6
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',RTDEControlInterface::moveJ,RTDEControlInterface::moveL,RTDEControlInterface::servoJ,RTDEControlInterface::speedJ,RTDEControlInterface::stopJ,RTDEControlInterface::setPayload,RTDEControlInterface::zeroFtSensor,RTDEReceiveInterface::getActualQ,RTDEReceiveInterface::getRobotMode,RTDEReceiveInterface::getSafetyMode,DashboardClient::powerOn,DashboardClient::brakeRelease,DashboardClient::play,DashboardClient::stop,DashboardClient::unlockProtectiveStop,RTDEIOInterface::setStandardDigitalOut,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',ur_dashboard_msgs,ur_msgs,',
}
function M.has_native_method(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_METHOD_CHUNKS do
        if string.find(_NATIVE_METHOD_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
    1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
    115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
    105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
    81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
    232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
    0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
    100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
    0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
    34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
    32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
    108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
    0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
}
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
