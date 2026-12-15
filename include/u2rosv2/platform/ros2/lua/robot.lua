-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for ros2.
local obs = require("uwrosv2/platform/ros2/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros2.v1"
M.DEFAULT_VERSION = 131072
M.DEFAULT_PROFILE_ID = 1436092777
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 4
M.WIRE_TYPE_COUNT = 6
M.OFFICIAL_RECORD_COUNT = 21
M.OFFICIAL_CONSTANT_COUNT = 13
M.ROUTE_COUNT = 17
M.ROUTE_SAMPLE_COUNT = 12
M.FEEDBACK_ROUTE_COUNT = 13
M.COMMAND_ROUTE_COUNT = 4
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "ros2.version", "ros2.profile", "ros2.wire.decode", "ros2.wire.encode",
    "ros2.feedback.submit", "ros2.feedback.take", "ros2.command.submit", "ros2.command.result"
}
M.PROFILES = {
    PROFILE_HUMBLE_2_0_0 = 3154917560,
    PROFILE_JAZZY_2_0_0 = 1436092777,
    PROFILE_KHI_ROS2_1_0_0 = 2383469745,
    PROFILE_MELFA_ROS2_1_0_0 = 1090713434,
}
M.WIRE_TYPES = {
    WIRE_TYPE_BUILTIN_INTERFACES_DURATION = 1,
    WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT = 391925530,
    WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO = 1673698667,
    WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE = 3875915072,
    WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE = 3450438218,
    WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE = 1865653082,
}
M.OFFICIAL_CONSTANTS = {
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3,
    CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2,
    CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6,
}
M.OFFICIAL_RECORDS = {
    "builtin_interfaces/Duration", "khi_msgs/msg/ActualCurrent", "khi_msgs/msg/ErrorInfo", "melfa_msgs/msg/ControlMode",
    "melfa_msgs/msg/ControllerType", "melfa_msgs/msg/GpioState", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time",
    "rcl_interfaces/msg/Parameter", "rcl_interfaces/msg/ParameterValue", "rcl_interfaces/srv/SetParameters_Request", "rcl_interfaces/srv/SetParameters_Response",
    "lifecycle_msgs/msg/State", "lifecycle_msgs/msg/Transition", "lifecycle_msgs/srv/ChangeState_Request", "lifecycle_msgs/srv/ChangeState_Response",
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/srv/CancelGoal_Request", "action_msgs/srv/CancelGoal_Response",
    "unique_identifier_msgs/msg/UUID"
}
M.ROUTES = {
    "/ros2/read", "/ros2/read", "/ros2/publish", "/ros2/publish",
    "/ros2/call", "/ros2/call", "/khi_controller0/khi_publisher/actual_current", "/khi_controller0/khi_publisher/error_info",
    "/gpio_controller/controller_type", "/gpio_controller/hand_io_state", "/gpio_controller/io_control_mode", "/gpio_controller/io_unit_state"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/ros2/read"] = 'feedback',
    ["/khi_controller0/khi_publisher/actual_current"] = 'feedback',
    ["/khi_controller0/khi_publisher/error_info"] = 'feedback',
    ["/gpio_controller/controller_type"] = 'feedback',
    ["/gpio_controller/hand_io_state"] = 'feedback',
    ["/gpio_controller/io_control_mode"] = 'feedback',
    ["/gpio_controller/io_unit_state"] = 'feedback',
    ["/ros2/publish"] = 'command',
    ["/ros2/call"] = 'command',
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
M.SAMPLE_FRAME = { 0, 1, 0, 0, 254, 255, 255, 255, 0, 163, 225, 17 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "sec", num = 0, idx = 0, off = 5, w = 4, big = false, sample = { 254, 255, 255, 255 } },
    { name = "nanosec", num = 1, idx = 0, off = 9, w = 4, big = false, sample = { 0, 163, 225, 17 } },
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
        if self.transport then return self.transport("ros2.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("ros2.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("ros2.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("ros2.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("ros2.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("ros2.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("ros2.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("ros2.command.result", self.capability, self.memory_index, req) end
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

M.DOMAIN_DOF = 8
M.DOMAIN_CONTROL_HZ = 500
M.DOMAIN_ENUMS = {
    ROS2_LC_UNCONFIGURED = 1,
    ROS2_LC_INACTIVE = 2,
    ROS2_LC_ACTIVE = 3,
    ROS2_LC_FINALIZED = 4,
    ROS2_QOS_SYSTEM_DEFAULT = 0,
    ROS2_QOS_SENSOR_DATA = 1,
    ROS2_QOS_RELIABLE = 1,
    ROS2_ACTION_EXECUTING = 2,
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
function M.ros2_lifecycle_transition_cmd_sample()
    return { transition_id = 3, target_state_id = 3, intra_process_bit = 1, executor_threads = 1, liveliness_ms = 500 }
end
function M.ros2_lifecycle_transition_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.transition_id, 1, 7) then return false end
    if not is_int_in(r.target_state_id, 1, 4) then return false end
    if not is_int_in(r.intra_process_bit, 0, 1) then return false end
    if not is_int_in(r.executor_threads, 1, 16) then return false end
    if not is_int_in(r.liveliness_ms, 10, 10000) then return false end
    return true
end
function M.ros2_lifecycle_transition_cmd_encode(r)
    if not M.ros2_lifecycle_transition_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464999169)
    push_i32_le(out, r.transition_id)
    push_i32_le(out, r.target_state_id)
    push_i32_le(out, r.intra_process_bit)
    push_i32_le(out, r.executor_threads)
    push_i32_le(out, r.liveliness_ms)
    return out
end
function M.ros2_lifecycle_transition_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464999169 then return nil end
    local r = { transition_id = read_i32_le(b, 5), target_state_id = read_i32_le(b, 9), intra_process_bit = read_i32_le(b, 13), executor_threads = read_i32_le(b, 17), liveliness_ms = read_i32_le(b, 21) }
    if M.ros2_lifecycle_transition_cmd_validate(r) then return r end
    return nil
end
M.Ros2LifecycleTransitionCmd = { sample = M.ros2_lifecycle_transition_cmd_sample, validate = M.ros2_lifecycle_transition_cmd_validate, encode = M.ros2_lifecycle_transition_cmd_encode, decode = M.ros2_lifecycle_transition_cmd_decode }
function M.ros2_qos_publish_cmd_sample()
    return { reliability_code = 1, durability_code = 1, history_depth = 10, deadline_ms = 20, duration_sec = 2 }
end
function M.ros2_qos_publish_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.reliability_code, 0, 2) then return false end
    if not is_int_in(r.durability_code, 0, 2) then return false end
    if not is_int_in(r.history_depth, 1, 1024) then return false end
    if not is_int_in(r.deadline_ms, 1, 10000) then return false end
    if not is_int_in(r.duration_sec, 0, 86400) then return false end
    return true
end
function M.ros2_qos_publish_cmd_encode(r)
    if not M.ros2_qos_publish_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464999170)
    push_i32_le(out, r.reliability_code)
    push_i32_le(out, r.durability_code)
    push_i32_le(out, r.history_depth)
    push_i32_le(out, r.deadline_ms)
    push_i32_le(out, r.duration_sec)
    return out
end
function M.ros2_qos_publish_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464999170 then return nil end
    local r = { reliability_code = read_i32_le(b, 5), durability_code = read_i32_le(b, 9), history_depth = read_i32_le(b, 13), deadline_ms = read_i32_le(b, 17), duration_sec = read_i32_le(b, 21) }
    if M.ros2_qos_publish_cmd_validate(r) then return r end
    return nil
end
M.Ros2QosPublishCmd = { sample = M.ros2_qos_publish_cmd_sample, validate = M.ros2_qos_publish_cmd_validate, encode = M.ros2_qos_publish_cmd_encode, decode = M.ros2_qos_publish_cmd_decode }
function M.ros2_action_goal_cmd_sample()
    return { goal_op_code = 1, uuid_tag_hi = 2048, feedback_rate_hz = 50, timeout_ms = 5000, cancel_all_bit = 0 }
end
function M.ros2_action_goal_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.goal_op_code, 1, 4) then return false end
    if not is_int_in(r.uuid_tag_hi, 1, 999999) then return false end
    if not is_int_in(r.feedback_rate_hz, 1, 500) then return false end
    if not is_int_in(r.timeout_ms, 10, 60000) then return false end
    if not is_int_in(r.cancel_all_bit, 0, 1) then return false end
    return true
end
function M.ros2_action_goal_cmd_encode(r)
    if not M.ros2_action_goal_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464999171)
    push_i32_le(out, r.goal_op_code)
    push_i32_le(out, r.uuid_tag_hi)
    push_i32_le(out, r.feedback_rate_hz)
    push_i32_le(out, r.timeout_ms)
    push_i32_le(out, r.cancel_all_bit)
    return out
end
function M.ros2_action_goal_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464999171 then return nil end
    local r = { goal_op_code = read_i32_le(b, 5), uuid_tag_hi = read_i32_le(b, 9), feedback_rate_hz = read_i32_le(b, 13), timeout_ms = read_i32_le(b, 17), cancel_all_bit = read_i32_le(b, 21) }
    if M.ros2_action_goal_cmd_validate(r) then return r end
    return nil
end
M.Ros2ActionGoalCmd = { sample = M.ros2_action_goal_cmd_sample, validate = M.ros2_action_goal_cmd_validate, encode = M.ros2_action_goal_cmd_encode, decode = M.ros2_action_goal_cmd_decode }
function M.ros2_executor_telemetry_sample()
    return { lifecycle_state_id = 3, dur_sec = 4, dur_subsec_us = 50000, qos_deadline_missed = 0, executor_jitter_us = 42 }
end
function M.ros2_executor_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.lifecycle_state_id, 1, 4) then return false end
    if not is_int_in(r.dur_sec, -1000000, 1000000) then return false end
    if not is_int_in(r.dur_subsec_us, 0, 999999) then return false end
    if not is_int_in(r.qos_deadline_missed, 0, 10000) then return false end
    if not is_int_in(r.executor_jitter_us, 0, 50000) then return false end
    return true
end
function M.ros2_executor_telemetry_encode(r)
    if not M.ros2_executor_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464999172)
    push_i32_le(out, r.lifecycle_state_id)
    push_i32_le(out, r.dur_sec)
    push_i32_le(out, r.dur_subsec_us)
    push_i32_le(out, r.qos_deadline_missed)
    push_i32_le(out, r.executor_jitter_us)
    return out
end
function M.ros2_executor_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464999172 then return nil end
    local r = { lifecycle_state_id = read_i32_le(b, 5), dur_sec = read_i32_le(b, 9), dur_subsec_us = read_i32_le(b, 13), qos_deadline_missed = read_i32_le(b, 17), executor_jitter_us = read_i32_le(b, 21) }
    if M.ros2_executor_telemetry_validate(r) then return r end
    return nil
end
M.Ros2ExecutorTelemetry = { sample = M.ros2_executor_telemetry_sample, validate = M.ros2_executor_telemetry_validate, encode = M.ros2_executor_telemetry_encode, decode = M.ros2_executor_telemetry_decode }
function M.new_ros2_lifecycle_node_client(client)
    local s = { client = client, next_seq = 1 }
    function s:trigger_lifecycle_transition(cmd)
        local wire = M.ros2_lifecycle_transition_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.Ros2LifecycleNodeClient = M.new_ros2_lifecycle_node_client
function M.new_ros2_qos_publisher_client(client)
    local s = { client = client, next_seq = 1 }
    function s:publish_with_qos_profile(cmd)
        local wire = M.ros2_qos_publish_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.Ros2QosPublisherClient = M.new_ros2_qos_publisher_client
function M.new_ros2_action_service_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_goal_or_cancel_action(cmd)
        local wire = M.ros2_action_goal_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.Ros2ActionServiceClient = M.new_ros2_action_service_client
function M.new_ros2_executor_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:read_duration_and_qos_metrics(cmd)
        local wire = M.ros2_executor_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.Ros2ExecutorTelemetryClient = M.new_ros2_executor_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 13
M.MUJOCO_NV = 13
M.MUJOCO_NU = 8
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',rclcpp::Node::create_publisher,rclcpp::Node::create_subscription,rclcpp::Node::create_client,rclcpp::Node::create_service,rclcpp::Node::create_wall_timer,rclcpp::Node::declare_parameter,LifecycleNode::on_configure,LifecycleNode::on_activate,LifecycleNode::trigger_transition,rclcpp_action::Client::async_send_goal,rclcpp_action::Client::async_cancel_goal,SingleThreadedExecutor::spin,rclcpp::init,rclcpp::shutdown,LifecycleNode::on_deactivate,LifecycleNode::on_cleanup,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,',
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
