-- Complete elephant Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/elephant/observation")
local robot = require("uwrosv2/platform/elephant/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["status"], expected["status"]))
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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DOMAIN_ENUMS.MYCOBOT_POWER_OFF == 0)
assert(robot.WIRE_TYPE_COUNT == 196 and robot.OFFICIAL_RECORD_COUNT == 196 and robot.ROUTE_COUNT == 12161)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("action_msgs/msg/GoalInfo"))
assert(robot.has_route("/battery_status"))
assert(robot.has_native_method('ChassisControl/close') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('vendor_native'))
do
    local sub = robot.MyCobotPowerServoClient(client)
    local cmd = robot.MyCobotPowerModeCmd.sample()
    local bad = robot.MyCobotPowerModeCmd.sample(); bad.power_on_bit = 8
    assert(not robot.MyCobotPowerModeCmd.validate(bad) and robot.MyCobotPowerModeCmd.encode(bad) == nil)
    local bst = sub:power_on_and_enable_fresh_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.MyCobotPowerModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.MyCobotPowerModeCmd.decode(w24); assert(dec ~= nil and dec.power_on_bit == cmd.power_on_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.MyCobotPowerModeCmd.decode(w24) == nil)
    local ost, env32 = sub:power_on_and_enable_fresh_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.MyCobotPowerModeCmd.decode(py).power_on_bit == cmd.power_on_bit)
end
do
    local sub = robot.MyCobotJointAnglesClient(client)
    local cmd = robot.MyCobotAnglesSpeedCmd.sample()
    local bad = robot.MyCobotAnglesSpeedCmd.sample(); bad.servo_id = 32
    assert(not robot.MyCobotAnglesSpeedCmd.validate(bad) and robot.MyCobotAnglesSpeedCmd.encode(bad) == nil)
    local bst = sub:send_joint_angles(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.MyCobotAnglesSpeedCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.MyCobotAnglesSpeedCmd.decode(w24); assert(dec ~= nil and dec.servo_id == cmd.servo_id)
    w24[1] = (w24[1] + 1) % 256; assert(robot.MyCobotAnglesSpeedCmd.decode(w24) == nil)
    local ost, env32 = sub:send_joint_angles(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.MyCobotAnglesSpeedCmd.decode(py).servo_id == cmd.servo_id)
end
do
    local sub = robot.MyCobotGripperPumpClient(client)
    local cmd = robot.MyCobotGripperIoCmd.sample()
    local bad = robot.MyCobotGripperIoCmd.sample(); bad.gripper_state_code = 7
    assert(not robot.MyCobotGripperIoCmd.validate(bad) and robot.MyCobotGripperIoCmd.encode(bad) == nil)
    local bst = sub:control_gripper_and_pump(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.MyCobotGripperIoCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.MyCobotGripperIoCmd.decode(w24); assert(dec ~= nil and dec.gripper_state_code == cmd.gripper_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.MyCobotGripperIoCmd.decode(w24) == nil)
    local ost, env32 = sub:control_gripper_and_pump(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.MyCobotGripperIoCmd.decode(py).gripper_state_code == cmd.gripper_state_code)
end
do
    local sub = robot.MyCobotStatusTelemetryClient(client)
    local cmd = robot.MyCobotStatusTelemetry.sample()
    local bad = robot.MyCobotStatusTelemetry.sample(); bad.power_status_bit = 9
    assert(not robot.MyCobotStatusTelemetry.validate(bad) and robot.MyCobotStatusTelemetry.encode(bad) == nil)
    local bst = sub:decode_pump_and_servo_state(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.MyCobotStatusTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.MyCobotStatusTelemetry.decode(w24); assert(dec ~= nil and dec.power_status_bit == cmd.power_status_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.MyCobotStatusTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_pump_and_servo_state(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.MyCobotStatusTelemetry.decode(py).power_status_bit == cmd.power_status_bit)
end
local b1 = robot.MyCobotAnglesSpeedCmd.sample(); local b3 = robot.MyCobotStatusTelemetry.sample()
local bw1 = robot.MyCobotAnglesSpeedCmd.encode(b1); local bw3 = robot.MyCobotStatusTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.MyCobotAnglesSpeedCmd.decode(dp0.payload); local d3 = robot.MyCobotStatusTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.servo_id == b1.servo_id and d3.power_status_bit == b3.power_status_bit)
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
