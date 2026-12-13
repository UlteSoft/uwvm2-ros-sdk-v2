"""Complete elephant CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import elephant_observation as obs
import elephant_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.status == expected.status, "status mismatch"
    assert actual.pin1 == expected.pin1, "pin1 mismatch"
    assert actual.pin2 == expected.pin2, "pin2 mismatch"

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
st, dec_bytes, gw = client.decode_wire(5037111, WS_WIRE, capacity=80)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(5037111, dec_bytes, capacity=84)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(5037111, WS_BAD, capacity=80)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DomainEnums.MYCOBOT_POWER_OFF == 0
assert robot.WIRE_TYPE_COUNT == 196 and robot.OFFICIAL_RECORD_COUNT == 196 and robot.ROUTE_COUNT == 12161
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("action_msgs/msg/GoalInfo")
assert robot.has_route("/battery_status")
assert robot.has_native_method("ChassisControl/close") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("vendor_native")
_sub = robot.MyCobotPowerServoClient(client)
_cmd = robot.MyCobotPowerModeCmd.sample()
_bad = robot.MyCobotPowerModeCmd.sample(); _bad.power_on_bit = 8
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.power_on_and_enable_fresh_mode(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.MyCobotPowerModeCmd.decode(_w24); assert _dec is not None and _dec.power_on_bit == _cmd.power_on_bit
assert robot.MyCobotPowerModeCmd.decode(_w24[:-1]) is None and robot.MyCobotPowerModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.power_on_and_enable_fresh_mode(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.MyCobotJointAnglesClient(client)
_cmd = robot.MyCobotAnglesSpeedCmd.sample()
_bad = robot.MyCobotAnglesSpeedCmd.sample(); _bad.servo_id = 32
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_joint_angles(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.MyCobotAnglesSpeedCmd.decode(_w24); assert _dec is not None and _dec.servo_id == _cmd.servo_id
assert robot.MyCobotAnglesSpeedCmd.decode(_w24[:-1]) is None and robot.MyCobotAnglesSpeedCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_joint_angles(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.MyCobotGripperPumpClient(client)
_cmd = robot.MyCobotGripperIoCmd.sample()
_bad = robot.MyCobotGripperIoCmd.sample(); _bad.gripper_state_code = 7
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.control_gripper_and_pump(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.MyCobotGripperIoCmd.decode(_w24); assert _dec is not None and _dec.gripper_state_code == _cmd.gripper_state_code
assert robot.MyCobotGripperIoCmd.decode(_w24[:-1]) is None and robot.MyCobotGripperIoCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.control_gripper_and_pump(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.MyCobotStatusTelemetryClient(client)
_cmd = robot.MyCobotStatusTelemetry.sample()
_bad = robot.MyCobotStatusTelemetry.sample(); _bad.power_status_bit = 9
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_pump_and_servo_state(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.MyCobotStatusTelemetry.decode(_w24); assert _dec is not None and _dec.power_status_bit == _cmd.power_status_bit
assert robot.MyCobotStatusTelemetry.decode(_w24[:-1]) is None and robot.MyCobotStatusTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_pump_and_servo_state(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.MyCobotAnglesSpeedCmd.sample(); _b3 = robot.MyCobotStatusTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.MyCobotAnglesSpeedCmd.decode(_dp0[4]); _d3 = robot.MyCobotStatusTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.servo_id == _b1.servo_id and _d3.power_status_bit == _b3.power_status_bit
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
