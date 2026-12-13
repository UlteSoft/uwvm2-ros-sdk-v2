-- Complete leju Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/leju/observation")
local robot = require("uwrosv2/platform/leju/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["voltage"], expected["voltage"]))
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
assert(robot.DOMAIN_DOF == 28 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DOMAIN_ENUMS.KUAVO_PHASE_PASSIVE == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 17 and robot.ROUTE_COUNT == 6)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("kuavo_msgs/BatteryInfo"))
assert(robot.has_route("/leju/read"))
assert(robot.has_native_method('KuavoRobot::init') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('kuavo_msgs'))
do
    local sub = robot.KuavoPhaseLifecycleClient(client)
    local cmd = robot.KuavoPhaseModeCmd.sample()
    local bad = robot.KuavoPhaseModeCmd.sample(); bad.gait_phase_code = 77
    assert(not robot.KuavoPhaseModeCmd.validate(bad) and robot.KuavoPhaseModeCmd.encode(bad) == nil)
    local bst = sub:change_gait_phase_and_arm_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KuavoPhaseModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KuavoPhaseModeCmd.decode(w24); assert(dec ~= nil and dec.gait_phase_code == cmd.gait_phase_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KuavoPhaseModeCmd.decode(w24) == nil)
    local ost, env32 = sub:change_gait_phase_and_arm_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KuavoPhaseModeCmd.decode(py).gait_phase_code == cmd.gait_phase_code)
end
do
    local sub = robot.KuavoWholeBodyMotionClient(client)
    local cmd = robot.KuavoWholeBodyJointCmd.sample()
    local bad = robot.KuavoWholeBodyJointCmd.sample(); bad.joint_slot_idx = 64
    assert(not robot.KuavoWholeBodyJointCmd.validate(bad) and robot.KuavoWholeBodyJointCmd.encode(bad) == nil)
    local bst = sub:publish_whole_body_cmd(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KuavoWholeBodyJointCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KuavoWholeBodyJointCmd.decode(w24); assert(dec ~= nil and dec.joint_slot_idx == cmd.joint_slot_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KuavoWholeBodyJointCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_whole_body_cmd(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KuavoWholeBodyJointCmd.decode(py).joint_slot_idx == cmd.joint_slot_idx)
end
do
    local sub = robot.KuavoDexHandHeadClient(client)
    local cmd = robot.KuavoDexHandHeadCmd.sample()
    local bad = robot.KuavoDexHandHeadCmd.sample(); bad.hand_side_code = 6
    assert(not robot.KuavoDexHandHeadCmd.validate(bad) and robot.KuavoDexHandHeadCmd.encode(bad) == nil)
    local bst = sub:control_dex_hand_and_head(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KuavoDexHandHeadCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KuavoDexHandHeadCmd.decode(w24); assert(dec ~= nil and dec.hand_side_code == cmd.hand_side_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KuavoDexHandHeadCmd.decode(w24) == nil)
    local ost, env32 = sub:control_dex_hand_and_head(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KuavoDexHandHeadCmd.decode(py).hand_side_code == cmd.hand_side_code)
end
do
    local sub = robot.KuavoHumanoidTelemetryClient(client)
    local cmd = robot.KuavoHumanoidTelemetry.sample()
    local bad = robot.KuavoHumanoidTelemetry.sample(); bad.gait_phase_code = 99
    assert(not robot.KuavoHumanoidTelemetry.validate(bad) and robot.KuavoHumanoidTelemetry.encode(bad) == nil)
    local bst = sub:read_battery_and_sensors(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KuavoHumanoidTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KuavoHumanoidTelemetry.decode(w24); assert(dec ~= nil and dec.gait_phase_code == cmd.gait_phase_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KuavoHumanoidTelemetry.decode(w24) == nil)
    local ost, env32 = sub:read_battery_and_sensors(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KuavoHumanoidTelemetry.decode(py).gait_phase_code == cmd.gait_phase_code)
end
local b1 = robot.KuavoWholeBodyJointCmd.sample(); local b3 = robot.KuavoHumanoidTelemetry.sample()
local bw1 = robot.KuavoWholeBodyJointCmd.encode(b1); local bw3 = robot.KuavoHumanoidTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.KuavoWholeBodyJointCmd.decode(dp0.payload); local d3 = robot.KuavoHumanoidTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.joint_slot_idx == b1.joint_slot_idx and d3.gait_phase_code == b3.gait_phase_code)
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
