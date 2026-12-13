"""Complete pal CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import pal_observation as obs
import pal_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 0, 0, 0, 0])
WS_BAD = bytes([0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.charge_state == expected.charge_state, "charge_state mismatch"
    assert actual.battery_percentage == expected.battery_percentage, "battery_percentage mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=69)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=69)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=69)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 14 and robot.DOMAIN_CONTROL_HZ == 200 and robot.DomainEnums.PAL_CHARGE_FULL == 5
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 6
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("pal_device_msgs/BatteryState")
assert robot.has_route("/pal/read")
assert robot.has_native_method("PlayMotionClient::sendGoal") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("pal_device_msgs")
_sub = robot.PalMotionManagerClient(client)
_cmd = robot.PalPlayMotionModeCmd.sample()
_bad = robot.PalPlayMotionModeCmd.sample(); _bad.motion_preset_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.execute_play_motion_preset(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.PalPlayMotionModeCmd.decode(_w24); assert _dec is not None and _dec.motion_preset_code == _cmd.motion_preset_code
assert robot.PalPlayMotionModeCmd.decode(_w24[:-1]) is None and robot.PalPlayMotionModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.execute_play_motion_preset(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.PalWholeBodyTrajClient(client)
_cmd = robot.PalWholeBodyJointCmd.sample()
_bad = robot.PalWholeBodyJointCmd.sample(); _bad.group_idx = 12
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_torso_and_arm_goal(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.PalWholeBodyJointCmd.decode(_w24); assert _dec is not None and _dec.group_idx == _cmd.group_idx
assert robot.PalWholeBodyJointCmd.decode(_w24[:-1]) is None and robot.PalWholeBodyJointCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_torso_and_arm_goal(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.PalGripperTtsClient(client)
_cmd = robot.PalGripperSpeechCmd.sample()
_bad = robot.PalGripperSpeechCmd.sample(); _bad.gripper_op_code = 19
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.command_gripper_and_tts(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.PalGripperSpeechCmd.decode(_w24); assert _dec is not None and _dec.gripper_op_code == _cmd.gripper_op_code
assert robot.PalGripperSpeechCmd.decode(_w24[:-1]) is None and robot.PalGripperSpeechCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.command_gripper_and_tts(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.PalDiagnosticsClient(client)
_cmd = robot.PalControllerTelemetry.sample()
_bad = robot.PalControllerTelemetry.sample(); _bad.charge_level_code = 88
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.read_battery_and_diagnostics(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.PalControllerTelemetry.decode(_w24); assert _dec is not None and _dec.charge_level_code == _cmd.charge_level_code
assert robot.PalControllerTelemetry.decode(_w24[:-1]) is None and robot.PalControllerTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.read_battery_and_diagnostics(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.PalWholeBodyJointCmd.sample(); _b3 = robot.PalControllerTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.PalWholeBodyJointCmd.decode(_dp0[4]); _d3 = robot.PalControllerTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.group_idx == _b1.group_idx and _d3.charge_level_code == _b3.charge_level_code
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
