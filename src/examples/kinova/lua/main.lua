-- Complete kinova Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/kinova/observation")
local robot = require("uwrosv2/platform/kinova/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["feedback_id_identifier"], expected["feedback_id_identifier"]))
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
assert(robot.DOMAIN_DOF == 7 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.KORTEX_SERVO_SINGLE_LEVEL == 2)
assert(robot.WIRE_TYPE_COUNT == 55 and robot.OFFICIAL_RECORD_COUNT == 55 and robot.ROUTE_COUNT == 11489)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("action_msgs/msg/GoalInfo"))
assert(robot.has_route("/arm_joint_angles/feedback"))
assert(robot.has_native_method('ethcomm.Ethernet_Communication_BroadcastSendPacket') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('kinova_classic'))
do
    local sub = robot.KortexBaseConfigClient(client)
    local cmd = robot.KortexServoingModeCmd.sample()
    local bad = robot.KortexServoingModeCmd.sample(); bad.servoing_mode_code = 25
    assert(not robot.KortexServoingModeCmd.validate(bad) and robot.KortexServoingModeCmd.encode(bad) == nil)
    local bst = sub:configure_servoing_and_faults(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KortexServoingModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KortexServoingModeCmd.decode(w24); assert(dec ~= nil and dec.servoing_mode_code == cmd.servoing_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KortexServoingModeCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_servoing_and_faults(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KortexServoingModeCmd.decode(py).servoing_mode_code == cmd.servoing_mode_code)
end
do
    local sub = robot.KortexBaseCyclicClient(client)
    local cmd = robot.KortexCyclicActuatorCmd.sample()
    local bad = robot.KortexCyclicActuatorCmd.sample(); bad.actuator_idx = 16
    assert(not robot.KortexCyclicActuatorCmd.validate(bad) and robot.KortexCyclicActuatorCmd.encode(bad) == nil)
    local bst = sub:refresh_cyclic_actuator_cmd(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KortexCyclicActuatorCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KortexCyclicActuatorCmd.decode(w24); assert(dec ~= nil and dec.actuator_idx == cmd.actuator_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KortexCyclicActuatorCmd.decode(w24) == nil)
    local ost, env32 = sub:refresh_cyclic_actuator_cmd(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KortexCyclicActuatorCmd.decode(py).actuator_idx == cmd.actuator_idx)
end
do
    local sub = robot.KortexGripperClient(client)
    local cmd = robot.KortexGripperFingerCmd.sample()
    local bad = robot.KortexGripperFingerCmd.sample(); bad.gripper_mode_code = 18
    assert(not robot.KortexGripperFingerCmd.validate(bad) and robot.KortexGripperFingerCmd.encode(bad) == nil)
    local bst = sub:send_gripper_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KortexGripperFingerCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KortexGripperFingerCmd.decode(w24); assert(dec ~= nil and dec.gripper_mode_code == cmd.gripper_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KortexGripperFingerCmd.decode(w24) == nil)
    local ost, env32 = sub:send_gripper_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KortexGripperFingerCmd.decode(py).gripper_mode_code == cmd.gripper_mode_code)
end
do
    local sub = robot.KortexFeedbackTelemetryClient(client)
    local cmd = robot.KortexCyclicTelemetry.sample()
    local bad = robot.KortexCyclicTelemetry.sample(); bad.arm_state_code = 66
    assert(not robot.KortexCyclicTelemetry.validate(bad) and robot.KortexCyclicTelemetry.encode(bad) == nil)
    local bst = sub:decode_actuator_cyclic_feedback(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KortexCyclicTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KortexCyclicTelemetry.decode(w24); assert(dec ~= nil and dec.arm_state_code == cmd.arm_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KortexCyclicTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_actuator_cyclic_feedback(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KortexCyclicTelemetry.decode(py).arm_state_code == cmd.arm_state_code)
end
local b1 = robot.KortexCyclicActuatorCmd.sample(); local b3 = robot.KortexCyclicTelemetry.sample()
local bw1 = robot.KortexCyclicActuatorCmd.encode(b1); local bw3 = robot.KortexCyclicTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.KortexCyclicActuatorCmd.decode(dp0.payload); local d3 = robot.KortexCyclicTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.actuator_idx == b1.actuator_idx and d3.arm_state_code == b3.arm_state_code)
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
