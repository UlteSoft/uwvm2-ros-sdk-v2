-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for booster.
local obs = require("uwrosv2/platform/booster/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.booster.v1"
M.DEFAULT_VERSION = 0
M.DEFAULT_PROFILE_ID = 1381128135
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 3
M.WIRE_TYPE_COUNT = 44
M.OFFICIAL_RECORD_COUNT = 44
M.OFFICIAL_CONSTANT_COUNT = 22
M.ROUTE_COUNT = 256
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 77
M.COMMAND_ROUTE_COUNT = 179
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "booster.version", "booster.profile", "booster.wire.decode", "booster.wire.encode",
    "booster.feedback.submit", "booster.feedback.take", "booster.command.submit", "booster.command.result"
}
M.PROFILES = {
    PROFILE_DDS_0_1_0 = 2156572553,
    PROFILE_ROBOCUP_0_0_0 = 3719475107,
    PROFILE_ROS2_0_0_0 = 1381128135,
}
M.WIRE_TYPES = {
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER = 133884411,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE = 232456162,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG = 921379441,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE = 1212298560,
    WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO = 1264000006,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND = 1328383740,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 = 1505041768,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG = 1539807115,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE = 1566055396,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD = 1574650312,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE = 1590628540,
    WIRE_TYPE_SENSOR_MSGS_MSG_IMU = 1719955074,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD = 1741710169,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG = 1759816953,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID = 1794595277,
    WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = 1872740098,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS = 1896550415,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE = 1912194301,
    WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = 1939916691,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS = 2035415419,
    WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST = 2356305858,
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST = 2423911084,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = 2430634955,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG = 2625770875,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST = 2949663358,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG = 3202059037,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE = 3345205692,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM = 3398891788,
    WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD = 3512663715,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = 3617021779,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE = 3714408117,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = 3741478445,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE = 3785134926,
    WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE = 3951959874,
    WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG = 4207518768,
}
M.OFFICIAL_CONSTANTS = {
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK = 1,
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END = 1,
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD = 0,
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START = 1,
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN = 0,
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP = 1,
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK = 0,
    CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK = 0,
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN = 2,
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING = 1,
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP = 3,
    CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY = 0,
    CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL = 0,
    CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL = 1,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 = 7,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 = 8,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 = 3,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 = 5,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 = 1,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 = 4,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 = 6,
    CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 = 2,
}
M.OFFICIAL_RECORDS = {
    "booster_interface/msg/BoosterApiReqMsg", "booster_interface/msg/BoosterApiRespMsg", "booster_interface/msg/ButtonEventMsg", "booster_interface/msg/FallDownState",
    "booster_interface/msg/HandActionStatus", "booster_interface/msg/HandCommand", "booster_interface/msg/HandDdsMsg", "booster_interface/msg/HandParam",
    "booster_interface/msg/ImuState", "booster_interface/msg/LowCmd", "booster_interface/msg/LowState", "booster_interface/msg/MotorCmd",
    "booster_interface/msg/MotorState", "booster_interface/msg/Odometer", "booster_interface/msg/ProneBodyControlStatus", "booster_interface/msg/RawBytesMsg",
    "booster_interface/msg/RemoteControllerState", "booster_interface/msg/RobotReplayTrajID", "booster_interface/msg/RobotStatesMsg", "booster_interface/msg/Subtitle",
    "booster_interface/srv/AgentService_Request", "booster_interface/srv/AgentService_Response", "booster_interface/srv/RpcService_Request", "booster_interface/srv/RpcService_Response",
    "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "sensor_msgs/msg/CameraInfo",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu", "sensor_msgs/msg/JointState", "sensor_msgs/msg/PointCloud2",
    "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
}
M.ROUTES = {
    "/ai_subtitle", "/battery_state", "/booster/audio/bluetooth_events", "/booster/audio/errors",
    "/booster/audio/events", "/booster/audio/progress", "/CameraApiTopic", "/HandEyeCalibApiTopic",
    "/HandEyeCalibApiTopic", "/HandEyeCalibApiTopic", "/LightControlApiTopic", "/HandEyeCalibApiTopic",
    "/HandEyeCalibApiTopic", "/booster_rpc_service", "/booster_rpc_service", "/booster_rpc_service"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/ai_subtitle"] = 'feedback',
    ["/battery_state"] = 'feedback',
    ["/booster/audio/bluetooth_events"] = 'feedback',
    ["/booster/audio/errors"] = 'feedback',
    ["/booster/audio/events"] = 'feedback',
    ["/booster/audio/progress"] = 'feedback',
    ["/CameraApiTopic"] = 'command',
    ["/HandEyeCalibApiTopic"] = 'command',
    ["/LightControlApiTopic"] = 'command',
    ["/booster_rpc_service"] = 'command',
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
M.SAMPLE_FRAME = { 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 65, 0, 0, 0, 0 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "rpy", num = 0, idx = 1, off = 9, w = 4, big = false, sample = { 0, 0, 128, 62 } },
    { name = "gyro", num = 1, idx = 1, off = 21, w = 4, big = false, sample = { 0, 0, 192, 191 } },
    { name = "acc", num = 2, idx = 1, off = 33, w = 4, big = false, sample = { 0, 0, 28, 65 } },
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
        if self.transport then return self.transport("booster.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("booster.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("booster.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("booster.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("booster.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("booster.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("booster.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("booster.command.result", self.capability, self.memory_index, req) end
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

M.DOMAIN_DOF = 23
M.DOMAIN_CONTROL_HZ = 500
M.DOMAIN_ENUMS = {
    BOOSTER_MODE_DAMPING = 0,
    BOOSTER_MODE_PREPARE = 1,
    BOOSTER_MODE_WALKING = 2,
    BOOSTER_MODE_CUSTOM = 3,
    BOOSTER_HAND_LEFT = 0,
    BOOSTER_HAND_RIGHT = 1,
    BOOSTER_LED_READY = 2,
    BOOSTER_SUBTITLE_EN = 1,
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
function M.booster_loco_mode_cmd_sample()
    return { loco_mode_code = 2, prepare_height_mm = 680, gait_enable_bit = 1, recover_trigger_bit = 0, api_token_id = 2001 }
end
function M.booster_loco_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.loco_mode_code, 0, 5) then return false end
    if not is_int_in(r.prepare_height_mm, 200, 900) then return false end
    if not is_int_in(r.gait_enable_bit, 0, 1) then return false end
    if not is_int_in(r.recover_trigger_bit, 0, 1) then return false end
    if not is_int_in(r.api_token_id, 1000, 9999) then return false end
    return true
end
function M.booster_loco_mode_cmd_encode(r)
    if not M.booster_loco_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992769)
    push_i32_le(out, r.loco_mode_code)
    push_i32_le(out, r.prepare_height_mm)
    push_i32_le(out, r.gait_enable_bit)
    push_i32_le(out, r.recover_trigger_bit)
    push_i32_le(out, r.api_token_id)
    return out
end
function M.booster_loco_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992769 then return nil end
    local r = { loco_mode_code = read_i32_le(b, 5), prepare_height_mm = read_i32_le(b, 9), gait_enable_bit = read_i32_le(b, 13), recover_trigger_bit = read_i32_le(b, 17), api_token_id = read_i32_le(b, 21) }
    if M.booster_loco_mode_cmd_validate(r) then return r end
    return nil
end
M.BoosterLocoModeCmd = { sample = M.booster_loco_mode_cmd_sample, validate = M.booster_loco_mode_cmd_validate, encode = M.booster_loco_mode_cmd_encode, decode = M.booster_loco_mode_cmd_decode }
function M.booster_low_motor_cmd_sample()
    return { motor_slot_idx = 4, pos_q_mrad = 350, vel_dq_mrad_s = 900, kp_gain_milli = 45000, kd_gain_milli = 2500 }
end
function M.booster_low_motor_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.motor_slot_idx, 0, 22) then return false end
    if not is_int_in(r.pos_q_mrad, -3142, 3142) then return false end
    if not is_int_in(r.vel_dq_mrad_s, -8000, 8000) then return false end
    if not is_int_in(r.kp_gain_milli, 0, 500000) then return false end
    if not is_int_in(r.kd_gain_milli, 0, 50000) then return false end
    return true
end
function M.booster_low_motor_cmd_encode(r)
    if not M.booster_low_motor_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992770)
    push_i32_le(out, r.motor_slot_idx)
    push_i32_le(out, r.pos_q_mrad)
    push_i32_le(out, r.vel_dq_mrad_s)
    push_i32_le(out, r.kp_gain_milli)
    push_i32_le(out, r.kd_gain_milli)
    return out
end
function M.booster_low_motor_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992770 then return nil end
    local r = { motor_slot_idx = read_i32_le(b, 5), pos_q_mrad = read_i32_le(b, 9), vel_dq_mrad_s = read_i32_le(b, 13), kp_gain_milli = read_i32_le(b, 17), kd_gain_milli = read_i32_le(b, 21) }
    if M.booster_low_motor_cmd_validate(r) then return r end
    return nil
end
M.BoosterLowMotorCmd = { sample = M.booster_low_motor_cmd_sample, validate = M.booster_low_motor_cmd_validate, encode = M.booster_low_motor_cmd_encode, decode = M.booster_low_motor_cmd_decode }
function M.booster_head_hand_aux_cmd_sample()
    return { hand_side_code = 0, head_pitch_mrad = 150, head_yaw_mrad = -100, hand_close_permille = 500, led_pattern_code = 2 }
end
function M.booster_head_hand_aux_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.hand_side_code, 0, 1) then return false end
    if not is_int_in(r.head_pitch_mrad, -600, 600) then return false end
    if not is_int_in(r.head_yaw_mrad, -1200, 1200) then return false end
    if not is_int_in(r.hand_close_permille, 0, 1000) then return false end
    if not is_int_in(r.led_pattern_code, 0, 7) then return false end
    return true
end
function M.booster_head_hand_aux_cmd_encode(r)
    if not M.booster_head_hand_aux_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992771)
    push_i32_le(out, r.hand_side_code)
    push_i32_le(out, r.head_pitch_mrad)
    push_i32_le(out, r.head_yaw_mrad)
    push_i32_le(out, r.hand_close_permille)
    push_i32_le(out, r.led_pattern_code)
    return out
end
function M.booster_head_hand_aux_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992771 then return nil end
    local r = { hand_side_code = read_i32_le(b, 5), head_pitch_mrad = read_i32_le(b, 9), head_yaw_mrad = read_i32_le(b, 13), hand_close_permille = read_i32_le(b, 17), led_pattern_code = read_i32_le(b, 21) }
    if M.booster_head_hand_aux_cmd_validate(r) then return r end
    return nil
end
M.BoosterHeadHandAuxCmd = { sample = M.booster_head_hand_aux_cmd_sample, validate = M.booster_head_hand_aux_cmd_validate, encode = M.booster_head_hand_aux_cmd_encode, decode = M.booster_head_hand_aux_cmd_decode }
function M.booster_diag_telemetry_sample()
    return { loco_mode_code = 2, imu_pitch_mrad = 12, body_vx_mm_s = 800, batt_soc_pct = 89, temp_max_mc = 41200 }
end
function M.booster_diag_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.loco_mode_code, 0, 5) then return false end
    if not is_int_in(r.imu_pitch_mrad, -1570, 1570) then return false end
    if not is_int_in(r.body_vx_mm_s, -2000, 2500) then return false end
    if not is_int_in(r.batt_soc_pct, 0, 100) then return false end
    if not is_int_in(r.temp_max_mc, -10000, 95000) then return false end
    return true
end
function M.booster_diag_telemetry_encode(r)
    if not M.booster_diag_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464992772)
    push_i32_le(out, r.loco_mode_code)
    push_i32_le(out, r.imu_pitch_mrad)
    push_i32_le(out, r.body_vx_mm_s)
    push_i32_le(out, r.batt_soc_pct)
    push_i32_le(out, r.temp_max_mc)
    return out
end
function M.booster_diag_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464992772 then return nil end
    local r = { loco_mode_code = read_i32_le(b, 5), imu_pitch_mrad = read_i32_le(b, 9), body_vx_mm_s = read_i32_le(b, 13), batt_soc_pct = read_i32_le(b, 17), temp_max_mc = read_i32_le(b, 21) }
    if M.booster_diag_telemetry_validate(r) then return r end
    return nil
end
M.BoosterDiagTelemetry = { sample = M.booster_diag_telemetry_sample, validate = M.booster_diag_telemetry_validate, encode = M.booster_diag_telemetry_encode, decode = M.booster_diag_telemetry_decode }
function M.new_booster_loco_mode_client(client)
    local s = { client = client, next_seq = 1 }
    function s:change_locomotion_mode(cmd)
        local wire = M.booster_loco_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.BoosterLocoModeClient = M.new_booster_loco_mode_client
function M.new_booster_low_motor_client(client)
    local s = { client = client, next_seq = 1 }
    function s:publish_low_level_motor_cmd(cmd)
        local wire = M.booster_low_motor_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.BoosterLowMotorClient = M.new_booster_low_motor_client
function M.new_booster_head_hand_aux_client(client)
    local s = { client = client, next_seq = 1 }
    function s:rotate_head_and_control_hand(cmd)
        local wire = M.booster_head_hand_aux_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.BoosterHeadHandAuxClient = M.new_booster_head_hand_aux_client
function M.new_booster_diag_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_imu_and_motor_diag(cmd)
        local wire = M.booster_diag_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.BoosterDiagTelemetryClient = M.new_booster_diag_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 30
M.MUJOCO_NV = 29
M.MUJOCO_NU = 23
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',B1LocoClient::Init,B1LocoClient::ChangeMode,B1LocoClient::Move,B1LocoClient::RotateHead,B1LocoClient::GetMode,B1LocoClient::ControlDexterousHand,B1LocoClient::WaveHand,B1LocoClient::Handshake,B1LocoClient::SwitchHandEndEffectorControlMode,B1LocoClient::SendApiRequest,B1LowClient::Init,B1LowClient::PublishLowCmd,B1LowClient::SubscribeLowState,B1LowClient::SubscribeImu,B1LowClient::SubscribeOdometer,B1AudioClient::SubscribeSubtitle,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',booster_interface,booster_robotics_sdk,',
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
