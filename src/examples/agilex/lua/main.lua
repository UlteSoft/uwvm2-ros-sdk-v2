-- Complete agilex Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/agilex/observation")
local robot = require("uwrosv2/platform/agilex/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["soc"], expected["soc"]))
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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 200 and robot.DOMAIN_ENUMS.AGILEX_CTRL_IDLE == 0)
assert(robot.WIRE_TYPE_COUNT == 20 and robot.OFFICIAL_RECORD_COUNT == 20 and robot.ROUTE_COUNT == 89)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("builtin_interfaces/msg/Time"))
assert(robot.has_route("/bunker_rc_state"))
assert(robot.has_native_method('ScoutBase::Connect') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('scout_msgs'))
do
    local sub = robot.AgilexChassisModeClient(client)
    local cmd = robot.AgilexChassisModeCmd.sample()
    local bad = robot.AgilexChassisModeCmd.sample(); bad.ctrl_mode_code = 42
    assert(not robot.AgilexChassisModeCmd.validate(bad) and robot.AgilexChassisModeCmd.encode(bad) == nil)
    local bst = sub:enable_can_control_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AgilexChassisModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AgilexChassisModeCmd.decode(w24); assert(dec ~= nil and dec.ctrl_mode_code == cmd.ctrl_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AgilexChassisModeCmd.decode(w24) == nil)
    local ost, env32 = sub:enable_can_control_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AgilexChassisModeCmd.decode(py).ctrl_mode_code == cmd.ctrl_mode_code)
end
do
    local sub = robot.AgilexMobilityArmClient(client)
    local cmd = robot.AgilexTwistArmCmd.sample()
    local bad = robot.AgilexTwistArmCmd.sample(); bad.drive_mode_code = 15
    assert(not robot.AgilexTwistArmCmd.validate(bad) and robot.AgilexTwistArmCmd.encode(bad) == nil)
    local bst = sub:send_motion_twist_or_joint(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AgilexTwistArmCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AgilexTwistArmCmd.decode(w24); assert(dec ~= nil and dec.drive_mode_code == cmd.drive_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AgilexTwistArmCmd.decode(w24) == nil)
    local ost, env32 = sub:send_motion_twist_or_joint(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AgilexTwistArmCmd.decode(py).drive_mode_code == cmd.drive_mode_code)
end
do
    local sub = robot.AgilexPiperGripperClient(client)
    local cmd = robot.AgilexPiperGripperCmd.sample()
    local bad = robot.AgilexPiperGripperCmd.sample(); bad.gripper_enable_flag = 5
    assert(not robot.AgilexPiperGripperCmd.validate(bad) and robot.AgilexPiperGripperCmd.encode(bad) == nil)
    local bst = sub:set_gripper_and_lights(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AgilexPiperGripperCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AgilexPiperGripperCmd.decode(w24); assert(dec ~= nil and dec.gripper_enable_flag == cmd.gripper_enable_flag)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AgilexPiperGripperCmd.decode(w24) == nil)
    local ost, env32 = sub:set_gripper_and_lights(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AgilexPiperGripperCmd.decode(py).gripper_enable_flag == cmd.gripper_enable_flag)
end
do
    local sub = robot.AgilexPlatformTelemetryClient(client)
    local cmd = robot.AgilexPlatformTelemetry.sample()
    local bad = robot.AgilexPlatformTelemetry.sample(); bad.ctrl_mode_code = 22
    assert(not robot.AgilexPlatformTelemetry.validate(bad) and robot.AgilexPlatformTelemetry.encode(bad) == nil)
    local bst = sub:decode_bms_and_motion(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AgilexPlatformTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AgilexPlatformTelemetry.decode(w24); assert(dec ~= nil and dec.ctrl_mode_code == cmd.ctrl_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AgilexPlatformTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_bms_and_motion(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AgilexPlatformTelemetry.decode(py).ctrl_mode_code == cmd.ctrl_mode_code)
end
local b1 = robot.AgilexTwistArmCmd.sample(); local b3 = robot.AgilexPlatformTelemetry.sample()
local bw1 = robot.AgilexTwistArmCmd.encode(b1); local bw3 = robot.AgilexPlatformTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.AgilexTwistArmCmd.decode(dp0.payload); local d3 = robot.AgilexPlatformTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.drive_mode_code == b1.drive_mode_code and d3.ctrl_mode_code == b3.ctrl_mode_code)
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
