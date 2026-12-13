-- Complete robotis Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/robotis/observation")
local robot = require("uwrosv2/platform/robotis/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["bumper"], expected["bumper"]))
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
assert(robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 250 and robot.DOMAIN_ENUMS.DXL_TORQUE_DISABLE == 0)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 6)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("turtlebot3_msgs/SensorState"))
assert(robot.has_route("/robotis/read"))
assert(robot.has_native_method('PortHandler::openPort') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('dynamixel_sdk'))
do
    local sub = robot.DynamixelTorqueModeClient(client)
    local cmd = robot.DynamixelOperatingModeCmd.sample()
    local bad = robot.DynamixelOperatingModeCmd.sample(); bad.dxl_motor_id = 300
    assert(not robot.DynamixelOperatingModeCmd.validate(bad) and robot.DynamixelOperatingModeCmd.encode(bad) == nil)
    local bst = sub:set_operating_mode_and_torque(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DynamixelOperatingModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DynamixelOperatingModeCmd.decode(w24); assert(dec ~= nil and dec.dxl_motor_id == cmd.dxl_motor_id)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DynamixelOperatingModeCmd.decode(w24) == nil)
    local ost, env32 = sub:set_operating_mode_and_torque(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DynamixelOperatingModeCmd.decode(py).dxl_motor_id == cmd.dxl_motor_id)
end
do
    local sub = robot.DynamixelSyncWriteClient(client)
    local cmd = robot.DynamixelSyncGoalCmd.sample()
    local bad = robot.DynamixelSyncGoalCmd.sample(); bad.servo_count = 64
    assert(not robot.DynamixelSyncGoalCmd.validate(bad) and robot.DynamixelSyncGoalCmd.encode(bad) == nil)
    local bst = sub:group_sync_write_goal_positions(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DynamixelSyncGoalCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DynamixelSyncGoalCmd.decode(w24); assert(dec ~= nil and dec.servo_count == cmd.servo_count)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DynamixelSyncGoalCmd.decode(w24) == nil)
    local ost, env32 = sub:group_sync_write_goal_positions(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DynamixelSyncGoalCmd.decode(py).servo_count == cmd.servo_count)
end
do
    local sub = robot.DynamixelControlTableClient(client)
    local cmd = robot.DynamixelRegisterIoCmd.sample()
    local bad = robot.DynamixelRegisterIoCmd.sample(); bad.reg_addr = 4096
    assert(not robot.DynamixelRegisterIoCmd.validate(bad) and robot.DynamixelRegisterIoCmd.encode(bad) == nil)
    local bst = sub:write_control_table_register(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DynamixelRegisterIoCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DynamixelRegisterIoCmd.decode(w24); assert(dec ~= nil and dec.reg_addr == cmd.reg_addr)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DynamixelRegisterIoCmd.decode(w24) == nil)
    local ost, env32 = sub:write_control_table_register(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DynamixelRegisterIoCmd.decode(py).reg_addr == cmd.reg_addr)
end
do
    local sub = robot.DynamixelBusTelemetryClient(client)
    local cmd = robot.DynamixelBusTelemetry.sample()
    local bad = robot.DynamixelBusTelemetry.sample(); bad.bumper_state_mask = 128
    assert(not robot.DynamixelBusTelemetry.validate(bad) and robot.DynamixelBusTelemetry.encode(bad) == nil)
    local bst = sub:decode_turtle_bot3_sensor_state(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.DynamixelBusTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.DynamixelBusTelemetry.decode(w24); assert(dec ~= nil and dec.bumper_state_mask == cmd.bumper_state_mask)
    w24[1] = (w24[1] + 1) % 256; assert(robot.DynamixelBusTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_turtle_bot3_sensor_state(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.DynamixelBusTelemetry.decode(py).bumper_state_mask == cmd.bumper_state_mask)
end
local b1 = robot.DynamixelSyncGoalCmd.sample(); local b3 = robot.DynamixelBusTelemetry.sample()
local bw1 = robot.DynamixelSyncGoalCmd.encode(b1); local bw3 = robot.DynamixelBusTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.DynamixelSyncGoalCmd.decode(dp0.payload); local d3 = robot.DynamixelBusTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.servo_count == b1.servo_count and d3.bumper_state_mask == b3.bumper_state_mask)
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
