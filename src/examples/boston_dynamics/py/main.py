"""Complete boston_dynamics CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import boston_dynamics_observation as obs
import boston_dynamics_robot as robot

WS_GUEST = bytes([10, 0])
WS_WIRE = bytes([10, 0])
WS_BAD = bytes([128])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.x == expected.x, "x mismatch"
    assert actual.y == expected.y, "y mismatch"
    assert actual.z == expected.z, "z mismatch"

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
st, dec_bytes, gw = client.decode_wire(4709267, WS_WIRE, capacity=66)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(4709267, dec_bytes, capacity=66)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(4709267, WS_BAD, capacity=66)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 12 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DomainEnums.SPOT_LEASE_BODY == 1
assert robot.WIRE_TYPE_COUNT == 1319 and robot.OFFICIAL_RECORD_COUNT == 1319 and robot.ROUTE_COUNT == 599
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("bosdyn.api.AcquireDataRequest")
assert robot.has_route("/body_pose/feedback")
assert robot.has_native_method("LeaseClient::AcquireLease") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("bosdyn.api")
_sub = robot.SpotLeasePowerClient(client)
_cmd = robot.SpotLeasePowerCmd.sample()
_bad = robot.SpotLeasePowerCmd.sample(); _bad.lease_resource_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.acquire_lease_and_power_on(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.SpotLeasePowerCmd.decode(_w24); assert _dec is not None and _dec.lease_resource_code == _cmd.lease_resource_code
assert robot.SpotLeasePowerCmd.decode(_w24[:-1]) is None and robot.SpotLeasePowerCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.acquire_lease_and_power_on(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.SpotMobilityCommandClient(client)
_cmd = robot.SpotSe2VelocityCmd.sample()
_bad = robot.SpotSe2VelocityCmd.sample(); _bad.gait_mode_code = 55
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_se2_velocity_command(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.SpotSe2VelocityCmd.decode(_w24); assert _dec is not None and _dec.gait_mode_code == _cmd.gait_mode_code
assert robot.SpotSe2VelocityCmd.decode(_w24[:-1]) is None and robot.SpotSe2VelocityCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_se2_velocity_command(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.SpotArmGripperClient(client)
_cmd = robot.SpotArmClawCmd.sample()
_bad = robot.SpotArmClawCmd.sample(); _bad.arm_stow_mode = 20
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.command_arm_claw_gripper(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.SpotArmClawCmd.decode(_w24); assert _dec is not None and _dec.arm_stow_mode == _cmd.arm_stow_mode
assert robot.SpotArmClawCmd.decode(_w24[:-1]) is None and robot.SpotArmClawCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.command_arm_claw_gripper(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.SpotStateMetricsClient(client)
_cmd = robot.SpotMetricsTelemetry.sample()
_bad = robot.SpotMetricsTelemetry.sample(); _bad.power_state_code = 44
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.poll_robot_state_and_cloud(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.SpotMetricsTelemetry.decode(_w24); assert _dec is not None and _dec.power_state_code == _cmd.power_state_code
assert robot.SpotMetricsTelemetry.decode(_w24[:-1]) is None and robot.SpotMetricsTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.poll_robot_state_and_cloud(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.SpotSe2VelocityCmd.sample(); _b3 = robot.SpotMetricsTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.SpotSe2VelocityCmd.decode(_dp0[4]); _d3 = robot.SpotMetricsTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.gait_mode_code == _b1.gait_mode_code and _d3.power_state_code == _b3.power_state_code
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
