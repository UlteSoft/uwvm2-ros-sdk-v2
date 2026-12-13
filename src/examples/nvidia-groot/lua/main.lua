-- Complete nvidia-groot Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/nvidia-groot/observation")
local robot = require("uwrosv2/platform/nvidia-groot/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["eef_9d"], expected["eef_9d"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
assert(eq(robot.encode_observation(robot.sample_observation()), robot.SAMPLE_FRAME))
local env = robot.encode_command_envelope(42, {0x11, 0x22, 0x33, 0x44})
local seq, back = robot.decode_feedback_envelope(env)
assert(seq == 42 and eq(back, {0x11, 0x22, 0x33, 0x44}))
assert(robot.decode_feedback_envelope({1, 2, 3}) == nil)
local client = robot.new_client(0, 0)
assert(client:version() == robot.DEFAULT_VERSION)
assert(client:profile() == robot.DEFAULT_PROFILE_ID)
local st, enc = client:encode_wire(1, {0xaa, 0xbb}, false)
assert(st == 0 and eq(enc, {0xaa, 0xbb}))
local st2, dec = client:decode_wire(1, enc, false)
assert(st2 == 0 and eq(dec, {0xaa, 0xbb}))
assert(client:decode_observation(robot.SAMPLE_FRAME) ~= nil)
assert(robot.DOMAIN_DOF == 16 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DOMAIN_ENUMS.GROOT_POLICY_IDLE == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("DROID observation.state"))
assert(robot.has_route("/nvidia_groot/read"))
assert(robot.has_native_method('Gr00tPolicy::load_from_pretrained') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('gr00t.model.policy'))
do
    local sub = robot.GrootPolicyLifecycleClient(client)
    local cmd = robot.GrootPolicyConfigCmd.sample()
    local bad = robot.GrootPolicyConfigCmd.sample(); bad.policy_mode_code = 77
    assert(not robot.GrootPolicyConfigCmd.validate(bad) and robot.GrootPolicyConfigCmd.encode(bad) == nil)
    local bst = sub:load_and_warmup_policy(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.GrootPolicyConfigCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.GrootPolicyConfigCmd.decode(w24); assert(dec ~= nil and dec.policy_mode_code == cmd.policy_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.GrootPolicyConfigCmd.decode(w24) == nil)
    local ost, env32 = sub:load_and_warmup_policy(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.GrootPolicyConfigCmd.decode(py).policy_mode_code == cmd.policy_mode_code)
end
do
    local sub = robot.GrootActionChunkClient(client)
    local cmd = robot.GrootActionChunkCmd.sample()
    local bad = robot.GrootActionChunkCmd.sample(); bad.horizon_step_idx = 64
    assert(not robot.GrootActionChunkCmd.validate(bad) and robot.GrootActionChunkCmd.encode(bad) == nil)
    local bst = sub:validate_and_dispatch_action_chunk(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.GrootActionChunkCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.GrootActionChunkCmd.decode(w24); assert(dec ~= nil and dec.horizon_step_idx == cmd.horizon_step_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.GrootActionChunkCmd.decode(w24) == nil)
    local ost, env32 = sub:validate_and_dispatch_action_chunk(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.GrootActionChunkCmd.decode(py).horizon_step_idx == cmd.horizon_step_idx)
end
do
    local sub = robot.GrootObservationTokenClient(client)
    local cmd = robot.GrootObservationTokenCmd.sample()
    local bad = robot.GrootObservationTokenCmd.sample(); bad.camera_rig_mask = 128
    assert(not robot.GrootObservationTokenCmd.validate(bad) and robot.GrootObservationTokenCmd.encode(bad) == nil)
    local bst = sub:encode_multi_modal_observation(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.GrootObservationTokenCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.GrootObservationTokenCmd.decode(w24); assert(dec ~= nil and dec.camera_rig_mask == cmd.camera_rig_mask)
    w24[1] = (w24[1] + 1) % 256; assert(robot.GrootObservationTokenCmd.decode(w24) == nil)
    local ost, env32 = sub:encode_multi_modal_observation(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.GrootObservationTokenCmd.decode(py).camera_rig_mask == cmd.camera_rig_mask)
end
do
    local sub = robot.GrootInferenceTelemetryClient(client)
    local cmd = robot.GrootInferenceTelemetry.sample()
    local bad = robot.GrootInferenceTelemetry.sample(); bad.policy_state_code = 66
    assert(not robot.GrootInferenceTelemetry.validate(bad) and robot.GrootInferenceTelemetry.encode(bad) == nil)
    local bst = sub:monitor_policy_latency(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.GrootInferenceTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.GrootInferenceTelemetry.decode(w24); assert(dec ~= nil and dec.policy_state_code == cmd.policy_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.GrootInferenceTelemetry.decode(w24) == nil)
    local ost, env32 = sub:monitor_policy_latency(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.GrootInferenceTelemetry.decode(py).policy_state_code == cmd.policy_state_code)
end
local b1 = robot.GrootActionChunkCmd.sample(); local b3 = robot.GrootInferenceTelemetry.sample()
local bw1 = robot.GrootActionChunkCmd.encode(b1); local bw3 = robot.GrootInferenceTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.GrootActionChunkCmd.decode(dp0.payload); local d3 = robot.GrootInferenceTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.horizon_step_idx == b1.horizon_step_idx and d3.policy_state_code == b3.policy_state_code)
ap0[1] = 0x42
assert(robot.agp_decode_page(ap0) == nil)
assert(robot.MUJOCO_SUBMIT_BYTES == 288 and robot.MUJOCO_RESULT_BYTES == 40)
assert(robot.mujoco_admit_target_mrad(500) and not robot.mujoco_admit_target_mrad(2000))
assert(robot.mujoco_compute_pd_milli(500, 100, 200) == 780 and robot.mujoco_compute_pd_milli(-500, 100, 200) == -1000)
assert(robot.mujoco_encode_driver_submit(7, 1000000, 2000) == nil)
local _mj = robot.mujoco_encode_driver_submit(7, 1000000, 500)
assert(_mj ~= nil and #_mj == 288 and _mj[263] == 0xe0 and _mj[264] == 0x3f)
local _mj_r40 = {}; for _i = 1, 40 do _mj_r40[_i] = 0 end; _mj_r40[9] = 16; _mj_r40[17] = 7
local _mj_dec = robot.mujoco_decode_driver_result(_mj_r40)
assert(_mj_dec ~= nil and _mj_dec.remote_status == 0 and _mj_dec.body_len == 16 and _mj_dec.echoed_seq == 7)
