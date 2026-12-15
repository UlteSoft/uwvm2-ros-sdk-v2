"""Complete ros2 CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import ros2_observation as obs
import ros2_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0])
SAMPLE_BE = bytes([0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.sec == expected.sec, "sec mismatch"
    assert actual.nanosec == expected.nanosec, "nanosec mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=72)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=76)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=72)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 500 and robot.DomainEnums.ROS2_LC_UNCONFIGURED == 1
assert robot.WIRE_TYPE_COUNT == 6 and robot.OFFICIAL_RECORD_COUNT == 21 and robot.ROUTE_COUNT == 17
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("builtin_interfaces/Duration")
assert robot.has_route("/ros2/read")
assert robot.has_native_method("rclcpp::Node::create_publisher") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("rclcpp")
_sub = robot.Ros2LifecycleNodeClient(client)
_cmd = robot.Ros2LifecycleTransitionCmd.sample()
_bad = robot.Ros2LifecycleTransitionCmd.sample(); _bad.transition_id = 99
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.trigger_lifecycle_transition(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.Ros2LifecycleTransitionCmd.decode(_w24); assert _dec is not None and _dec.transition_id == _cmd.transition_id
assert robot.Ros2LifecycleTransitionCmd.decode(_w24[:-1]) is None and robot.Ros2LifecycleTransitionCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.trigger_lifecycle_transition(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.Ros2QosPublisherClient(client)
_cmd = robot.Ros2QosPublishCmd.sample()
_bad = robot.Ros2QosPublishCmd.sample(); _bad.reliability_code = 19
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.publish_with_qos_profile(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.Ros2QosPublishCmd.decode(_w24); assert _dec is not None and _dec.reliability_code == _cmd.reliability_code
assert robot.Ros2QosPublishCmd.decode(_w24[:-1]) is None and robot.Ros2QosPublishCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.publish_with_qos_profile(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.Ros2ActionServiceClient(client)
_cmd = robot.Ros2ActionGoalCmd.sample()
_bad = robot.Ros2ActionGoalCmd.sample(); _bad.goal_op_code = 28
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.send_goal_or_cancel_action(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.Ros2ActionGoalCmd.decode(_w24); assert _dec is not None and _dec.goal_op_code == _cmd.goal_op_code
assert robot.Ros2ActionGoalCmd.decode(_w24[:-1]) is None and robot.Ros2ActionGoalCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.send_goal_or_cancel_action(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.Ros2ExecutorTelemetryClient(client)
_cmd = robot.Ros2ExecutorTelemetry.sample()
_bad = robot.Ros2ExecutorTelemetry.sample(); _bad.lifecycle_state_id = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.read_duration_and_qos_metrics(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.Ros2ExecutorTelemetry.decode(_w24); assert _dec is not None and _dec.lifecycle_state_id == _cmd.lifecycle_state_id
assert robot.Ros2ExecutorTelemetry.decode(_w24[:-1]) is None and robot.Ros2ExecutorTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.read_duration_and_qos_metrics(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.Ros2QosPublishCmd.sample(); _b3 = robot.Ros2ExecutorTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.Ros2QosPublishCmd.decode(_dp0[4]); _d3 = robot.Ros2ExecutorTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.reliability_code == _b1.reliability_code and _d3.lifecycle_state_id == _b3.lifecycle_state_id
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
