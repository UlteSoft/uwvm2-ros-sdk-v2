-- Complete flexiv Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/flexiv/observation")
local robot = require("uwrosv2/platform/flexiv/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["pin"], expected["pin"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 6, 1 })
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
assert(robot.DOMAIN_DOF == 7 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.FLEXIV_MODE_IDLE == 0)
assert(robot.WIRE_TYPE_COUNT == 80 and robot.OFFICIAL_RECORD_COUNT == 80 and robot.ROUTE_COUNT == 4915)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("action_msgs/msg/GoalInfo"))
assert(robot.has_route("/dynamic_joint_states"))
assert(robot.has_native_method('Gripper.getGripperStates') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('flexiv_rdk'))
do
    local sub = robot.FlexivModeLifecycleClient(client)
    local cmd = robot.FlexivOperationalModeCmd.sample()
    local bad = robot.FlexivOperationalModeCmd.sample(); bad.rdk_mode_code = 99
    assert(not robot.FlexivOperationalModeCmd.validate(bad) and robot.FlexivOperationalModeCmd.encode(bad) == nil)
    local bst = sub:enable_and_set_rdk_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FlexivOperationalModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FlexivOperationalModeCmd.decode(w24); assert(dec ~= nil and dec.rdk_mode_code == cmd.rdk_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FlexivOperationalModeCmd.decode(w24) == nil)
    local ost, env32 = sub:enable_and_set_rdk_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FlexivOperationalModeCmd.decode(py).rdk_mode_code == cmd.rdk_mode_code)
end
do
    local sub = robot.FlexivRtTorqueMotionClient(client)
    local cmd = robot.FlexivRtJointTorqueCmd.sample()
    local bad = robot.FlexivRtJointTorqueCmd.sample(); bad.control_mode_code = 18
    assert(not robot.FlexivRtJointTorqueCmd.validate(bad) and robot.FlexivRtJointTorqueCmd.encode(bad) == nil)
    local bst = sub:stream_joint_torque_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FlexivRtJointTorqueCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FlexivRtJointTorqueCmd.decode(w24); assert(dec ~= nil and dec.control_mode_code == cmd.control_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FlexivRtJointTorqueCmd.decode(w24) == nil)
    local ost, env32 = sub:stream_joint_torque_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FlexivRtJointTorqueCmd.decode(py).control_mode_code == cmd.control_mode_code)
end
do
    local sub = robot.FlexivCartesianGripperClient(client)
    local cmd = robot.FlexivCartesianImpedanceCmd.sample()
    local bad = robot.FlexivCartesianImpedanceCmd.sample(); bad.gripper_op_code = 19
    assert(not robot.FlexivCartesianImpedanceCmd.validate(bad) and robot.FlexivCartesianImpedanceCmd.encode(bad) == nil)
    local bst = sub:set_cartesian_stiffness_and_gripper(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FlexivCartesianImpedanceCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FlexivCartesianImpedanceCmd.decode(w24); assert(dec ~= nil and dec.gripper_op_code == cmd.gripper_op_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FlexivCartesianImpedanceCmd.decode(w24) == nil)
    local ost, env32 = sub:set_cartesian_stiffness_and_gripper(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FlexivCartesianImpedanceCmd.decode(py).gripper_op_code == cmd.gripper_op_code)
end
do
    local sub = robot.FlexivRobotStatesClient(client)
    local cmd = robot.FlexivRobotStatesTelemetry.sample()
    local bad = robot.FlexivRobotStatesTelemetry.sample(); bad.rdk_mode_code = 99
    assert(not robot.FlexivRobotStatesTelemetry.validate(bad) and robot.FlexivRobotStatesTelemetry.encode(bad) == nil)
    local bst = sub:decode_robot_states_and_digital_io(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FlexivRobotStatesTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FlexivRobotStatesTelemetry.decode(w24); assert(dec ~= nil and dec.rdk_mode_code == cmd.rdk_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FlexivRobotStatesTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_robot_states_and_digital_io(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FlexivRobotStatesTelemetry.decode(py).rdk_mode_code == cmd.rdk_mode_code)
end
local b1 = robot.FlexivRtJointTorqueCmd.sample(); local b3 = robot.FlexivRobotStatesTelemetry.sample()
local bw1 = robot.FlexivRtJointTorqueCmd.encode(b1); local bw3 = robot.FlexivRobotStatesTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.FlexivRtJointTorqueCmd.decode(dp0.payload); local d3 = robot.FlexivRobotStatesTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.control_mode_code == b1.control_mode_code and d3.rdk_mode_code == b3.rdk_mode_code)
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
