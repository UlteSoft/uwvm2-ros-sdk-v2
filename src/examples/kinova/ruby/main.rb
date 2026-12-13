require_relative "uwrosv2/platform/kinova/observation"
require_relative "uwrosv2/platform/kinova/robot"
def check_obs(frame)
  expected = UwRosV2PlatformRobot.sample_observation
  actual = UwRosV2PlatformRobot.decode_observation(frame)
  raise 'decode' if actual.nil? || actual != expected
  raise 'trunc' unless UwRosV2PlatformRobot.decode_observation(frame[0...-1]).nil?
end
check_obs(UwRosV2PlatformRobot::SAMPLE_FRAME)
raise 'encode' unless UwRosV2PlatformRobot.encode_observation(UwRosV2PlatformRobot.sample_observation) == UwRosV2PlatformRobot::SAMPLE_FRAME
env = UwRosV2PlatformRobot.encode_command_envelope(42, [0x11, 0x22, 0x33, 0x44])
fb = UwRosV2PlatformRobot.decode_feedback_envelope(env)
raise 'env' if fb.nil? || fb[0] != 42 || fb[1] != [0x11, 0x22, 0x33, 0x44]
raise 'short' unless UwRosV2PlatformRobot.decode_feedback_envelope([1, 2, 3]).nil?
client = UwRosV2PlatformRobot::RobotClient.new
raise 'ver' unless client.version == UwRosV2PlatformRobot::DEFAULT_VERSION
raise 'prof' unless client.profile == UwRosV2PlatformRobot::DEFAULT_PROFILE_ID
raise 'dom' unless UwRosV2PlatformRobot::DOMAIN_DOF == 7 && UwRosV2PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && UwRosV2PlatformRobot::KORTEX_SERVO_SINGLE_LEVEL == 2
raise 'par' unless UwRosV2PlatformRobot::WIRE_TYPE_COUNT == 55 && UwRosV2PlatformRobot::OFFICIAL_RECORD_COUNT == 55 && UwRosV2PlatformRobot::ROUTE_COUNT == 11489
raise 'neg' if UwRosV2PlatformRobot.has_official_record?('__wros_nonexistent__') || UwRosV2PlatformRobot.has_route?('/__wros_nonexistent__')
raise 'rec' unless UwRosV2PlatformRobot.has_official_record?("action_msgs/msg/GoalInfo")
raise 'rte' unless UwRosV2PlatformRobot.has_route?("/arm_joint_angles/feedback")
raise 'nm' unless UwRosV2PlatformRobot.has_native_method('ethcomm.Ethernet_Communication_BroadcastSendPacket') && !UwRosV2PlatformRobot.has_native_method('__wros_nonexistent__')
raise 'ng' unless UwRosV2PlatformRobot.has_native_group('kinova_classic')
sub = UwRosV2PlatformRobot::KortexBaseConfigClient.new(client)
cmd = UwRosV2PlatformRobot::KortexServoingModeCmd.sample
bad = UwRosV2PlatformRobot::KortexServoingModeCmd.sample; bad.servoing_mode_code = 25
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.configure_servoing_and_faults(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::KortexServoingModeCmd.decode(w24); raise 'dec' if dec.nil? || dec.servoing_mode_code != cmd.servoing_mode_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::KortexServoingModeCmd.decode(w24).nil?
or_res = sub.configure_servoing_and_faults(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::KortexServoingModeCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::KortexBaseCyclicClient.new(client)
cmd = UwRosV2PlatformRobot::KortexCyclicActuatorCmd.sample
bad = UwRosV2PlatformRobot::KortexCyclicActuatorCmd.sample; bad.actuator_idx = 16
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.refresh_cyclic_actuator_cmd(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::KortexCyclicActuatorCmd.decode(w24); raise 'dec' if dec.nil? || dec.actuator_idx != cmd.actuator_idx
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::KortexCyclicActuatorCmd.decode(w24).nil?
or_res = sub.refresh_cyclic_actuator_cmd(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::KortexCyclicActuatorCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::KortexGripperClient.new(client)
cmd = UwRosV2PlatformRobot::KortexGripperFingerCmd.sample
bad = UwRosV2PlatformRobot::KortexGripperFingerCmd.sample; bad.gripper_mode_code = 18
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.send_gripper_command(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::KortexGripperFingerCmd.decode(w24); raise 'dec' if dec.nil? || dec.gripper_mode_code != cmd.gripper_mode_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::KortexGripperFingerCmd.decode(w24).nil?
or_res = sub.send_gripper_command(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::KortexGripperFingerCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::KortexFeedbackTelemetryClient.new(client)
cmd = UwRosV2PlatformRobot::KortexCyclicTelemetry.sample
bad = UwRosV2PlatformRobot::KortexCyclicTelemetry.sample; bad.arm_state_code = 66
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.decode_actuator_cyclic_feedback(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::KortexCyclicTelemetry.decode(w24); raise 'dec' if dec.nil? || dec.arm_state_code != cmd.arm_state_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::KortexCyclicTelemetry.decode(w24).nil?
or_res = sub.decode_actuator_cyclic_feedback(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::KortexCyclicTelemetry.decode(ofb[1]).nil?
b1 = UwRosV2PlatformRobot::KortexCyclicActuatorCmd.sample; b3 = UwRosV2PlatformRobot::KortexCyclicTelemetry.sample
bw1 = b1.encode; bw3 = b3.encode; raise 'b48' if bw1.nil? || bw3.nil?
raise 'agp_cnt' unless UwRosV2PlatformRobot.agp_page_count(48, 24) == 2
ap0 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 0, bw1); ap1 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 24, bw3)
raise 'agp_e' if ap0.nil? || ap0.length != 48 || ap1.nil? || ap1.length != 48
raise 'agp_o' unless UwRosV2PlatformRobot.agp_encode_page(1, 48, 25, bw1).nil?
dp0 = UwRosV2PlatformRobot.agp_decode_page(ap0); dp1 = UwRosV2PlatformRobot.agp_decode_page(ap1)
raise 'agp_d' if dp0.nil? || dp1.nil? || dp0[:flags] != 1 || dp0[:total_len] != 48 || dp1[:page_offset] != 24
d1 = UwRosV2PlatformRobot::KortexCyclicActuatorCmd.decode(dp0[:payload]); d3 = UwRosV2PlatformRobot::KortexCyclicTelemetry.decode(dp1[:payload])
raise 'agp_p' if d1.nil? || d3.nil? || d1.actuator_idx != b1.actuator_idx || d3.arm_state_code != b3.arm_state_code
ap0[0] = 0x42
raise 'agp_m' unless UwRosV2PlatformRobot.agp_decode_page(ap0).nil?
raise 'mj_meta' unless UwRosV2PlatformRobot::MUJOCO_SUBMIT_BYTES == 288 && UwRosV2PlatformRobot::MUJOCO_RESULT_BYTES == 40
raise 'mj_adm' unless UwRosV2PlatformRobot.mujoco_admit_target_mrad(500) && !UwRosV2PlatformRobot.mujoco_admit_target_mrad(2000)
raise 'mj_pd' unless UwRosV2PlatformRobot.mujoco_compute_pd_milli(500, 100, 200) == 780 && UwRosV2PlatformRobot.mujoco_compute_pd_milli(-500, 100, 200) == -1000
raise 'mj_rej' unless UwRosV2PlatformRobot.mujoco_encode_driver_submit(7, 1000000, 2000).nil?
mj = UwRosV2PlatformRobot.mujoco_encode_driver_submit(7, 1000000, 500)
raise 'mj_enc' if mj.nil? || mj.length != 288 || mj[262] != 0xe0 || mj[263] != 0x3f
mj_r40 = Array.new(40, 0); mj_r40[8] = 16; mj_r40[16] = 7
mj_dec = UwRosV2PlatformRobot.mujoco_decode_driver_result(mj_r40)
raise 'mj_dec' if mj_dec.nil? || mj_dec[:remote_status] != 0 || mj_dec[:body_len] != 16 || mj_dec[:echoed_seq] != 7
