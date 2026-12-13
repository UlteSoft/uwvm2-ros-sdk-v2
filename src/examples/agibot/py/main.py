"""Complete agibot CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import agibot_observation as obs
import agibot_robot as robot

WS_GUEST = bytes([0, 0, 3, 0, 0, 0, 111, 107, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 111, 107, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.position == expected.position, "position mismatch"
    assert actual.velocity == expected.velocity, "velocity mismatch"
    assert actual.effort == expected.effort, "effort mismatch"
    assert actual.error_code == expected.error_code, "error_code mismatch"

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
assert client.profile() == 0
st, dec_bytes, gw = client.decode_wire(29535449, WS_WIRE, capacity=89)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(29535449, dec_bytes, capacity=96)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(29535449, WS_BAD, capacity=89)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 32 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DomainEnums.AIMDK_ACTION_IDLE == 0
assert robot.WIRE_TYPE_COUNT == 133 and robot.OFFICIAL_RECORD_COUNT == 133 and robot.ROUTE_COUNT == 358
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("aimdk_msgs/msg/AgentProperties")
assert robot.has_route("/agent/process_audio_output")
assert robot.has_native_method("AimdkClient::GetMcAction") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("aimdk_msgs")
_sub = robot.AimdkLifecycleClient(client)
_cmd = robot.AimdkLifecycleCmd.sample()
_bad = robot.AimdkLifecycleCmd.sample(); _bad.action_mode_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.transition_mc_action(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.AimdkLifecycleCmd.decode(_w24); assert _dec is not None and _dec.action_mode_code == _cmd.action_mode_code
assert robot.AimdkLifecycleCmd.decode(_w24[:-1]) is None and robot.AimdkLifecycleCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.transition_mc_action(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.AimdkWholeBodyMotionClient(client)
_cmd = robot.AimdkWholeBodyJointCmd.sample()
_bad = robot.AimdkWholeBodyJointCmd.sample(); _bad.limb_group_idx = 20
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.publish_whole_body_joints(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.AimdkWholeBodyJointCmd.decode(_w24); assert _dec is not None and _dec.limb_group_idx == _cmd.limb_group_idx
assert robot.AimdkWholeBodyJointCmd.decode(_w24[:-1]) is None and robot.AimdkWholeBodyJointCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.publish_whole_body_joints(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.AimdkDexHandEffectorClient(client)
_cmd = robot.AimdkDexHandCmd.sample()
_bad = robot.AimdkDexHandCmd.sample(); _bad.hand_side_code = 7
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.set_dex_hand_grasp(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.AimdkDexHandCmd.decode(_w24); assert _dec is not None and _dec.hand_side_code == _cmd.hand_side_code
assert robot.AimdkDexHandCmd.decode(_w24[:-1]) is None and robot.AimdkDexHandCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.set_dex_hand_grasp(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.AimdkSystemTelemetryClient(client)
_cmd = robot.AimdkSystemTelemetry.sample()
_bad = robot.AimdkSystemTelemetry.sample(); _bad.system_state_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_system_telemetry(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.AimdkSystemTelemetry.decode(_w24); assert _dec is not None and _dec.system_state_code == _cmd.system_state_code
assert robot.AimdkSystemTelemetry.decode(_w24[:-1]) is None and robot.AimdkSystemTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_system_telemetry(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.AimdkWholeBodyJointCmd.sample(); _b3 = robot.AimdkSystemTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.AimdkWholeBodyJointCmd.decode(_dp0[4]); _d3 = robot.AimdkSystemTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.limb_group_idx == _b1.limb_group_idx and _d3.system_state_code == _b3.system_state_code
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
