"""Complete wasi CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import wasi_observation as obs
import wasi_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.fs_filetype == expected.fs_filetype, "fs_filetype mismatch"
    assert actual.fs_flags == expected.fs_flags, "fs_flags mismatch"
    assert actual.fs_rights_base == expected.fs_rights_base, "fs_rights_base mismatch"
    assert actual.fs_rights_inheriting == expected.fs_rights_inheriting, "fs_rights_inheriting mismatch"

check_obs(robot.SAMPLE_FRAME)
assert robot.ObservationRecord.sample().encode() == robot.SAMPLE_FRAME

# Step 3: DriverEnvelope command encode & feedback decode round-trip.
env = robot.DriverEnvelope.encode_command(42, b"\x11\x22\x33\x44")
assert len(env) == 12 and robot.DriverEnvelope.decode_feedback(env) == (42, b"\x11\x22\x33\x44")
assert robot.DriverEnvelope.decode_feedback(env[:7]) is None

# Step 4: Live RobotClient host version, profile, wire transcoding, and invalid frame rejection.
client = robot.RobotClient(0, 0)
assert client.version() == robot.DEFAULT_VERSION
assert client.profile() == robot.DEFAULT_PROFILE_ID
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=88)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=88)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=88)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DomainEnums.WASI_RIGHT_FD_READ == 2
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 3
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("__wasi_fdstat_t")
assert robot.has_route("/wasi/read")
assert robot.has_native_method("wasi::args_get") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("wasi_snapshot_preview1")
_sub = robot.WasiCapabilityGrantClient(client)
_cmd = robot.WasiRightsModeCmd.sample()
_bad = robot.WasiRightsModeCmd.sample(); _bad.fd_num = 99999
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.verify_preopen_fd_stat(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.WasiRightsModeCmd.decode(_w24); assert _dec is not None and _dec.fd_num == _cmd.fd_num
assert robot.WasiRightsModeCmd.decode(_w24[:-1]) is None and robot.WasiRightsModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.verify_preopen_fd_stat(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.WasiDescriptorIoClient(client)
_cmd = robot.WasiFdReadWriteCmd.sample()
_bad = robot.WasiFdReadWriteCmd.sample(); _bad.fd_num = 99999
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.execute_bounded_fd_io(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.WasiFdReadWriteCmd.decode(_w24); assert _dec is not None and _dec.fd_num == _cmd.fd_num
assert robot.WasiFdReadWriteCmd.decode(_w24[:-1]) is None and robot.WasiFdReadWriteCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.execute_bounded_fd_io(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.WasiClockPollClient(client)
_cmd = robot.WasiClockPollSubCmd.sample()
_bad = robot.WasiClockPollSubCmd.sample(); _bad.clock_id = 20
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.sample_clock_and_poll(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.WasiClockPollSubCmd.decode(_w24); assert _dec is not None and _dec.clock_id == _cmd.clock_id
assert robot.WasiClockPollSubCmd.decode(_w24[:-1]) is None and robot.WasiClockPollSubCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.sample_clock_and_poll(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.WasiFdStatTelemetryClient(client)
_cmd = robot.WasiFdStatTelemetry.sample()
_bad = robot.WasiFdStatTelemetry.sample(); _bad.fs_filetype_code = 44
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_fd_stat_struct(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.WasiFdStatTelemetry.decode(_w24); assert _dec is not None and _dec.fs_filetype_code == _cmd.fs_filetype_code
assert robot.WasiFdStatTelemetry.decode(_w24[:-1]) is None and robot.WasiFdStatTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_fd_stat_struct(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.WasiFdReadWriteCmd.sample(); _b3 = robot.WasiFdStatTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.WasiFdReadWriteCmd.decode(_dp0[4]); _d3 = robot.WasiFdStatTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.fd_num == _b1.fd_num and _d3.fs_filetype_code == _b3.fs_filetype_code
assert robot.AgpPage.decode(_ap0[:23]) is None and robot.AgpPage.decode(b'B' + _ap0[1:]) is None
assert robot.MUJOCO_SUBMIT_BYTES == 288 and robot.MUJOCO_RESULT_BYTES == 40
assert robot.mujoco_admit_target_mrad(500) and not robot.mujoco_admit_target_mrad(2000)
assert robot.mujoco_compute_pd_milli(500, 100, 200) == 780 and robot.mujoco_compute_pd_milli(-500, 100, 200) == -1000
assert robot.mujoco_encode_driver_submit(7, 1000000, 2000) is None
_mj = robot.mujoco_encode_driver_submit(7, 1000000, 500)
assert _mj is not None and len(_mj) == 288 and _mj[262] == 0xe0 and _mj[263] == 0x3f
_mj_r40 = bytearray(40); _mj_r40[8] = 16; _mj_r40[16] = 7
_mj_dec = robot.mujoco_decode_driver_result(_mj_r40)
assert _mj_dec == {'remote_status': 0, 'body_len': 16, 'echoed_seq': 7} and robot.mujoco_decode_driver_result(_mj_r40[:23]) is None
