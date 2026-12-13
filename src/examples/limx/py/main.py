"""Complete limx CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import limx_observation as obs
import limx_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 109, 97, 112, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 111, 107])
WS_WIRE = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 109, 97, 112, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 111, 107])
WS_BAD = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 109, 97, 112, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 111])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.estimate_height == expected.estimate_height, "estimate_height mismatch"
    assert actual.header_seq == expected.header_seq, "header_seq mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=97)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=97)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=97)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 12 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DomainEnums.LIMX_MODE_IDLE == 0
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 6
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("limxsdk::msg::perception_msgs::HeightEstimateResult")
assert robot.has_route("/limx/read")
assert robot.has_native_method("PointFoot::getInstance") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("limxsdk")
_sub = robot.LimxStandLifecycleClient(client)
_cmd = robot.LimxLocomotionModeCmd.sample()
_bad = robot.LimxLocomotionModeCmd.sample(); _bad.loco_mode_code = 88
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.switch_locomotion_mode(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.LimxLocomotionModeCmd.decode(_w24); assert _dec is not None and _dec.loco_mode_code == _cmd.loco_mode_code
assert robot.LimxLocomotionModeCmd.decode(_w24[:-1]) is None and robot.LimxLocomotionModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.switch_locomotion_mode(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.LimxLowLevelMotorClient(client)
_cmd = robot.LimxPointFootMotorCmd.sample()
_bad = robot.LimxPointFootMotorCmd.sample(); _bad.leg_slot_idx = 8
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.publish_robot_cmd(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.LimxPointFootMotorCmd.decode(_w24); assert _dec is not None and _dec.leg_slot_idx == _cmd.leg_slot_idx
assert robot.LimxPointFootMotorCmd.decode(_w24[:-1]) is None and robot.LimxPointFootMotorCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.publish_robot_cmd(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.LimxImuCalibrationClient(client)
_cmd = robot.LimxSensorCalibCmd.sample()
_bad = robot.LimxSensorCalibCmd.sample(); _bad.calib_action_code = 25
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.trigger_perception_and_calib(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.LimxSensorCalibCmd.decode(_w24); assert _dec is not None and _dec.calib_action_code == _cmd.calib_action_code
assert robot.LimxSensorCalibCmd.decode(_w24[:-1]) is None and robot.LimxSensorCalibCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.trigger_perception_and_calib(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.LimxDiagnosticTelemetryClient(client)
_cmd = robot.LimxDiagnosticTelemetry.sample()
_bad = robot.LimxDiagnosticTelemetry.sample(); _bad.loco_mode_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_height_and_diag(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.LimxDiagnosticTelemetry.decode(_w24); assert _dec is not None and _dec.loco_mode_code == _cmd.loco_mode_code
assert robot.LimxDiagnosticTelemetry.decode(_w24[:-1]) is None and robot.LimxDiagnosticTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_height_and_diag(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.LimxPointFootMotorCmd.sample(); _b3 = robot.LimxDiagnosticTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.LimxPointFootMotorCmd.decode(_dp0[4]); _d3 = robot.LimxDiagnosticTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.leg_slot_idx == _b1.leg_slot_idx and _d3.loco_mode_code == _b3.loco_mode_code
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
