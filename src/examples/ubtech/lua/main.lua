-- Complete ubtech Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/ubtech/observation")
local robot = require("uwrosv2/platform/ubtech/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["confidence"], expected["confidence"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 63, 64, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0 })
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
assert(robot.DOMAIN_DOF == 32 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DOMAIN_ENUMS.WALKER_GAIT_STAND == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("grab_demo_msgs/GraspCandidate"))
assert(robot.has_route("/ubtech/read"))
assert(robot.has_native_method('WalkerSdk::Connect') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('grab_demo_msgs'))
do
    local sub = robot.WalkerGaitLifecycleClient(client)
    local cmd = robot.WalkerGaitModeCmd.sample()
    local bad = robot.WalkerGaitModeCmd.sample(); bad.gait_mode_code = 77
    assert(not robot.WalkerGaitModeCmd.validate(bad) and robot.WalkerGaitModeCmd.encode(bad) == nil)
    local bst = sub:switch_walker_gait_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.WalkerGaitModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.WalkerGaitModeCmd.decode(w24); assert(dec ~= nil and dec.gait_mode_code == cmd.gait_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.WalkerGaitModeCmd.decode(w24) == nil)
    local ost, env32 = sub:switch_walker_gait_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.WalkerGaitModeCmd.decode(py).gait_mode_code == cmd.gait_mode_code)
end
do
    local sub = robot.WalkerLimbMotionClient(client)
    local cmd = robot.WalkerLimbJointCmd.sample()
    local bad = robot.WalkerLimbJointCmd.sample(); bad.limb_group_code = 16
    assert(not robot.WalkerLimbJointCmd.validate(bad) and robot.WalkerLimbJointCmd.encode(bad) == nil)
    local bst = sub:publish_limb_joint_target(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.WalkerLimbJointCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.WalkerLimbJointCmd.decode(w24); assert(dec ~= nil and dec.limb_group_code == cmd.limb_group_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.WalkerLimbJointCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_limb_joint_target(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.WalkerLimbJointCmd.decode(py).limb_group_code == cmd.limb_group_code)
end
do
    local sub = robot.WalkerHandGraspClient(client)
    local cmd = robot.WalkerHandGraspCmd.sample()
    local bad = robot.WalkerHandGraspCmd.sample(); bad.hand_side_code = 7
    assert(not robot.WalkerHandGraspCmd.validate(bad) and robot.WalkerHandGraspCmd.encode(bad) == nil)
    local bst = sub:execute_grasp_candidate(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.WalkerHandGraspCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.WalkerHandGraspCmd.decode(w24); assert(dec ~= nil and dec.hand_side_code == cmd.hand_side_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.WalkerHandGraspCmd.decode(w24) == nil)
    local ost, env32 = sub:execute_grasp_candidate(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.WalkerHandGraspCmd.decode(py).hand_side_code == cmd.hand_side_code)
end
do
    local sub = robot.WalkerHumanoidTelemetryClient(client)
    local cmd = robot.WalkerHumanoidTelemetry.sample()
    local bad = robot.WalkerHumanoidTelemetry.sample(); bad.gait_mode_code = 99
    assert(not robot.WalkerHumanoidTelemetry.validate(bad) and robot.WalkerHumanoidTelemetry.encode(bad) == nil)
    local bst = sub:decode_walker_telemetry(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.WalkerHumanoidTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.WalkerHumanoidTelemetry.decode(w24); assert(dec ~= nil and dec.gait_mode_code == cmd.gait_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.WalkerHumanoidTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_walker_telemetry(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.WalkerHumanoidTelemetry.decode(py).gait_mode_code == cmd.gait_mode_code)
end
local b1 = robot.WalkerLimbJointCmd.sample(); local b3 = robot.WalkerHumanoidTelemetry.sample()
local bw1 = robot.WalkerLimbJointCmd.encode(b1); local bw3 = robot.WalkerHumanoidTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.WalkerLimbJointCmd.decode(dp0.payload); local d3 = robot.WalkerHumanoidTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.limb_group_code == b1.limb_group_code and d3.gait_mode_code == b3.gait_mode_code)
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
