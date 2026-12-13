-- Complete ufactory Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/ufactory/observation")
local robot = require("uwrosv2/platform/ufactory/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["digital_1"], expected["digital_1"]))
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
assert(robot.DOMAIN_DOF == 7 and robot.DOMAIN_CONTROL_HZ == 250 and robot.DOMAIN_ENUMS.XARM_MODE_POS_TRAJ == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 20 and robot.ROUTE_COUNT == 6)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("xarm_msgs/IOState"))
assert(robot.has_route("/ufactory/read"))
assert(robot.has_native_method('XArmAPI::motion_enable') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('xarm_msgs'))
do
    local sub = robot.XArmMotionStateClient(client)
    local cmd = robot.XArmAxisStateModeCmd.sample()
    local bad = robot.XArmAxisStateModeCmd.sample(); bad.motion_enable_bit = 9
    assert(not robot.XArmAxisStateModeCmd.validate(bad) and robot.XArmAxisStateModeCmd.encode(bad) == nil)
    local bst = sub:enable_and_configure_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.XArmAxisStateModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.XArmAxisStateModeCmd.decode(w24); assert(dec ~= nil and dec.motion_enable_bit == cmd.motion_enable_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.XArmAxisStateModeCmd.decode(w24) == nil)
    local ost, env32 = sub:enable_and_configure_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.XArmAxisStateModeCmd.decode(py).motion_enable_bit == cmd.motion_enable_bit)
end
do
    local sub = robot.XArmServoMotionClient(client)
    local cmd = robot.XArmServoJointCmd.sample()
    local bad = robot.XArmServoJointCmd.sample(); bad.servo_stream_bit = 8
    assert(not robot.XArmServoJointCmd.validate(bad) and robot.XArmServoJointCmd.encode(bad) == nil)
    local bst = sub:send_servo_joint_setpoint(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.XArmServoJointCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.XArmServoJointCmd.decode(w24); assert(dec ~= nil and dec.servo_stream_bit == cmd.servo_stream_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.XArmServoJointCmd.decode(w24) == nil)
    local ost, env32 = sub:send_servo_joint_setpoint(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.XArmServoJointCmd.decode(py).servo_stream_bit == cmd.servo_stream_bit)
end
do
    local sub = robot.XArmGripperCioClient(client)
    local cmd = robot.XArmGripperIoCmd.sample()
    local bad = robot.XArmGripperIoCmd.sample(); bad.gripper_enable_bit = 6
    assert(not robot.XArmGripperIoCmd.validate(bad) and robot.XArmGripperIoCmd.encode(bad) == nil)
    local bst = sub:control_gripper_and_gpio(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.XArmGripperIoCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.XArmGripperIoCmd.decode(w24); assert(dec ~= nil and dec.gripper_enable_bit == cmd.gripper_enable_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.XArmGripperIoCmd.decode(w24) == nil)
    local ost, env32 = sub:control_gripper_and_gpio(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.XArmGripperIoCmd.decode(py).gripper_enable_bit == cmd.gripper_enable_bit)
end
do
    local sub = robot.XArmRealtimeTelemetryClient(client)
    local cmd = robot.XArmRealtimeTelemetry.sample()
    local bad = robot.XArmRealtimeTelemetry.sample(); bad.err_code = 4096
    assert(not robot.XArmRealtimeTelemetry.validate(bad) and robot.XArmRealtimeTelemetry.encode(bad) == nil)
    local bst = sub:decode_io_and_error_state(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.XArmRealtimeTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.XArmRealtimeTelemetry.decode(w24); assert(dec ~= nil and dec.err_code == cmd.err_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.XArmRealtimeTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_io_and_error_state(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.XArmRealtimeTelemetry.decode(py).err_code == cmd.err_code)
end
local b1 = robot.XArmServoJointCmd.sample(); local b3 = robot.XArmRealtimeTelemetry.sample()
local bw1 = robot.XArmServoJointCmd.encode(b1); local bw3 = robot.XArmRealtimeTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.XArmServoJointCmd.decode(dp0.payload); local d3 = robot.XArmRealtimeTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.servo_stream_bit == b1.servo_stream_bit and d3.err_code == b3.err_code)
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
