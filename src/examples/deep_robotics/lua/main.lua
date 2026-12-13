-- Complete deep_robotics Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/deep_robotics/observation")
local robot = require("uwrosv2/platform/deep_robotics/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["roll"], expected["roll"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0 })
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
assert(robot.DOMAIN_DOF == 12 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.DR_MODE_PASSIVE == 0)
assert(robot.WIRE_TYPE_COUNT == 44 and robot.OFFICIAL_RECORD_COUNT == 44 and robot.ROUTE_COUNT == 435)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("builtin_interfaces/msg/Time"))
assert(robot.has_route("/monitor/3145729/15728640"))
assert(robot.has_native_method('Sender::SendCmd') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('drdds'))
do
    local sub = robot.DeepRoboticsGaitModeClient(client)
    local cmd = robot.DeepRoboticsGaitModeCmd.sample()
    local bad = robot.DeepRoboticsGaitModeCmd.sample(); bad.robot_mode_code = 99
    assert(not robot.DeepRoboticsGaitModeCmd.validate(bad) and robot.DeepRoboticsGaitModeCmd.encode(bad) == nil)
    local bst = sub:set_locomotion_gait(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DeepRoboticsGaitModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DeepRoboticsGaitModeCmd.decode(w24); assert(dec ~= nil and dec.robot_mode_code == cmd.robot_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DeepRoboticsGaitModeCmd.decode(w24) == nil)
    local ost, env32 = sub:set_locomotion_gait(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DeepRoboticsGaitModeCmd.decode(py).robot_mode_code == cmd.robot_mode_code)
end
do
    local sub = robot.DeepRoboticsJointTorqueClient(client)
    local cmd = robot.DeepRoboticsJointTorqueCmd.sample()
    local bad = robot.DeepRoboticsJointTorqueCmd.sample(); bad.leg_index = 12
    assert(not robot.DeepRoboticsJointTorqueCmd.validate(bad) and robot.DeepRoboticsJointTorqueCmd.encode(bad) == nil)
    local bst = sub:send_leg_joint_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DeepRoboticsJointTorqueCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DeepRoboticsJointTorqueCmd.decode(w24); assert(dec ~= nil and dec.leg_index == cmd.leg_index)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DeepRoboticsJointTorqueCmd.decode(w24) == nil)
    local ost, env32 = sub:send_leg_joint_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DeepRoboticsJointTorqueCmd.decode(py).leg_index == cmd.leg_index)
end
do
    local sub = robot.DeepRoboticsPayloadIoClient(client)
    local cmd = robot.DeepRoboticsPayloadIoCmd.sample()
    local bad = robot.DeepRoboticsPayloadIoCmd.sample(); bad.payload_rail_bit = 6
    assert(not robot.DeepRoboticsPayloadIoCmd.validate(bad) and robot.DeepRoboticsPayloadIoCmd.encode(bad) == nil)
    local bst = sub:configure_payload_rails(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DeepRoboticsPayloadIoCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DeepRoboticsPayloadIoCmd.decode(w24); assert(dec ~= nil and dec.payload_rail_bit == cmd.payload_rail_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DeepRoboticsPayloadIoCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_payload_rails(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DeepRoboticsPayloadIoCmd.decode(py).payload_rail_bit == cmd.payload_rail_bit)
end
do
    local sub = robot.DeepRoboticsStateTelemetryClient(client)
    local cmd = robot.DeepRoboticsStateTelemetry.sample()
    local bad = robot.DeepRoboticsStateTelemetry.sample(); bad.robot_mode_code = 77
    assert(not robot.DeepRoboticsStateTelemetry.validate(bad) and robot.DeepRoboticsStateTelemetry.encode(bad) == nil)
    local bst = sub:decode_imu_and_contact(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DeepRoboticsStateTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DeepRoboticsStateTelemetry.decode(w24); assert(dec ~= nil and dec.robot_mode_code == cmd.robot_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DeepRoboticsStateTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_imu_and_contact(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DeepRoboticsStateTelemetry.decode(py).robot_mode_code == cmd.robot_mode_code)
end
local b1 = robot.DeepRoboticsJointTorqueCmd.sample(); local b3 = robot.DeepRoboticsStateTelemetry.sample()
local bw1 = robot.DeepRoboticsJointTorqueCmd.encode(b1); local bw3 = robot.DeepRoboticsStateTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.DeepRoboticsJointTorqueCmd.decode(dp0.payload); local d3 = robot.DeepRoboticsStateTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.leg_index == b1.leg_index and d3.robot_mode_code == b3.robot_mode_code)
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
