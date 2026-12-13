-- Complete clearpath Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/clearpath/observation")
local robot = require("uwrosv2/platform/clearpath/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["state"], expected["state"]))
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
assert(robot.DOMAIN_DOF == 4 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DOMAIN_ENUMS.CLEARPATH_DOCK_IDLE == 0)
assert(robot.WIRE_TYPE_COUNT == 96 and robot.OFFICIAL_RECORD_COUNT == 96 and robot.ROUTE_COUNT == 1240)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("action_msgs/msg/GoalInfo"))
assert(robot.has_route("/autonomy_api/v1_3/appliance/pallet_pose"))
assert(robot.has_native_method('PlatformController::SetStopStatus') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('clearpath_platform_msgs'))
do
    local sub = robot.ClearpathPlatformModeClient(client)
    local cmd = robot.ClearpathPlatformModeCmd.sample()
    local bad = robot.ClearpathPlatformModeCmd.sample(); bad.platform_mode_code = 44
    assert(not robot.ClearpathPlatformModeCmd.validate(bad) and robot.ClearpathPlatformModeCmd.encode(bad) == nil)
    local bst = sub:configure_safety_and_drive_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.ClearpathPlatformModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.ClearpathPlatformModeCmd.decode(w24); assert(dec ~= nil and dec.platform_mode_code == cmd.platform_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.ClearpathPlatformModeCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_safety_and_drive_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.ClearpathPlatformModeCmd.decode(py).platform_mode_code == cmd.platform_mode_code)
end
do
    local sub = robot.ClearpathDriveMotionClient(client)
    local cmd = robot.ClearpathCmdVelDriveCmd.sample()
    local bad = robot.ClearpathCmdVelDriveCmd.sample(); bad.kinematics_mode = 20
    assert(not robot.ClearpathCmdVelDriveCmd.validate(bad) and robot.ClearpathCmdVelDriveCmd.encode(bad) == nil)
    local bst = sub:publish_velocity_twist(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.ClearpathCmdVelDriveCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.ClearpathCmdVelDriveCmd.decode(w24); assert(dec ~= nil and dec.kinematics_mode == cmd.kinematics_mode)
    w24[1] = (w24[1] + 1) % 256; assert(robot.ClearpathCmdVelDriveCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_velocity_twist(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.ClearpathCmdVelDriveCmd.decode(py).kinematics_mode == cmd.kinematics_mode)
end
do
    local sub = robot.ClearpathDockLightingClient(client)
    local cmd = robot.ClearpathDockLightCmd.sample()
    local bad = robot.ClearpathDockLightCmd.sample(); bad.dock_action_code = 30
    assert(not robot.ClearpathDockLightCmd.validate(bad) and robot.ClearpathDockLightCmd.encode(bad) == nil)
    local bst = sub:trigger_dock_and_lights(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.ClearpathDockLightCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.ClearpathDockLightCmd.decode(w24); assert(dec ~= nil and dec.dock_action_code == cmd.dock_action_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.ClearpathDockLightCmd.decode(w24) == nil)
    local ost, env32 = sub:trigger_dock_and_lights(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.ClearpathDockLightCmd.decode(py).dock_action_code == cmd.dock_action_code)
end
do
    local sub = robot.ClearpathBmsTelemetryClient(client)
    local cmd = robot.ClearpathBmsTelemetry.sample()
    local bad = robot.ClearpathBmsTelemetry.sample(); bad.dock_state_code = 77
    assert(not robot.ClearpathBmsTelemetry.validate(bad) and robot.ClearpathBmsTelemetry.encode(bad) == nil)
    local bst = sub:decode_dock_and_battery(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.ClearpathBmsTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.ClearpathBmsTelemetry.decode(w24); assert(dec ~= nil and dec.dock_state_code == cmd.dock_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.ClearpathBmsTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_dock_and_battery(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.ClearpathBmsTelemetry.decode(py).dock_state_code == cmd.dock_state_code)
end
local b1 = robot.ClearpathCmdVelDriveCmd.sample(); local b3 = robot.ClearpathBmsTelemetry.sample()
local bw1 = robot.ClearpathCmdVelDriveCmd.encode(b1); local bw3 = robot.ClearpathBmsTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.ClearpathCmdVelDriveCmd.decode(dp0.payload); local d3 = robot.ClearpathBmsTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.kinematics_mode == b1.kinematics_mode and d3.dock_state_code == b3.dock_state_code)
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
