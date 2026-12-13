-- Complete franka Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/franka/observation")
local robot = require("uwrosv2/platform/franka/robot")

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
check_obs({ 0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0 })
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
assert(robot.DOMAIN_DOF == 7 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.FRANKA_MODE_OTHER == 0)
assert(robot.WIRE_TYPE_COUNT == 172 and robot.OFFICIAL_RECORD_COUNT == 200 and robot.ROUTE_COUNT == 13431)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("unique_identifier_msgs/msg/UUID"))
assert(robot.has_route("/libfranka/Gripper/readOnce_2f7ea1253d54"))
assert(robot.has_native_method('franka::Torques::Torques') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('franka::ControllerMode'))
do
    local sub = robot.FrankaModeRecoveryClient(client)
    local cmd = robot.FrankaModeCmd.sample()
    local bad = robot.FrankaModeCmd.sample(); bad.robot_mode_req = 99
    assert(not robot.FrankaModeCmd.validate(bad) and robot.FrankaModeCmd.encode(bad) == nil)
    local bst = sub:recover_and_set_collision(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FrankaModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FrankaModeCmd.decode(w24); assert(dec ~= nil and dec.robot_mode_req == cmd.robot_mode_req)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FrankaModeCmd.decode(w24) == nil)
    local ost, env32 = sub:recover_and_set_collision(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FrankaModeCmd.decode(py).robot_mode_req == cmd.robot_mode_req)
end
do
    local sub = robot.FrankaArmMotionClient(client)
    local cmd = robot.FrankaJointMotionCmd.sample()
    local bad = robot.FrankaJointMotionCmd.sample(); bad.motion_type_code = 25
    assert(not robot.FrankaJointMotionCmd.validate(bad) and robot.FrankaJointMotionCmd.encode(bad) == nil)
    local bst = sub:send_rt_joint_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FrankaJointMotionCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FrankaJointMotionCmd.decode(w24); assert(dec ~= nil and dec.motion_type_code == cmd.motion_type_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FrankaJointMotionCmd.decode(w24) == nil)
    local ost, env32 = sub:send_rt_joint_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FrankaJointMotionCmd.decode(py).motion_type_code == cmd.motion_type_code)
end
do
    local sub = robot.FrankaGripperClient(client)
    local cmd = robot.FrankaGripperGraspCmd.sample()
    local bad = robot.FrankaGripperGraspCmd.sample(); bad.gripper_op_code = 16
    assert(not robot.FrankaGripperGraspCmd.validate(bad) and robot.FrankaGripperGraspCmd.encode(bad) == nil)
    local bst = sub:execute_grasp_action(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FrankaGripperGraspCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FrankaGripperGraspCmd.decode(w24); assert(dec ~= nil and dec.gripper_op_code == cmd.gripper_op_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FrankaGripperGraspCmd.decode(w24) == nil)
    local ost, env32 = sub:execute_grasp_action(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FrankaGripperGraspCmd.decode(py).gripper_op_code == cmd.gripper_op_code)
end
do
    local sub = robot.FrankaModelTelemetryClient(client)
    local cmd = robot.FrankaModelTelemetry.sample()
    local bad = robot.FrankaModelTelemetry.sample(); bad.robot_mode_state = 99
    assert(not robot.FrankaModelTelemetry.validate(bad) and robot.FrankaModelTelemetry.encode(bad) == nil)
    local bst = sub:decode_robot_state_and_elbow(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FrankaModelTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FrankaModelTelemetry.decode(w24); assert(dec ~= nil and dec.robot_mode_state == cmd.robot_mode_state)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FrankaModelTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_robot_state_and_elbow(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FrankaModelTelemetry.decode(py).robot_mode_state == cmd.robot_mode_state)
end
local b1 = robot.FrankaJointMotionCmd.sample(); local b3 = robot.FrankaModelTelemetry.sample()
local bw1 = robot.FrankaJointMotionCmd.encode(b1); local bw3 = robot.FrankaModelTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.FrankaJointMotionCmd.decode(dp0.payload); local d3 = robot.FrankaModelTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.motion_type_code == b1.motion_type_code and d3.robot_mode_state == b3.robot_mode_state)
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
