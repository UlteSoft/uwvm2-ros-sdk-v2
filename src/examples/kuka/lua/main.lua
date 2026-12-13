-- Complete kuka Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/kuka/observation")
local robot = require("uwrosv2/platform/kuka/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["cycle_time"], expected["cycle_time"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0 })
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
assert(robot.DOMAIN_DOF == 7 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.KUKA_FRI_SESSION_IDLE == 1)
assert(robot.WIRE_TYPE_COUNT == 67 and robot.OFFICIAL_RECORD_COUNT == 67 and robot.ROUTE_COUNT == 3575)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("action_msgs/msg/GoalInfo"))
assert(robot.has_route("/eac/MotionStateExternal"))
assert(robot.has_native_method('kuka.fri.CartesianVector') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('vendor_native'))
do
    local sub = robot.KukaFriSessionClient(client)
    local cmd = robot.KukaFriSessionModeCmd.sample()
    local bad = robot.KukaFriSessionModeCmd.sample(); bad.session_state_req = 88
    assert(not robot.KukaFriSessionModeCmd.validate(bad) and robot.KukaFriSessionModeCmd.encode(bad) == nil)
    local bst = sub:configure_fri_session_mode(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KukaFriSessionModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KukaFriSessionModeCmd.decode(w24); assert(dec ~= nil and dec.session_state_req == cmd.session_state_req)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KukaFriSessionModeCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_fri_session_mode(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KukaFriSessionModeCmd.decode(py).session_state_req == cmd.session_state_req)
end
do
    local sub = robot.KukaFriJointOverlayClient(client)
    local cmd = robot.KukaFriJointTorqueCmd.sample()
    local bad = robot.KukaFriJointTorqueCmd.sample(); bad.axis_index = 18
    assert(not robot.KukaFriJointTorqueCmd.validate(bad) and robot.KukaFriJointTorqueCmd.encode(bad) == nil)
    local bst = sub:send_fri_joint_impedance_cmd(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KukaFriJointTorqueCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KukaFriJointTorqueCmd.decode(w24); assert(dec ~= nil and dec.axis_index == cmd.axis_index)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KukaFriJointTorqueCmd.decode(w24) == nil)
    local ost, env32 = sub:send_fri_joint_impedance_cmd(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KukaFriJointTorqueCmd.decode(py).axis_index == cmd.axis_index)
end
do
    local sub = robot.KukaRsiCartesianIoClient(client)
    local cmd = robot.KukaRsiCartesianCmd.sample()
    local bad = robot.KukaRsiCartesianCmd.sample(); bad.rsi_frame_id = -3
    assert(not robot.KukaRsiCartesianCmd.validate(bad) and robot.KukaRsiCartesianCmd.encode(bad) == nil)
    local bst = sub:send_rsi_cartesian_corr(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KukaRsiCartesianCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KukaRsiCartesianCmd.decode(w24); assert(dec ~= nil and dec.rsi_frame_id == cmd.rsi_frame_id)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KukaRsiCartesianCmd.decode(w24) == nil)
    local ost, env32 = sub:send_rsi_cartesian_corr(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KukaRsiCartesianCmd.decode(py).rsi_frame_id == cmd.rsi_frame_id)
end
do
    local sub = robot.KukaFriMonitorClient(client)
    local cmd = robot.KukaFriMonitorTelemetry.sample()
    local bad = robot.KukaFriMonitorTelemetry.sample(); bad.session_state_code = 77
    assert(not robot.KukaFriMonitorTelemetry.validate(bad) and robot.KukaFriMonitorTelemetry.encode(bad) == nil)
    local bst = sub:read_kss_and_fri_telemetry(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.KukaFriMonitorTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.KukaFriMonitorTelemetry.decode(w24); assert(dec ~= nil and dec.session_state_code == cmd.session_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.KukaFriMonitorTelemetry.decode(w24) == nil)
    local ost, env32 = sub:read_kss_and_fri_telemetry(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.KukaFriMonitorTelemetry.decode(py).session_state_code == cmd.session_state_code)
end
local b1 = robot.KukaFriJointTorqueCmd.sample(); local b3 = robot.KukaFriMonitorTelemetry.sample()
local bw1 = robot.KukaFriJointTorqueCmd.encode(b1); local bw3 = robot.KukaFriMonitorTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.KukaFriJointTorqueCmd.decode(dp0.payload); local d3 = robot.KukaFriMonitorTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.axis_index == b1.axis_index and d3.session_state_code == b3.session_state_code)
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
