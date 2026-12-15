-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for deep_robotics.
local obs = require("uwrosv2/platform/deep_robotics/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.deep_robotics.v1"
M.DEFAULT_VERSION = 65792
M.DEFAULT_PROFILE_ID = 247606524
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 21
M.WIRE_TYPE_COUNT = 44
M.OFFICIAL_RECORD_COUNT = 44
M.OFFICIAL_CONSTANT_COUNT = 14
M.ROUTE_COUNT = 435
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 197
M.COMMAND_ROUTE_COUNT = 238
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "deep_robotics.version", "deep_robotics.profile", "deep_robotics.wire.decode", "deep_robotics.wire.encode",
    "deep_robotics.feedback.submit", "deep_robotics.feedback.take", "deep_robotics.command.submit", "deep_robotics.command.result"
}
M.PROFILES = {
    PROFILE_DR02_MONITOR_1_0_0 = 1560655757,
    PROFILE_DR02_PRO_SIM_1_2_0 = 4030549708,
    PROFILE_DR02_PRO_1_4_0 = 2278995488,
    PROFILE_DR02_STD_SIM_1_2_0 = 4005795130,
    PROFILE_DR02_STD_1_3_0 = 2332643467,
    PROFILE_DRDDS_1_1_0 = 247606524,
    PROFILE_LITE3_TRANSFER_0_0_0 = 3410881450,
    PROFILE_LITE3_UDP_0_1_0 = 2832499959,
    PROFILE_LITE3_1_3_0 = 3602970516,
    PROFILE_M20_MONITOR_1_0_0 = 2963382702,
    PROFILE_M20_PRO_1_4_1 = 2960084068,
    PROFILE_M20_1_4_1 = 1139889934,
    PROFILE_M20S_MONITOR_1_0_0 = 3213968151,
    PROFILE_M20S_1_4_1 = 13283751,
    PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 = 749285645,
    PROFILE_S10_MONITOR_1_0_0 = 3586260183,
    PROFILE_S10_PIPER_1_0_0 = 1476170863,
    PROFILE_S10_1_4_1 = 422194407,
    PROFILE_X30_MONITOR_3_0_26 = 4011931858,
    PROFILE_X30_ROS1_4_0_0 = 3741754872,
    PROFILE_X30_UDP_2_2_90 = 83968907,
}
M.WIRE_TYPES = {
    WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD = 6503542,
    WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE = 88451506,
    WIRE_TYPE_DRDDS_MSG_NAVSAT = 320355540,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE = 455343043,
    WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT = 500446598,
    WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE = 898730677,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY = 1169682312,
    WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074,
    WIRE_TYPE_DRDDS_MSG_IMUDATA = 1833565664,
    WIRE_TYPE_DRDDS_MSG_MOTIONINFO = 2075917733,
    WIRE_TYPE_DRDDS_MSG_GAITVALUE = 2079150903,
    WIRE_TYPE_DRDDS_MSG_STDMSGINT32 = 2207489839,
    WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE = 2261145161,
    WIRE_TYPE_DRDDS_MSG_JOINTSCMD = 2305776406,
    WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE = 2431855057,
    WIRE_TYPE_DRDDS_MSG_JOINTS = 2447685958,
    WIRE_TYPE_DRDDS_MSG_STEERVALUE = 2508219293,
    WIRE_TYPE_DRDDS_MSG_JOINTDATACMD = 2528055727,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_DRDDS_MSG_JOINTSDATA = 2828764262,
    WIRE_TYPE_DRDDS_MSG_STEER = 2889427812,
    WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 = 2891988608,
    WIRE_TYPE_DRDDS_MSG_BATTERYDATA = 2960186268,
    WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE = 2985065866,
    WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE = 3040727479,
    WIRE_TYPE_DRDDS_MSG_NAVSATVALUE = 3047259309,
    WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE = 3090543092,
    WIRE_TYPE_DRDDS_MSG_JOINTDATA = 3199845825,
    WIRE_TYPE_DRDDS_MSG_STDSTATUS = 3224625190,
    WIRE_TYPE_DRDDS_MSG_JOINTVALUE = 3412194622,
    WIRE_TYPE_DRDDS_MSG_NAVCMD = 3535129880,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_DRDDS_MSG_FAULTEVENT = 3551257139,
    WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE = 3644397911,
    WIRE_TYPE_DRDDS_MSG_GAIT = 3723199382,
    WIRE_TYPE_DRDDS_MSG_METATYPE = 3852858626,
    WIRE_TYPE_DRDDS_MSG_MOTIONSTATE = 3862930198,
    WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST = 3865500445,
    WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE = 3920556359,
    WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE = 4030343271,
    WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST = 4082438254,
}
M.OFFICIAL_CONSTANTS = {
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT = 6,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL = 5,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG = 0,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG = 7,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR = 4,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO = 1,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE = 2,
    CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN = 3,
    CONST_DRDDS_MSG_FAULTEVENT_TYPE_START = 1,
    CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP = 2,
    CONST_DRDDS_MSG_GAIT_GAIT_TROT = 1,
    CONST_DRDDS_MSG_GAIT_GAIT_PRONK = 2,
    CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND = 1,
    CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING = 0,
}
M.OFFICIAL_RECORDS = {
    "builtin_interfaces/msg/Time", "drdds/msg/BatteryData", "drdds/msg/BatteryDataValue", "drdds/msg/FaultEvent",
    "drdds/msg/FaultEventArray", "drdds/msg/Gait", "drdds/msg/GaitValue", "drdds/msg/ImuData",
    "drdds/msg/ImuDataValue", "drdds/msg/JointCmdValue", "drdds/msg/JointData", "drdds/msg/JointDataCmd",
    "drdds/msg/JointValue", "drdds/msg/Joints", "drdds/msg/JointsCmd", "drdds/msg/JointsData",
    "drdds/msg/JointsDataCmd", "drdds/msg/JointsDataCmdValue", "drdds/msg/JointsDataValue", "drdds/msg/LedStatusLight",
    "drdds/msg/LedStatusLightValue", "drdds/msg/MetaType", "drdds/msg/MotionInfo", "drdds/msg/MotionInfoValue",
    "drdds/msg/MotionState", "drdds/msg/MotionStateValue", "drdds/msg/NavCmd", "drdds/msg/NavCmdValue",
    "drdds/msg/NavSat", "drdds/msg/NavSatValue", "drdds/msg/StdMsgFloat32", "drdds/msg/StdMsgInt32",
    "drdds/msg/StdStatus", "drdds/msg/Steer", "drdds/msg/SteerValue", "drdds/srv/StdSrvInt32_Request",
    "drdds/srv/StdSrvInt32_Response", "drdds/srv/StdSrvString_Request", "drdds/srv/StdSrvString_Response", "geometry_msgs/msg/Quaternion",
    "geometry_msgs/msg/Vector3", "sensor_msgs/msg/Imu", "std_msgs/msg/Header", "std_msgs/msg/String"
}
M.ROUTES = {
    "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
    "/IMU_DATA_BASE", "/IMU_DATA_HEAD", "/monitor/3145730/4194305", "/DEVELOPER_MODE",
    "/site_bind/drdds/srv/StdSrvInt32", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
    "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/monitor/3145729/15728640"] = 'feedback',
    ["/monitor/3145730/15728640"] = 'feedback',
    ["/monitor/3145828/15728640"] = 'feedback',
    ["/monitor/3145855/15728640"] = 'feedback',
    ["/IMU_DATA_BASE"] = 'feedback',
    ["/IMU_DATA_HEAD"] = 'feedback',
    ["/monitor/3145730/4194305"] = 'command',
    ["/DEVELOPER_MODE"] = 'command',
    ["/site_bind/drdds/srv/StdSrvInt32"] = 'command',
    ["/monitor/3145729/1048578"] = 'command',
    ["/monitor/3145729/2097154"] = 'command',
    ["/monitor/3145729/3145730"] = 'command',
    ["/monitor/3145730/4194306"] = 'command',
    ["/monitor/3145828/5"] = 'command',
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
M.SAMPLE_FRAME = { 0, 1, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 64, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24, 65 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "roll", num = 0, idx = 0, off = 5, w = 4, big = false, sample = { 0, 0, 128, 62 } },
    { name = "yaw", num = 2, idx = 0, off = 13, w = 4, big = false, sample = { 0, 0, 64, 191 } },
    { name = "omega_z", num = 5, idx = 0, off = 25, w = 4, big = false, sample = { 0, 0, 192, 63 } },
    { name = "acc_z", num = 8, idx = 0, off = 37, w = 4, big = false, sample = { 0, 0, 24, 65 } },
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
        if self.transport then return self.transport("deep_robotics.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("deep_robotics.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("deep_robotics.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("deep_robotics.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("deep_robotics.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("deep_robotics.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("deep_robotics.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("deep_robotics.command.result", self.capability, self.memory_index, req) end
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

M.DOMAIN_DOF = 12
M.DOMAIN_CONTROL_HZ = 1000
M.DOMAIN_ENUMS = {
    DR_MODE_PASSIVE = 0,
    DR_MODE_STAND_UP = 1,
    DR_MODE_TROT = 2,
    DR_MODE_JOINT_RT = 4,
    DR_GAIT_NORMAL = 0,
    DR_GAIT_STAIRS = 1,
    DR_PAYLOAD_POWER_ON = 1,
    DR_IMU_NOMINAL = 0,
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
function M.deep_robotics_gait_mode_cmd_sample()
    return { robot_mode_code = 2, gait_type_code = 1, body_height_mm = 320, stand_enable_bit = 1, watchdog_ms = 100 }
end
function M.deep_robotics_gait_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.robot_mode_code, 0, 6) then return false end
    if not is_int_in(r.gait_type_code, 0, 4) then return false end
    if not is_int_in(r.body_height_mm, 180, 480) then return false end
    if not is_int_in(r.stand_enable_bit, 0, 1) then return false end
    if not is_int_in(r.watchdog_ms, 10, 2000) then return false end
    return true
end
function M.deep_robotics_gait_mode_cmd_encode(r)
    if not M.deep_robotics_gait_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464993537)
    push_i32_le(out, r.robot_mode_code)
    push_i32_le(out, r.gait_type_code)
    push_i32_le(out, r.body_height_mm)
    push_i32_le(out, r.stand_enable_bit)
    push_i32_le(out, r.watchdog_ms)
    return out
end
function M.deep_robotics_gait_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464993537 then return nil end
    local r = { robot_mode_code = read_i32_le(b, 5), gait_type_code = read_i32_le(b, 9), body_height_mm = read_i32_le(b, 13), stand_enable_bit = read_i32_le(b, 17), watchdog_ms = read_i32_le(b, 21) }
    if M.deep_robotics_gait_mode_cmd_validate(r) then return r end
    return nil
end
M.DeepRoboticsGaitModeCmd = { sample = M.deep_robotics_gait_mode_cmd_sample, validate = M.deep_robotics_gait_mode_cmd_validate, encode = M.deep_robotics_gait_mode_cmd_encode, decode = M.deep_robotics_gait_mode_cmd_decode }
function M.deep_robotics_joint_torque_cmd_sample()
    return { leg_index = 0, joint_index = 2, pos_q_mrad = -780, vel_dq_mrad_s = 1500, torque_ff_mnm = 12000 }
end
function M.deep_robotics_joint_torque_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.leg_index, 0, 3) then return false end
    if not is_int_in(r.joint_index, 0, 11) then return false end
    if not is_int_in(r.pos_q_mrad, -3142, 3142) then return false end
    if not is_int_in(r.vel_dq_mrad_s, -12000, 12000) then return false end
    if not is_int_in(r.torque_ff_mnm, -80000, 80000) then return false end
    return true
end
function M.deep_robotics_joint_torque_cmd_encode(r)
    if not M.deep_robotics_joint_torque_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464993538)
    push_i32_le(out, r.leg_index)
    push_i32_le(out, r.joint_index)
    push_i32_le(out, r.pos_q_mrad)
    push_i32_le(out, r.vel_dq_mrad_s)
    push_i32_le(out, r.torque_ff_mnm)
    return out
end
function M.deep_robotics_joint_torque_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464993538 then return nil end
    local r = { leg_index = read_i32_le(b, 5), joint_index = read_i32_le(b, 9), pos_q_mrad = read_i32_le(b, 13), vel_dq_mrad_s = read_i32_le(b, 17), torque_ff_mnm = read_i32_le(b, 21) }
    if M.deep_robotics_joint_torque_cmd_validate(r) then return r end
    return nil
end
M.DeepRoboticsJointTorqueCmd = { sample = M.deep_robotics_joint_torque_cmd_sample, validate = M.deep_robotics_joint_torque_cmd_validate, encode = M.deep_robotics_joint_torque_cmd_encode, decode = M.deep_robotics_joint_torque_cmd_decode }
function M.deep_robotics_payload_io_cmd_sample()
    return { payload_rail_bit = 1, lidar_power_bit = 1, headlight_pct = 75, gait_step_height_mm = 90, aux_port_idx = 1 }
end
function M.deep_robotics_payload_io_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.payload_rail_bit, 0, 1) then return false end
    if not is_int_in(r.lidar_power_bit, 0, 1) then return false end
    if not is_int_in(r.headlight_pct, 0, 100) then return false end
    if not is_int_in(r.gait_step_height_mm, 20, 180) then return false end
    if not is_int_in(r.aux_port_idx, 0, 7) then return false end
    return true
end
function M.deep_robotics_payload_io_cmd_encode(r)
    if not M.deep_robotics_payload_io_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464993539)
    push_i32_le(out, r.payload_rail_bit)
    push_i32_le(out, r.lidar_power_bit)
    push_i32_le(out, r.headlight_pct)
    push_i32_le(out, r.gait_step_height_mm)
    push_i32_le(out, r.aux_port_idx)
    return out
end
function M.deep_robotics_payload_io_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464993539 then return nil end
    local r = { payload_rail_bit = read_i32_le(b, 5), lidar_power_bit = read_i32_le(b, 9), headlight_pct = read_i32_le(b, 13), gait_step_height_mm = read_i32_le(b, 17), aux_port_idx = read_i32_le(b, 21) }
    if M.deep_robotics_payload_io_cmd_validate(r) then return r end
    return nil
end
M.DeepRoboticsPayloadIoCmd = { sample = M.deep_robotics_payload_io_cmd_sample, validate = M.deep_robotics_payload_io_cmd_validate, encode = M.deep_robotics_payload_io_cmd_encode, decode = M.deep_robotics_payload_io_cmd_decode }
function M.deep_robotics_state_telemetry_sample()
    return { robot_mode_code = 2, imu_roll_mrad = 8, foot_contact_mask = 10, batt_voltage_mv = 49500, joint_temp_mc = 43000 }
end
function M.deep_robotics_state_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.robot_mode_code, 0, 6) then return false end
    if not is_int_in(r.imu_roll_mrad, -1570, 1570) then return false end
    if not is_int_in(r.foot_contact_mask, 0, 15) then return false end
    if not is_int_in(r.batt_voltage_mv, 36000, 58800) then return false end
    if not is_int_in(r.joint_temp_mc, -10000, 95000) then return false end
    return true
end
function M.deep_robotics_state_telemetry_encode(r)
    if not M.deep_robotics_state_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464993540)
    push_i32_le(out, r.robot_mode_code)
    push_i32_le(out, r.imu_roll_mrad)
    push_i32_le(out, r.foot_contact_mask)
    push_i32_le(out, r.batt_voltage_mv)
    push_i32_le(out, r.joint_temp_mc)
    return out
end
function M.deep_robotics_state_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464993540 then return nil end
    local r = { robot_mode_code = read_i32_le(b, 5), imu_roll_mrad = read_i32_le(b, 9), foot_contact_mask = read_i32_le(b, 13), batt_voltage_mv = read_i32_le(b, 17), joint_temp_mc = read_i32_le(b, 21) }
    if M.deep_robotics_state_telemetry_validate(r) then return r end
    return nil
end
M.DeepRoboticsStateTelemetry = { sample = M.deep_robotics_state_telemetry_sample, validate = M.deep_robotics_state_telemetry_validate, encode = M.deep_robotics_state_telemetry_encode, decode = M.deep_robotics_state_telemetry_decode }
function M.new_deep_robotics_gait_mode_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_locomotion_gait(cmd)
        local wire = M.deep_robotics_gait_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.DeepRoboticsGaitModeClient = M.new_deep_robotics_gait_mode_client
function M.new_deep_robotics_joint_torque_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_leg_joint_command(cmd)
        local wire = M.deep_robotics_joint_torque_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.DeepRoboticsJointTorqueClient = M.new_deep_robotics_joint_torque_client
function M.new_deep_robotics_payload_io_client(client)
    local s = { client = client, next_seq = 1 }
    function s:configure_payload_rails(cmd)
        local wire = M.deep_robotics_payload_io_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.DeepRoboticsPayloadIoClient = M.new_deep_robotics_payload_io_client
function M.new_deep_robotics_state_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_imu_and_contact(cmd)
        local wire = M.deep_robotics_state_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.DeepRoboticsStateTelemetryClient = M.new_deep_robotics_state_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 19
M.MUJOCO_NV = 18
M.MUJOCO_NU = 12
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',Sender::SendCmd,Sender::RobotCtl,Sender::AllJointBackZero,Receiver::GetRobotData,Receiver::GetImuData,Receiver::GetJointData,ParseCommand::SetGait,ParseCommand::SendMove,ParseCommand::StandUp,ParseCommand::LieDown,ParseCommand::TriggerDamping,ParseCommand::SetPayloadPower,ParseCommand::YawTurn,ParseCommand::RollPitch,Receiver::GetBatteryData,Receiver::GetFaultEvents,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',drdds,dr_sdk,',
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
