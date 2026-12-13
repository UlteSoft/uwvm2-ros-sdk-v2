-- Complete agibot Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/agibot/observation")
local robot = require("uwrosv2/platform/agibot/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["position"], expected["position"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1 })
assert(eq(robot.encode_observation(robot.sample_observation()), robot.SAMPLE_FRAME))
local env = robot.encode_command_envelope(42, {0x11, 0x22, 0x33, 0x44})
local seq, back = robot.decode_feedback_envelope(env)
assert(seq == 42 and eq(back, {0x11, 0x22, 0x33, 0x44}))
assert(robot.decode_feedback_envelope({1, 2, 3}) == nil)
local client = robot.new_client(0, 0)
assert(client:version() == robot.DEFAULT_VERSION)
assert(client:profile() == 0)
local st, enc = client:encode_wire(1, {0xaa, 0xbb}, false)
assert(st == 0 and eq(enc, {0xaa, 0xbb}))
local st2, dec = client:decode_wire(1, enc, false)
assert(st2 == 0 and eq(dec, {0xaa, 0xbb}))
assert(client:decode_observation(robot.SAMPLE_FRAME) ~= nil)
assert(robot.DOMAIN_DOF == 32 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DOMAIN_ENUMS.AIMDK_ACTION_IDLE == 0)
assert(robot.WIRE_TYPE_COUNT == 133 and robot.OFFICIAL_RECORD_COUNT == 133 and robot.ROUTE_COUNT == 358)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("aimdk_msgs/msg/AgentProperties"))
assert(robot.has_route("/agent/process_audio_output"))
assert(robot.has_native_method('AimdkClient::GetMcAction') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('aimdk_msgs'))
do
    local sub = robot.AimdkLifecycleClient(client)
    local cmd = robot.AimdkLifecycleCmd.sample()
    local bad = robot.AimdkLifecycleCmd.sample(); bad.action_mode_code = 99
    assert(not robot.AimdkLifecycleCmd.validate(bad) and robot.AimdkLifecycleCmd.encode(bad) == nil)
    local bst = sub:transition_mc_action(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AimdkLifecycleCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AimdkLifecycleCmd.decode(w24); assert(dec ~= nil and dec.action_mode_code == cmd.action_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AimdkLifecycleCmd.decode(w24) == nil)
    local ost, env32 = sub:transition_mc_action(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AimdkLifecycleCmd.decode(py).action_mode_code == cmd.action_mode_code)
end
do
    local sub = robot.AimdkWholeBodyMotionClient(client)
    local cmd = robot.AimdkWholeBodyJointCmd.sample()
    local bad = robot.AimdkWholeBodyJointCmd.sample(); bad.limb_group_idx = 20
    assert(not robot.AimdkWholeBodyJointCmd.validate(bad) and robot.AimdkWholeBodyJointCmd.encode(bad) == nil)
    local bst = sub:publish_whole_body_joints(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AimdkWholeBodyJointCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AimdkWholeBodyJointCmd.decode(w24); assert(dec ~= nil and dec.limb_group_idx == cmd.limb_group_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AimdkWholeBodyJointCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_whole_body_joints(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AimdkWholeBodyJointCmd.decode(py).limb_group_idx == cmd.limb_group_idx)
end
do
    local sub = robot.AimdkDexHandEffectorClient(client)
    local cmd = robot.AimdkDexHandCmd.sample()
    local bad = robot.AimdkDexHandCmd.sample(); bad.hand_side_code = 7
    assert(not robot.AimdkDexHandCmd.validate(bad) and robot.AimdkDexHandCmd.encode(bad) == nil)
    local bst = sub:set_dex_hand_grasp(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AimdkDexHandCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AimdkDexHandCmd.decode(w24); assert(dec ~= nil and dec.hand_side_code == cmd.hand_side_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AimdkDexHandCmd.decode(w24) == nil)
    local ost, env32 = sub:set_dex_hand_grasp(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AimdkDexHandCmd.decode(py).hand_side_code == cmd.hand_side_code)
end
do
    local sub = robot.AimdkSystemTelemetryClient(client)
    local cmd = robot.AimdkSystemTelemetry.sample()
    local bad = robot.AimdkSystemTelemetry.sample(); bad.system_state_code = 77
    assert(not robot.AimdkSystemTelemetry.validate(bad) and robot.AimdkSystemTelemetry.encode(bad) == nil)
    local bst = sub:decode_system_telemetry(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AimdkSystemTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AimdkSystemTelemetry.decode(w24); assert(dec ~= nil and dec.system_state_code == cmd.system_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AimdkSystemTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_system_telemetry(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AimdkSystemTelemetry.decode(py).system_state_code == cmd.system_state_code)
end
local b1 = robot.AimdkWholeBodyJointCmd.sample(); local b3 = robot.AimdkSystemTelemetry.sample()
local bw1 = robot.AimdkWholeBodyJointCmd.encode(b1); local bw3 = robot.AimdkSystemTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.AimdkWholeBodyJointCmd.decode(dp0.payload); local d3 = robot.AimdkSystemTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.limb_group_idx == b1.limb_group_idx and d3.system_state_code == b3.system_state_code)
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
