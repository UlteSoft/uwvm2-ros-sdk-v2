-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for trossen.
local obs = require("uwrosv2/platform/trossen/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.trossen.v1"
M.DEFAULT_VERSION = 65536
M.DEFAULT_PROFILE_ID = 2513120984
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 2
M.WIRE_TYPE_COUNT = 1
M.OFFICIAL_RECORD_COUNT = 19
M.OFFICIAL_CONSTANT_COUNT = 13
M.ROUTE_COUNT = 6
M.ROUTE_SAMPLE_COUNT = 6
M.FEEDBACK_ROUTE_COUNT = 2
M.COMMAND_ROUTE_COUNT = 4
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "trossen.version", "trossen.profile", "trossen.wire.decode", "trossen.wire.encode",
    "trossen.feedback.submit", "trossen.feedback.take", "trossen.command.submit", "trossen.command.result"
}
M.PROFILES = {
    PROFILE_INTERBOTIX_ROS2_2_0_0 = 3548952230,
    PROFILE_INTERBOTIX_1_0_0 = 2513120984,
}
M.WIRE_TYPES = {
    WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS = 1,
}
M.OFFICIAL_CONSTANTS = {
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION = 0,
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION = 1,
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY = 2,
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM = 3,
    CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP = 0,
    CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE = 1,
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C = 80,
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM = 250,
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT = 4,
    CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS = 5,
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C = 70,
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM = 150,
    CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM = 350,
}
M.OFFICIAL_RECORDS = {
    "interbotix_xs_msgs/JointTemps", "interbotix_xs_msgs/msg/JointTemps", "interbotix_xs_msgs/msg/JointGroupCommand", "interbotix_xs_msgs/msg/JointSingleCommand",
    "interbotix_xs_msgs/msg/JointTrajectoryCommand", "interbotix_xs_msgs/msg/ArmJoy", "interbotix_xs_msgs/srv/OperatingModes_Request", "interbotix_xs_msgs/srv/OperatingModes_Response",
    "interbotix_xs_msgs/srv/TorqueEnable_Request", "interbotix_xs_msgs/srv/TorqueEnable_Response", "interbotix_xs_msgs/srv/RegisterValues_Request", "interbotix_xs_msgs/srv/RegisterValues_Response",
    "interbotix_xs_msgs/srv/RobotInfo_Request", "interbotix_xs_msgs/srv/RobotInfo_Response", "interbotix_xs_msgs/msg/TurretJoy", "interbotix_xs_msgs/msg/LocobotJoy",
    "interbotix_xs_msgs/msg/HexJoy", "interbotix_xs_msgs/srv/Reboot_Request", "interbotix_xs_msgs/srv/Reboot_Response"
}
M.ROUTES = {
    "/trossen/read", "/trossen/read", "/trossen/publish", "/trossen/call",
    "/trossen/call", "/trossen/publish"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/trossen/read"] = 'feedback',
    ["/trossen/publish"] = 'command',
    ["/trossen/call"] = 'command',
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
M.SAMPLE_FRAME = { 2, 0, 0, 0, 6, 0, 0, 0, 106, 111, 105, 110, 116, 48, 6, 0, 0, 0, 106, 111, 105, 110, 116, 49, 2, 0, 0, 0, 0, 0, 0, 0, 41, 0, 0, 0 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "temps", num = 1, idx = 1, off = 33, w = 4, big = false, sample = { 41, 0, 0, 0 } },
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
        if self.transport then return self.transport("trossen.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("trossen.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("trossen.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("trossen.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("trossen.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("trossen.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("trossen.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("trossen.command.result", self.capability, self.memory_index, req) end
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
M.DOMAIN_CONTROL_HZ = 200
M.DOMAIN_ENUMS = {
    INTERBOTIX_OP_POSITION = 0,
    INTERBOTIX_OP_EXT_POSITION = 1,
    INTERBOTIX_OP_VELOCITY = 2,
    INTERBOTIX_OP_PWM = 3,
    INTERBOTIX_TORQUE_ON = 1,
    INTERBOTIX_TORQUE_OFF = 0,
    INTERBOTIX_GRIPPER_RELEASE = 0,
    INTERBOTIX_GRIPPER_GRASP = 1,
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
function M.interbotix_operating_mode_cmd_sample()
    return { cmd_target_type = 0, operating_mode = 0, torque_enable_bit = 1, profile_vel_ms = 1200, profile_acc_ms = 300 }
end
function M.interbotix_operating_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.cmd_target_type, 0, 2) then return false end
    if not is_int_in(r.operating_mode, 0, 5) then return false end
    if not is_int_in(r.torque_enable_bit, 0, 1) then return false end
    if not is_int_in(r.profile_vel_ms, 0, 10000) then return false end
    if not is_int_in(r.profile_acc_ms, 0, 5000) then return false end
    return true
end
function M.interbotix_operating_mode_cmd_encode(r)
    if not M.interbotix_operating_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464999425)
    push_i32_le(out, r.cmd_target_type)
    push_i32_le(out, r.operating_mode)
    push_i32_le(out, r.torque_enable_bit)
    push_i32_le(out, r.profile_vel_ms)
    push_i32_le(out, r.profile_acc_ms)
    return out
end
function M.interbotix_operating_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464999425 then return nil end
    local r = { cmd_target_type = read_i32_le(b, 5), operating_mode = read_i32_le(b, 9), torque_enable_bit = read_i32_le(b, 13), profile_vel_ms = read_i32_le(b, 17), profile_acc_ms = read_i32_le(b, 21) }
    if M.interbotix_operating_mode_cmd_validate(r) then return r end
    return nil
end
M.InterbotixOperatingModeCmd = { sample = M.interbotix_operating_mode_cmd_sample, validate = M.interbotix_operating_mode_cmd_validate, encode = M.interbotix_operating_mode_cmd_encode, decode = M.interbotix_operating_mode_cmd_decode }
function M.interbotix_joint_group_cmd_sample()
    return { group_idx = 0, joint_idx = 1, angle_mrad = 520, moving_time_ms = 1500, accel_time_ms = 300 }
end
function M.interbotix_joint_group_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.group_idx, 0, 4) then return false end
    if not is_int_in(r.joint_idx, 0, 5) then return false end
    if not is_int_in(r.angle_mrad, -3142, 3142) then return false end
    if not is_int_in(r.moving_time_ms, 10, 30000) then return false end
    if not is_int_in(r.accel_time_ms, 0, 10000) then return false end
    return true
end
function M.interbotix_joint_group_cmd_encode(r)
    if not M.interbotix_joint_group_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464999426)
    push_i32_le(out, r.group_idx)
    push_i32_le(out, r.joint_idx)
    push_i32_le(out, r.angle_mrad)
    push_i32_le(out, r.moving_time_ms)
    push_i32_le(out, r.accel_time_ms)
    return out
end
function M.interbotix_joint_group_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464999426 then return nil end
    local r = { group_idx = read_i32_le(b, 5), joint_idx = read_i32_le(b, 9), angle_mrad = read_i32_le(b, 13), moving_time_ms = read_i32_le(b, 17), accel_time_ms = read_i32_le(b, 21) }
    if M.interbotix_joint_group_cmd_validate(r) then return r end
    return nil
end
M.InterbotixJointGroupCmd = { sample = M.interbotix_joint_group_cmd_sample, validate = M.interbotix_joint_group_cmd_validate, encode = M.interbotix_joint_group_cmd_encode, decode = M.interbotix_joint_group_cmd_decode }
function M.interbotix_gripper_pwm_cmd_sample()
    return { gripper_mode_code = 1, pwm_cmd_ticks = 250, delay_ms = 400, pressure_permille = 550, sleep_pose_bit = 0 }
end
function M.interbotix_gripper_pwm_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.gripper_mode_code, 0, 2) then return false end
    if not is_int_in(r.pwm_cmd_ticks, -500, 500) then return false end
    if not is_int_in(r.delay_ms, 0, 5000) then return false end
    if not is_int_in(r.pressure_permille, 100, 1000) then return false end
    if not is_int_in(r.sleep_pose_bit, 0, 1) then return false end
    return true
end
function M.interbotix_gripper_pwm_cmd_encode(r)
    if not M.interbotix_gripper_pwm_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464999427)
    push_i32_le(out, r.gripper_mode_code)
    push_i32_le(out, r.pwm_cmd_ticks)
    push_i32_le(out, r.delay_ms)
    push_i32_le(out, r.pressure_permille)
    push_i32_le(out, r.sleep_pose_bit)
    return out
end
function M.interbotix_gripper_pwm_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464999427 then return nil end
    local r = { gripper_mode_code = read_i32_le(b, 5), pwm_cmd_ticks = read_i32_le(b, 9), delay_ms = read_i32_le(b, 13), pressure_permille = read_i32_le(b, 17), sleep_pose_bit = read_i32_le(b, 21) }
    if M.interbotix_gripper_pwm_cmd_validate(r) then return r end
    return nil
end
M.InterbotixGripperPwmCmd = { sample = M.interbotix_gripper_pwm_cmd_sample, validate = M.interbotix_gripper_pwm_cmd_validate, encode = M.interbotix_gripper_pwm_cmd_encode, decode = M.interbotix_gripper_pwm_cmd_decode }
function M.interbotix_arm_telemetry_sample()
    return { joint_count = 6, waist_temp_c = 41, shoulder_temp_c = 43, meas_q_mrad = 518, torque_enabled_bit = 1 }
end
function M.interbotix_arm_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.joint_count, 1, 8) then return false end
    if not is_int_in(r.waist_temp_c, 0, 85) then return false end
    if not is_int_in(r.shoulder_temp_c, 0, 85) then return false end
    if not is_int_in(r.meas_q_mrad, -3142, 3142) then return false end
    if not is_int_in(r.torque_enabled_bit, 0, 1) then return false end
    return true
end
function M.interbotix_arm_telemetry_encode(r)
    if not M.interbotix_arm_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464999428)
    push_i32_le(out, r.joint_count)
    push_i32_le(out, r.waist_temp_c)
    push_i32_le(out, r.shoulder_temp_c)
    push_i32_le(out, r.meas_q_mrad)
    push_i32_le(out, r.torque_enabled_bit)
    return out
end
function M.interbotix_arm_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464999428 then return nil end
    local r = { joint_count = read_i32_le(b, 5), waist_temp_c = read_i32_le(b, 9), shoulder_temp_c = read_i32_le(b, 13), meas_q_mrad = read_i32_le(b, 17), torque_enabled_bit = read_i32_le(b, 21) }
    if M.interbotix_arm_telemetry_validate(r) then return r end
    return nil
end
M.InterbotixArmTelemetry = { sample = M.interbotix_arm_telemetry_sample, validate = M.interbotix_arm_telemetry_validate, encode = M.interbotix_arm_telemetry_encode, decode = M.interbotix_arm_telemetry_decode }
function M.new_interbotix_mode_config_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_operating_mode_and_torque(cmd)
        local wire = M.interbotix_operating_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.InterbotixModeConfigClient = M.new_interbotix_mode_config_client
function M.new_interbotix_joint_group_client(client)
    local s = { client = client, next_seq = 1 }
    function s:publish_joint_group_command(cmd)
        local wire = M.interbotix_joint_group_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.InterbotixJointGroupClient = M.new_interbotix_joint_group_client
function M.new_interbotix_gripper_pwm_client(client)
    local s = { client = client, next_seq = 1 }
    function s:actuate_gripper_pwm(cmd)
        local wire = M.interbotix_gripper_pwm_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.InterbotixGripperPwmClient = M.new_interbotix_gripper_pwm_client
function M.new_interbotix_arm_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:read_joint_temps_and_loads(cmd)
        local wire = M.interbotix_arm_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.InterbotixArmTelemetryClient = M.new_interbotix_arm_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 8
M.MUJOCO_NV = 8
M.MUJOCO_NU = 7
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',InterbotixManipulatorXS::start_robot,InterbotixArmXSInterface::set_ee_pose_components,InterbotixArmXSInterface::set_joint_positions,InterbotixArmXSInterface::go_to_home_pose,InterbotixArmXSInterface::go_to_sleep_pose,InterbotixGripperXSInterface::grasp,InterbotixGripperXSInterface::release,InterbotixRobotXSCore::robot_set_operating_modes,InterbotixRobotXSCore::robot_torque_enable,InterbotixRobotXSCore::robot_set_motor_registers,InterbotixRobotXSCore::robot_get_motor_registers,InterbotixRobotXSCore::robot_write_commands,InterbotixManipulatorXS::stop_robot,InterbotixArmXSInterface::set_joint_velocities,InterbotixRobotXSCore::robot_reboot_motors,InterbotixGripperXSInterface::set_pressure,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',interbotix_xs_msgs,interbotix_xs_modules,',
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
