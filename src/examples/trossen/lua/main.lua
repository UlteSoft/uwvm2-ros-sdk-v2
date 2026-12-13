-- Complete trossen Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/trossen/observation")
local robot = require("uwrosv2/platform/trossen/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["temps"], expected["temps"]))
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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 200 and robot.DOMAIN_ENUMS.INTERBOTIX_OP_POSITION == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 19 and robot.ROUTE_COUNT == 6)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("interbotix_xs_msgs/JointTemps"))
assert(robot.has_route("/trossen/read"))
assert(robot.has_native_method('InterbotixManipulatorXS::start_robot') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('interbotix_xs_msgs'))
do
    local sub = robot.InterbotixModeConfigClient(client)
    local cmd = robot.InterbotixOperatingModeCmd.sample()
    local bad = robot.InterbotixOperatingModeCmd.sample(); bad.cmd_target_type = 19
    assert(not robot.InterbotixOperatingModeCmd.validate(bad) and robot.InterbotixOperatingModeCmd.encode(bad) == nil)
    local bst = sub:set_operating_mode_and_torque(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.InterbotixOperatingModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.InterbotixOperatingModeCmd.decode(w24); assert(dec ~= nil and dec.cmd_target_type == cmd.cmd_target_type)
    w24[1] = (w24[1] + 1) % 256; assert(robot.InterbotixOperatingModeCmd.decode(w24) == nil)
    local ost, env32 = sub:set_operating_mode_and_torque(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.InterbotixOperatingModeCmd.decode(py).cmd_target_type == cmd.cmd_target_type)
end
do
    local sub = robot.InterbotixJointGroupClient(client)
    local cmd = robot.InterbotixJointGroupCmd.sample()
    local bad = robot.InterbotixJointGroupCmd.sample(); bad.group_idx = 18
    assert(not robot.InterbotixJointGroupCmd.validate(bad) and robot.InterbotixJointGroupCmd.encode(bad) == nil)
    local bst = sub:publish_joint_group_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.InterbotixJointGroupCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.InterbotixJointGroupCmd.decode(w24); assert(dec ~= nil and dec.group_idx == cmd.group_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.InterbotixJointGroupCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_joint_group_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.InterbotixJointGroupCmd.decode(py).group_idx == cmd.group_idx)
end
do
    local sub = robot.InterbotixGripperPwmClient(client)
    local cmd = robot.InterbotixGripperPwmCmd.sample()
    local bad = robot.InterbotixGripperPwmCmd.sample(); bad.gripper_mode_code = 20
    assert(not robot.InterbotixGripperPwmCmd.validate(bad) and robot.InterbotixGripperPwmCmd.encode(bad) == nil)
    local bst = sub:actuate_gripper_pwm(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.InterbotixGripperPwmCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.InterbotixGripperPwmCmd.decode(w24); assert(dec ~= nil and dec.gripper_mode_code == cmd.gripper_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.InterbotixGripperPwmCmd.decode(w24) == nil)
    local ost, env32 = sub:actuate_gripper_pwm(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.InterbotixGripperPwmCmd.decode(py).gripper_mode_code == cmd.gripper_mode_code)
end
do
    local sub = robot.InterbotixArmTelemetryClient(client)
    local cmd = robot.InterbotixArmTelemetry.sample()
    local bad = robot.InterbotixArmTelemetry.sample(); bad.joint_count = 32
    assert(not robot.InterbotixArmTelemetry.validate(bad) and robot.InterbotixArmTelemetry.encode(bad) == nil)
    local bst = sub:read_joint_temps_and_loads(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.InterbotixArmTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.InterbotixArmTelemetry.decode(w24); assert(dec ~= nil and dec.joint_count == cmd.joint_count)
    w24[1] = (w24[1] + 1) % 256; assert(robot.InterbotixArmTelemetry.decode(w24) == nil)
    local ost, env32 = sub:read_joint_temps_and_loads(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.InterbotixArmTelemetry.decode(py).joint_count == cmd.joint_count)
end
local b1 = robot.InterbotixJointGroupCmd.sample(); local b3 = robot.InterbotixArmTelemetry.sample()
local bw1 = robot.InterbotixJointGroupCmd.encode(b1); local bw3 = robot.InterbotixArmTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.InterbotixJointGroupCmd.decode(dp0.payload); local d3 = robot.InterbotixArmTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.group_idx == b1.group_idx and d3.joint_count == b3.joint_count)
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
