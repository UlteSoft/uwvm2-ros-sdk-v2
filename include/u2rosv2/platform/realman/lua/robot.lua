-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for realman.
local obs = require("uwrosv2/platform/realman/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.realman.v1"
M.DEFAULT_VERSION = 131584
M.DEFAULT_PROFILE_ID = 1788676199
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 1
M.WIRE_TYPE_COUNT = 1
M.OFFICIAL_RECORD_COUNT = 18
M.OFFICIAL_CONSTANT_COUNT = 13
M.ROUTE_COUNT = 3
M.ROUTE_SAMPLE_COUNT = 3
M.FEEDBACK_ROUTE_COUNT = 1
M.COMMAND_ROUTE_COUNT = 2
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "realman.version", "realman.profile", "realman.wire.decode", "realman.wire.encode",
    "realman.feedback.submit", "realman.feedback.take", "realman.command.submit", "realman.command.result"
}
M.PROFILES = {
    PROFILE_RM_ROS2_2_2_0 = 1788676199,
}
M.WIRE_TYPES = {
    WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE = 1,
}
M.OFFICIAL_CONSTANTS = {
    CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65 = 6,
    CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75 = 7,
    CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT = 100,
    CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE = 350,
    CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN = 1,
    CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP = 2,
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2 = 2,
    CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT = 1,
    CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT = 20,
    CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED = 500,
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5 = 5,
    CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10 = 10,
    CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP = 0,
}
M.OFFICIAL_RECORDS = {
    "rm_ros_interfaces/Jointerrorcode", "rm_ros_interfaces/msg/Jointerrorcode", "rm_ros_interfaces/msg/Movej", "rm_ros_interfaces/msg/Movel",
    "rm_ros_interfaces/msg/Movec", "rm_ros_interfaces/msg/Jointpos", "rm_ros_interfaces/msg/Gripperpick", "rm_ros_interfaces/msg/Gripperset",
    "rm_ros_interfaces/msg/Handposture", "rm_ros_interfaces/msg/Sixforce", "rm_ros_interfaces/msg/Armcurrentstate", "rm_ros_interfaces/msg/Setrealtimepush",
    "rm_ros_interfaces/msg/Stop", "rm_ros_interfaces/msg/Jointspeed", "rm_ros_interfaces/msg/Cartepos", "rm_ros_interfaces/msg/Liftstate",
    "rm_ros_interfaces/srv/Getarmstate_Request", "rm_ros_interfaces/srv/Getarmstate_Response"
}
M.ROUTES = {
    "/realman/read", "/realman/call", "/realman/publish"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/realman/read"] = 'feedback',
    ["/realman/call"] = 'command',
    ["/realman/publish"] = 'command',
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
M.SAMPLE_FRAME = { 0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 2, 1, 2 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "joint_error", num = 0, idx = 1, off = 11, w = 2, big = false, sample = { 2, 1 } },
    { name = "dof", num = 1, idx = 0, off = 13, w = 1, big = false, sample = { 2 } },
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
        if self.transport then return self.transport("realman.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("realman.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("realman.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("realman.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("realman.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("realman.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("realman.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("realman.command.result", self.capability, self.memory_index, req) end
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

M.DOMAIN_DOF = 7
M.DOMAIN_CONTROL_HZ = 500
M.DOMAIN_ENUMS = {
    REALMAN_ARM_DISABLED = 0,
    REALMAN_ARM_ENABLED = 1,
    REALMAN_MOVE_JOINT = 1,
    REALMAN_MOVE_CANFD = 2,
    REALMAN_GRIPPER_RELEASE = 0,
    REALMAN_GRIPPER_PICK = 1,
    REALMAN_COLLISION_STAGE_2 = 2,
    REALMAN_ERR_NONE = 0,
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
function M.realman_arm_enable_cmd_sample()
    return { arm_enable_bit = 1, clear_err_bit = 1, collision_stage = 3, work_frame_idx = 0, tool_frame_idx = 1 }
end
function M.realman_arm_enable_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.arm_enable_bit, 0, 1) then return false end
    if not is_int_in(r.clear_err_bit, 0, 1) then return false end
    if not is_int_in(r.collision_stage, 0, 8) then return false end
    if not is_int_in(r.work_frame_idx, 0, 10) then return false end
    if not is_int_in(r.tool_frame_idx, 0, 10) then return false end
    return true
end
function M.realman_arm_enable_cmd_encode(r)
    if not M.realman_arm_enable_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464998145)
    push_i32_le(out, r.arm_enable_bit)
    push_i32_le(out, r.clear_err_bit)
    push_i32_le(out, r.collision_stage)
    push_i32_le(out, r.work_frame_idx)
    push_i32_le(out, r.tool_frame_idx)
    return out
end
function M.realman_arm_enable_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464998145 then return nil end
    local r = { arm_enable_bit = read_i32_le(b, 5), clear_err_bit = read_i32_le(b, 9), collision_stage = read_i32_le(b, 13), work_frame_idx = read_i32_le(b, 17), tool_frame_idx = read_i32_le(b, 21) }
    if M.realman_arm_enable_cmd_validate(r) then return r end
    return nil
end
M.RealmanArmEnableCmd = { sample = M.realman_arm_enable_cmd_sample, validate = M.realman_arm_enable_cmd_validate, encode = M.realman_arm_enable_cmd_encode, decode = M.realman_arm_enable_cmd_decode }
function M.realman_move_j_servo_cmd_sample()
    return { cmd_kind_code = 2, joint_idx = 2, angle_mdeg = 45000, speed_pct = 40, follow_flag_bit = 1 }
end
function M.realman_move_j_servo_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.cmd_kind_code, 1, 3) then return false end
    if not is_int_in(r.joint_idx, 0, 6) then return false end
    if not is_int_in(r.angle_mdeg, -360000, 360000) then return false end
    if not is_int_in(r.speed_pct, 1, 100) then return false end
    if not is_int_in(r.follow_flag_bit, 0, 1) then return false end
    return true
end
function M.realman_move_j_servo_cmd_encode(r)
    if not M.realman_move_j_servo_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464998146)
    push_i32_le(out, r.cmd_kind_code)
    push_i32_le(out, r.joint_idx)
    push_i32_le(out, r.angle_mdeg)
    push_i32_le(out, r.speed_pct)
    push_i32_le(out, r.follow_flag_bit)
    return out
end
function M.realman_move_j_servo_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464998146 then return nil end
    local r = { cmd_kind_code = read_i32_le(b, 5), joint_idx = read_i32_le(b, 9), angle_mdeg = read_i32_le(b, 13), speed_pct = read_i32_le(b, 17), follow_flag_bit = read_i32_le(b, 21) }
    if M.realman_move_j_servo_cmd_validate(r) then return r end
    return nil
end
M.RealmanMoveJServoCmd = { sample = M.realman_move_j_servo_cmd_sample, validate = M.realman_move_j_servo_cmd_validate, encode = M.realman_move_j_servo_cmd_encode, decode = M.realman_move_j_servo_cmd_decode }
function M.realman_force_gripper_cmd_sample()
    return { effector_op_code = 1, gripper_speed_u16 = 500, gripper_force_u16 = 350, force_zero_bit = 1, hand_posture_idx = 2 }
end
function M.realman_force_gripper_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.effector_op_code, 0, 3) then return false end
    if not is_int_in(r.gripper_speed_u16, 1, 1000) then return false end
    if not is_int_in(r.gripper_force_u16, 50, 1000) then return false end
    if not is_int_in(r.force_zero_bit, 0, 1) then return false end
    if not is_int_in(r.hand_posture_idx, 0, 40) then return false end
    return true
end
function M.realman_force_gripper_cmd_encode(r)
    if not M.realman_force_gripper_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464998147)
    push_i32_le(out, r.effector_op_code)
    push_i32_le(out, r.gripper_speed_u16)
    push_i32_le(out, r.gripper_force_u16)
    push_i32_le(out, r.force_zero_bit)
    push_i32_le(out, r.hand_posture_idx)
    return out
end
function M.realman_force_gripper_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464998147 then return nil end
    local r = { effector_op_code = read_i32_le(b, 5), gripper_speed_u16 = read_i32_le(b, 9), gripper_force_u16 = read_i32_le(b, 13), force_zero_bit = read_i32_le(b, 17), hand_posture_idx = read_i32_le(b, 21) }
    if M.realman_force_gripper_cmd_validate(r) then return r end
    return nil
end
M.RealmanForceGripperCmd = { sample = M.realman_force_gripper_cmd_sample, validate = M.realman_force_gripper_cmd_validate, encode = M.realman_force_gripper_cmd_encode, decode = M.realman_force_gripper_cmd_decode }
function M.realman_arm_telemetry_sample()
    return { arm_err_code = 0, joint_err_mask = 0, meas_angle_mdeg = 44990, joint_current_ma = 1600, force_fz_mn = 2400 }
end
function M.realman_arm_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.arm_err_code, 0, 65535) then return false end
    if not is_int_in(r.joint_err_mask, 0, 255) then return false end
    if not is_int_in(r.meas_angle_mdeg, -360000, 360000) then return false end
    if not is_int_in(r.joint_current_ma, -20000, 20000) then return false end
    if not is_int_in(r.force_fz_mn, -200000, 200000) then return false end
    return true
end
function M.realman_arm_telemetry_encode(r)
    if not M.realman_arm_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464998148)
    push_i32_le(out, r.arm_err_code)
    push_i32_le(out, r.joint_err_mask)
    push_i32_le(out, r.meas_angle_mdeg)
    push_i32_le(out, r.joint_current_ma)
    push_i32_le(out, r.force_fz_mn)
    return out
end
function M.realman_arm_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464998148 then return nil end
    local r = { arm_err_code = read_i32_le(b, 5), joint_err_mask = read_i32_le(b, 9), meas_angle_mdeg = read_i32_le(b, 13), joint_current_ma = read_i32_le(b, 17), force_fz_mn = read_i32_le(b, 21) }
    if M.realman_arm_telemetry_validate(r) then return r end
    return nil
end
M.RealmanArmTelemetry = { sample = M.realman_arm_telemetry_sample, validate = M.realman_arm_telemetry_validate, encode = M.realman_arm_telemetry_encode, decode = M.realman_arm_telemetry_decode }
function M.new_realman_arm_state_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_arm_power_and_collision(cmd)
        local wire = M.realman_arm_enable_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.RealmanArmStateClient = M.new_realman_arm_state_client
function M.new_realman_canfd_move_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_movej_canfd(cmd)
        local wire = M.realman_move_j_servo_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.RealmanCanfdMoveClient = M.new_realman_canfd_move_client
function M.new_realman_force_gripper_client(client)
    local s = { client = client, next_seq = 1 }
    function s:pick_gripper_and_zero_force(cmd)
        local wire = M.realman_force_gripper_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.RealmanForceGripperClient = M.new_realman_force_gripper_client
function M.new_realman_realtime_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_joint_error_and_state(cmd)
        local wire = M.realman_arm_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.RealmanRealtimeTelemetryClient = M.new_realman_realtime_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 6
M.MUJOCO_NV = 6
M.MUJOCO_NU = 0
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',RM_Arm::rm_create_robot_arm,RM_Arm::rm_get_arm_software_info,RM_Arm::rm_movej,RM_Arm::rm_movel,RM_Arm::rm_movec,RM_Arm::rm_movej_canfd,RM_Arm::rm_movep_canfd,RM_Arm::rm_set_arm_stop,RM_Arm::rm_clear_system_err,RM_Arm::rm_set_gripper_pick,RM_Arm::rm_set_gripper_position,RM_Arm::rm_set_hand_posture,RM_Arm::rm_get_joint_err_flag,RM_Arm::rm_get_force_data,RM_Arm::rm_zero_force_data,RM_Arm::rm_set_collision_stage,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',rm_ros_interfaces,rm_driver,rm_control,',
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
