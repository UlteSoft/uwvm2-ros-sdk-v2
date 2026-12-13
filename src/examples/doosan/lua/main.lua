-- Complete doosan Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/doosan/observation")
local robot = require("uwrosv2/platform/doosan/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["level"], expected["level"]))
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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.DR_STATE_INITIALIZING == 0)
assert(robot.WIRE_TYPE_COUNT == 356 and robot.OFFICIAL_RECORD_COUNT == 356 and robot.ROUTE_COUNT == 3854)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("action_msgs/msg/GoalInfo"))
assert(robot.has_route("/dsr_joint_position_controller/command"))
assert(robot.has_native_method('c/CheckNewFlange') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('drfl'))
do
    local sub = robot.DoosanAccessControlClient(client)
    local cmd = robot.DoosanAccessModeCmd.sample()
    local bad = robot.DoosanAccessModeCmd.sample(); bad.access_ctrl_code = 20
    assert(not robot.DoosanAccessModeCmd.validate(bad) and robot.DoosanAccessModeCmd.encode(bad) == nil)
    local bst = sub:request_access_and_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DoosanAccessModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DoosanAccessModeCmd.decode(w24); assert(dec ~= nil and dec.access_ctrl_code == cmd.access_ctrl_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DoosanAccessModeCmd.decode(w24) == nil)
    local ost, env32 = sub:request_access_and_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DoosanAccessModeCmd.decode(py).access_ctrl_code == cmd.access_ctrl_code)
end
do
    local sub = robot.DoosanRtMotionClient(client)
    local cmd = robot.DoosanMoveJRtCmd.sample()
    local bad = robot.DoosanMoveJRtCmd.sample(); bad.traj_coord_mode = 18
    assert(not robot.DoosanMoveJRtCmd.validate(bad) and robot.DoosanMoveJRtCmd.encode(bad) == nil)
    local bst = sub:send_rt_servo_joint(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DoosanMoveJRtCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DoosanMoveJRtCmd.decode(w24); assert(dec ~= nil and dec.traj_coord_mode == cmd.traj_coord_mode)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DoosanMoveJRtCmd.decode(w24) == nil)
    local ost, env32 = sub:send_rt_servo_joint(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DoosanMoveJRtCmd.decode(py).traj_coord_mode == cmd.traj_coord_mode)
end
do
    local sub = robot.DoosanForceComplianceClient(client)
    local cmd = robot.DoosanForceControlCmd.sample()
    local bad = robot.DoosanForceControlCmd.sample(); bad.compliance_enable = 5
    assert(not robot.DoosanForceControlCmd.validate(bad) and robot.DoosanForceControlCmd.encode(bad) == nil)
    local bst = sub:configure_task_compliance(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DoosanForceControlCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DoosanForceControlCmd.decode(w24); assert(dec ~= nil and dec.compliance_enable == cmd.compliance_enable)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DoosanForceControlCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_task_compliance(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DoosanForceControlCmd.decode(py).compliance_enable == cmd.compliance_enable)
end
do
    local sub = robot.DoosanMonitoringTelemetryClient(client)
    local cmd = robot.DoosanMonitoringTelemetry.sample()
    local bad = robot.DoosanMonitoringTelemetry.sample(); bad.robot_state_code = 99
    assert(not robot.DoosanMonitoringTelemetry.validate(bad) and robot.DoosanMonitoringTelemetry.encode(bad) == nil)
    local bst = sub:poll_monitoring_and_alarm(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DoosanMonitoringTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DoosanMonitoringTelemetry.decode(w24); assert(dec ~= nil and dec.robot_state_code == cmd.robot_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DoosanMonitoringTelemetry.decode(w24) == nil)
    local ost, env32 = sub:poll_monitoring_and_alarm(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DoosanMonitoringTelemetry.decode(py).robot_state_code == cmd.robot_state_code)
end
local b1 = robot.DoosanMoveJRtCmd.sample(); local b3 = robot.DoosanMonitoringTelemetry.sample()
local bw1 = robot.DoosanMoveJRtCmd.encode(b1); local bw3 = robot.DoosanMonitoringTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.DoosanMoveJRtCmd.decode(dp0.payload); local d3 = robot.DoosanMonitoringTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.traj_coord_mode == b1.traj_coord_mode and d3.robot_state_code == b3.robot_state_code)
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
