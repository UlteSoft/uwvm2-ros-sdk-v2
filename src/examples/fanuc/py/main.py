"""Complete fanuc CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import fanuc_observation as obs
import fanuc_robot as robot

WS_GUEST = bytes([1, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.force_x == expected.force_x, "force_x mismatch"
    assert actual.force_z == expected.force_z, "force_z mismatch"
    assert actual.moment_z == expected.moment_z, "moment_z mismatch"
    assert actual.fs_type == expected.fs_type, "fs_type mismatch"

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
st, dec_bytes, gw = client.decode_wire(7549850, WS_WIRE, capacity=74)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(7549850, dec_bytes, capacity=80)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(7549850, WS_BAD, capacity=74)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 125 and robot.DomainEnums.FANUC_RMI_CONNECT == 1
assert robot.WIRE_TYPE_COUNT == 151 and robot.OFFICIAL_RECORD_COUNT == 151 and robot.ROUTE_COUNT == 1274
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("action_msgs/msg/GoalInfo")
assert robot.has_route("/feedback_states")
assert robot.has_native_method("fanuc_stream/msg/CommandPacket") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("fanuc_stream")
_sub = robot.FanucRmiControllerClient(client)
_cmd = robot.FanucRmiModeCmd.sample()
_bad = robot.FanucRmiModeCmd.sample(); _bad.rmi_op_code = 88
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.initialize_rmi_and_start_stream(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FanucRmiModeCmd.decode(_w24); assert _dec is not None and _dec.rmi_op_code == _cmd.rmi_op_code
assert robot.FanucRmiModeCmd.decode(_w24[:-1]) is None and robot.FanucRmiModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.initialize_rmi_and_start_stream(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FanucStreamMotionClient(client)
_cmd = robot.FanucStreamJointCmd.sample()
_bad = robot.FanucStreamJointCmd.sample(); _bad.coord_select_code = 9
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_stream_joint_command(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FanucStreamJointCmd.decode(_w24); assert _dec is not None and _dec.coord_select_code == _cmd.coord_select_code
assert robot.FanucStreamJointCmd.decode(_w24[:-1]) is None and robot.FanucStreamJointCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_stream_joint_command(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FanucToolIoRegisterClient(client)
_cmd = robot.FanucToolIoRegCmd.sample()
_bad = robot.FanucToolIoRegCmd.sample(); _bad.reg_kind_code = 25
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.write_register_or_dout(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FanucToolIoRegCmd.decode(_w24); assert _dec is not None and _dec.reg_kind_code == _cmd.reg_kind_code
assert robot.FanucToolIoRegCmd.decode(_w24[:-1]) is None and robot.FanucToolIoRegCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.write_register_or_dout(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FanucStreamStatusClient(client)
_cmd = robot.FanucStreamStatusTelemetry.sample()
_bad = robot.FanucStreamStatusTelemetry.sample(); _bad.stream_status_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.read_force_and_stream_status(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FanucStreamStatusTelemetry.decode(_w24); assert _dec is not None and _dec.stream_status_code == _cmd.stream_status_code
assert robot.FanucStreamStatusTelemetry.decode(_w24[:-1]) is None and robot.FanucStreamStatusTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.read_force_and_stream_status(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.FanucStreamJointCmd.sample(); _b3 = robot.FanucStreamStatusTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.FanucStreamJointCmd.decode(_dp0[4]); _d3 = robot.FanucStreamStatusTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.coord_select_code == _b1.coord_select_code and _d3.stream_status_code == _b3.stream_status_code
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
