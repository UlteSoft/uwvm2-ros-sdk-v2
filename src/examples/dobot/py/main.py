"""Complete dobot CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import dobot_observation as obs
import dobot_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 0, 1])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.is_enable == expected.is_enable, "is_enable mismatch"
    assert actual.is_connected == expected.is_connected, "is_connected mismatch"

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
st, dec_bytes, gw = client.decode_wire(9043073, WS_WIRE, capacity=76)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(9043073, dec_bytes, capacity=80)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(9043073, WS_BAD, capacity=76)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 250 and robot.DomainEnums.DOBOT_MODE_INIT == 1
assert robot.WIRE_TYPE_COUNT == 294 and robot.OFFICIAL_RECORD_COUNT == 294 and robot.ROUTE_COUNT == 1206
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("action_msgs/msg/GoalInfo")
assert robot.has_route("/amr/state")
assert robot.has_native_method("DobotDashboard::EnableRobot") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("dobot_msgs_v4")
_sub = robot.DobotDashboardClient(client)
_cmd = robot.DobotDashboardModeCmd.sample()
_bad = robot.DobotDashboardModeCmd.sample(); _bad.dashboard_op_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.enable_and_clear_error(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.DobotDashboardModeCmd.decode(_w24); assert _dec is not None and _dec.dashboard_op_code == _cmd.dashboard_op_code
assert robot.DobotDashboardModeCmd.decode(_w24[:-1]) is None and robot.DobotDashboardModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.enable_and_clear_error(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.DobotMotionMoveClient(client)
_cmd = robot.DobotMovJServoCmd.sample()
_bad = robot.DobotMovJServoCmd.sample(); _bad.motion_cmd_code = 40
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_mov_j_or_servo_j(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.DobotMovJServoCmd.decode(_w24); assert _dec is not None and _dec.motion_cmd_code == _cmd.motion_cmd_code
assert robot.DobotMovJServoCmd.decode(_w24[:-1]) is None and robot.DobotMovJServoCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_mov_j_or_servo_j(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.DobotToolIoGripperClient(client)
_cmd = robot.DobotToolIoCmd.sample()
_bad = robot.DobotToolIoCmd.sample(); _bad.tool_do_idx = 128
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.set_tool_digital_output(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.DobotToolIoCmd.decode(_w24); assert _dec is not None and _dec.tool_do_idx == _cmd.tool_do_idx
assert robot.DobotToolIoCmd.decode(_w24[:-1]) is None and robot.DobotToolIoCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.set_tool_digital_output(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.DobotRealtimeTelemetryClient(client)
_cmd = robot.DobotRealtimeTelemetry.sample()
_bad = robot.DobotRealtimeTelemetry.sample(); _bad.robot_mode_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.read_robot_status_packet(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.DobotRealtimeTelemetry.decode(_w24); assert _dec is not None and _dec.robot_mode_code == _cmd.robot_mode_code
assert robot.DobotRealtimeTelemetry.decode(_w24[:-1]) is None and robot.DobotRealtimeTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.read_robot_status_packet(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.DobotMovJServoCmd.sample(); _b3 = robot.DobotRealtimeTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.DobotMovJServoCmd.decode(_dp0[4]); _d3 = robot.DobotRealtimeTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.motion_cmd_code == _b1.motion_cmd_code and _d3.robot_mode_code == _b3.robot_mode_code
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
