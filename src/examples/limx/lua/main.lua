-- Complete limx Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/limx/observation")
local robot = require("uwrosv2/platform/limx/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["estimate_height"], expected["estimate_height"]))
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
assert(robot.DOMAIN_DOF == 12 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.LIMX_MODE_IDLE == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 6)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("limxsdk::msg::perception_msgs::HeightEstimateResult"))
assert(robot.has_route("/limx/read"))
assert(robot.has_native_method('PointFoot::getInstance') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('limxsdk'))
do
    local sub = robot.LimxStandLifecycleClient(client)
    local cmd = robot.LimxLocomotionModeCmd.sample()
    local bad = robot.LimxLocomotionModeCmd.sample(); bad.loco_mode_code = 88
    assert(not robot.LimxLocomotionModeCmd.validate(bad) and robot.LimxLocomotionModeCmd.encode(bad) == nil)
    local bst = sub:switch_locomotion_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.LimxLocomotionModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.LimxLocomotionModeCmd.decode(w24); assert(dec ~= nil and dec.loco_mode_code == cmd.loco_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.LimxLocomotionModeCmd.decode(w24) == nil)
    local ost, env32 = sub:switch_locomotion_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.LimxLocomotionModeCmd.decode(py).loco_mode_code == cmd.loco_mode_code)
end
do
    local sub = robot.LimxLowLevelMotorClient(client)
    local cmd = robot.LimxPointFootMotorCmd.sample()
    local bad = robot.LimxPointFootMotorCmd.sample(); bad.leg_slot_idx = 8
    assert(not robot.LimxPointFootMotorCmd.validate(bad) and robot.LimxPointFootMotorCmd.encode(bad) == nil)
    local bst = sub:publish_robot_cmd(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.LimxPointFootMotorCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.LimxPointFootMotorCmd.decode(w24); assert(dec ~= nil and dec.leg_slot_idx == cmd.leg_slot_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.LimxPointFootMotorCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_robot_cmd(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.LimxPointFootMotorCmd.decode(py).leg_slot_idx == cmd.leg_slot_idx)
end
do
    local sub = robot.LimxImuCalibrationClient(client)
    local cmd = robot.LimxSensorCalibCmd.sample()
    local bad = robot.LimxSensorCalibCmd.sample(); bad.calib_action_code = 25
    assert(not robot.LimxSensorCalibCmd.validate(bad) and robot.LimxSensorCalibCmd.encode(bad) == nil)
    local bst = sub:trigger_perception_and_calib(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.LimxSensorCalibCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.LimxSensorCalibCmd.decode(w24); assert(dec ~= nil and dec.calib_action_code == cmd.calib_action_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.LimxSensorCalibCmd.decode(w24) == nil)
    local ost, env32 = sub:trigger_perception_and_calib(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.LimxSensorCalibCmd.decode(py).calib_action_code == cmd.calib_action_code)
end
do
    local sub = robot.LimxDiagnosticTelemetryClient(client)
    local cmd = robot.LimxDiagnosticTelemetry.sample()
    local bad = robot.LimxDiagnosticTelemetry.sample(); bad.loco_mode_code = 77
    assert(not robot.LimxDiagnosticTelemetry.validate(bad) and robot.LimxDiagnosticTelemetry.encode(bad) == nil)
    local bst = sub:decode_height_and_diag(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.LimxDiagnosticTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.LimxDiagnosticTelemetry.decode(w24); assert(dec ~= nil and dec.loco_mode_code == cmd.loco_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.LimxDiagnosticTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_height_and_diag(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.LimxDiagnosticTelemetry.decode(py).loco_mode_code == cmd.loco_mode_code)
end
local b1 = robot.LimxPointFootMotorCmd.sample(); local b3 = robot.LimxDiagnosticTelemetry.sample()
local bw1 = robot.LimxPointFootMotorCmd.encode(b1); local bw3 = robot.LimxDiagnosticTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.LimxPointFootMotorCmd.decode(dp0.payload); local d3 = robot.LimxDiagnosticTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.leg_slot_idx == b1.leg_slot_idx and d3.loco_mode_code == b3.loco_mode_code)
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
