-- Complete fanuc Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/fanuc/observation")
local robot = require("uwrosv2/platform/fanuc/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["force_x"], expected["force_x"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2 })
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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 125 and robot.DOMAIN_ENUMS.FANUC_RMI_CONNECT == 1)
assert(robot.WIRE_TYPE_COUNT == 151 and robot.OFFICIAL_RECORD_COUNT == 151 and robot.ROUTE_COUNT == 1274)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("action_msgs/msg/GoalInfo"))
assert(robot.has_route("/feedback_states"))
assert(robot.has_native_method('fanuc_stream/msg/CommandPacket') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('fanuc_stream'))
do
    local sub = robot.FanucRmiControllerClient(client)
    local cmd = robot.FanucRmiModeCmd.sample()
    local bad = robot.FanucRmiModeCmd.sample(); bad.rmi_op_code = 88
    assert(not robot.FanucRmiModeCmd.validate(bad) and robot.FanucRmiModeCmd.encode(bad) == nil)
    local bst = sub:initialize_rmi_and_start_stream(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FanucRmiModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FanucRmiModeCmd.decode(w24); assert(dec ~= nil and dec.rmi_op_code == cmd.rmi_op_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FanucRmiModeCmd.decode(w24) == nil)
    local ost, env32 = sub:initialize_rmi_and_start_stream(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FanucRmiModeCmd.decode(py).rmi_op_code == cmd.rmi_op_code)
end
do
    local sub = robot.FanucStreamMotionClient(client)
    local cmd = robot.FanucStreamJointCmd.sample()
    local bad = robot.FanucStreamJointCmd.sample(); bad.coord_select_code = 9
    assert(not robot.FanucStreamJointCmd.validate(bad) and robot.FanucStreamJointCmd.encode(bad) == nil)
    local bst = sub:send_stream_joint_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FanucStreamJointCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FanucStreamJointCmd.decode(w24); assert(dec ~= nil and dec.coord_select_code == cmd.coord_select_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FanucStreamJointCmd.decode(w24) == nil)
    local ost, env32 = sub:send_stream_joint_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FanucStreamJointCmd.decode(py).coord_select_code == cmd.coord_select_code)
end
do
    local sub = robot.FanucToolIoRegisterClient(client)
    local cmd = robot.FanucToolIoRegCmd.sample()
    local bad = robot.FanucToolIoRegCmd.sample(); bad.reg_kind_code = 25
    assert(not robot.FanucToolIoRegCmd.validate(bad) and robot.FanucToolIoRegCmd.encode(bad) == nil)
    local bst = sub:write_register_or_dout(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FanucToolIoRegCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FanucToolIoRegCmd.decode(w24); assert(dec ~= nil and dec.reg_kind_code == cmd.reg_kind_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FanucToolIoRegCmd.decode(w24) == nil)
    local ost, env32 = sub:write_register_or_dout(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FanucToolIoRegCmd.decode(py).reg_kind_code == cmd.reg_kind_code)
end
do
    local sub = robot.FanucStreamStatusClient(client)
    local cmd = robot.FanucStreamStatusTelemetry.sample()
    local bad = robot.FanucStreamStatusTelemetry.sample(); bad.stream_status_code = 77
    assert(not robot.FanucStreamStatusTelemetry.validate(bad) and robot.FanucStreamStatusTelemetry.encode(bad) == nil)
    local bst = sub:read_force_and_stream_status(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FanucStreamStatusTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FanucStreamStatusTelemetry.decode(w24); assert(dec ~= nil and dec.stream_status_code == cmd.stream_status_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FanucStreamStatusTelemetry.decode(w24) == nil)
    local ost, env32 = sub:read_force_and_stream_status(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FanucStreamStatusTelemetry.decode(py).stream_status_code == cmd.stream_status_code)
end
local b1 = robot.FanucStreamJointCmd.sample(); local b3 = robot.FanucStreamStatusTelemetry.sample()
local bw1 = robot.FanucStreamJointCmd.encode(b1); local bw3 = robot.FanucStreamStatusTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.FanucStreamJointCmd.decode(dp0.payload); local d3 = robot.FanucStreamStatusTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.coord_select_code == b1.coord_select_code and d3.stream_status_code == b3.stream_status_code)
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
