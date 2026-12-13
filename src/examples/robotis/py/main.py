"""Complete robotis CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import robotis_observation as obs
import robotis_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 98, 97, 115, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 98, 97, 115, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 98, 97, 115, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.bumper == expected.bumper, "bumper mismatch"
    assert actual.left_encoder == expected.left_encoder, "left_encoder mismatch"
    assert actual.right_encoder == expected.right_encoder, "right_encoder mismatch"
    assert actual.battery == expected.battery, "battery mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=112)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=112)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=112)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 6 and robot.DOMAIN_CONTROL_HZ == 250 and robot.DomainEnums.DXL_TORQUE_DISABLE == 0
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 18 and robot.ROUTE_COUNT == 6
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("turtlebot3_msgs/SensorState")
assert robot.has_route("/robotis/read")
assert robot.has_native_method("PortHandler::openPort") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("dynamixel_sdk")
_sub = robot.DynamixelTorqueModeClient(client)
_cmd = robot.DynamixelOperatingModeCmd.sample()
_bad = robot.DynamixelOperatingModeCmd.sample(); _bad.dxl_motor_id = 300
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.set_operating_mode_and_torque(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.DynamixelOperatingModeCmd.decode(_w24); assert _dec is not None and _dec.dxl_motor_id == _cmd.dxl_motor_id
assert robot.DynamixelOperatingModeCmd.decode(_w24[:-1]) is None and robot.DynamixelOperatingModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.set_operating_mode_and_torque(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.DynamixelSyncWriteClient(client)
_cmd = robot.DynamixelSyncGoalCmd.sample()
_bad = robot.DynamixelSyncGoalCmd.sample(); _bad.servo_count = 64
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.group_sync_write_goal_positions(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.DynamixelSyncGoalCmd.decode(_w24); assert _dec is not None and _dec.servo_count == _cmd.servo_count
assert robot.DynamixelSyncGoalCmd.decode(_w24[:-1]) is None and robot.DynamixelSyncGoalCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.group_sync_write_goal_positions(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.DynamixelControlTableClient(client)
_cmd = robot.DynamixelRegisterIoCmd.sample()
_bad = robot.DynamixelRegisterIoCmd.sample(); _bad.reg_addr = 4096
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.write_control_table_register(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.DynamixelRegisterIoCmd.decode(_w24); assert _dec is not None and _dec.reg_addr == _cmd.reg_addr
assert robot.DynamixelRegisterIoCmd.decode(_w24[:-1]) is None and robot.DynamixelRegisterIoCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.write_control_table_register(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.DynamixelBusTelemetryClient(client)
_cmd = robot.DynamixelBusTelemetry.sample()
_bad = robot.DynamixelBusTelemetry.sample(); _bad.bumper_state_mask = 128
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_turtle_bot3_sensor_state(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.DynamixelBusTelemetry.decode(_w24); assert _dec is not None and _dec.bumper_state_mask == _cmd.bumper_state_mask
assert robot.DynamixelBusTelemetry.decode(_w24[:-1]) is None and robot.DynamixelBusTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_turtle_bot3_sensor_state(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.DynamixelSyncGoalCmd.sample(); _b3 = robot.DynamixelBusTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.DynamixelSyncGoalCmd.decode(_dp0[4]); _d3 = robot.DynamixelBusTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.servo_count == _b1.servo_count and _d3.bumper_state_mask == _b3.bumper_state_mask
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
