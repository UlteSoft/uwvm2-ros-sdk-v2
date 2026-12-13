"""Complete fourier CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import fourier_observation as obs
import fourier_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.timestamp == expected.timestamp, "timestamp mismatch"
    assert actual.q == expected.q, "q mismatch"
    assert actual.q_dot == expected.q_dot, "q_dot mismatch"
    assert actual.lf_touch == expected.lf_touch, "lf_touch mismatch"
    assert actual.rf_touch == expected.rf_touch, "rf_touch mismatch"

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
st, dec_bytes, gw = client.decode_wire(55612778, WS_WIRE, capacity=308)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(55612778, dec_bytes, capacity=318)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(55612778, WS_BAD, capacity=308)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 32 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DomainEnums.FOURIER_FSM_PASSIVE == 0
assert robot.WIRE_TYPE_COUNT == 45 and robot.OFFICIAL_RECORD_COUNT == 45 and robot.ROUTE_COUNT == 7172
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("fourier_aurora/msg/AuroraState")
assert robot.has_route("/aurora_state")
assert robot.has_native_method("AuroraClient::Init") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("fourier_aurora")
_sub = robot.FourierFsmLifecycleClient(client)
_cmd = robot.FourierFsmStateCmd.sample()
_bad = robot.FourierFsmStateCmd.sample(); _bad.fsm_state_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.set_aurora_fsm_state(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FourierFsmStateCmd.decode(_w24); assert _dec is not None and _dec.fsm_state_code == _cmd.fsm_state_code
assert robot.FourierFsmStateCmd.decode(_w24[:-1]) is None and robot.FourierFsmStateCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.set_aurora_fsm_state(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FourierWholeBodyPdClient(client)
_cmd = robot.FourierWholeBodyPdCmd.sample()
_bad = robot.FourierWholeBodyPdCmd.sample(); _bad.body_segment_code = 18
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.set_joint_pd_command(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FourierWholeBodyPdCmd.decode(_w24); assert _dec is not None and _dec.body_segment_code == _cmd.body_segment_code
assert robot.FourierWholeBodyPdCmd.decode(_w24[:-1]) is None and robot.FourierWholeBodyPdCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.set_joint_pd_command(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FourierDexHandClient(client)
_cmd = robot.FourierDexHandCmd.sample()
_bad = robot.FourierDexHandCmd.sample(); _bad.hand_side_code = 6
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.set_dex_hand_fingers(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FourierDexHandCmd.decode(_w24); assert _dec is not None and _dec.hand_side_code == _cmd.hand_side_code
assert robot.FourierDexHandCmd.decode(_w24[:-1]) is None and robot.FourierDexHandCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.set_dex_hand_fingers(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FourierAuroraTelemetryClient(client)
_cmd = robot.FourierAuroraTelemetry.sample()
_bad = robot.FourierAuroraTelemetry.sample(); _bad.fsm_state_code = 88
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_aurora_state(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FourierAuroraTelemetry.decode(_w24); assert _dec is not None and _dec.fsm_state_code == _cmd.fsm_state_code
assert robot.FourierAuroraTelemetry.decode(_w24[:-1]) is None and robot.FourierAuroraTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_aurora_state(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.FourierWholeBodyPdCmd.sample(); _b3 = robot.FourierAuroraTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.FourierWholeBodyPdCmd.decode(_dp0[4]); _d3 = robot.FourierAuroraTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.body_segment_code == _b1.body_segment_code and _d3.fsm_state_code == _b3.fsm_state_code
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
