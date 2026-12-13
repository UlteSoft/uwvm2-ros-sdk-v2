-- Complete ros Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/ros/observation")
local robot = require("uwrosv2/platform/ros/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["x"], expected["x"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0 })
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
assert(robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 200 and robot.DOMAIN_ENUMS.ROS_BRIDGE_INACTIVE == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 16 and robot.ROUTE_COUNT == 6)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("geometry_msgs/Quaternion"))
assert(robot.has_route("/ros/read"))
assert(robot.has_native_method('BridgeFactory::create_bridge') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('geometry_msgs'))
do
    local sub = robot.RosBridgeLifecycleClient(client)
    local cmd = robot.RosBridgeRouteModeCmd.sample()
    local bad = robot.RosBridgeRouteModeCmd.sample(); bad.bridge_dir_code = 25
    assert(not robot.RosBridgeRouteModeCmd.validate(bad) and robot.RosBridgeRouteModeCmd.encode(bad) == nil)
    local bst = sub:configure_bridge_direction(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.RosBridgeRouteModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.RosBridgeRouteModeCmd.decode(w24); assert(dec ~= nil and dec.bridge_dir_code == cmd.bridge_dir_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.RosBridgeRouteModeCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_bridge_direction(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.RosBridgeRouteModeCmd.decode(py).bridge_dir_code == cmd.bridge_dir_code)
end
do
    local sub = robot.RosTf2TransformClient(client)
    local cmd = robot.RosTf2TransformFrameCmd.sample()
    local bad = robot.RosTf2TransformFrameCmd.sample(); bad.tf_static_bit = 9
    assert(not robot.RosTf2TransformFrameCmd.validate(bad) and robot.RosTf2TransformFrameCmd.encode(bad) == nil)
    local bst = sub:broadcast_transform_quaternion(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.RosTf2TransformFrameCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.RosTf2TransformFrameCmd.decode(w24); assert(dec ~= nil and dec.tf_static_bit == cmd.tf_static_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.RosTf2TransformFrameCmd.decode(w24) == nil)
    local ost, env32 = sub:broadcast_transform_quaternion(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.RosTf2TransformFrameCmd.decode(py).tf_static_bit == cmd.tf_static_bit)
end
do
    local sub = robot.RosRelayChannelClient(client)
    local cmd = robot.RosRelayTopicCmd.sample()
    local bad = robot.RosRelayTopicCmd.sample(); bad.topic_hash_mod = -5
    assert(not robot.RosRelayTopicCmd.validate(bad) and robot.RosRelayTopicCmd.encode(bad) == nil)
    local bst = sub:transcode_and_relay_topic(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.RosRelayTopicCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.RosRelayTopicCmd.decode(w24); assert(dec ~= nil and dec.topic_hash_mod == cmd.topic_hash_mod)
    w24[1] = (w24[1] + 1) % 256; assert(robot.RosRelayTopicCmd.decode(w24) == nil)
    local ost, env32 = sub:transcode_and_relay_topic(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.RosRelayTopicCmd.decode(py).topic_hash_mod == cmd.topic_hash_mod)
end
do
    local sub = robot.RosBridgeTelemetryClient(client)
    local cmd = robot.RosBridgeTelemetry.sample()
    local bad = robot.RosBridgeTelemetry.sample(); bad.bridge_dir_code = 44
    assert(not robot.RosBridgeTelemetry.validate(bad) and robot.RosBridgeTelemetry.encode(bad) == nil)
    local bst = sub:decode_bridge_health(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.RosBridgeTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.RosBridgeTelemetry.decode(w24); assert(dec ~= nil and dec.bridge_dir_code == cmd.bridge_dir_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.RosBridgeTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_bridge_health(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.RosBridgeTelemetry.decode(py).bridge_dir_code == cmd.bridge_dir_code)
end
local b1 = robot.RosTf2TransformFrameCmd.sample(); local b3 = robot.RosBridgeTelemetry.sample()
local bw1 = robot.RosTf2TransformFrameCmd.encode(b1); local bw3 = robot.RosBridgeTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.RosTf2TransformFrameCmd.decode(dp0.payload); local d3 = robot.RosBridgeTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.tf_static_bit == b1.tf_static_bit and d3.bridge_dir_code == b3.bridge_dir_code)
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
