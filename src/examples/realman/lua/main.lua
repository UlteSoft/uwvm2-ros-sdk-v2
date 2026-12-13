-- Complete realman Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/realman/observation")
local robot = require("uwrosv2/platform/realman/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["joint_error"], expected["joint_error"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 1, 2, 2 })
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
assert(robot.DOMAIN_DOF == 7 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DOMAIN_ENUMS.REALMAN_ARM_DISABLED == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("rm_ros_interfaces/Jointerrorcode"))
assert(robot.has_route("/realman/read"))
assert(robot.has_native_method('RM_Arm::rm_create_robot_arm') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('rm_ros_interfaces'))
do
    local sub = robot.RealmanArmStateClient(client)
    local cmd = robot.RealmanArmEnableCmd.sample()
    local bad = robot.RealmanArmEnableCmd.sample(); bad.arm_enable_bit = 8
    assert(not robot.RealmanArmEnableCmd.validate(bad) and robot.RealmanArmEnableCmd.encode(bad) == nil)
    local bst = sub:set_arm_power_and_collision(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.RealmanArmEnableCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.RealmanArmEnableCmd.decode(w24); assert(dec ~= nil and dec.arm_enable_bit == cmd.arm_enable_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.RealmanArmEnableCmd.decode(w24) == nil)
    local ost, env32 = sub:set_arm_power_and_collision(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.RealmanArmEnableCmd.decode(py).arm_enable_bit == cmd.arm_enable_bit)
end
do
    local sub = robot.RealmanCanfdMoveClient(client)
    local cmd = robot.RealmanMoveJServoCmd.sample()
    local bad = robot.RealmanMoveJServoCmd.sample(); bad.cmd_kind_code = 18
    assert(not robot.RealmanMoveJServoCmd.validate(bad) and robot.RealmanMoveJServoCmd.encode(bad) == nil)
    local bst = sub:send_movej_canfd(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.RealmanMoveJServoCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.RealmanMoveJServoCmd.decode(w24); assert(dec ~= nil and dec.cmd_kind_code == cmd.cmd_kind_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.RealmanMoveJServoCmd.decode(w24) == nil)
    local ost, env32 = sub:send_movej_canfd(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.RealmanMoveJServoCmd.decode(py).cmd_kind_code == cmd.cmd_kind_code)
end
do
    local sub = robot.RealmanForceGripperClient(client)
    local cmd = robot.RealmanForceGripperCmd.sample()
    local bad = robot.RealmanForceGripperCmd.sample(); bad.effector_op_code = 15
    assert(not robot.RealmanForceGripperCmd.validate(bad) and robot.RealmanForceGripperCmd.encode(bad) == nil)
    local bst = sub:pick_gripper_and_zero_force(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.RealmanForceGripperCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.RealmanForceGripperCmd.decode(w24); assert(dec ~= nil and dec.effector_op_code == cmd.effector_op_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.RealmanForceGripperCmd.decode(w24) == nil)
    local ost, env32 = sub:pick_gripper_and_zero_force(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.RealmanForceGripperCmd.decode(py).effector_op_code == cmd.effector_op_code)
end
do
    local sub = robot.RealmanRealtimeTelemetryClient(client)
    local cmd = robot.RealmanArmTelemetry.sample()
    local bad = robot.RealmanArmTelemetry.sample(); bad.arm_err_code = 99999
    assert(not robot.RealmanArmTelemetry.validate(bad) and robot.RealmanArmTelemetry.encode(bad) == nil)
    local bst = sub:decode_joint_error_and_state(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.RealmanArmTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.RealmanArmTelemetry.decode(w24); assert(dec ~= nil and dec.arm_err_code == cmd.arm_err_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.RealmanArmTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_joint_error_and_state(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.RealmanArmTelemetry.decode(py).arm_err_code == cmd.arm_err_code)
end
local b1 = robot.RealmanMoveJServoCmd.sample(); local b3 = robot.RealmanArmTelemetry.sample()
local bw1 = robot.RealmanMoveJServoCmd.encode(b1); local bw3 = robot.RealmanArmTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.RealmanMoveJServoCmd.decode(dp0.payload); local d3 = robot.RealmanArmTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.cmd_kind_code == b1.cmd_kind_code and d3.arm_err_code == b3.arm_err_code)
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
