-- Complete abb Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/abb/observation")
local robot = require("uwrosv2/platform/abb/robot")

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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 250 and robot.DOMAIN_ENUMS.ABB_RWS_OPMODE_INIT == 0)
assert(robot.WIRE_TYPE_COUNT == 3 and robot.OFFICIAL_RECORD_COUNT == 139 and robot.ROUTE_COUNT == 6)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("std_msgs/Header"))
assert(robot.has_route("/abb/read"))
assert(robot.has_native_method('Channel::getMechanicalUnitGroupName') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('std_msgs'))
do
    local sub = robot.AbbRwsStateMachineClient(client)
    local cmd = robot.AbbRwsStateCmd.sample()
    local bad = robot.AbbRwsStateCmd.sample(); bad.op_mode_code = 99
    assert(not robot.AbbRwsStateCmd.validate(bad) and robot.AbbRwsStateCmd.encode(bad) == nil)
    local bst = sub:set_auto_motors_and_rapid(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AbbRwsStateCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AbbRwsStateCmd.decode(w24); assert(dec ~= nil and dec.op_mode_code == cmd.op_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AbbRwsStateCmd.decode(w24) == nil)
    local ost, env32 = sub:set_auto_motors_and_rapid(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AbbRwsStateCmd.decode(py).op_mode_code == cmd.op_mode_code)
end
do
    local sub = robot.AbbEgmGuidanceClient(client)
    local cmd = robot.AbbEgmJointCmd.sample()
    local bad = robot.AbbEgmJointCmd.sample(); bad.egm_channel_idx = 16
    assert(not robot.AbbEgmJointCmd.validate(bad) and robot.AbbEgmJointCmd.encode(bad) == nil)
    local bst = sub:send_egm_joint_reference(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AbbEgmJointCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AbbEgmJointCmd.decode(w24); assert(dec ~= nil and dec.egm_channel_idx == cmd.egm_channel_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AbbEgmJointCmd.decode(w24) == nil)
    local ost, env32 = sub:send_egm_joint_reference(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AbbEgmJointCmd.decode(py).egm_channel_idx == cmd.egm_channel_idx)
end
do
    local sub = robot.AbbRapidIoClient(client)
    local cmd = robot.AbbRapidIoCmd.sample()
    local bad = robot.AbbRapidIoCmd.sample(); bad.signal_port_idx = 512
    assert(not robot.AbbRapidIoCmd.validate(bad) and robot.AbbRapidIoCmd.encode(bad) == nil)
    local bst = sub:write_signal_and_symbol(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AbbRapidIoCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AbbRapidIoCmd.decode(w24); assert(dec ~= nil and dec.signal_port_idx == cmd.signal_port_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AbbRapidIoCmd.decode(w24) == nil)
    local ost, env32 = sub:write_signal_and_symbol(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AbbRapidIoCmd.decode(py).signal_port_idx == cmd.signal_port_idx)
end
do
    local sub = robot.AbbControllerMonitorClient(client)
    local cmd = robot.AbbEgmControllerTelemetry.sample()
    local bad = robot.AbbEgmControllerTelemetry.sample(); bad.ctrl_mode_code = 99
    assert(not robot.AbbEgmControllerTelemetry.validate(bad) and robot.AbbEgmControllerTelemetry.encode(bad) == nil)
    local bst = sub:monitor_controller_state(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.AbbEgmControllerTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.AbbEgmControllerTelemetry.decode(w24); assert(dec ~= nil and dec.ctrl_mode_code == cmd.ctrl_mode_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.AbbEgmControllerTelemetry.decode(w24) == nil)
    local ost, env32 = sub:monitor_controller_state(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.AbbEgmControllerTelemetry.decode(py).ctrl_mode_code == cmd.ctrl_mode_code)
end
local b1 = robot.AbbEgmJointCmd.sample(); local b3 = robot.AbbEgmControllerTelemetry.sample()
local bw1 = robot.AbbEgmJointCmd.encode(b1); local bw3 = robot.AbbEgmControllerTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.AbbEgmJointCmd.decode(dp0.payload); local d3 = robot.AbbEgmControllerTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.egm_channel_idx == b1.egm_channel_idx and d3.ctrl_mode_code == b3.ctrl_mode_code)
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
