"""Complete ros1 CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""
import ros1_observation as obs
import ros1_robot as robot

WS_GUEST = bytes([0, 0, 0, 0, 0, 0, 0, 0])
WS_WIRE = bytes([0, 0, 0, 0, 0, 0, 0, 0])
WS_BAD = bytes([0, 0, 0, 0, 0, 0, 0])

def check_obs(frame):
    # Step 2: Decode frame into ObservationRecord and reject truncated slices.
    expected = robot.ObservationRecord.sample()
    actual = robot.ObservationRecord.decode(frame)
    assert actual is not None, "decode failed"
    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"
    assert actual.data_sec == expected.data_sec, "data_sec mismatch"
    assert actual.data_nsec == expected.data_nsec, "data_nsec mismatch"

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
st, dec_bytes, gw = client.decode_wire(1, WS_WIRE, capacity=72)
assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST
st, enc_bytes, ww = client.encode_wire(1, dec_bytes, capacity=72)
assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE
st_bad, _, _ = client.decode_wire(1, WS_BAD, capacity=72)
assert st_bad != 0

# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\1.
assert robot.DOMAIN_DOF == 8 and robot.DOMAIN_CONTROL_HZ == 200 and robot.DomainEnums.ROS1_NODE_STOPPED == 0
assert robot.WIRE_TYPE_COUNT == 1 and robot.OFFICIAL_RECORD_COUNT == 20 and robot.ROUTE_COUNT == 3
assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")
assert robot.has_official_record("std_msgs/Time")
assert robot.has_route("/ros1/read")
assert robot.has_native_method("ros::init") and not robot.has_native_method('__wros_nonexistent__')
assert robot.has_native_group("roscpp")
_sub = robot.Ros1NodeHandleClient(client)
_cmd = robot.Ros1NodeLifecycleCmd.sample()
_bad = robot.Ros1NodeLifecycleCmd.sample(); _bad.spin_mode_code = 18
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.init_node_handle_and_rate(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.Ros1NodeLifecycleCmd.decode(_w24); assert _dec is not None and _dec.spin_mode_code == _cmd.spin_mode_code
assert robot.Ros1NodeLifecycleCmd.decode(_w24[:-1]) is None and robot.Ros1NodeLifecycleCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.init_node_handle_and_rate(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.Ros1TopicPublisherClient(client)
_cmd = robot.Ros1TopicPublishCmd.sample()
_bad = robot.Ros1TopicPublishCmd.sample(); _bad.queue_size_msgs = 20000
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.publish_ros1_message(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.Ros1TopicPublishCmd.decode(_w24); assert _dec is not None and _dec.queue_size_msgs == _cmd.queue_size_msgs
assert robot.Ros1TopicPublishCmd.decode(_w24[:-1]) is None and robot.Ros1TopicPublishCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.publish_ros1_message(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.Ros1ServiceActionClient(client)
_cmd = robot.Ros1ServiceGoalCmd.sample()
_bad = robot.Ros1ServiceGoalCmd.sample(); _bad.rpc_kind_code = 25
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.call_service_or_action_goal(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.Ros1ServiceGoalCmd.decode(_w24); assert _dec is not None and _dec.rpc_kind_code == _cmd.rpc_kind_code
assert robot.Ros1ServiceGoalCmd.decode(_w24[:-1]) is None and robot.Ros1ServiceGoalCmd.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.call_service_or_action_goal(_cmd); assert _sto != 0 and _sub.next_seq == 2
_sub = robot.Ros1GraphTelemetryClient(client)
_cmd = robot.Ros1MasterGraphTelemetry.sample()
_bad = robot.Ros1MasterGraphTelemetry.sample(); _bad.node_state_code = 77
assert not _bad.validate() and _bad.encode() is None
_stb, _, _ = _sub.decode_ros1_time_and_stats(_bad); assert _stb == 22 and _sub.next_seq == 1
_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24
_dec = robot.Ros1MasterGraphTelemetry.decode(_w24); assert _dec is not None and _dec.node_state_code == _cmd.node_state_code
assert robot.Ros1MasterGraphTelemetry.decode(_w24[:-1]) is None and robot.Ros1MasterGraphTelemetry.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None
_sto, _, _ = _sub.decode_ros1_time_and_stats(_cmd); assert _sto != 0 and _sub.next_seq == 2
_b1 = robot.Ros1TopicPublishCmd.sample(); _b3 = robot.Ros1MasterGraphTelemetry.sample()
_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None
assert robot.agp_page_count(48, 24) == 2
_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)
assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48
assert robot.AgpPage.encode(1, 48, 25, _bw1) is None
_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)
assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)
_d1 = robot.Ros1TopicPublishCmd.decode(_dp0[4]); _d3 = robot.Ros1MasterGraphTelemetry.decode(_dp1[4])
assert _d1 is not None and _d3 is not None and _d1.queue_size_msgs == _b1.queue_size_msgs and _d3.node_state_code == _b3.node_state_code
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
