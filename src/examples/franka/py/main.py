"""Complete franka CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import franka_observation as obs
import franka_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.position == expected.position, "position mismatch"
    assert actual.desired_position == expected.desired_position, "desired_position mismatch"
    assert actual.commanded_position == expected.commanded_position, "commanded_position mismatch"
    assert actual.commanded_velocity == expected.commanded_velocity, "commanded_velocity mismatch"
    assert actual.commanded_acceleration == expected.commanded_acceleration, "commanded_acceleration mismatch"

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
st, dec_bytes, gw = client.decode_wire(26861737, WS_WIRE, capacity=81)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(26861737, dec_bytes, capacity=85)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(26861737, WS_BAD, capacity=81)
assert st_bad != 0
st_val, _, _ = client.rt_validate(26861737, WS_WIRE, capacity=81)
assert st_val == 0
client.rt_compute(26861737, WS_WIRE[:min(len(WS_WIRE), 168)], capacity=81)

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 7 and robot.DOMAIN_CONTROL_HZ == 1000 and robot.DomainEnums.FRANKA_MODE_OTHER == 0
assert robot.WIRE_TYPE_COUNT == 172 and robot.OFFICIAL_RECORD_COUNT == 200 and robot.ROUTE_COUNT == 13431
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("unique_identifier_msgs/msg/UUID")
assert robot.has_route("/libfranka/Gripper/readOnce_2f7ea1253d54")
assert robot.has_native_method("franka::Torques::Torques") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("franka::ControllerMode")
_sub = robot.FrankaModeRecoveryClient(client)
_cmd = robot.FrankaModeCmd.sample()
_bad = robot.FrankaModeCmd.sample(); _bad.robot_mode_req = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.recover_and_set_collision(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FrankaModeCmd.decode(_w24); assert _dec is not None and _dec.robot_mode_req == _cmd.robot_mode_req
assert robot.FrankaModeCmd.decode(_w24[:-1]) is None and robot.FrankaModeCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.recover_and_set_collision(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FrankaArmMotionClient(client)
_cmd = robot.FrankaJointMotionCmd.sample()
_bad = robot.FrankaJointMotionCmd.sample(); _bad.motion_type_code = 25
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_rt_joint_command(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FrankaJointMotionCmd.decode(_w24); assert _dec is not None and _dec.motion_type_code == _cmd.motion_type_code
assert robot.FrankaJointMotionCmd.decode(_w24[:-1]) is None and robot.FrankaJointMotionCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_rt_joint_command(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FrankaGripperClient(client)
_cmd = robot.FrankaGripperGraspCmd.sample()
_bad = robot.FrankaGripperGraspCmd.sample(); _bad.gripper_op_code = 16
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.execute_grasp_action(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FrankaGripperGraspCmd.decode(_w24); assert _dec is not None and _dec.gripper_op_code == _cmd.gripper_op_code
assert robot.FrankaGripperGraspCmd.decode(_w24[:-1]) is None and robot.FrankaGripperGraspCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.execute_grasp_action(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.FrankaModelTelemetryClient(client)
_cmd = robot.FrankaModelTelemetry.sample()
_bad = robot.FrankaModelTelemetry.sample(); _bad.robot_mode_state = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_robot_state_and_elbow(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.FrankaModelTelemetry.decode(_w24); assert _dec is not None and _dec.robot_mode_state == _cmd.robot_mode_state
assert robot.FrankaModelTelemetry.decode(_w24[:-1]) is None and robot.FrankaModelTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_robot_state_and_elbow(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.FrankaJointMotionCmd.sample(); _b3 = robot.FrankaModelTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.FrankaJointMotionCmd.decode(_dp0[4]); _d3 = robot.FrankaModelTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.motion_type_code == _b1.motion_type_code and _d3.robot_mode_state == _b3.robot_mode_state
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
