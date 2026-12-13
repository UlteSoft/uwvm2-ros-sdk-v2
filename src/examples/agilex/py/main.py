"""Complete agilex CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import agilex_observation as obs
import agilex_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.soc == expected.soc, "soc mismatch"
    assert actual.battery_voltage == expected.battery_voltage, "battery_voltage mismatch"
    assert actual.battery_current == expected.battery_current, "battery_current mismatch"
    assert actual.alarm_status_1 == expected.alarm_status_1, "alarm_status_1 mismatch"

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
st, dec_bytes, gw = client.decode_wire(330273489, WS_WIRE, capacity=88)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(330273489, dec_bytes, capacity=88)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(330273489, WS_BAD, capacity=88)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 200 and robot.DomainEnums.AGILEX_CTRL_IDLE == 0
assert robot.WIRE_TYPE_COUNT == 20 and robot.OFFICIAL_RECORD_COUNT == 20 and robot.ROUTE_COUNT == 89
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("builtin_interfaces/msg/Time")
assert robot.has_route("/bunker_rc_state")
assert robot.has_native_method("ScoutBase::Connect") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("scout_msgs")
_sub = robot.AgilexChassisModeClient(client)
_cmd = robot.AgilexChassisModeCmd.sample()
_bad = robot.AgilexChassisModeCmd.sample(); _bad.ctrl_mode_code = 42
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.enable_can_control_mode(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.AgilexChassisModeCmd.decode(_w24); assert _dec is not None and _dec.ctrl_mode_code == _cmd.ctrl_mode_code
assert robot.AgilexChassisModeCmd.decode(_w24[:-1]) is None and robot.AgilexChassisModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.enable_can_control_mode(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.AgilexMobilityArmClient(client)
_cmd = robot.AgilexTwistArmCmd.sample()
_bad = robot.AgilexTwistArmCmd.sample(); _bad.drive_mode_code = 15
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_motion_twist_or_joint(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.AgilexTwistArmCmd.decode(_w24); assert _dec is not None and _dec.drive_mode_code == _cmd.drive_mode_code
assert robot.AgilexTwistArmCmd.decode(_w24[:-1]) is None and robot.AgilexTwistArmCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_motion_twist_or_joint(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.AgilexPiperGripperClient(client)
_cmd = robot.AgilexPiperGripperCmd.sample()
_bad = robot.AgilexPiperGripperCmd.sample(); _bad.gripper_enable_flag = 5
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.set_gripper_and_lights(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.AgilexPiperGripperCmd.decode(_w24); assert _dec is not None and _dec.gripper_enable_flag == _cmd.gripper_enable_flag
assert robot.AgilexPiperGripperCmd.decode(_w24[:-1]) is None and robot.AgilexPiperGripperCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.set_gripper_and_lights(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.AgilexPlatformTelemetryClient(client)
_cmd = robot.AgilexPlatformTelemetry.sample()
_bad = robot.AgilexPlatformTelemetry.sample(); _bad.ctrl_mode_code = 22
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_bms_and_motion(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.AgilexPlatformTelemetry.decode(_w24); assert _dec is not None and _dec.ctrl_mode_code == _cmd.ctrl_mode_code
assert robot.AgilexPlatformTelemetry.decode(_w24[:-1]) is None and robot.AgilexPlatformTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_bms_and_motion(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.AgilexTwistArmCmd.sample(); _b3 = robot.AgilexPlatformTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.AgilexTwistArmCmd.decode(_dp0[4]); _d3 = robot.AgilexPlatformTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.drive_mode_code == _b1.drive_mode_code and _d3.ctrl_mode_code == _b3.ctrl_mode_code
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
