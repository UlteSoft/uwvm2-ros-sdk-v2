-- Complete nvidia-isaac-sim Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/nvidia-isaac-sim/observation")
local robot = require("uwrosv2/platform/nvidia-isaac-sim/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["clock_sec"], expected["clock_sec"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 0, 0, 0, 5, 3, 185, 172, 160 })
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
assert(robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 240 and robot.DOMAIN_ENUMS.ISAAC_SIM_TIMELINE_STOP == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 19 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("rosgraph_msgs/Clock"))
assert(robot.has_route("/nvidia_isaac_sim/read"))
assert(robot.has_native_method('SimulationContext::play') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('simulation_interfaces'))
do
    local sub = robot.IsaacSimTimelineClient(client)
    local cmd = robot.IsaacSimStepModeCmd.sample()
    local bad = robot.IsaacSimStepModeCmd.sample(); bad.timeline_state_code = 44
    assert(not robot.IsaacSimStepModeCmd.validate(bad) and robot.IsaacSimStepModeCmd.encode(bad) == nil)
    local bst = sub:set_simulation_timeline(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.IsaacSimStepModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.IsaacSimStepModeCmd.decode(w24); assert(dec ~= nil and dec.timeline_state_code == cmd.timeline_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.IsaacSimStepModeCmd.decode(w24) == nil)
    local ost, env32 = sub:set_simulation_timeline(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.IsaacSimStepModeCmd.decode(py).timeline_state_code == cmd.timeline_state_code)
end
do
    local sub = robot.IsaacSimArticulationClient(client)
    local cmd = robot.IsaacSimArticulationCmd.sample()
    local bad = robot.IsaacSimArticulationCmd.sample(); bad.drive_mode_code = 22
    assert(not robot.IsaacSimArticulationCmd.validate(bad) and robot.IsaacSimArticulationCmd.encode(bad) == nil)
    local bst = sub:command_articulation_joints(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.IsaacSimArticulationCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.IsaacSimArticulationCmd.decode(w24); assert(dec ~= nil and dec.drive_mode_code == cmd.drive_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.IsaacSimArticulationCmd.decode(w24) == nil)
    local ost, env32 = sub:command_articulation_joints(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.IsaacSimArticulationCmd.decode(py).drive_mode_code == cmd.drive_mode_code)
end
do
    local sub = robot.IsaacSimSensorCaptureClient(client)
    local cmd = robot.IsaacSimSensorRigCmd.sample()
    local bad = robot.IsaacSimSensorRigCmd.sample(); bad.rtx_lidar_enable = 7
    assert(not robot.IsaacSimSensorRigCmd.validate(bad) and robot.IsaacSimSensorRigCmd.encode(bad) == nil)
    local bst = sub:configure_rtx_sensor_rig(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.IsaacSimSensorRigCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.IsaacSimSensorRigCmd.decode(w24); assert(dec ~= nil and dec.rtx_lidar_enable == cmd.rtx_lidar_enable)
    w24[1] = (w24[1] + 1) % 256; assert(robot.IsaacSimSensorRigCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_rtx_sensor_rig(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.IsaacSimSensorRigCmd.decode(py).rtx_lidar_enable == cmd.rtx_lidar_enable)
end
do
    local sub = robot.IsaacSimPhysicsTelemetryClient(client)
    local cmd = robot.IsaacSimPhysicsTelemetry.sample()
    local bad = robot.IsaacSimPhysicsTelemetry.sample(); bad.timeline_state_code = 66
    assert(not robot.IsaacSimPhysicsTelemetry.validate(bad) and robot.IsaacSimPhysicsTelemetry.encode(bad) == nil)
    local bst = sub:decode_sim_clock_telemetry(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.IsaacSimPhysicsTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.IsaacSimPhysicsTelemetry.decode(w24); assert(dec ~= nil and dec.timeline_state_code == cmd.timeline_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.IsaacSimPhysicsTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_sim_clock_telemetry(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.IsaacSimPhysicsTelemetry.decode(py).timeline_state_code == cmd.timeline_state_code)
end
local b1 = robot.IsaacSimArticulationCmd.sample(); local b3 = robot.IsaacSimPhysicsTelemetry.sample()
local bw1 = robot.IsaacSimArticulationCmd.encode(b1); local bw3 = robot.IsaacSimPhysicsTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.IsaacSimArticulationCmd.decode(dp0.payload); local d3 = robot.IsaacSimPhysicsTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.drive_mode_code == b1.drive_mode_code and d3.timeline_state_code == b3.timeline_state_code)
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
