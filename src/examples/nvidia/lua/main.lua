-- Complete nvidia Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/nvidia/observation")
local robot = require("uwrosv2/platform/nvidia/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["left_ticks"], expected["left_ticks"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5 })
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
assert(robot.DOMAIN_DOF == 4 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DOMAIN_ENUMS.NOVA_STATE_UNCONFIGURED == 1)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 19 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("isaac_ros_nova_interfaces/EncoderTicks"))
assert(robot.has_route("/nvidia/read"))
assert(robot.has_native_method('NovaNode::OnConfigure') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('isaac_ros_nova_interfaces'))
do
    local sub = robot.NovaSystemLifecycleClient(client)
    local cmd = robot.NovaLifecycleModeCmd.sample()
    local bad = robot.NovaLifecycleModeCmd.sample(); bad.lifecycle_req_code = 99
    assert(not robot.NovaLifecycleModeCmd.validate(bad) and robot.NovaLifecycleModeCmd.encode(bad) == nil)
    local bst = sub:activate_nova_manager(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.NovaLifecycleModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.NovaLifecycleModeCmd.decode(w24); assert(dec ~= nil and dec.lifecycle_req_code == cmd.lifecycle_req_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.NovaLifecycleModeCmd.decode(w24) == nil)
    local ost, env32 = sub:activate_nova_manager(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.NovaLifecycleModeCmd.decode(py).lifecycle_req_code == cmd.lifecycle_req_code)
end
do
    local sub = robot.NovaOdometryNavClient(client)
    local cmd = robot.NovaChassisNavCmd.sample()
    local bad = robot.NovaChassisNavCmd.sample(); bad.cmd_priority_code = 32
    assert(not robot.NovaChassisNavCmd.validate(bad) and robot.NovaChassisNavCmd.encode(bad) == nil)
    local bst = sub:send_carter_twist_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.NovaChassisNavCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.NovaChassisNavCmd.decode(w24); assert(dec ~= nil and dec.cmd_priority_code == cmd.cmd_priority_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.NovaChassisNavCmd.decode(w24) == nil)
    local ost, env32 = sub:send_carter_twist_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.NovaChassisNavCmd.decode(py).cmd_priority_code == cmd.cmd_priority_code)
end
do
    local sub = robot.NovaHawkSensorSyncClient(client)
    local cmd = robot.NovaSensorSyncCmd.sample()
    local bad = robot.NovaSensorSyncCmd.sample(); bad.sync_enable_bit = 8
    assert(not robot.NovaSensorSyncCmd.validate(bad) and robot.NovaSensorSyncCmd.encode(bad) == nil)
    local bst = sub:configure_hawk_ptp_sync(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.NovaSensorSyncCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.NovaSensorSyncCmd.decode(w24); assert(dec ~= nil and dec.sync_enable_bit == cmd.sync_enable_bit)
    w24[1] = (w24[1] + 1) % 256; assert(robot.NovaSensorSyncCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_hawk_ptp_sync(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.NovaSensorSyncCmd.decode(py).sync_enable_bit == cmd.sync_enable_bit)
end
do
    local sub = robot.NovaHealthTelemetryClient(client)
    local cmd = robot.NovaHealthTelemetry.sample()
    local bad = robot.NovaHealthTelemetry.sample(); bad.platform_state_code = 88
    assert(not robot.NovaHealthTelemetry.validate(bad) and robot.NovaHealthTelemetry.encode(bad) == nil)
    local bst = sub:decode_encoder_ticks(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.NovaHealthTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.NovaHealthTelemetry.decode(w24); assert(dec ~= nil and dec.platform_state_code == cmd.platform_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.NovaHealthTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_encoder_ticks(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.NovaHealthTelemetry.decode(py).platform_state_code == cmd.platform_state_code)
end
local b1 = robot.NovaChassisNavCmd.sample(); local b3 = robot.NovaHealthTelemetry.sample()
local bw1 = robot.NovaChassisNavCmd.encode(b1); local bw3 = robot.NovaHealthTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.NovaChassisNavCmd.decode(dp0.payload); local d3 = robot.NovaHealthTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.cmd_priority_code == b1.cmd_priority_code and d3.platform_state_code == b3.platform_state_code)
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
