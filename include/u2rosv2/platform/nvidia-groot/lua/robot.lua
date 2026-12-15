-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-groot.
local obs = require("uwrosv2/platform/nvidia-groot/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
M.DEFAULT_VERSION = 65536
M.DEFAULT_PROFILE_ID = 3366076661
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
    "nvidia_groot.version", "nvidia_groot.profile", "nvidia_groot.wire.decode", "nvidia_groot.wire.encode",
    "nvidia_groot.feedback.submit", "nvidia_groot.feedback.take", "nvidia_groot.command.submit", "nvidia_groot.command.result"
}
M.PROFILES = {
    PROFILE_GROOT_1_0_0 = 3366076661,
}
M.WIRE_TYPES = {
    WIRE_TYPE_DROID_OBSERVATION_STATE = 1,
}
M.OFFICIAL_CONSTANTS = {
    CONST_GR00T_EMBODIMENTTAG_GR1 = 1,
    CONST_GR00T_EMBODIMENTTAG_OXE_DROID = 2,
    CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT = 31,
    CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON = 16,
    CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST = 4,
    CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES = 68,
    CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE = 1,
    CONST_GR00T_ACTIONCHUNK_MAX_DOF = 32,
    CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID = 24,
    CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 = 28,
    CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS = 16,
    CONST_GR00T_POLICYMETADATA_INFERENCE_HZ = 50,
    CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE = 0,
}
M.OFFICIAL_RECORDS = {
    "DROID observation.state", "gr00t/ObservationBatch", "gr00t/ActionChunk", "gr00t/PolicyMetadata",
    "gr00t/EmbodimentTag", "gr00t/VideoFrameToken", "gr00t/LanguageInstruction", "gr00t/ProprioState32",
    "gr00t/ActionHorizon16", "gr00t/SafetyActionClamp", "gr00t/GetActionRequest", "gr00t/GetActionResponse",
    "gr00t/EmbodimentStats", "gr00t/ModalityConfig", "gr00t/JointStateFrame", "gr00t/DenoisingSchedule",
    "gr00t/ResetPolicyRequest", "gr00t/ResetPolicyResponse"
}
M.ROUTES = {
    "/nvidia_groot/read", "/nvidia_groot/publish", "/nvidia_groot/call"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/nvidia_groot/read"] = 'feedback',
    ["/nvidia_groot/publish"] = 'command',
    ["/nvidia_groot/call"] = 'command',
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
M.SAMPLE_FRAME = { 0, 0, 0, 0, 0, 0, 0, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 64, 63, 0, 0, 0, 0, 0, 0, 128, 190, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "eef_9d", num = 0, idx = 1, off = 5, w = 4, big = false, sample = { 0, 0, 0, 62 } },
    { name = "gripper_position", num = 1, idx = 0, off = 37, w = 4, big = false, sample = { 0, 0, 64, 63 } },
    { name = "joint_position", num = 2, idx = 1, off = 45, w = 4, big = false, sample = { 0, 0, 128, 190 } },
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
        if self.transport then return self.transport("nvidia_groot.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("nvidia_groot.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("nvidia_groot.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("nvidia_groot.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("nvidia_groot.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("nvidia_groot.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("nvidia_groot.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("nvidia_groot.command.result", self.capability, self.memory_index, req) end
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

M.DOMAIN_DOF = 16
M.DOMAIN_CONTROL_HZ = 100
M.DOMAIN_ENUMS = {
    GROOT_POLICY_IDLE = 0,
    GROOT_POLICY_WARMUP = 1,
    GROOT_POLICY_INFER = 2,
    GROOT_EMBODIMENT_GR1 = 1,
    GROOT_EMBODIMENT_FRANKA = 2,
    GROOT_DIFFUSION_STEPS_4 = 4,
    GROOT_CHUNK_READY = 1,
    GROOT_SAFETY_CLAMP_ON = 1,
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
function M.groot_policy_config_cmd_sample()
    return { policy_mode_code = 2, embodiment_id = 1, denoising_steps = 4, action_horizon = 16, safety_clamp_bit = 1 }
end
function M.groot_policy_config_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.policy_mode_code, 0, 3) then return false end
    if not is_int_in(r.embodiment_id, 1, 16) then return false end
    if not is_int_in(r.denoising_steps, 1, 16) then return false end
    if not is_int_in(r.action_horizon, 1, 32) then return false end
    if not is_int_in(r.safety_clamp_bit, 0, 1) then return false end
    return true
end
function M.groot_policy_config_cmd_encode(r)
    if not M.groot_policy_config_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464997121)
    push_i32_le(out, r.policy_mode_code)
    push_i32_le(out, r.embodiment_id)
    push_i32_le(out, r.denoising_steps)
    push_i32_le(out, r.action_horizon)
    push_i32_le(out, r.safety_clamp_bit)
    return out
end
function M.groot_policy_config_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464997121 then return nil end
    local r = { policy_mode_code = read_i32_le(b, 5), embodiment_id = read_i32_le(b, 9), denoising_steps = read_i32_le(b, 13), action_horizon = read_i32_le(b, 17), safety_clamp_bit = read_i32_le(b, 21) }
    if M.groot_policy_config_cmd_validate(r) then return r end
    return nil
end
M.GrootPolicyConfigCmd = { sample = M.groot_policy_config_cmd_sample, validate = M.groot_policy_config_cmd_validate, encode = M.groot_policy_config_cmd_encode, decode = M.groot_policy_config_cmd_decode }
function M.groot_action_chunk_cmd_sample()
    return { horizon_step_idx = 0, dof_channel_idx = 2, delta_q_mrad = 85, eef_vel_mm_s = 220, confidence_permille = 940 }
end
function M.groot_action_chunk_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.horizon_step_idx, 0, 15) then return false end
    if not is_int_in(r.dof_channel_idx, 0, 15) then return false end
    if not is_int_in(r.delta_q_mrad, -500, 500) then return false end
    if not is_int_in(r.eef_vel_mm_s, -800, 800) then return false end
    if not is_int_in(r.confidence_permille, 100, 1000) then return false end
    return true
end
function M.groot_action_chunk_cmd_encode(r)
    if not M.groot_action_chunk_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464997122)
    push_i32_le(out, r.horizon_step_idx)
    push_i32_le(out, r.dof_channel_idx)
    push_i32_le(out, r.delta_q_mrad)
    push_i32_le(out, r.eef_vel_mm_s)
    push_i32_le(out, r.confidence_permille)
    return out
end
function M.groot_action_chunk_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464997122 then return nil end
    local r = { horizon_step_idx = read_i32_le(b, 5), dof_channel_idx = read_i32_le(b, 9), delta_q_mrad = read_i32_le(b, 13), eef_vel_mm_s = read_i32_le(b, 17), confidence_permille = read_i32_le(b, 21) }
    if M.groot_action_chunk_cmd_validate(r) then return r end
    return nil
end
M.GrootActionChunkCmd = { sample = M.groot_action_chunk_cmd_sample, validate = M.groot_action_chunk_cmd_validate, encode = M.groot_action_chunk_cmd_encode, decode = M.groot_action_chunk_cmd_decode }
function M.groot_observation_token_cmd_sample()
    return { camera_rig_mask = 3, img_width_px = 224, img_height_px = 224, proprio_dim = 17, prompt_hash_id = 4201 }
end
function M.groot_observation_token_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.camera_rig_mask, 1, 15) then return false end
    if not is_int_in(r.img_width_px, 64, 1280) then return false end
    if not is_int_in(r.img_height_px, 64, 720) then return false end
    if not is_int_in(r.proprio_dim, 7, 64) then return false end
    if not is_int_in(r.prompt_hash_id, 1, 999999) then return false end
    return true
end
function M.groot_observation_token_cmd_encode(r)
    if not M.groot_observation_token_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464997123)
    push_i32_le(out, r.camera_rig_mask)
    push_i32_le(out, r.img_width_px)
    push_i32_le(out, r.img_height_px)
    push_i32_le(out, r.proprio_dim)
    push_i32_le(out, r.prompt_hash_id)
    return out
end
function M.groot_observation_token_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464997123 then return nil end
    local r = { camera_rig_mask = read_i32_le(b, 5), img_width_px = read_i32_le(b, 9), img_height_px = read_i32_le(b, 13), proprio_dim = read_i32_le(b, 17), prompt_hash_id = read_i32_le(b, 21) }
    if M.groot_observation_token_cmd_validate(r) then return r end
    return nil
end
M.GrootObservationTokenCmd = { sample = M.groot_observation_token_cmd_sample, validate = M.groot_observation_token_cmd_validate, encode = M.groot_observation_token_cmd_encode, decode = M.groot_observation_token_cmd_decode }
function M.groot_inference_telemetry_sample()
    return { policy_state_code = 2, infer_latency_us = 14500, active_horizon_len = 16, proprio_q_mrad = 410, clamp_triggered_bit = 0 }
end
function M.groot_inference_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.policy_state_code, 0, 3) then return false end
    if not is_int_in(r.infer_latency_us, 100, 100000) then return false end
    if not is_int_in(r.active_horizon_len, 1, 32) then return false end
    if not is_int_in(r.proprio_q_mrad, -3142, 3142) then return false end
    if not is_int_in(r.clamp_triggered_bit, 0, 1) then return false end
    return true
end
function M.groot_inference_telemetry_encode(r)
    if not M.groot_inference_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464997124)
    push_i32_le(out, r.policy_state_code)
    push_i32_le(out, r.infer_latency_us)
    push_i32_le(out, r.active_horizon_len)
    push_i32_le(out, r.proprio_q_mrad)
    push_i32_le(out, r.clamp_triggered_bit)
    return out
end
function M.groot_inference_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464997124 then return nil end
    local r = { policy_state_code = read_i32_le(b, 5), infer_latency_us = read_i32_le(b, 9), active_horizon_len = read_i32_le(b, 13), proprio_q_mrad = read_i32_le(b, 17), clamp_triggered_bit = read_i32_le(b, 21) }
    if M.groot_inference_telemetry_validate(r) then return r end
    return nil
end
M.GrootInferenceTelemetry = { sample = M.groot_inference_telemetry_sample, validate = M.groot_inference_telemetry_validate, encode = M.groot_inference_telemetry_encode, decode = M.groot_inference_telemetry_decode }
function M.new_groot_policy_lifecycle_client(client)
    local s = { client = client, next_seq = 1 }
    function s:load_and_warmup_policy(cmd)
        local wire = M.groot_policy_config_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.GrootPolicyLifecycleClient = M.new_groot_policy_lifecycle_client
function M.new_groot_action_chunk_client(client)
    local s = { client = client, next_seq = 1 }
    function s:validate_and_dispatch_action_chunk(cmd)
        local wire = M.groot_action_chunk_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.GrootActionChunkClient = M.new_groot_action_chunk_client
function M.new_groot_observation_token_client(client)
    local s = { client = client, next_seq = 1 }
    function s:encode_multi_modal_observation(cmd)
        local wire = M.groot_observation_token_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.GrootObservationTokenClient = M.new_groot_observation_token_client
function M.new_groot_inference_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:monitor_policy_latency(cmd)
        local wire = M.groot_inference_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.GrootInferenceTelemetryClient = M.new_groot_inference_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 36
M.MUJOCO_NV = 35
M.MUJOCO_NU = 29
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',Gr00tPolicy::load_from_pretrained,Gr00tPolicy::get_action,Gr00tPolicy::reset,Gr00tPolicy::get_modality_config,RobotInferenceServer::start,RobotInferenceClient::get_action,ObservationEncoder::encode_video,ObservationEncoder::encode_state,ObservationEncoder::encode_language,ActionHead::denoise_step,ActionHead::unnormalize_action,SafetyFilter::clamp_joint_deltas,Gr00tPolicy::eval_action,RobotInferenceClient::ping,RobotInferenceServer::stop,ActionHead::sample_action,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',gr00t.model.policy,gr00t.eval.service,DROID,',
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
