"""Complete yaskawa CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import yaskawa_observation as obs
import yaskawa_robot as robot

WS_GUEST = bytes([3, 4, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 3, 4, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 3, 4, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 255, 255, 255, 254, 255, 255, 255, 255, 0, 0, 3, 232])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.number == expected.number, "number mismatch"
    assert actual.sub_code == expected.sub_code, "sub_code mismatch"
    assert actual.datetime_sec == expected.datetime_sec, "datetime_sec mismatch"
    assert actual.datetime_nanosec == expected.datetime_nanosec, "datetime_nanosec mismatch"

check_obs(robot.SAMPLE_FRAME)
check_obs(SAMPLE_BE)
assert robot.ObservationRecord.sample().encode() == robot.SAMPLE_FRAME

# Step 3: DriverEnvelope command encode & feedback decode round-trip.
env = robot.DriverEnvelope.encode_command(42, b"\x11\x22\x33\x44")
assert len(env) == 12 and robot.DriverEnvelope.decode_feedback(env) == (42, b"\x11\x22\x33\x44")
assert robot.DriverEnvelope.decode_feedback(env[:7]) is None

# Step 4: Live RobotClient host version, profile, wire transcoding, and invalid frame rejection.
client = robot.RobotClient(0, 0)
assert client.version() == robot.DEFAULT_VERSION
assert client.profile() == robot.DEFAULT_PROFILE_ID
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=87)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=92)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=87)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 250 and robot.DomainEnums.MOTOROS2_READY_CODE == 0
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 19 and robot.ROUTE_COUNT == 3
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("motoros2_interfaces/ErrorInfo")
assert robot.has_route("/yaskawa/read")
assert robot.has_native_method("MotoRos2::Init") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("motoros2_interfaces")
_sub = robot.MotoRos2ServoModeClient(client)
_cmd = robot.MotoRos2TrajModeCmd.sample()
_bad = robot.MotoRos2TrajModeCmd.sample(); _bad.traj_mode_op = 25
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.start_trajectory_mode(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.MotoRos2TrajModeCmd.decode(_w24); assert _dec is not None and _dec.traj_mode_op == _cmd.traj_mode_op
assert robot.MotoRos2TrajModeCmd.decode(_w24[:-1]) is None and robot.MotoRos2TrajModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.start_trajectory_mode(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.MotoRos2TrajQueueClient(client)
_cmd = robot.MotoRos2JointTrajPtCmd.sample()
_bad = robot.MotoRos2JointTrajPtCmd.sample(); _bad.group_idx = 12
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_joint_trajectory_point(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.MotoRos2JointTrajPtCmd.decode(_w24); assert _dec is not None and _dec.group_idx == _cmd.group_idx
assert robot.MotoRos2JointTrajPtCmd.decode(_w24[:-1]) is None and robot.MotoRos2JointTrajPtCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_joint_trajectory_point(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.MotoRos2IoRegisterClient(client)
_cmd = robot.MotoRos2SingleIoCmd.sample()
_bad = robot.MotoRos2SingleIoCmd.sample(); _bad.io_write_bit = 7
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.write_single_io_address(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.MotoRos2SingleIoCmd.decode(_w24); assert _dec is not None and _dec.io_write_bit == _cmd.io_write_bit
assert robot.MotoRos2SingleIoCmd.decode(_w24[:-1]) is None and robot.MotoRos2SingleIoCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.write_single_io_address(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.MotoRos2StatusTelemetryClient(client)
_cmd = robot.MotoRos2ControllerTelemetry.sample()
_bad = robot.MotoRos2ControllerTelemetry.sample(); _bad.motion_ready_bit = 8
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_error_info_and_status(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.MotoRos2ControllerTelemetry.decode(_w24); assert _dec is not None and _dec.motion_ready_bit == _cmd.motion_ready_bit
assert robot.MotoRos2ControllerTelemetry.decode(_w24[:-1]) is None and robot.MotoRos2ControllerTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_error_info_and_status(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.MotoRos2JointTrajPtCmd.sample(); _b3 = robot.MotoRos2ControllerTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.MotoRos2JointTrajPtCmd.decode(_dp0[4]); _d3 = robot.MotoRos2ControllerTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.group_idx == _b1.group_idx and _d3.motion_ready_bit == _b3.motion_ready_bit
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
