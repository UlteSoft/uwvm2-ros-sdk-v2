"""Complete kuka CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import kuka_observation as obs
import kuka_robot as robot

WS_GUEST = bytes([3, 0, 0, 0, 111, 107, 0, 0, 3, 0, 0, 0, 111, 107, 0])
WS_WIRE = bytes([0, 1, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 3, 0, 0, 0, 111, 107, 0])
WS_BAD = bytes([0, 1, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 3, 0, 0, 0, 111, 107])
SAMPLE_BE = bytes([0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.cycle_time == expected.cycle_time, "cycle_time mismatch"
    assert actual.drives_powered == expected.drives_powered, "drives_powered mismatch"
    assert actual.guard_stop == expected.guard_stop, "guard_stop mismatch"
    assert actual.operation_mode == expected.operation_mode, "operation_mode mismatch"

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
st, dec_bytes, gw = client.decode_wire(10692987, WS_WIRE, capacity=79)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(10692987, dec_bytes, capacity=83)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(10692987, WS_BAD, capacity=79)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 7 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DomainEnums.KUKA_FRI_SESSION_IDLE == 1
assert robot.WIRE_TYPE_COUNT == 67 and robot.OFFICIAL_RECORD_COUNT == 67 and robot.ROUTE_COUNT == 3575
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("action_msgs/msg/GoalInfo")
assert robot.has_route("/eac/MotionStateExternal")
assert robot.has_native_method("kuka.fri.CartesianVector") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("vendor_native")
_sub = robot.KukaFriSessionClient(client)
_cmd = robot.KukaFriSessionModeCmd.sample()
_bad = robot.KukaFriSessionModeCmd.sample(); _bad.session_state_req = 88
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.configure_fri_session_mode(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.KukaFriSessionModeCmd.decode(_w24); assert _dec is not None and _dec.session_state_req == _cmd.session_state_req
assert robot.KukaFriSessionModeCmd.decode(_w24[:-1]) is None and robot.KukaFriSessionModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.configure_fri_session_mode(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.KukaFriJointOverlayClient(client)
_cmd = robot.KukaFriJointTorqueCmd.sample()
_bad = robot.KukaFriJointTorqueCmd.sample(); _bad.axis_index = 18
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_fri_joint_impedance_cmd(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.KukaFriJointTorqueCmd.decode(_w24); assert _dec is not None and _dec.axis_index == _cmd.axis_index
assert robot.KukaFriJointTorqueCmd.decode(_w24[:-1]) is None and robot.KukaFriJointTorqueCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_fri_joint_impedance_cmd(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.KukaRsiCartesianIoClient(client)
_cmd = robot.KukaRsiCartesianCmd.sample()
_bad = robot.KukaRsiCartesianCmd.sample(); _bad.rsi_frame_id = -3
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_rsi_cartesian_corr(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.KukaRsiCartesianCmd.decode(_w24); assert _dec is not None and _dec.rsi_frame_id == _cmd.rsi_frame_id
assert robot.KukaRsiCartesianCmd.decode(_w24[:-1]) is None and robot.KukaRsiCartesianCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_rsi_cartesian_corr(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.KukaFriMonitorClient(client)
_cmd = robot.KukaFriMonitorTelemetry.sample()
_bad = robot.KukaFriMonitorTelemetry.sample(); _bad.session_state_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.read_kss_and_fri_telemetry(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.KukaFriMonitorTelemetry.decode(_w24); assert _dec is not None and _dec.session_state_code == _cmd.session_state_code
assert robot.KukaFriMonitorTelemetry.decode(_w24[:-1]) is None and robot.KukaFriMonitorTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.read_kss_and_fri_telemetry(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.KukaFriJointTorqueCmd.sample(); _b3 = robot.KukaFriMonitorTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.KukaFriJointTorqueCmd.decode(_dp0[4]); _d3 = robot.KukaFriMonitorTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.axis_index == _b1.axis_index and _d3.session_state_code == _b3.session_state_code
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
