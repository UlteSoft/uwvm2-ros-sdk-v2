-- Complete pal Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/pal/observation")
local robot = require("uwrosv2/platform/pal/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["charge_state"], expected["charge_state"]))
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
assert(robot.DOMAIN_DOF == 14 and robot.DOMAIN_CONTROL_HZ == 200 and robot.DOMAIN_ENUMS.PAL_CHARGE_FULL == 5)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 6)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("pal_device_msgs/BatteryState"))
assert(robot.has_route("/pal/read"))
assert(robot.has_native_method('PlayMotionClient::sendGoal') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('pal_device_msgs'))
do
    local sub = robot.PalMotionManagerClient(client)
    local cmd = robot.PalPlayMotionModeCmd.sample()
    local bad = robot.PalPlayMotionModeCmd.sample(); bad.motion_preset_code = 99
    assert(not robot.PalPlayMotionModeCmd.validate(bad) and robot.PalPlayMotionModeCmd.encode(bad) == nil)
    local bst = sub:execute_play_motion_preset(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.PalPlayMotionModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.PalPlayMotionModeCmd.decode(w24); assert(dec ~= nil and dec.motion_preset_code == cmd.motion_preset_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.PalPlayMotionModeCmd.decode(w24) == nil)
    local ost, env32 = sub:execute_play_motion_preset(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.PalPlayMotionModeCmd.decode(py).motion_preset_code == cmd.motion_preset_code)
end
do
    local sub = robot.PalWholeBodyTrajClient(client)
    local cmd = robot.PalWholeBodyJointCmd.sample()
    local bad = robot.PalWholeBodyJointCmd.sample(); bad.group_idx = 12
    assert(not robot.PalWholeBodyJointCmd.validate(bad) and robot.PalWholeBodyJointCmd.encode(bad) == nil)
    local bst = sub:send_torso_and_arm_goal(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.PalWholeBodyJointCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.PalWholeBodyJointCmd.decode(w24); assert(dec ~= nil and dec.group_idx == cmd.group_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.PalWholeBodyJointCmd.decode(w24) == nil)
    local ost, env32 = sub:send_torso_and_arm_goal(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.PalWholeBodyJointCmd.decode(py).group_idx == cmd.group_idx)
end
do
    local sub = robot.PalGripperTtsClient(client)
    local cmd = robot.PalGripperSpeechCmd.sample()
    local bad = robot.PalGripperSpeechCmd.sample(); bad.gripper_op_code = 19
    assert(not robot.PalGripperSpeechCmd.validate(bad) and robot.PalGripperSpeechCmd.encode(bad) == nil)
    local bst = sub:command_gripper_and_tts(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.PalGripperSpeechCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.PalGripperSpeechCmd.decode(w24); assert(dec ~= nil and dec.gripper_op_code == cmd.gripper_op_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.PalGripperSpeechCmd.decode(w24) == nil)
    local ost, env32 = sub:command_gripper_and_tts(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.PalGripperSpeechCmd.decode(py).gripper_op_code == cmd.gripper_op_code)
end
do
    local sub = robot.PalDiagnosticsClient(client)
    local cmd = robot.PalControllerTelemetry.sample()
    local bad = robot.PalControllerTelemetry.sample(); bad.charge_level_code = 88
    assert(not robot.PalControllerTelemetry.validate(bad) and robot.PalControllerTelemetry.encode(bad) == nil)
    local bst = sub:read_battery_and_diagnostics(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.PalControllerTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.PalControllerTelemetry.decode(w24); assert(dec ~= nil and dec.charge_level_code == cmd.charge_level_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.PalControllerTelemetry.decode(w24) == nil)
    local ost, env32 = sub:read_battery_and_diagnostics(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.PalControllerTelemetry.decode(py).charge_level_code == cmd.charge_level_code)
end
local b1 = robot.PalWholeBodyJointCmd.sample(); local b3 = robot.PalControllerTelemetry.sample()
local bw1 = robot.PalWholeBodyJointCmd.encode(b1); local bw3 = robot.PalControllerTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.PalWholeBodyJointCmd.decode(dp0.payload); local d3 = robot.PalControllerTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.group_idx == b1.group_idx and d3.charge_level_code == b3.charge_level_code)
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
