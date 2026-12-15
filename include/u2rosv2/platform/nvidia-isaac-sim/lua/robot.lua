-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for nvidia-isaac-sim.
local obs = require("uwrosv2/platform/nvidia-isaac-sim/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
M.DEFAULT_VERSION = 262656
M.DEFAULT_PROFILE_ID = 3884460128
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 1
M.WIRE_TYPE_COUNT = 1
M.OFFICIAL_RECORD_COUNT = 19
M.OFFICIAL_CONSTANT_COUNT = 13
M.ROUTE_COUNT = 3
M.ROUTE_SAMPLE_COUNT = 3
M.FEEDBACK_ROUTE_COUNT = 1
M.COMMAND_ROUTE_COUNT = 2
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "nvidia_isaac_sim.version", "nvidia_isaac_sim.profile", "nvidia_isaac_sim.wire.decode", "nvidia_isaac_sim.wire.encode",
    "nvidia_isaac_sim.feedback.submit", "nvidia_isaac_sim.feedback.take", "nvidia_isaac_sim.command.submit", "nvidia_isaac_sim.command.result"
}
M.PROFILES = {
    PROFILE_ISAAC_SIM_4_2_0 = 3884460128,
}
M.WIRE_TYPES = {
    WIRE_TYPE_ROSGRAPH_MSGS_CLOCK = 1,
}
M.OFFICIAL_CONSTANTS = {
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED = 0,
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING = 1,
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED = 2,
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING = 3,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE = 1,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ = 240,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED = 1,
    CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH = 4,
    CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING = 4,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ = 60,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED = 1,
    CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF = 21,
    CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH = 4,
}
M.OFFICIAL_RECORDS = {
    "rosgraph_msgs/Clock", "Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock", "rosgraph_msgs/msg/Clock", "builtin_interfaces/msg/Time",
    "simulation_interfaces/msg/SimulationState", "simulation_interfaces/srv/SetSimulationState_Request", "simulation_interfaces/srv/SetSimulationState_Response", "simulation_interfaces/srv/StepSimulation_Request",
    "simulation_interfaces/srv/StepSimulation_Response", "simulation_interfaces/srv/GetEntityState_Request", "simulation_interfaces/srv/GetEntityState_Response", "sensor_msgs/msg/JointState",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/PointCloud2", "simulation_interfaces/srv/GetSimulationState_Request", "simulation_interfaces/srv/GetSimulationState_Response",
    "simulation_interfaces/srv/ResetSimulation_Request", "simulation_interfaces/srv/ResetSimulation_Response", "rosgraph_msgs/msg/TopicStatistics"
}
M.ROUTES = {
    "/nvidia_isaac_sim/read", "/nvidia_isaac_sim/call", "/nvidia_isaac_sim/publish"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/nvidia_isaac_sim/read"] = 'feedback',
    ["/nvidia_isaac_sim/call"] = 'command',
    ["/nvidia_isaac_sim/publish"] = 'command',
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
M.SAMPLE_FRAME = { 0, 1, 0, 0, 5, 0, 0, 0, 160, 172, 185, 3 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "clock_sec", num = 0, idx = 0, off = 5, w = 4, big = false, sample = { 5, 0, 0, 0 } },
    { name = "clock_nanosec", num = 1, idx = 0, off = 9, w = 4, big = false, sample = { 160, 172, 185, 3 } },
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
        if self.transport then return self.transport("nvidia_isaac_sim.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("nvidia_isaac_sim.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("nvidia_isaac_sim.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("nvidia_isaac_sim.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("nvidia_isaac_sim.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("nvidia_isaac_sim.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("nvidia_isaac_sim.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("nvidia_isaac_sim.command.result", self.capability, self.memory_index, req) end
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
M.DOMAIN_CONTROL_HZ = 240
M.DOMAIN_ENUMS = {
    ISAAC_SIM_TIMELINE_STOP = 0,
    ISAAC_SIM_TIMELINE_PLAY = 1,
    ISAAC_SIM_TIMELINE_PAUSE = 2,
    ISAAC_SIM_CTRL_POSITION = 1,
    ISAAC_SIM_CTRL_VELOCITY = 2,
    ISAAC_SIM_SENSOR_RGBD = 1,
    ISAAC_SIM_PHYSX_GPU = 1,
    ISAAC_SIM_STEP_OK = 0,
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
function M.isaac_sim_step_mode_cmd_sample()
    return { timeline_state_code = 1, physx_gpu_bit = 1, physics_dt_us = 4166, substeps_cnt = 2, step_frames_cnt = 1 }
end
function M.isaac_sim_step_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.timeline_state_code, 0, 3) then return false end
    if not is_int_in(r.physx_gpu_bit, 0, 1) then return false end
    if not is_int_in(r.physics_dt_us, 1000, 50000) then return false end
    if not is_int_in(r.substeps_cnt, 1, 32) then return false end
    if not is_int_in(r.step_frames_cnt, 0, 1000) then return false end
    return true
end
function M.isaac_sim_step_mode_cmd_encode(r)
    if not M.isaac_sim_step_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464997633)
    push_i32_le(out, r.timeline_state_code)
    push_i32_le(out, r.physx_gpu_bit)
    push_i32_le(out, r.physics_dt_us)
    push_i32_le(out, r.substeps_cnt)
    push_i32_le(out, r.step_frames_cnt)
    return out
end
function M.isaac_sim_step_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464997633 then return nil end
    local r = { timeline_state_code = read_i32_le(b, 5), physx_gpu_bit = read_i32_le(b, 9), physics_dt_us = read_i32_le(b, 13), substeps_cnt = read_i32_le(b, 17), step_frames_cnt = read_i32_le(b, 21) }
    if M.isaac_sim_step_mode_cmd_validate(r) then return r end
    return nil
end
M.IsaacSimStepModeCmd = { sample = M.isaac_sim_step_mode_cmd_sample, validate = M.isaac_sim_step_mode_cmd_validate, encode = M.isaac_sim_step_mode_cmd_encode, decode = M.isaac_sim_step_mode_cmd_decode }
function M.isaac_sim_articulation_cmd_sample()
    return { drive_mode_code = 1, joint_index = 3, target_pos_mrad = 785, target_vel_mrad_s = 1200, max_effort_mnm = 25000 }
end
function M.isaac_sim_articulation_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.drive_mode_code, 1, 3) then return false end
    if not is_int_in(r.joint_index, 0, 31) then return false end
    if not is_int_in(r.target_pos_mrad, -3142, 3142) then return false end
    if not is_int_in(r.target_vel_mrad_s, -8000, 8000) then return false end
    if not is_int_in(r.max_effort_mnm, 0, 200000) then return false end
    return true
end
function M.isaac_sim_articulation_cmd_encode(r)
    if not M.isaac_sim_articulation_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464997634)
    push_i32_le(out, r.drive_mode_code)
    push_i32_le(out, r.joint_index)
    push_i32_le(out, r.target_pos_mrad)
    push_i32_le(out, r.target_vel_mrad_s)
    push_i32_le(out, r.max_effort_mnm)
    return out
end
function M.isaac_sim_articulation_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464997634 then return nil end
    local r = { drive_mode_code = read_i32_le(b, 5), joint_index = read_i32_le(b, 9), target_pos_mrad = read_i32_le(b, 13), target_vel_mrad_s = read_i32_le(b, 17), max_effort_mnm = read_i32_le(b, 21) }
    if M.isaac_sim_articulation_cmd_validate(r) then return r end
    return nil
end
M.IsaacSimArticulationCmd = { sample = M.isaac_sim_articulation_cmd_sample, validate = M.isaac_sim_articulation_cmd_validate, encode = M.isaac_sim_articulation_cmd_encode, decode = M.isaac_sim_articulation_cmd_decode }
function M.isaac_sim_sensor_rig_cmd_sample()
    return { rtx_lidar_enable = 1, rgbd_camera_enable = 1, render_width_px = 640, render_height_px = 480, publish_fps_hz = 30 }
end
function M.isaac_sim_sensor_rig_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.rtx_lidar_enable, 0, 1) then return false end
    if not is_int_in(r.rgbd_camera_enable, 0, 1) then return false end
    if not is_int_in(r.render_width_px, 64, 1920) then return false end
    if not is_int_in(r.render_height_px, 64, 1080) then return false end
    if not is_int_in(r.publish_fps_hz, 5, 120) then return false end
    return true
end
function M.isaac_sim_sensor_rig_cmd_encode(r)
    if not M.isaac_sim_sensor_rig_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464997635)
    push_i32_le(out, r.rtx_lidar_enable)
    push_i32_le(out, r.rgbd_camera_enable)
    push_i32_le(out, r.render_width_px)
    push_i32_le(out, r.render_height_px)
    push_i32_le(out, r.publish_fps_hz)
    return out
end
function M.isaac_sim_sensor_rig_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464997635 then return nil end
    local r = { rtx_lidar_enable = read_i32_le(b, 5), rgbd_camera_enable = read_i32_le(b, 9), render_width_px = read_i32_le(b, 13), render_height_px = read_i32_le(b, 17), publish_fps_hz = read_i32_le(b, 21) }
    if M.isaac_sim_sensor_rig_cmd_validate(r) then return r end
    return nil
end
M.IsaacSimSensorRigCmd = { sample = M.isaac_sim_sensor_rig_cmd_sample, validate = M.isaac_sim_sensor_rig_cmd_validate, encode = M.isaac_sim_sensor_rig_cmd_encode, decode = M.isaac_sim_sensor_rig_cmd_decode }
function M.isaac_sim_physics_telemetry_sample()
    return { timeline_state_code = 1, sim_sec = 42, sim_subsec_us = 50000, physx_step_us = 1250, active_contacts = 4 }
end
function M.isaac_sim_physics_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.timeline_state_code, 0, 3) then return false end
    if not is_int_in(r.sim_sec, 0, 8640000) then return false end
    if not is_int_in(r.sim_subsec_us, 0, 999999) then return false end
    if not is_int_in(r.physx_step_us, 10, 50000) then return false end
    if not is_int_in(r.active_contacts, 0, 10000) then return false end
    return true
end
function M.isaac_sim_physics_telemetry_encode(r)
    if not M.isaac_sim_physics_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464997636)
    push_i32_le(out, r.timeline_state_code)
    push_i32_le(out, r.sim_sec)
    push_i32_le(out, r.sim_subsec_us)
    push_i32_le(out, r.physx_step_us)
    push_i32_le(out, r.active_contacts)
    return out
end
function M.isaac_sim_physics_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464997636 then return nil end
    local r = { timeline_state_code = read_i32_le(b, 5), sim_sec = read_i32_le(b, 9), sim_subsec_us = read_i32_le(b, 13), physx_step_us = read_i32_le(b, 17), active_contacts = read_i32_le(b, 21) }
    if M.isaac_sim_physics_telemetry_validate(r) then return r end
    return nil
end
M.IsaacSimPhysicsTelemetry = { sample = M.isaac_sim_physics_telemetry_sample, validate = M.isaac_sim_physics_telemetry_validate, encode = M.isaac_sim_physics_telemetry_encode, decode = M.isaac_sim_physics_telemetry_decode }
function M.new_isaac_sim_timeline_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_simulation_timeline(cmd)
        local wire = M.isaac_sim_step_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.IsaacSimTimelineClient = M.new_isaac_sim_timeline_client
function M.new_isaac_sim_articulation_client(client)
    local s = { client = client, next_seq = 1 }
    function s:command_articulation_joints(cmd)
        local wire = M.isaac_sim_articulation_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.IsaacSimArticulationClient = M.new_isaac_sim_articulation_client
function M.new_isaac_sim_sensor_capture_client(client)
    local s = { client = client, next_seq = 1 }
    function s:configure_rtx_sensor_rig(cmd)
        local wire = M.isaac_sim_sensor_rig_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.IsaacSimSensorCaptureClient = M.new_isaac_sim_sensor_capture_client
function M.new_isaac_sim_physics_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:decode_sim_clock_telemetry(cmd)
        local wire = M.isaac_sim_physics_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.IsaacSimPhysicsTelemetryClient = M.new_isaac_sim_physics_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 28
M.MUJOCO_NV = 27
M.MUJOCO_NU = 21
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',SimulationContext::play,SimulationContext::pause,SimulationContext::step,SimulationContext::reset,Articulation::apply_action,Articulation::get_joint_positions,Articulation::get_joint_velocities,Articulation::set_joint_gains,RtxLidar::initialize,RtxLidar::attach_ros2_publisher,Camera::initialize,OmniGraphRos2Clock::publish_sim_time,SimulationContext::stop,Articulation::get_applied_actions,Articulation::set_joint_positions,OmniGraphRos2Clock::reset,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,',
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
