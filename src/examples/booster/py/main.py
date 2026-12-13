"""Complete booster CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import booster_observation as obs
import booster_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.rpy == expected.rpy, "rpy mismatch"
    assert actual.gyro == expected.gyro, "gyro mismatch"
    assert actual.acc == expected.acc, "acc mismatch"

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
st, dec_bytes, gw = client.decode_wire(133884411, WS_WIRE, capacity=76)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(133884411, dec_bytes, capacity=80)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(133884411, WS_BAD, capacity=76)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 23 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DomainEnums.BOOSTER_MODE_DAMPING == 0
assert robot.WIRE_TYPE_COUNT == 44 and robot.OFFICIAL_RECORD_COUNT == 44 and robot.ROUTE_COUNT == 256
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("booster_interface/msg/BoosterApiReqMsg")
assert robot.has_route("/ai_subtitle")
assert robot.has_native_method("B1LocoClient::Init") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("booster_interface")
_sub = robot.BoosterLocoModeClient(client)
_cmd = robot.BoosterLocoModeCmd.sample()
_bad = robot.BoosterLocoModeCmd.sample(); _bad.loco_mode_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.change_locomotion_mode(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.BoosterLocoModeCmd.decode(_w24); assert _dec is not None and _dec.loco_mode_code == _cmd.loco_mode_code
assert robot.BoosterLocoModeCmd.decode(_w24[:-1]) is None and robot.BoosterLocoModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.change_locomotion_mode(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.BoosterLowMotorClient(client)
_cmd = robot.BoosterLowMotorCmd.sample()
_bad = robot.BoosterLowMotorCmd.sample(); _bad.motor_slot_idx = 48
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.publish_low_level_motor_cmd(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.BoosterLowMotorCmd.decode(_w24); assert _dec is not None and _dec.motor_slot_idx == _cmd.motor_slot_idx
assert robot.BoosterLowMotorCmd.decode(_w24[:-1]) is None and robot.BoosterLowMotorCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.publish_low_level_motor_cmd(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.BoosterHeadHandAuxClient(client)
_cmd = robot.BoosterHeadHandAuxCmd.sample()
_bad = robot.BoosterHeadHandAuxCmd.sample(); _bad.hand_side_code = 4
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.rotate_head_and_control_hand(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.BoosterHeadHandAuxCmd.decode(_w24); assert _dec is not None and _dec.hand_side_code == _cmd.hand_side_code
assert robot.BoosterHeadHandAuxCmd.decode(_w24[:-1]) is None and robot.BoosterHeadHandAuxCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.rotate_head_and_control_hand(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.BoosterDiagTelemetryClient(client)
_cmd = robot.BoosterDiagTelemetry.sample()
_bad = robot.BoosterDiagTelemetry.sample(); _bad.loco_mode_code = 88
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_imu_and_motor_diag(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.BoosterDiagTelemetry.decode(_w24); assert _dec is not None and _dec.loco_mode_code == _cmd.loco_mode_code
assert robot.BoosterDiagTelemetry.decode(_w24[:-1]) is None and robot.BoosterDiagTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_imu_and_motor_diag(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.BoosterLowMotorCmd.sample(); _b3 = robot.BoosterDiagTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.BoosterLowMotorCmd.decode(_dp0[4]); _d3 = robot.BoosterDiagTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.motor_slot_idx == _b1.motor_slot_idx and _d3.loco_mode_code == _b3.loco_mode_code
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
