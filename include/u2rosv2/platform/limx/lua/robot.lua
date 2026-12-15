-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for limx.
local obs = require("uwrosv2/platform/limx/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.limx.v1"
M.DEFAULT_VERSION = 65536
M.DEFAULT_PROFILE_ID = 1313700722
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 2
M.WIRE_TYPE_COUNT = 1
M.OFFICIAL_RECORD_COUNT = 18
M.OFFICIAL_CONSTANT_COUNT = 13
M.ROUTE_COUNT = 6
M.ROUTE_SAMPLE_COUNT = 6
M.FEEDBACK_ROUTE_COUNT = 2
M.COMMAND_ROUTE_COUNT = 4
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "limx.version", "limx.profile", "limx.wire.decode", "limx.wire.encode",
    "limx.feedback.submit", "limx.feedback.take", "limx.command.submit", "limx.command.result"
}
M.PROFILES = {
    PROFILE_LIMXSDK_ROS2_1_0_0 = 3293243281,
    PROFILE_LIMXSDK_1_0_0 = 1313700722,
}
M.WIRE_TYPES = {
    WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT = 1,
}
M.OFFICIAL_CONSTANTS = {
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO = 0,
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND = 1,
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK = 2,
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING = 3,
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK = 0,
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN = 1,
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR = 2,
    CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF = 6,
    CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION = 4,
    CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL = 3,
    CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF = 31,
    CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF = 8,
    CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ = 500,
}
M.OFFICIAL_RECORDS = {
    "limxsdk::msg::perception_msgs::HeightEstimateResult", "limxsdk::msg::RobotCmd", "limxsdk::msg::RobotState", "limxsdk::msg::ImuData",
    "limxsdk::msg::SensorJoy", "limxsdk::msg::DiagnosticValue", "limxsdk::msg::TwistCmd", "limxsdk::msg::WheelState",
    "limxsdk::msg::MotorControlParam", "limxsdk::msg::SafetyLimit", "limxsdk::msg::CalibrationRequest", "limxsdk::msg::CalibrationResponse",
    "limxsdk::srv::SetModeRequest", "limxsdk::srv::SetModeResponse", "limxsdk::srv::CalibrateImuRequest", "limxsdk::srv::CalibrateImuResponse",
    "limxsdk::msg::FootContactState", "limxsdk::msg::PowerMetrics"
}
M.ROUTES = {
    "/limx/read", "/limx/read", "/limx/call", "/limx/publish",
    "/limx/publish", "/limx/call"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/limx/read"] = 'feedback',
    ["/limx/call"] = 'command',
    ["/limx/publish"] = 'command',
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
M.SAMPLE_FRAME = { 12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 228, 63, 5, 0, 0, 0, 102, 114, 97, 109, 101 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "estimate_height", num = 4, idx = 0, off = 22, w = 8, big = false, sample = { 0, 0, 0, 0, 0, 0, 228, 63 } },
    { name = "header_seq", num = 0, idx = 0, off = 1, w = 4, big = false, sample = { 12, 2, 0, 0 } },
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
        local b = obs.project_bytes(data, #data, 0, f.num, f.idx, loc)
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
        if self.transport then return self.transport("limx.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("limx.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("limx.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("limx.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("limx.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("limx.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("limx.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("limx.command.result", self.capability, self.memory_index, req) end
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
    LIMX_MODE_IDLE = 0,
    LIMX_MODE_STAND = 1,
    LIMX_MODE_WALK = 2,
    LIMX_MODE_DAMPING = 3,
    LIMX_MOTOR_KP_ACTIVE = 1,
    LIMX_PERCEPT_FLAT = 0,
    LIMX_PERCEPT_STAIRS = 1,
    LIMX_IMU_CALIB_OK = 1,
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
function M.limx_locomotion_mode_cmd_sample()
    return { loco_mode_code = 2, percept_mode_code = 1, motor_enable_bit = 1, stand_height_mm = 620, watchdog_ms = 50 }
end
function M.limx_locomotion_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.loco_mode_code, 0, 5) then return false end
    if not is_int_in(r.percept_mode_code, 0, 3) then return false end
    if not is_int_in(r.motor_enable_bit, 0, 1) then return false end
    if not is_int_in(r.stand_height_mm, 350, 850) then return false end
    if not is_int_in(r.watchdog_ms, 5, 2000) then return false end
    return true
end
function M.limx_locomotion_mode_cmd_encode(r)
    if not M.limx_locomotion_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996609)
    push_i32_le(out, r.loco_mode_code)
    push_i32_le(out, r.percept_mode_code)
    push_i32_le(out, r.motor_enable_bit)
    push_i32_le(out, r.stand_height_mm)
    push_i32_le(out, r.watchdog_ms)
    return out
end
function M.limx_locomotion_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996609 then return nil end
    local r = { loco_mode_code = read_i32_le(b, 5), percept_mode_code = read_i32_le(b, 9), motor_enable_bit = read_i32_le(b, 13), stand_height_mm = read_i32_le(b, 17), watchdog_ms = read_i32_le(b, 21) }
    if M.limx_locomotion_mode_cmd_validate(r) then return r end
    return nil
end
M.LimxLocomotionModeCmd = { sample = M.limx_locomotion_mode_cmd_sample, validate = M.limx_locomotion_mode_cmd_validate, encode = M.limx_locomotion_mode_cmd_encode, decode = M.limx_locomotion_mode_cmd_decode }
function M.limx_point_foot_motor_cmd_sample()
    return { leg_slot_idx = 0, motor_idx = 2, q_des_mrad = -450, dq_des_mrad_s = 800, tau_ff_mnm = 9500 }
end
function M.limx_point_foot_motor_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.leg_slot_idx, 0, 1) then return false end
    if not is_int_in(r.motor_idx, 0, 11) then return false end
    if not is_int_in(r.q_des_mrad, -3142, 3142) then return false end
    if not is_int_in(r.dq_des_mrad_s, -12000, 12000) then return false end
    if not is_int_in(r.tau_ff_mnm, -80000, 80000) then return false end
    return true
end
function M.limx_point_foot_motor_cmd_encode(r)
    if not M.limx_point_foot_motor_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996610)
    push_i32_le(out, r.leg_slot_idx)
    push_i32_le(out, r.motor_idx)
    push_i32_le(out, r.q_des_mrad)
    push_i32_le(out, r.dq_des_mrad_s)
    push_i32_le(out, r.tau_ff_mnm)
    return out
end
function M.limx_point_foot_motor_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996610 then return nil end
    local r = { leg_slot_idx = read_i32_le(b, 5), motor_idx = read_i32_le(b, 9), q_des_mrad = read_i32_le(b, 13), dq_des_mrad_s = read_i32_le(b, 17), tau_ff_mnm = read_i32_le(b, 21) }
    if M.limx_point_foot_motor_cmd_validate(r) then return r end
    return nil
end
M.LimxPointFootMotorCmd = { sample = M.limx_point_foot_motor_cmd_sample, validate = M.limx_point_foot_motor_cmd_validate, encode = M.limx_point_foot_motor_cmd_encode, decode = M.limx_point_foot_motor_cmd_decode }
function M.limx_sensor_calib_cmd_sample()
    return { calib_action_code = 1, height_grid_hz = 30, imu_rate_hz = 500, frame_width_cells = 64, diag_verbose_bit = 1 }
end
function M.limx_sensor_calib_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.calib_action_code, 0, 3) then return false end
    if not is_int_in(r.height_grid_hz, 5, 100) then return false end
    if not is_int_in(r.imu_rate_hz, 100, 1000) then return false end
    if not is_int_in(r.frame_width_cells, 8, 256) then return false end
    if not is_int_in(r.diag_verbose_bit, 0, 1) then return false end
    return true
end
function M.limx_sensor_calib_cmd_encode(r)
    if not M.limx_sensor_calib_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996611)
    push_i32_le(out, r.calib_action_code)
    push_i32_le(out, r.height_grid_hz)
    push_i32_le(out, r.imu_rate_hz)
    push_i32_le(out, r.frame_width_cells)
    push_i32_le(out, r.diag_verbose_bit)
    return out
end
function M.limx_sensor_calib_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996611 then return nil end
    local r = { calib_action_code = read_i32_le(b, 5), height_grid_hz = read_i32_le(b, 9), imu_rate_hz = read_i32_le(b, 13), frame_width_cells = read_i32_le(b, 17), diag_verbose_bit = read_i32_le(b, 21) }
    if M.limx_sensor_calib_cmd_validate(r) then return r end
    return nil
end
M.LimxSensorCalibCmd = { sample = M.limx_sensor_calib_cmd_sample, validate = M.limx_sensor_calib_cmd_validate, encode = M.limx_sensor_calib_cmd_encode, decode = M.limx_sensor_calib_cmd_decode }
function M.limx_diagnostic_telemetry_sample()
    return { loco_mode_code = 2, est_height_mm = 615, imu_pitch_mrad = 10, batt_voltage_mv = 50400, diag_fault_mask = 0 }
end
function M.limx_diagnostic_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.loco_mode_code, 0, 5) then return false end
    if not is_int_in(r.est_height_mm, 0, 1200) then return false end
    if not is_int_in(r.imu_pitch_mrad, -1570, 1570) then return false end
    if not is_int_in(r.batt_voltage_mv, 36000, 58800) then return false end
    if not is_int_in(r.diag_fault_mask, 0, 255) then return false end
    return true
end
function M.limx_diagnostic_telemetry_encode(r)
    if not M.limx_diagnostic_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996612)
    push_i32_le(out, r.loco_mode_code)
    push_i32_le(out, r.est_height_mm)
    push_i32_le(out, r.imu_pitch_mrad)
    push_i32_le(out, r.batt_voltage_mv)
    push_i32_le(out, r.diag_fault_mask)
    return out
end
function M.limx_diagnostic_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996612 then return nil end
    local r = { loco_mode_code = read_i32_le(b, 5), est_height_mm = read_i32_le(b, 9), imu_pitch_mrad = read_i32_le(b, 13), batt_voltage_mv = read_i32_le(b, 17), diag_fault_mask = read_i32_le(b, 21) }
    if M.limx_diagnostic_telemetry_validate(r) then return r end
    return nil
end
M.LimxDiagnosticTelemetry = { sample = M.limx_diagnostic_telemetry_sample, validate = M.limx_diagnostic_telemetry_validate, encode = M.limx_diagnostic_telemetry_encode, decode = M.limx_diagnostic_telemetry_decode }
function M.new_limx_stand_lifecycle_client(client)
    local s = { client = client, next_seq = 1 }
    function s:switch_locomotion_mode(cmd)
        local wire = M.limx_locomotion_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.LimxStandLifecycleClient = M.new_limx_stand_lifecycle_client
function M.new_limx_low_level_motor_client(client)
    local s = { client = client, next_seq = 1 }
    function s:publish_robot_cmd(cmd)
        local wire = M.limx_point_foot_motor_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.LimxLowLevelMotorClient = M.new_limx_low_level_motor_client
function M.new_limx_imu_calibration_client(client)
    local s = { client = client, next_seq = 1 }
    function s:trigger_perception_and_calib(cmd)
        local wire = M.limx_sensor_calib_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.LimxImuCalibrationClient = M.new_limx_imu_calibration_client
function M.new_limx_diagnostic_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_height_and_diag(cmd)
        local wire = M.limx_diagnostic_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.LimxDiagnosticTelemetryClient = M.new_limx_diagnostic_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 13
M.MUJOCO_NV = 12
M.MUJOCO_NU = 6
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',PointFoot::getInstance,PointFoot::init,PointFoot::subscribeRobotState,PointFoot::publishRobotCmd,PointFoot::subscribeImuData,PointFoot::subscribeSensorJoy,PointFoot::subscribeDiagnosticValue,PointFoot::getMotorNumber,WheeledBiped::init,WheeledBiped::publishRobotCmd,WheeledBiped::subscribeRobotState,Humanoid::init,Humanoid::publishRobotCmd,Humanoid::subscribeRobotState,HeightEstimate::Subscribe,SafetyGuard::CheckLimits,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',limxsdk,limxsdk::msg::perception_msgs,',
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
