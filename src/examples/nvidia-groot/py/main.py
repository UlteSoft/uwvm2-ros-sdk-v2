"""Complete nvidia-groot CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import nvidia_groot_observation as obs
import nvidia_groot_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.eef_9d == expected.eef_9d, "eef_9d mismatch"
    assert actual.gripper_position == expected.gripper_position, "gripper_position mismatch"
    assert actual.joint_position == expected.joint_position, "joint_position mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=132)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=132)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=132)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 16 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DomainEnums.GROOT_POLICY_IDLE == 0
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 3
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("DROID observation.state")
assert robot.has_route("/nvidia_groot/read")
assert robot.has_native_method("Gr00tPolicy::load_from_pretrained") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("gr00t.model.policy")
_sub = robot.GrootPolicyLifecycleClient(client)
_cmd = robot.GrootPolicyConfigCmd.sample()
_bad = robot.GrootPolicyConfigCmd.sample(); _bad.policy_mode_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.load_and_warmup_policy(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.GrootPolicyConfigCmd.decode(_w24); assert _dec is not None and _dec.policy_mode_code == _cmd.policy_mode_code
assert robot.GrootPolicyConfigCmd.decode(_w24[:-1]) is None and robot.GrootPolicyConfigCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.load_and_warmup_policy(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.GrootActionChunkClient(client)
_cmd = robot.GrootActionChunkCmd.sample()
_bad = robot.GrootActionChunkCmd.sample(); _bad.horizon_step_idx = 64
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.validate_and_dispatch_action_chunk(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.GrootActionChunkCmd.decode(_w24); assert _dec is not None and _dec.horizon_step_idx == _cmd.horizon_step_idx
assert robot.GrootActionChunkCmd.decode(_w24[:-1]) is None and robot.GrootActionChunkCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.validate_and_dispatch_action_chunk(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.GrootObservationTokenClient(client)
_cmd = robot.GrootObservationTokenCmd.sample()
_bad = robot.GrootObservationTokenCmd.sample(); _bad.camera_rig_mask = 128
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.encode_multi_modal_observation(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.GrootObservationTokenCmd.decode(_w24); assert _dec is not None and _dec.camera_rig_mask == _cmd.camera_rig_mask
assert robot.GrootObservationTokenCmd.decode(_w24[:-1]) is None and robot.GrootObservationTokenCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.encode_multi_modal_observation(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.GrootInferenceTelemetryClient(client)
_cmd = robot.GrootInferenceTelemetry.sample()
_bad = robot.GrootInferenceTelemetry.sample(); _bad.policy_state_code = 66
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.monitor_policy_latency(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.GrootInferenceTelemetry.decode(_w24); assert _dec is not None and _dec.policy_state_code == _cmd.policy_state_code
assert robot.GrootInferenceTelemetry.decode(_w24[:-1]) is None and robot.GrootInferenceTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.monitor_policy_latency(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.GrootActionChunkCmd.sample(); _b3 = robot.GrootInferenceTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.GrootActionChunkCmd.decode(_dp0[4]); _d3 = robot.GrootInferenceTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.horizon_step_idx == _b1.horizon_step_idx and _d3.policy_state_code == _b3.policy_state_code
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
