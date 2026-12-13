-- Complete fourier Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/fourier/observation")
local robot = require("uwrosv2/platform/fourier/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["timestamp"], expected["timestamp"]))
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
assert(robot.DOMAIN_DOF == 32 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DOMAIN_ENUMS.FOURIER_FSM_PASSIVE == 0)
assert(robot.WIRE_TYPE_COUNT == 45 and robot.OFFICIAL_RECORD_COUNT == 45 and robot.ROUTE_COUNT == 7172)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("fourier_aurora/msg/AuroraState"))
assert(robot.has_route("/aurora_state"))
assert(robot.has_native_method('AuroraClient::Init') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('fourier_aurora'))
do
    local sub = robot.FourierFsmLifecycleClient(client)
    local cmd = robot.FourierFsmStateCmd.sample()
    local bad = robot.FourierFsmStateCmd.sample(); bad.fsm_state_code = 99
    assert(not robot.FourierFsmStateCmd.validate(bad) and robot.FourierFsmStateCmd.encode(bad) == nil)
    local bst = sub:set_aurora_fsm_state(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FourierFsmStateCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FourierFsmStateCmd.decode(w24); assert(dec ~= nil and dec.fsm_state_code == cmd.fsm_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FourierFsmStateCmd.decode(w24) == nil)
    local ost, env32 = sub:set_aurora_fsm_state(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FourierFsmStateCmd.decode(py).fsm_state_code == cmd.fsm_state_code)
end
do
    local sub = robot.FourierWholeBodyPdClient(client)
    local cmd = robot.FourierWholeBodyPdCmd.sample()
    local bad = robot.FourierWholeBodyPdCmd.sample(); bad.body_segment_code = 18
    assert(not robot.FourierWholeBodyPdCmd.validate(bad) and robot.FourierWholeBodyPdCmd.encode(bad) == nil)
    local bst = sub:set_joint_pd_command(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FourierWholeBodyPdCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FourierWholeBodyPdCmd.decode(w24); assert(dec ~= nil and dec.body_segment_code == cmd.body_segment_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FourierWholeBodyPdCmd.decode(w24) == nil)
    local ost, env32 = sub:set_joint_pd_command(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FourierWholeBodyPdCmd.decode(py).body_segment_code == cmd.body_segment_code)
end
do
    local sub = robot.FourierDexHandClient(client)
    local cmd = robot.FourierDexHandCmd.sample()
    local bad = robot.FourierDexHandCmd.sample(); bad.hand_side_code = 6
    assert(not robot.FourierDexHandCmd.validate(bad) and robot.FourierDexHandCmd.encode(bad) == nil)
    local bst = sub:set_dex_hand_fingers(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FourierDexHandCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FourierDexHandCmd.decode(w24); assert(dec ~= nil and dec.hand_side_code == cmd.hand_side_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FourierDexHandCmd.decode(w24) == nil)
    local ost, env32 = sub:set_dex_hand_fingers(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FourierDexHandCmd.decode(py).hand_side_code == cmd.hand_side_code)
end
do
    local sub = robot.FourierAuroraTelemetryClient(client)
    local cmd = robot.FourierAuroraTelemetry.sample()
    local bad = robot.FourierAuroraTelemetry.sample(); bad.fsm_state_code = 88
    assert(not robot.FourierAuroraTelemetry.validate(bad) and robot.FourierAuroraTelemetry.encode(bad) == nil)
    local bst = sub:decode_aurora_state(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.FourierAuroraTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.FourierAuroraTelemetry.decode(w24); assert(dec ~= nil and dec.fsm_state_code == cmd.fsm_state_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.FourierAuroraTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_aurora_state(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.FourierAuroraTelemetry.decode(py).fsm_state_code == cmd.fsm_state_code)
end
local b1 = robot.FourierWholeBodyPdCmd.sample(); local b3 = robot.FourierAuroraTelemetry.sample()
local bw1 = robot.FourierWholeBodyPdCmd.encode(b1); local bw3 = robot.FourierAuroraTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.FourierWholeBodyPdCmd.decode(dp0.payload); local d3 = robot.FourierAuroraTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.body_segment_code == b1.body_segment_code and d3.fsm_state_code == b3.fsm_state_code)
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
