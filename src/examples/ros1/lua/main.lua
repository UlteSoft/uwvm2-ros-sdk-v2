-- Complete ros1 Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/ros1/observation")
local robot = require("uwrosv2/platform/ros1/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["data_sec"], expected["data_sec"]))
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
assert(robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 200 and robot.DOMAIN_ENUMS.ROS1_NODE_STOPPED == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 20 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("std_msgs/Time"))
assert(robot.has_route("/ros1/read"))
assert(robot.has_native_method('ros::init') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('roscpp'))
do
    local sub = robot.Ros1NodeHandleClient(client)
    local cmd = robot.Ros1NodeLifecycleCmd.sample()
    local bad = robot.Ros1NodeLifecycleCmd.sample(); bad.spin_mode_code = 18
    assert(not robot.Ros1NodeLifecycleCmd.validate(bad) and robot.Ros1NodeLifecycleCmd.encode(bad) == nil)
    local bst = sub:init_node_handle_and_rate(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.Ros1NodeLifecycleCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.Ros1NodeLifecycleCmd.decode(w24); assert(dec ~= nil and dec.spin_mode_code == cmd.spin_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.Ros1NodeLifecycleCmd.decode(w24) == nil)
    local ost, env32 = sub:init_node_handle_and_rate(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.Ros1NodeLifecycleCmd.decode(py).spin_mode_code == cmd.spin_mode_code)
end
do
    local sub = robot.Ros1TopicPublisherClient(client)
    local cmd = robot.Ros1TopicPublishCmd.sample()
    local bad = robot.Ros1TopicPublishCmd.sample(); bad.queue_size_msgs = 20000
    assert(not robot.Ros1TopicPublishCmd.validate(bad) and robot.Ros1TopicPublishCmd.encode(bad) == nil)
    local bst = sub:publish_ros1_message(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.Ros1TopicPublishCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.Ros1TopicPublishCmd.decode(w24); assert(dec ~= nil and dec.queue_size_msgs == cmd.queue_size_msgs)
    w24[1] = (w24[1] + 1) % 256; assert(robot.Ros1TopicPublishCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_ros1_message(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.Ros1TopicPublishCmd.decode(py).queue_size_msgs == cmd.queue_size_msgs)
end
do
    local sub = robot.Ros1ServiceActionClient(client)
    local cmd = robot.Ros1ServiceGoalCmd.sample()
    local bad = robot.Ros1ServiceGoalCmd.sample(); bad.rpc_kind_code = 25
    assert(not robot.Ros1ServiceGoalCmd.validate(bad) and robot.Ros1ServiceGoalCmd.encode(bad) == nil)
    local bst = sub:call_service_or_action_goal(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.Ros1ServiceGoalCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.Ros1ServiceGoalCmd.decode(w24); assert(dec ~= nil and dec.rpc_kind_code == cmd.rpc_kind_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.Ros1ServiceGoalCmd.decode(w24) == nil)
    local ost, env32 = sub:call_service_or_action_goal(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.Ros1ServiceGoalCmd.decode(py).rpc_kind_code == cmd.rpc_kind_code)
end
do
    local sub = robot.Ros1GraphTelemetryClient(client)
    local cmd = robot.Ros1MasterGraphTelemetry.sample()
    local bad = robot.Ros1MasterGraphTelemetry.sample(); bad.node_state_code = 77
    assert(not robot.Ros1MasterGraphTelemetry.validate(bad) and robot.Ros1MasterGraphTelemetry.encode(bad) == nil)
    local bst = sub:decode_ros1_time_and_stats(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.Ros1MasterGraphTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.Ros1MasterGraphTelemetry.decode(w24); assert(dec ~= nil and dec.node_state_code == cmd.node_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.Ros1MasterGraphTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_ros1_time_and_stats(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.Ros1MasterGraphTelemetry.decode(py).node_state_code == cmd.node_state_code)
end
local b1 = robot.Ros1TopicPublishCmd.sample(); local b3 = robot.Ros1MasterGraphTelemetry.sample()
local bw1 = robot.Ros1TopicPublishCmd.encode(b1); local bw3 = robot.Ros1MasterGraphTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.Ros1TopicPublishCmd.decode(dp0.payload); local d3 = robot.Ros1MasterGraphTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.queue_size_msgs == b1.queue_size_msgs and d3.node_state_code == b3.node_state_code)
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
