-- Complete wasi Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.
local obs = require("uwrosv2/platform/wasi/observation")
local robot = require("uwrosv2/platform/wasi/robot")

local function eq(a, b)
    if not a or not b or #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function check_obs(frame)
    local expected = robot.sample_observation()
    local actual = robot.decode_observation(frame)
    assert(actual ~= nil)
    assert(eq(actual["fs_filetype"], expected["fs_filetype"]))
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
assert(robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DOMAIN_ENUMS.WASI_RIGHT_FD_READ == 2)
assert(robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 3)
assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))
assert(robot.has_official_record("__wasi_fdstat_t"))
assert(robot.has_route("/wasi/read"))
assert(robot.has_native_method('wasi::args_get') and not robot.has_native_method('__wros_nonexistent__'))
assert(robot.has_native_group('wasi_snapshot_preview1'))
do
    local sub = robot.WasiCapabilityGrantClient(client)
    local cmd = robot.WasiRightsModeCmd.sample()
    local bad = robot.WasiRightsModeCmd.sample(); bad.fd_num = 99999
    assert(not robot.WasiRightsModeCmd.validate(bad) and robot.WasiRightsModeCmd.encode(bad) == nil)
    local bst = sub:verify_preopen_fd_stat(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.WasiRightsModeCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.WasiRightsModeCmd.decode(w24); assert(dec ~= nil and dec.fd_num == cmd.fd_num)
    w24[1] = (w24[1] + 1) % 256; assert(robot.WasiRightsModeCmd.decode(w24) == nil)
    local ost, env32 = sub:verify_preopen_fd_stat(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.WasiRightsModeCmd.decode(py).fd_num == cmd.fd_num)
end
do
    local sub = robot.WasiDescriptorIoClient(client)
    local cmd = robot.WasiFdReadWriteCmd.sample()
    local bad = robot.WasiFdReadWriteCmd.sample(); bad.fd_num = 99999
    assert(not robot.WasiFdReadWriteCmd.validate(bad) and robot.WasiFdReadWriteCmd.encode(bad) == nil)
    local bst = sub:execute_bounded_fd_io(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.WasiFdReadWriteCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.WasiFdReadWriteCmd.decode(w24); assert(dec ~= nil and dec.fd_num == cmd.fd_num)
    w24[1] = (w24[1] + 1) % 256; assert(robot.WasiFdReadWriteCmd.decode(w24) == nil)
    local ost, env32 = sub:execute_bounded_fd_io(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.WasiFdReadWriteCmd.decode(py).fd_num == cmd.fd_num)
end
do
    local sub = robot.WasiClockPollClient(client)
    local cmd = robot.WasiClockPollSubCmd.sample()
    local bad = robot.WasiClockPollSubCmd.sample(); bad.clock_id = 20
    assert(not robot.WasiClockPollSubCmd.validate(bad) and robot.WasiClockPollSubCmd.encode(bad) == nil)
    local bst = sub:sample_clock_and_poll(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.WasiClockPollSubCmd.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.WasiClockPollSubCmd.decode(w24); assert(dec ~= nil and dec.clock_id == cmd.clock_id)
    w24[1] = (w24[1] + 1) % 256; assert(robot.WasiClockPollSubCmd.decode(w24) == nil)
    local ost, env32 = sub:sample_clock_and_poll(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.WasiClockPollSubCmd.decode(py).clock_id == cmd.clock_id)
end
do
    local sub = robot.WasiFdStatTelemetryClient(client)
    local cmd = robot.WasiFdStatTelemetry.sample()
    local bad = robot.WasiFdStatTelemetry.sample(); bad.fs_filetype_code = 44
    assert(not robot.WasiFdStatTelemetry.validate(bad) and robot.WasiFdStatTelemetry.encode(bad) == nil)
    local bst = sub:decode_fd_stat_struct(bad); assert(bst == 22 and sub.next_seq == 1)
    local w24 = robot.WasiFdStatTelemetry.encode(cmd); assert(w24 ~= nil and #w24 == 24)
    local dec = robot.WasiFdStatTelemetry.decode(w24); assert(dec ~= nil and dec.fs_filetype_code == cmd.fs_filetype_code)
    w24[1] = (w24[1] + 1) % 256; assert(robot.WasiFdStatTelemetry.decode(w24) == nil)
    local ost, env32 = sub:decode_fd_stat_struct(cmd); assert(ost == 0 and sub.next_seq == 2)
    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.WasiFdStatTelemetry.decode(py).fs_filetype_code == cmd.fs_filetype_code)
end
local b1 = robot.WasiFdReadWriteCmd.sample(); local b3 = robot.WasiFdStatTelemetry.sample()
local bw1 = robot.WasiFdReadWriteCmd.encode(b1); local bw3 = robot.WasiFdStatTelemetry.encode(b3)
assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)
local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)
assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)
assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)
local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)
assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)
local d1 = robot.WasiFdReadWriteCmd.decode(dp0.payload); local d3 = robot.WasiFdStatTelemetry.decode(dp1.payload)
assert(d1 ~= nil and d3 ~= nil and d1.fd_num == b1.fd_num and d3.fs_filetype_code == b3.fs_filetype_code)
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
