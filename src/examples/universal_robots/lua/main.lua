-- Complete universal_robots Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/universal_robots/observation")
local robot = require("uwrosv2/platform/universal_robots/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["status"], expected["status"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 3 })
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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DOMAIN_ENUMS.UR_MODE_POWER_OFF == 3)
assert(robot.WIRE_TYPE_COUNT == 3 and robot.OFFICIAL_RECORD_COUNT == 96 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("ur_dashboard_msgs/msg/OperationalMode"))
assert(robot.has_route("/universal_robots/read"))
assert(robot.has_native_method('RTDEControlInterface::moveJ') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('ur_dashboard_msgs'))
do
    local sub = robot.UrDashboardClient(client)
    local cmd = robot.UrDashboardModeCmd.sample()
    local bad = robot.UrDashboardModeCmd.sample(); bad.dashboard_op_code = 77
    assert(not robot.UrDashboardModeCmd.validate(bad) and robot.UrDashboardModeCmd.encode(bad) == nil)
    local bst = sub:power_on_and_release_brakes(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.UrDashboardModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.UrDashboardModeCmd.decode(w24); assert(dec ~= nil and dec.dashboard_op_code == cmd.dashboard_op_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.UrDashboardModeCmd.decode(w24) == nil)
    local ost, env32 = sub:power_on_and_release_brakes(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.UrDashboardModeCmd.decode(py).dashboard_op_code == cmd.dashboard_op_code)
end
do
    local sub = robot.UrRtdeControlClient(client)
    local cmd = robot.UrRtdeServoJCmd.sample()
    local bad = robot.UrRtdeServoJCmd.sample(); bad.axis_index = 12
    assert(not robot.UrRtdeServoJCmd.validate(bad) and robot.UrRtdeServoJCmd.encode(bad) == nil)
    local bst = sub:send_rtde_servo_j(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.UrRtdeServoJCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.UrRtdeServoJCmd.decode(w24); assert(dec ~= nil and dec.axis_index == cmd.axis_index)
    w24[1] = (w24[1] + 1) % 256; assert(robot.UrRtdeServoJCmd.decode(w24) == nil)
    local ost, env32 = sub:send_rtde_servo_j(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.UrRtdeServoJCmd.decode(py).axis_index == cmd.axis_index)
end
do
    local sub = robot.UrToolIoClient(client)
    local cmd = robot.UrToolIoPayloadCmd.sample()
    local bad = robot.UrToolIoPayloadCmd.sample(); bad.tool_voltage_v = 60
    assert(not robot.UrToolIoPayloadCmd.validate(bad) and robot.UrToolIoPayloadCmd.encode(bad) == nil)
    local bst = sub:set_tool_voltage_and_payload(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.UrToolIoPayloadCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.UrToolIoPayloadCmd.decode(w24); assert(dec ~= nil and dec.tool_voltage_v == cmd.tool_voltage_v)
    w24[1] = (w24[1] + 1) % 256; assert(robot.UrToolIoPayloadCmd.decode(w24) == nil)
    local ost, env32 = sub:set_tool_voltage_and_payload(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.UrToolIoPayloadCmd.decode(py).tool_voltage_v == cmd.tool_voltage_v)
end
do
    local sub = robot.UrRtdeReceiveClient(client)
    local cmd = robot.UrRtdeReceiveTelemetry.sample()
    local bad = robot.UrRtdeReceiveTelemetry.sample(); bad.robot_mode_code = 99
    assert(not robot.UrRtdeReceiveTelemetry.validate(bad) and robot.UrRtdeReceiveTelemetry.encode(bad) == nil)
    local bst = sub:read_rtde_and_safety_status(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.UrRtdeReceiveTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.UrRtdeReceiveTelemetry.decode(w24); assert(dec ~= nil and dec.robot_mode_code == cmd.robot_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.UrRtdeReceiveTelemetry.decode(w24) == nil)
    local ost, env32 = sub:read_rtde_and_safety_status(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.UrRtdeReceiveTelemetry.decode(py).robot_mode_code == cmd.robot_mode_code)
end
local b1 = robot.UrRtdeServoJCmd.sample(); local b3 = robot.UrRtdeReceiveTelemetry.sample()
local bw1 = robot.UrRtdeServoJCmd.encode(b1); local bw3 = robot.UrRtdeReceiveTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.UrRtdeServoJCmd.decode(dp0.payload); local d3 = robot.UrRtdeReceiveTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.axis_index == b1.axis_index and d3.robot_mode_code == b3.robot_mode_code)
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
