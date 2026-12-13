-- Complete boston_dynamics Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/boston_dynamics/observation")
local robot = require("uwrosv2/platform/boston_dynamics/robot")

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
assert(robot.DOMAIN_DOF == 12 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DOMAIN_ENUMS.SPOT_LEASE_BODY == 1)
assert(robot.WIRE_TYPE_COUNT == 1319 and robot.OFFICIAL_RECORD_COUNT == 1319 and robot.ROUTE_COUNT == 599)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("bosdyn.api.AcquireDataRequest"))
assert(robot.has_route("/body_pose/feedback"))
assert(robot.has_native_method('LeaseClient::AcquireLease') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('bosdyn.api'))
do
    local sub = robot.SpotLeasePowerClient(client)
    local cmd = robot.SpotLeasePowerCmd.sample()
    local bad = robot.SpotLeasePowerCmd.sample(); bad.lease_resource_code = 99
    assert(not robot.SpotLeasePowerCmd.validate(bad) and robot.SpotLeasePowerCmd.encode(bad) == nil)
    local bst = sub:acquire_lease_and_power_on(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.SpotLeasePowerCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.SpotLeasePowerCmd.decode(w24); assert(dec ~= nil and dec.lease_resource_code == cmd.lease_resource_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.SpotLeasePowerCmd.decode(w24) == nil)
    local ost, env32 = sub:acquire_lease_and_power_on(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.SpotLeasePowerCmd.decode(py).lease_resource_code == cmd.lease_resource_code)
end
do
    local sub = robot.SpotMobilityCommandClient(client)
    local cmd = robot.SpotSe2VelocityCmd.sample()
    local bad = robot.SpotSe2VelocityCmd.sample(); bad.gait_mode_code = 55
    assert(not robot.SpotSe2VelocityCmd.validate(bad) and robot.SpotSe2VelocityCmd.encode(bad) == nil)
    local bst = sub:send_se2_velocity_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.SpotSe2VelocityCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.SpotSe2VelocityCmd.decode(w24); assert(dec ~= nil and dec.gait_mode_code == cmd.gait_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.SpotSe2VelocityCmd.decode(w24) == nil)
    local ost, env32 = sub:send_se2_velocity_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.SpotSe2VelocityCmd.decode(py).gait_mode_code == cmd.gait_mode_code)
end
do
    local sub = robot.SpotArmGripperClient(client)
    local cmd = robot.SpotArmClawCmd.sample()
    local bad = robot.SpotArmClawCmd.sample(); bad.arm_stow_mode = 20
    assert(not robot.SpotArmClawCmd.validate(bad) and robot.SpotArmClawCmd.encode(bad) == nil)
    local bst = sub:command_arm_claw_gripper(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.SpotArmClawCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.SpotArmClawCmd.decode(w24); assert(dec ~= nil and dec.arm_stow_mode == cmd.arm_stow_mode)
    w24[1] = (w24[1] + 1) % 256; assert(robot.SpotArmClawCmd.decode(w24) == nil)
    local ost, env32 = sub:command_arm_claw_gripper(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.SpotArmClawCmd.decode(py).arm_stow_mode == cmd.arm_stow_mode)
end
do
    local sub = robot.SpotStateMetricsClient(client)
    local cmd = robot.SpotMetricsTelemetry.sample()
    local bad = robot.SpotMetricsTelemetry.sample(); bad.power_state_code = 44
    assert(not robot.SpotMetricsTelemetry.validate(bad) and robot.SpotMetricsTelemetry.encode(bad) == nil)
    local bst = sub:poll_robot_state_and_cloud(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.SpotMetricsTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.SpotMetricsTelemetry.decode(w24); assert(dec ~= nil and dec.power_state_code == cmd.power_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.SpotMetricsTelemetry.decode(w24) == nil)
    local ost, env32 = sub:poll_robot_state_and_cloud(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.SpotMetricsTelemetry.decode(py).power_state_code == cmd.power_state_code)
end
local b1 = robot.SpotSe2VelocityCmd.sample(); local b3 = robot.SpotMetricsTelemetry.sample()
local bw1 = robot.SpotSe2VelocityCmd.encode(b1); local bw3 = robot.SpotMetricsTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.SpotSe2VelocityCmd.decode(dp0.payload); local d3 = robot.SpotMetricsTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.gait_mode_code == b1.gait_mode_code and d3.power_state_code == b3.power_state_code)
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
