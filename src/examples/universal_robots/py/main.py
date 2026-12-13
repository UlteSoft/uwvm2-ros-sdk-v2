"""Complete universal_robots CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import universal_robots_observation as obs
import universal_robots_robot as robot

WS_GUEST = bytes([3])
WS_WIRE = bytes([0, 1, 0, 0, 3])
WS_BAD = bytes([0, 1, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 3])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.status == expected.status, "status mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=65)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=69)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=65)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DomainEnums.UR_MODE_POWER_OFF == 3
assert robot.WIRE_TYPE_COUNT == 3 and robot.OFFICIAL_RECORD_COUNT == 96 and robot.ROUTE_COUNT == 3
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("ur_dashboard_msgs/msg/OperationalMode")
assert robot.has_route("/universal_robots/read")
assert robot.has_native_method("RTDEControlInterface::moveJ") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("ur_dashboard_msgs")
_sub = robot.UrDashboardClient(client)
_cmd = robot.UrDashboardModeCmd.sample()
_bad = robot.UrDashboardModeCmd.sample(); _bad.dashboard_op_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.power_on_and_release_brakes(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.UrDashboardModeCmd.decode(_w24); assert _dec is not None and _dec.dashboard_op_code == _cmd.dashboard_op_code
assert robot.UrDashboardModeCmd.decode(_w24[:-1]) is None and robot.UrDashboardModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.power_on_and_release_brakes(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.UrRtdeControlClient(client)
_cmd = robot.UrRtdeServoJCmd.sample()
_bad = robot.UrRtdeServoJCmd.sample(); _bad.axis_index = 12
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_rtde_servo_j(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.UrRtdeServoJCmd.decode(_w24); assert _dec is not None and _dec.axis_index == _cmd.axis_index
assert robot.UrRtdeServoJCmd.decode(_w24[:-1]) is None and robot.UrRtdeServoJCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_rtde_servo_j(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.UrToolIoClient(client)
_cmd = robot.UrToolIoPayloadCmd.sample()
_bad = robot.UrToolIoPayloadCmd.sample(); _bad.tool_voltage_v = 60
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.set_tool_voltage_and_payload(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.UrToolIoPayloadCmd.decode(_w24); assert _dec is not None and _dec.tool_voltage_v == _cmd.tool_voltage_v
assert robot.UrToolIoPayloadCmd.decode(_w24[:-1]) is None and robot.UrToolIoPayloadCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.set_tool_voltage_and_payload(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.UrRtdeReceiveClient(client)
_cmd = robot.UrRtdeReceiveTelemetry.sample()
_bad = robot.UrRtdeReceiveTelemetry.sample(); _bad.robot_mode_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.read_rtde_and_safety_status(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.UrRtdeReceiveTelemetry.decode(_w24); assert _dec is not None and _dec.robot_mode_code == _cmd.robot_mode_code
assert robot.UrRtdeReceiveTelemetry.decode(_w24[:-1]) is None and robot.UrRtdeReceiveTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.read_rtde_and_safety_status(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.UrRtdeServoJCmd.sample(); _b3 = robot.UrRtdeReceiveTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.UrRtdeServoJCmd.decode(_dp0[4]); _d3 = robot.UrRtdeReceiveTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.axis_index == _b1.axis_index and _d3.robot_mode_code == _b3.robot_mode_code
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
