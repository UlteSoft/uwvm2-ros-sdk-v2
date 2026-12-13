-- Complete nvidia-isaac-ros Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/nvidia-isaac-ros/observation")
local robot = require("uwrosv2/platform/nvidia-isaac-ros/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["rank"], expected["rank"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 128 })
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
assert(robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 120 and robot.DOMAIN_ENUMS.NITROS_GRAPH_UNCONFIGURED == 1)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("isaac_ros_tensor_list_interfaces/TensorShape"))
assert(robot.has_route("/nvidia_isaac_ros/read"))
assert(robot.has_native_method('NitrosNode::onConfigure') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('isaac_ros_nitros'))
do
    local sub = robot.NitrosGraphLifecycleClient(client)
    local cmd = robot.NitrosGraphConfigCmd.sample()
    local bad = robot.NitrosGraphConfigCmd.sample(); bad.graph_state_req = 99
    assert(not robot.NitrosGraphConfigCmd.validate(bad) and robot.NitrosGraphConfigCmd.encode(bad) == nil)
    local bst = sub:activate_nitros_pipeline(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.NitrosGraphConfigCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.NitrosGraphConfigCmd.decode(w24); assert(dec ~= nil and dec.graph_state_req == cmd.graph_state_req)
    w24[1] = (w24[1] + 1) % 256; assert(robot.NitrosGraphConfigCmd.decode(w24) == nil)
    local ost, env32 = sub:activate_nitros_pipeline(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.NitrosGraphConfigCmd.decode(py).graph_state_req == cmd.graph_state_req)
end
do
    local sub = robot.VisualSlamTrackingClient(client)
    local cmd = robot.VisualSlamPoseQueryCmd.sample()
    local bad = robot.VisualSlamPoseQueryCmd.sample(); bad.tracking_op_code = 44
    assert(not robot.VisualSlamPoseQueryCmd.validate(bad) and robot.VisualSlamPoseQueryCmd.encode(bad) == nil)
    local bst = sub:run_visual_slam_reset(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.VisualSlamPoseQueryCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.VisualSlamPoseQueryCmd.decode(w24); assert(dec ~= nil and dec.tracking_op_code == cmd.tracking_op_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.VisualSlamPoseQueryCmd.decode(w24) == nil)
    local ost, env32 = sub:run_visual_slam_reset(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.VisualSlamPoseQueryCmd.decode(py).tracking_op_code == cmd.tracking_op_code)
end
do
    local sub = robot.NvbloxReconstructionClient(client)
    local cmd = robot.NvbloxMeshSliceCmd.sample()
    local bad = robot.NvbloxMeshSliceCmd.sample(); bad.esdf_slice_enable = 6
    assert(not robot.NvbloxMeshSliceCmd.validate(bad) and robot.NvbloxMeshSliceCmd.encode(bad) == nil)
    local bst = sub:update_nvblox_esdf_slice(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.NvbloxMeshSliceCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.NvbloxMeshSliceCmd.decode(w24); assert(dec ~= nil and dec.esdf_slice_enable == cmd.esdf_slice_enable)
    w24[1] = (w24[1] + 1) % 256; assert(robot.NvbloxMeshSliceCmd.decode(w24) == nil)
    local ost, env32 = sub:update_nvblox_esdf_slice(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.NvbloxMeshSliceCmd.decode(py).esdf_slice_enable == cmd.esdf_slice_enable)
end
do
    local sub = robot.NitrosPerfTelemetryClient(client)
    local cmd = robot.NitrosPerfTelemetry.sample()
    local bad = robot.NitrosPerfTelemetry.sample(); bad.vslam_state_code = 77
    assert(not robot.NitrosPerfTelemetry.validate(bad) and robot.NitrosPerfTelemetry.encode(bad) == nil)
    local bst = sub:decode_tensor_and_slam_metrics(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.NitrosPerfTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.NitrosPerfTelemetry.decode(w24); assert(dec ~= nil and dec.vslam_state_code == cmd.vslam_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.NitrosPerfTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_tensor_and_slam_metrics(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.NitrosPerfTelemetry.decode(py).vslam_state_code == cmd.vslam_state_code)
end
local b1 = robot.VisualSlamPoseQueryCmd.sample(); local b3 = robot.NitrosPerfTelemetry.sample()
local bw1 = robot.VisualSlamPoseQueryCmd.encode(b1); local bw3 = robot.NitrosPerfTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.VisualSlamPoseQueryCmd.decode(dp0.payload); local d3 = robot.NitrosPerfTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.tracking_op_code == b1.tracking_op_code and d3.vslam_state_code == b3.vslam_state_code)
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
