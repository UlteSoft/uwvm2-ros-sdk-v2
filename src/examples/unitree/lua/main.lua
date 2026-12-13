-- Complete unitree Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/unitree/observation")
local robot = require("uwrosv2/platform/unitree/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["soc"], expected["soc"]))
    local trunc = {}
    for i = 1, #frame - 1 do trunc[i] = frame[i] end
    assert(robot.decode_observation(trunc) == nil)
end

check_obs(robot.SAMPLE_FRAME)
check_obs({ 0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 })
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
assert(robot.DOMAIN_DOF == 20 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.UNITREE_SPORT_DAMP == 1001)
assert(robot.WIRE_TYPE_COUNT == 3 and robot.OFFICIAL_RECORD_COUNT == 43 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("unitree_api/msg/Request"))
assert(robot.has_route("/unitree/read"))
assert(robot.has_native_method('SportClient::Init') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('unitree_api'))
do
    local sub = robot.UnitreeSportClient(client)
    local cmd = robot.UnitreeSportModeCmd.sample()
    local bad = robot.UnitreeSportModeCmd.sample(); bad.sport_api_id = 9999
    assert(not robot.UnitreeSportModeCmd.validate(bad) and robot.UnitreeSportModeCmd.encode(bad) == nil)
    local bst = sub:call_sport_api_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.UnitreeSportModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.UnitreeSportModeCmd.decode(w24); assert(dec ~= nil and dec.sport_api_id == cmd.sport_api_id)
    w24[1] = (w24[1] + 1) % 256; assert(robot.UnitreeSportModeCmd.decode(w24) == nil)
    local ost, env32 = sub:call_sport_api_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.UnitreeSportModeCmd.decode(py).sport_api_id == cmd.sport_api_id)
end
do
    local sub = robot.UnitreeLowLevelMotorClient(client)
    local cmd = robot.UnitreeLowMotorCmd.sample()
    local bad = robot.UnitreeLowMotorCmd.sample(); bad.motor_index = 48
    assert(not robot.UnitreeLowMotorCmd.validate(bad) and robot.UnitreeLowMotorCmd.encode(bad) == nil)
    local bst = sub:publish_low_cmd_motor(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.UnitreeLowMotorCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.UnitreeLowMotorCmd.decode(w24); assert(dec ~= nil and dec.motor_index == cmd.motor_index)
    w24[1] = (w24[1] + 1) % 256; assert(robot.UnitreeLowMotorCmd.decode(w24) == nil)
    local ost, env32 = sub:publish_low_cmd_motor(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.UnitreeLowMotorCmd.decode(py).motor_index == cmd.motor_index)
end
do
    local sub = robot.UnitreeVuiObstacleClient(client)
    local cmd = robot.UnitreeVuiAvoidCmd.sample()
    local bad = robot.UnitreeVuiAvoidCmd.sample(); bad.vui_volume_lvl = 42
    assert(not robot.UnitreeVuiAvoidCmd.validate(bad) and robot.UnitreeVuiAvoidCmd.encode(bad) == nil)
    local bst = sub:configure_vui_and_avoidance(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.UnitreeVuiAvoidCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.UnitreeVuiAvoidCmd.decode(w24); assert(dec ~= nil and dec.vui_volume_lvl == cmd.vui_volume_lvl)
    w24[1] = (w24[1] + 1) % 256; assert(robot.UnitreeVuiAvoidCmd.decode(w24) == nil)
    local ost, env32 = sub:configure_vui_and_avoidance(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.UnitreeVuiAvoidCmd.decode(py).vui_volume_lvl == cmd.vui_volume_lvl)
end
do
    local sub = robot.UnitreeBmsTelemetryClient(client)
    local cmd = robot.UnitreeBmsSportTelemetry.sample()
    local bad = robot.UnitreeBmsSportTelemetry.sample(); bad.bms_soc_pct = 180
    assert(not robot.UnitreeBmsSportTelemetry.validate(bad) and robot.UnitreeBmsSportTelemetry.encode(bad) == nil)
    local bst = sub:decode_bms_and_sport_state(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.UnitreeBmsSportTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.UnitreeBmsSportTelemetry.decode(w24); assert(dec ~= nil and dec.bms_soc_pct == cmd.bms_soc_pct)
    w24[1] = (w24[1] + 1) % 256; assert(robot.UnitreeBmsSportTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_bms_and_sport_state(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.UnitreeBmsSportTelemetry.decode(py).bms_soc_pct == cmd.bms_soc_pct)
end
local b1 = robot.UnitreeLowMotorCmd.sample(); local b3 = robot.UnitreeBmsSportTelemetry.sample()
local bw1 = robot.UnitreeLowMotorCmd.encode(b1); local bw3 = robot.UnitreeBmsSportTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.UnitreeLowMotorCmd.decode(dp0.payload); local d3 = robot.UnitreeBmsSportTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.motor_index == b1.motor_index and d3.bms_soc_pct == b3.bms_soc_pct)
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
