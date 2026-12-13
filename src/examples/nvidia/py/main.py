"""Complete nvidia CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import nvidia_observation as obs
import nvidia_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 98, 97, 115, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 98, 97, 115, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 98, 97, 115, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.left_ticks == expected.left_ticks, "left_ticks mismatch"
    assert actual.right_ticks == expected.right_ticks, "right_ticks mismatch"
    assert actual.encoder_timestamp == expected.encoder_timestamp, "encoder_timestamp mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=97)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=108)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=97)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 4 and robot.DOMAIN_CONTROL_HZ == 100 and robot.DomainEnums.NOVA_STATE_UNCONFIGURED == 1
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 19 and robot.ROUTE_COUNT == 3
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("isaac_ros_nova_interfaces/EncoderTicks")
assert robot.has_route("/nvidia/read")
assert robot.has_native_method("NovaNode::OnConfigure") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("isaac_ros_nova_interfaces")
_sub = robot.NovaSystemLifecycleClient(client)
_cmd = robot.NovaLifecycleModeCmd.sample()
_bad = robot.NovaLifecycleModeCmd.sample(); _bad.lifecycle_req_code = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.activate_nova_manager(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.NovaLifecycleModeCmd.decode(_w24); assert _dec is not None and _dec.lifecycle_req_code == _cmd.lifecycle_req_code
assert robot.NovaLifecycleModeCmd.decode(_w24[:-1]) is None and robot.NovaLifecycleModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.activate_nova_manager(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.NovaOdometryNavClient(client)
_cmd = robot.NovaChassisNavCmd.sample()
_bad = robot.NovaChassisNavCmd.sample(); _bad.cmd_priority_code = 32
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_carter_twist_command(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.NovaChassisNavCmd.decode(_w24); assert _dec is not None and _dec.cmd_priority_code == _cmd.cmd_priority_code
assert robot.NovaChassisNavCmd.decode(_w24[:-1]) is None and robot.NovaChassisNavCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_carter_twist_command(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.NovaHawkSensorSyncClient(client)
_cmd = robot.NovaSensorSyncCmd.sample()
_bad = robot.NovaSensorSyncCmd.sample(); _bad.sync_enable_bit = 8
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.configure_hawk_ptp_sync(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.NovaSensorSyncCmd.decode(_w24); assert _dec is not None and _dec.sync_enable_bit == _cmd.sync_enable_bit
assert robot.NovaSensorSyncCmd.decode(_w24[:-1]) is None and robot.NovaSensorSyncCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.configure_hawk_ptp_sync(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.NovaHealthTelemetryClient(client)
_cmd = robot.NovaHealthTelemetry.sample()
_bad = robot.NovaHealthTelemetry.sample(); _bad.platform_state_code = 88
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_encoder_ticks(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.NovaHealthTelemetry.decode(_w24); assert _dec is not None and _dec.platform_state_code == _cmd.platform_state_code
assert robot.NovaHealthTelemetry.decode(_w24[:-1]) is None and robot.NovaHealthTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_encoder_ticks(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.NovaChassisNavCmd.sample(); _b3 = robot.NovaHealthTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.NovaChassisNavCmd.decode(_dp0[4]); _d3 = robot.NovaHealthTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.cmd_priority_code == _b1.cmd_priority_code and _d3.platform_state_code == _b3.platform_state_code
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
