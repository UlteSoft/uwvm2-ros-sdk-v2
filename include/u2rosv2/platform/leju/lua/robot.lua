-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for leju.
local obs = require("uwrosv2/platform/leju/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.leju.v1"
M.DEFAULT_VERSION = 65536
M.DEFAULT_PROFILE_ID = 1738202912
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 2
M.WIRE_TYPE_COUNT = 1
M.OFFICIAL_RECORD_COUNT = 17
M.OFFICIAL_CONSTANT_COUNT = 13
M.ROUTE_COUNT = 6
M.ROUTE_SAMPLE_COUNT = 6
M.FEEDBACK_ROUTE_COUNT = 2
M.COMMAND_ROUTE_COUNT = 4
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "leju.version", "leju.profile", "leju.wire.decode", "leju.wire.encode",
    "leju.feedback.submit", "leju.feedback.take", "leju.command.submit", "leju.command.result"
}
M.PROFILES = {
    PROFILE_KUAVO_ROS2_1_0_0 = 3019308907,
    PROFILE_KUAVO_1_0_0 = 1738202912,
}
M.WIRE_TYPES = {
    WIRE_TYPE_KUAVO_MSGS_BATTERYINFO = 1,
}
M.OFFICIAL_CONSTANTS = {
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP = 0,
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO = 1,
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN = 2,
    CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING = 0,
    CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING = 1,
    CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT = 0,
    CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT = 1,
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT = 2,
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE = 0,
    CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK = 1,
    CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ = 500,
    CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL = 3,
    CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK = 0,
}
M.OFFICIAL_RECORDS = {
    "kuavo_msgs/BatteryInfo", "kuavo_msgs/msg/BatteryInfo", "kuavo_msgs/msg/sensorsData", "kuavo_msgs/msg/jointCmd",
    "kuavo_msgs/msg/jointData", "kuavo_msgs/msg/imuData", "kuavo_msgs/msg/endEffectorData", "kuavo_msgs/msg/robotHandPosition",
    "kuavo_msgs/msg/robotHeadMotionData", "kuavo_msgs/msg/gaitTimeName", "kuavo_msgs/msg/footPose", "kuavo_msgs/srv/changeArmCtrlMode_Request",
    "kuavo_msgs/srv/changeArmCtrlMode_Response", "kuavo_msgs/srv/changeTorsoCtrlMode_Request", "kuavo_msgs/srv/changeTorsoCtrlMode_Response", "kuavo_msgs/srv/fkSrv_Request",
    "kuavo_msgs/srv/fkSrv_Response"
}
M.ROUTES = {
    "/leju/read", "/leju/read", "/leju/publish", "/leju/call",
    "/leju/call", "/leju/publish"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/leju/read"] = 'feedback',
    ["/leju/publish"] = 'command',
    ["/leju/call"] = 'command',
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
M.SAMPLE_FRAME = { 0, 110, 190, 0, 0, 204, 247, 255, 255, 0, 0, 0, 0, 0, 0, 0, 0, 65, 0, 0, 0, 0, 0, 0, 0, 0, 253, 255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "voltage", num = 1, idx = 0, off = 2, w = 4, big = false, sample = { 110, 190, 0, 0 } },
    { name = "current", num = 2, idx = 0, off = 6, w = 4, big = false, sample = { 204, 247, 255, 255 } },
    { name = "percentage", num = 5, idx = 0, off = 18, w = 1, big = false, sample = { 65 } },
    { name = "temperatures", num = 8, idx = 1, off = 27, w = 2, big = false, sample = { 253, 255 } },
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
        if self.transport then return self.transport("leju.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("leju.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("leju.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("leju.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("leju.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("leju.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("leju.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("leju.command.result", self.capability, self.memory_index, req) end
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

M.DOMAIN_DOF = 28
M.DOMAIN_CONTROL_HZ = 500
M.DOMAIN_ENUMS = {
    KUAVO_PHASE_PASSIVE = 0,
    KUAVO_PHASE_STAND = 1,
    KUAVO_PHASE_TROT_WALK = 2,
    KUAVO_PHASE_ARM_TRAJ = 3,
    KUAVO_ARM_MODE_AUTO = 2,
    KUAVO_HAND_SIDE_LEFT = 0,
    KUAVO_HAND_SIDE_RIGHT = 1,
    KUAVO_BMS_NORMAL = 1,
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
function M.kuavo_phase_mode_cmd_sample()
    return { gait_phase_code = 2, arm_ctrl_mode = 2, chassis_enable_bit = 1, calib_zero_bit = 0, watchdog_ms = 100 }
end
function M.kuavo_phase_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.gait_phase_code, 0, 6) then return false end
    if not is_int_in(r.arm_ctrl_mode, 0, 3) then return false end
    if not is_int_in(r.chassis_enable_bit, 0, 1) then return false end
    if not is_int_in(r.calib_zero_bit, 0, 1) then return false end
    if not is_int_in(r.watchdog_ms, 10, 5000) then return false end
    return true
end
function M.kuavo_phase_mode_cmd_encode(r)
    if not M.kuavo_phase_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996353)
    push_i32_le(out, r.gait_phase_code)
    push_i32_le(out, r.arm_ctrl_mode)
    push_i32_le(out, r.chassis_enable_bit)
    push_i32_le(out, r.calib_zero_bit)
    push_i32_le(out, r.watchdog_ms)
    return out
end
function M.kuavo_phase_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996353 then return nil end
    local r = { gait_phase_code = read_i32_le(b, 5), arm_ctrl_mode = read_i32_le(b, 9), chassis_enable_bit = read_i32_le(b, 13), calib_zero_bit = read_i32_le(b, 17), watchdog_ms = read_i32_le(b, 21) }
    if M.kuavo_phase_mode_cmd_validate(r) then return r end
    return nil
end
M.KuavoPhaseModeCmd = { sample = M.kuavo_phase_mode_cmd_sample, validate = M.kuavo_phase_mode_cmd_validate, encode = M.kuavo_phase_mode_cmd_encode, decode = M.kuavo_phase_mode_cmd_decode }
function M.kuavo_whole_body_joint_cmd_sample()
    return { joint_slot_idx = 4, q_des_mrad = 320, dq_des_mrad_s = 600, cmd_vx_mm_s = 450, cmd_wz_mrad_s = 0 }
end
function M.kuavo_whole_body_joint_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.joint_slot_idx, 0, 27) then return false end
    if not is_int_in(r.q_des_mrad, -3142, 3142) then return false end
    if not is_int_in(r.dq_des_mrad_s, -8000, 8000) then return false end
    if not is_int_in(r.cmd_vx_mm_s, -1200, 1500) then return false end
    if not is_int_in(r.cmd_wz_mrad_s, -1200, 1200) then return false end
    return true
end
function M.kuavo_whole_body_joint_cmd_encode(r)
    if not M.kuavo_whole_body_joint_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996354)
    push_i32_le(out, r.joint_slot_idx)
    push_i32_le(out, r.q_des_mrad)
    push_i32_le(out, r.dq_des_mrad_s)
    push_i32_le(out, r.cmd_vx_mm_s)
    push_i32_le(out, r.cmd_wz_mrad_s)
    return out
end
function M.kuavo_whole_body_joint_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996354 then return nil end
    local r = { joint_slot_idx = read_i32_le(b, 5), q_des_mrad = read_i32_le(b, 9), dq_des_mrad_s = read_i32_le(b, 13), cmd_vx_mm_s = read_i32_le(b, 17), cmd_wz_mrad_s = read_i32_le(b, 21) }
    if M.kuavo_whole_body_joint_cmd_validate(r) then return r end
    return nil
end
M.KuavoWholeBodyJointCmd = { sample = M.kuavo_whole_body_joint_cmd_sample, validate = M.kuavo_whole_body_joint_cmd_validate, encode = M.kuavo_whole_body_joint_cmd_encode, decode = M.kuavo_whole_body_joint_cmd_decode }
function M.kuavo_dex_hand_head_cmd_sample()
    return { hand_side_code = 1, finger_mask = 31, grasp_permille = 700, head_yaw_mrad = 100, head_pitch_mrad = -150 }
end
function M.kuavo_dex_hand_head_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.hand_side_code, 0, 1) then return false end
    if not is_int_in(r.finger_mask, 0, 63) then return false end
    if not is_int_in(r.grasp_permille, 0, 1000) then return false end
    if not is_int_in(r.head_yaw_mrad, -1200, 1200) then return false end
    if not is_int_in(r.head_pitch_mrad, -600, 600) then return false end
    return true
end
function M.kuavo_dex_hand_head_cmd_encode(r)
    if not M.kuavo_dex_hand_head_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996355)
    push_i32_le(out, r.hand_side_code)
    push_i32_le(out, r.finger_mask)
    push_i32_le(out, r.grasp_permille)
    push_i32_le(out, r.head_yaw_mrad)
    push_i32_le(out, r.head_pitch_mrad)
    return out
end
function M.kuavo_dex_hand_head_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996355 then return nil end
    local r = { hand_side_code = read_i32_le(b, 5), finger_mask = read_i32_le(b, 9), grasp_permille = read_i32_le(b, 13), head_yaw_mrad = read_i32_le(b, 17), head_pitch_mrad = read_i32_le(b, 21) }
    if M.kuavo_dex_hand_head_cmd_validate(r) then return r end
    return nil
end
M.KuavoDexHandHeadCmd = { sample = M.kuavo_dex_hand_head_cmd_sample, validate = M.kuavo_dex_hand_head_cmd_validate, encode = M.kuavo_dex_hand_head_cmd_encode, decode = M.kuavo_dex_hand_head_cmd_decode }
function M.kuavo_humanoid_telemetry_sample()
    return { gait_phase_code = 2, pack_voltage_mv = 51200, batt_soc_pct = 86, joint_q_mrad = 318, temp_max_mc = 38500 }
end
function M.kuavo_humanoid_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.gait_phase_code, 0, 6) then return false end
    if not is_int_in(r.pack_voltage_mv, 38000, 58800) then return false end
    if not is_int_in(r.batt_soc_pct, 0, 100) then return false end
    if not is_int_in(r.joint_q_mrad, -3142, 3142) then return false end
    if not is_int_in(r.temp_max_mc, -10000, 90000) then return false end
    return true
end
function M.kuavo_humanoid_telemetry_encode(r)
    if not M.kuavo_humanoid_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464996356)
    push_i32_le(out, r.gait_phase_code)
    push_i32_le(out, r.pack_voltage_mv)
    push_i32_le(out, r.batt_soc_pct)
    push_i32_le(out, r.joint_q_mrad)
    push_i32_le(out, r.temp_max_mc)
    return out
end
function M.kuavo_humanoid_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464996356 then return nil end
    local r = { gait_phase_code = read_i32_le(b, 5), pack_voltage_mv = read_i32_le(b, 9), batt_soc_pct = read_i32_le(b, 13), joint_q_mrad = read_i32_le(b, 17), temp_max_mc = read_i32_le(b, 21) }
    if M.kuavo_humanoid_telemetry_validate(r) then return r end
    return nil
end
M.KuavoHumanoidTelemetry = { sample = M.kuavo_humanoid_telemetry_sample, validate = M.kuavo_humanoid_telemetry_validate, encode = M.kuavo_humanoid_telemetry_encode, decode = M.kuavo_humanoid_telemetry_decode }
function M.new_kuavo_phase_lifecycle_client(client)
    local s = { client = client, next_seq = 1 }
    function s:change_gait_phase_and_arm_mode(cmd)
        local wire = M.kuavo_phase_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.KuavoPhaseLifecycleClient = M.new_kuavo_phase_lifecycle_client
function M.new_kuavo_whole_body_motion_client(client)
    local s = { client = client, next_seq = 1 }
    function s:publish_whole_body_cmd(cmd)
        local wire = M.kuavo_whole_body_joint_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.KuavoWholeBodyMotionClient = M.new_kuavo_whole_body_motion_client
function M.new_kuavo_dex_hand_head_client(client)
    local s = { client = client, next_seq = 1 }
    function s:control_dex_hand_and_head(cmd)
        local wire = M.kuavo_dex_hand_head_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.KuavoDexHandHeadClient = M.new_kuavo_dex_hand_head_client
function M.new_kuavo_humanoid_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:read_battery_and_sensors(cmd)
        local wire = M.kuavo_humanoid_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.KuavoHumanoidTelemetryClient = M.new_kuavo_humanoid_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 15
M.MUJOCO_NV = 13
M.MUJOCO_NU = 3
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',KuavoRobot::init,KuavoRobot::controlArm,KuavoRobot::controlHand,KuavoRobot::controlHead,KuavoRobot::walk,KuavoRobot::stance,KuavoRobot::trot,KuavoRobot::changeArmCtrlMode,KuavoRobot::changeTorsoCtrlMode,KuavoRobot::getRobotState,KuavoRobot::getBatteryInfo,KuavoRobot::getImuData,KuavoRobot::solveFK,KuavoRobot::solveIK,KuavoRobot::emergencyStop,KuavoRobot::resetFault,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',kuavo_msgs,kuavo_sdk,',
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
