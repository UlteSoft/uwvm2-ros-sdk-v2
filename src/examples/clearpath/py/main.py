"""Complete clearpath CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import clearpath_observation as obs
import clearpath_robot as robot

WS_GUEST = bytes([1, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.state == expected.state, "state mismatch"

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
st, dec_bytes, gw = client.decode_wire(33557060, WS_WIRE, capacity=72)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(33557060, dec_bytes, capacity=76)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(33557060, WS_BAD, capacity=72)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 4 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DomainEnums.CLEARPATH_DOCK_IDLE == 0
assert robot.WIRE_TYPE_COUNT == 96 and robot.OFFICIAL_RECORD_COUNT == 96 and robot.ROUTE_COUNT == 1240
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("action_msgs/msg/GoalInfo")
assert robot.has_route("/autonomy_api/v1_3/appliance/pallet_pose")
assert robot.has_native_method("PlatformController::SetStopStatus") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("clearpath_platform_msgs")
_sub = robot.ClearpathPlatformModeClient(client)
_cmd = robot.ClearpathPlatformModeCmd.sample()
_bad = robot.ClearpathPlatformModeCmd.sample(); _bad.platform_mode_code = 44
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.configure_safety_and_drive_mode(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.ClearpathPlatformModeCmd.decode(_w24); assert _dec is not None and _dec.platform_mode_code == _cmd.platform_mode_code
assert robot.ClearpathPlatformModeCmd.decode(_w24[:-1]) is None and robot.ClearpathPlatformModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.configure_safety_and_drive_mode(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.ClearpathDriveMotionClient(client)
_cmd = robot.ClearpathCmdVelDriveCmd.sample()
_bad = robot.ClearpathCmdVelDriveCmd.sample(); _bad.kinematics_mode = 20
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.publish_velocity_twist(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.ClearpathCmdVelDriveCmd.decode(_w24); assert _dec is not None and _dec.kinematics_mode == _cmd.kinematics_mode
assert robot.ClearpathCmdVelDriveCmd.decode(_w24[:-1]) is None and robot.ClearpathCmdVelDriveCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.publish_velocity_twist(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.ClearpathDockLightingClient(client)
_cmd = robot.ClearpathDockLightCmd.sample()
_bad = robot.ClearpathDockLightCmd.sample(); _bad.dock_action_code = 30
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.trigger_dock_and_lights(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.ClearpathDockLightCmd.decode(_w24); assert _dec is not None and _dec.dock_action_code == _cmd.dock_action_code
assert robot.ClearpathDockLightCmd.decode(_w24[:-1]) is None and robot.ClearpathDockLightCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.trigger_dock_and_lights(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.ClearpathBmsTelemetryClient(client)
_cmd = robot.ClearpathBmsTelemetry.sample()
_bad = robot.ClearpathBmsTelemetry.sample(); _bad.dock_state_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_dock_and_battery(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.ClearpathBmsTelemetry.decode(_w24); assert _dec is not None and _dec.dock_state_code == _cmd.dock_state_code
assert robot.ClearpathBmsTelemetry.decode(_w24[:-1]) is None and robot.ClearpathBmsTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_dock_and_battery(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.ClearpathCmdVelDriveCmd.sample(); _b3 = robot.ClearpathBmsTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.ClearpathCmdVelDriveCmd.decode(_dp0[4]); _d3 = robot.ClearpathBmsTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.kinematics_mode == _b1.kinematics_mode and _d3.dock_state_code == _b3.dock_state_code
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
