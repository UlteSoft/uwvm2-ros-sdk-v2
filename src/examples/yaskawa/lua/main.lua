-- Complete yaskawa Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/yaskawa/observation")
local robot = require("uwrosv2/platform/yaskawa/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["number"], expected["number"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 255, 255, 255, 254, 255, 255, 255, 255, 0, 0, 3, 232 })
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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 250 and robot.DOMAIN_ENUMS.MOTOROS2_READY_CODE == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 19 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("motoros2_interfaces/ErrorInfo"))
assert(robot.has_route("/yaskawa/read"))
assert(robot.has_native_method('MotoRos2::Init') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('motoros2_interfaces'))
do
    local sub = robot.MotoRos2ServoModeClient(client)
    local cmd = robot.MotoRos2TrajModeCmd.sample()
    local bad = robot.MotoRos2TrajModeCmd.sample(); bad.traj_mode_op = 25
    assert(not robot.MotoRos2TrajModeCmd.validate(bad) and robot.MotoRos2TrajModeCmd.encode(bad) == nil)
    local bst = sub:start_trajectory_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.MotoRos2TrajModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.MotoRos2TrajModeCmd.decode(w24); assert(dec ~= nil and dec.traj_mode_op == cmd.traj_mode_op)
    w24[1] = (w24[1] + 1) % 256; assert(robot.MotoRos2TrajModeCmd.decode(w24) == nil)
    local ost, env32 = sub:start_trajectory_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.MotoRos2TrajModeCmd.decode(py).traj_mode_op == cmd.traj_mode_op)
end
do
    local sub = robot.MotoRos2TrajQueueClient(client)
    local cmd = robot.MotoRos2JointTrajPtCmd.sample()
    local bad = robot.MotoRos2JointTrajPtCmd.sample(); bad.group_idx = 12
    assert(not robot.MotoRos2JointTrajPtCmd.validate(bad) and robot.MotoRos2JointTrajPtCmd.encode(bad) == nil)
    local bst = sub:send_joint_trajectory_point(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.MotoRos2JointTrajPtCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.MotoRos2JointTrajPtCmd.decode(w24); assert(dec ~= nil and dec.group_idx == cmd.group_idx)
    w24[1] = (w24[1] + 1) % 256; assert(robot.MotoRos2JointTrajPtCmd.decode(w24) == nil)
    local ost, env32 = sub:send_joint_trajectory_point(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.MotoRos2JointTrajPtCmd.decode(py).group_idx == cmd.group_idx)
end
do
    local sub = robot.MotoRos2IoRegisterClient(client)
    local cmd = robot.MotoRos2SingleIoCmd.sample()
    local bad = robot.MotoRos2SingleIoCmd.sample(); bad.io_write_bit = 7
    assert(not robot.MotoRos2SingleIoCmd.validate(bad) and robot.MotoRos2SingleIoCmd.encode(bad) == nil)
    local bst = sub:write_single_io_address(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.MotoRos2SingleIoCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.MotoRos2SingleIoCmd.decode(w24); assert(dec ~= nil and dec.io_write_bit == cmd.io_write_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.MotoRos2SingleIoCmd.decode(w24) == nil)
    local ost, env32 = sub:write_single_io_address(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.MotoRos2SingleIoCmd.decode(py).io_write_bit == cmd.io_write_bit)
end
do
    local sub = robot.MotoRos2StatusTelemetryClient(client)
    local cmd = robot.MotoRos2ControllerTelemetry.sample()
    local bad = robot.MotoRos2ControllerTelemetry.sample(); bad.motion_ready_bit = 8
    assert(not robot.MotoRos2ControllerTelemetry.validate(bad) and robot.MotoRos2ControllerTelemetry.encode(bad) == nil)
    local bst = sub:decode_error_info_and_status(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.MotoRos2ControllerTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.MotoRos2ControllerTelemetry.decode(w24); assert(dec ~= nil and dec.motion_ready_bit == cmd.motion_ready_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.MotoRos2ControllerTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_error_info_and_status(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.MotoRos2ControllerTelemetry.decode(py).motion_ready_bit == cmd.motion_ready_bit)
end
local b1 = robot.MotoRos2JointTrajPtCmd.sample(); local b3 = robot.MotoRos2ControllerTelemetry.sample()
local bw1 = robot.MotoRos2JointTrajPtCmd.encode(b1); local bw3 = robot.MotoRos2ControllerTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.MotoRos2JointTrajPtCmd.decode(dp0.payload); local d3 = robot.MotoRos2ControllerTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.group_idx == b1.group_idx and d3.motion_ready_bit == b3.motion_ready_bit)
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
