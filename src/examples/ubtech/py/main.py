"""Complete ubtech CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import ubtech_observation as obs
import ubtech_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 99, 97, 109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 111, 98, 106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 97, 114, 109, 0, 0, 0, 0, 0, 4, 0, 0, 0, 99, 117, 112, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 99, 97, 109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 111, 98, 106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 97, 114, 109, 0, 0, 0, 0, 0, 4, 0, 0, 0, 99, 117, 112, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 99, 97, 109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 111, 98, 106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 97, 114, 109, 0, 0, 0, 0, 0, 4, 0, 0, 0, 99, 117, 112])
SAMPLE_BE = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 63, 64, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.confidence == expected.confidence, "confidence mismatch"
    assert actual.pose_pose_position_z == expected.pose_pose_position_z, "pose_pose_position_z mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=172)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=176)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=172)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 32 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DomainEnums.WALKER_GAIT_STAND == 0
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 3
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("grab_demo_msgs/GraspCandidate")
assert robot.has_route("/ubtech/read")
assert robot.has_native_method("WalkerSdk::Connect") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("grab_demo_msgs")
_sub = robot.WalkerGaitLifecycleClient(client)
_cmd = robot.WalkerGaitModeCmd.sample()
_bad = robot.WalkerGaitModeCmd.sample(); _bad.gait_mode_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.switch_walker_gait_mode(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.WalkerGaitModeCmd.decode(_w24); assert _dec is not None and _dec.gait_mode_code == _cmd.gait_mode_code
assert robot.WalkerGaitModeCmd.decode(_w24[:-1]) is None and robot.WalkerGaitModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.switch_walker_gait_mode(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.WalkerLimbMotionClient(client)
_cmd = robot.WalkerLimbJointCmd.sample()
_bad = robot.WalkerLimbJointCmd.sample(); _bad.limb_group_code = 16
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.publish_limb_joint_target(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.WalkerLimbJointCmd.decode(_w24); assert _dec is not None and _dec.limb_group_code == _cmd.limb_group_code
assert robot.WalkerLimbJointCmd.decode(_w24[:-1]) is None and robot.WalkerLimbJointCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.publish_limb_joint_target(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.WalkerHandGraspClient(client)
_cmd = robot.WalkerHandGraspCmd.sample()
_bad = robot.WalkerHandGraspCmd.sample(); _bad.hand_side_code = 7
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.execute_grasp_candidate(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.WalkerHandGraspCmd.decode(_w24); assert _dec is not None and _dec.hand_side_code == _cmd.hand_side_code
assert robot.WalkerHandGraspCmd.decode(_w24[:-1]) is None and robot.WalkerHandGraspCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.execute_grasp_candidate(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.WalkerHumanoidTelemetryClient(client)
_cmd = robot.WalkerHumanoidTelemetry.sample()
_bad = robot.WalkerHumanoidTelemetry.sample(); _bad.gait_mode_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_walker_telemetry(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.WalkerHumanoidTelemetry.decode(_w24); assert _dec is not None and _dec.gait_mode_code == _cmd.gait_mode_code
assert robot.WalkerHumanoidTelemetry.decode(_w24[:-1]) is None and robot.WalkerHumanoidTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_walker_telemetry(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.WalkerLimbJointCmd.sample(); _b3 = robot.WalkerHumanoidTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.WalkerLimbJointCmd.decode(_dp0[4]); _d3 = robot.WalkerHumanoidTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.limb_group_code == _b1.limb_group_code and _d3.gait_mode_code == _b3.gait_mode_code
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
