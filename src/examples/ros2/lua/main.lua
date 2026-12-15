-- Complete ros2 Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/ros2/observation")
local robot = require("uwrosv2/platform/ros2/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["sec"], expected["sec"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0 })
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
assert(robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DOMAIN_ENUMS.ROS2_LC_UNCONFIGURED == 1)
assert(robot.WIRE_TYPE_COUNT == 6 and robot.OFFICIAL_RECORD_COUNT == 21 and robot.ROUTE_COUNT == 17)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("builtin_interfaces/Duration"))
assert(robot.has_route("/ros2/read"))
assert(robot.has_native_method('rclcpp::Node::create_publisher') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('rclcpp'))
do
    local sub = robot.Ros2LifecycleNodeClient(client)
    local cmd = robot.Ros2LifecycleTransitionCmd.sample()
    local bad = robot.Ros2LifecycleTransitionCmd.sample(); bad.transition_id = 99
    assert(not robot.Ros2LifecycleTransitionCmd.validate(bad) and robot.Ros2LifecycleTransitionCmd.encode(bad) == nil)
    local bst = sub:trigger_lifecycle_transition(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.Ros2LifecycleTransitionCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.Ros2LifecycleTransitionCmd.decode(w24); assert(dec ~= nil and dec.transition_id == cmd.transition_id)
    w24[1] = (w24[1] + 1) % 256; assert(robot.Ros2LifecycleTransitionCmd.decode(w24) == nil)
    local ost, env32 = sub:trigger_lifecycle_transition(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.Ros2LifecycleTransitionCmd.decode(py).transition_id == cmd.transition_id)
end
do
    local sub = robot.Ros2QosPublisherClient(client)
    local cmd = robot.Ros2QosPublishCmd.sample()
    local bad = robot.Ros2QosPublishCmd.sample(); bad.reliability_code = 19
    assert(not robot.Ros2QosPublishCmd.validate(bad) and robot.Ros2QosPublishCmd.encode(bad) == nil)
    local bst = sub:publish_with_qos_profile(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.Ros2QosPublishCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.Ros2QosPublishCmd.decode(w24); assert(dec ~= nil and dec.reliability_code == cmd.reliability_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.Ros2QosPublishCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_with_qos_profile(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.Ros2QosPublishCmd.decode(py).reliability_code == cmd.reliability_code)
end
do
    local sub = robot.Ros2ActionServiceClient(client)
    local cmd = robot.Ros2ActionGoalCmd.sample()
    local bad = robot.Ros2ActionGoalCmd.sample(); bad.goal_op_code = 28
    assert(not robot.Ros2ActionGoalCmd.validate(bad) and robot.Ros2ActionGoalCmd.encode(bad) == nil)
    local bst = sub:send_goal_or_cancel_action(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.Ros2ActionGoalCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.Ros2ActionGoalCmd.decode(w24); assert(dec ~= nil and dec.goal_op_code == cmd.goal_op_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.Ros2ActionGoalCmd.decode(w24) == nil)
    local ost, env32 = sub:send_goal_or_cancel_action(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.Ros2ActionGoalCmd.decode(py).goal_op_code == cmd.goal_op_code)
end
do
    local sub = robot.Ros2ExecutorTelemetryClient(client)
    local cmd = robot.Ros2ExecutorTelemetry.sample()
    local bad = robot.Ros2ExecutorTelemetry.sample(); bad.lifecycle_state_id = 77
    assert(not robot.Ros2ExecutorTelemetry.validate(bad) and robot.Ros2ExecutorTelemetry.encode(bad) == nil)
    local bst = sub:read_duration_and_qos_metrics(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.Ros2ExecutorTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.Ros2ExecutorTelemetry.decode(w24); assert(dec ~= nil and dec.lifecycle_state_id == cmd.lifecycle_state_id)
    w24[1] = (w24[1] + 1) % 256; assert(robot.Ros2ExecutorTelemetry.decode(w24) == nil)
    local ost, env32 = sub:read_duration_and_qos_metrics(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.Ros2ExecutorTelemetry.decode(py).lifecycle_state_id == cmd.lifecycle_state_id)
end
local b1 = robot.Ros2QosPublishCmd.sample(); local b3 = robot.Ros2ExecutorTelemetry.sample()
local bw1 = robot.Ros2QosPublishCmd.encode(b1); local bw3 = robot.Ros2ExecutorTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.Ros2QosPublishCmd.decode(dp0.payload); local d3 = robot.Ros2ExecutorTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.reliability_code == b1.reliability_code and d3.lifecycle_state_id == b3.lifecycle_state_id)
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
