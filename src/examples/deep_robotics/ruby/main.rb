require_relative "uwrosv2/platform/deep_robotics/observation"
require_relative "uwrosv2/platform/deep_robotics/robot"
def check_obs(frame)
  expected = UwRosV2PlatformRobot.sample_observation
  actual = UwRosV2PlatformRobot.decode_observation(frame)
  raise 'decode' if actual.nil? || actual != expected
  raise 'trunc' unless UwRosV2PlatformRobot.decode_observation(frame[0...-1]).nil?
end
check_obs(UwRosV2PlatformRobot::SAMPLE_FRAME)
check_obs([0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0])
raise 'encode' unless UwRosV2PlatformRobot.encode_observation(UwRosV2PlatformRobot.sample_observation) == UwRosV2PlatformRobot::SAMPLE_FRAME
env = UwRosV2PlatformRobot.encode_command_envelope(42, [0x11, 0x22, 0x33, 0x44])
fb = UwRosV2PlatformRobot.decode_feedback_envelope(env)
raise 'env' if fb.nil? || fb[0] != 42 || fb[1] != [0x11, 0x22, 0x33, 0x44]
raise 'short' unless UwRosV2PlatformRobot.decode_feedback_envelope([1, 2, 3]).nil?
client = UwRosV2PlatformRobot::RobotClient.new
raise 'ver' unless client.version == UwRosV2PlatformRobot::DEFAULT_VERSION
raise 'prof' unless client.profile == UwRosV2PlatformRobot::DEFAULT_PROFILE_ID
raise 'dom' unless UwRosV2PlatformRobot::DOMAIN_DOF == 12 && UwRosV2PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && UwRosV2PlatformRobot::DR_MODE_PASSIVE == 0
raise 'par' unless UwRosV2PlatformRobot::WIRE_TYPE_COUNT == 44 && UwRosV2PlatformRobot::OFFICIAL_RECORD_COUNT == 44 && UwRosV2PlatformRobot::ROUTE_COUNT == 435
raise 'neg' if UwRosV2PlatformRobot.has_official_record?('__wros_nonexistent__') || UwRosV2PlatformRobot.has_route?('/__wros_nonexistent__')
raise 'rec' unless UwRosV2PlatformRobot.has_official_record?("builtin_interfaces/msg/Time")
raise 'rte' unless UwRosV2PlatformRobot.has_route?("/monitor/3145729/15728640")
raise 'nm' unless UwRosV2PlatformRobot.has_native_method('Sender::SendCmd') && !UwRosV2PlatformRobot.has_native_method('__wros_nonexistent__')
raise 'ng' unless UwRosV2PlatformRobot.has_native_group('drdds')
sub = UwRosV2PlatformRobot::DeepRoboticsGaitModeClient.new(client)
cmd = UwRosV2PlatformRobot::DeepRoboticsGaitModeCmd.sample
bad = UwRosV2PlatformRobot::DeepRoboticsGaitModeCmd.sample; bad.robot_mode_code = 99
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.set_locomotion_gait(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::DeepRoboticsGaitModeCmd.decode(w24); raise 'dec' if dec.nil? || dec.robot_mode_code != cmd.robot_mode_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::DeepRoboticsGaitModeCmd.decode(w24).nil?
or_res = sub.set_locomotion_gait(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::DeepRoboticsGaitModeCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::DeepRoboticsJointTorqueClient.new(client)
cmd = UwRosV2PlatformRobot::DeepRoboticsJointTorqueCmd.sample
bad = UwRosV2PlatformRobot::DeepRoboticsJointTorqueCmd.sample; bad.leg_index = 12
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.send_leg_joint_command(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::DeepRoboticsJointTorqueCmd.decode(w24); raise 'dec' if dec.nil? || dec.leg_index != cmd.leg_index
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::DeepRoboticsJointTorqueCmd.decode(w24).nil?
or_res = sub.send_leg_joint_command(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::DeepRoboticsJointTorqueCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::DeepRoboticsPayloadIoClient.new(client)
cmd = UwRosV2PlatformRobot::DeepRoboticsPayloadIoCmd.sample
bad = UwRosV2PlatformRobot::DeepRoboticsPayloadIoCmd.sample; bad.payload_rail_bit = 6
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.configure_payload_rails(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::DeepRoboticsPayloadIoCmd.decode(w24); raise 'dec' if dec.nil? || dec.payload_rail_bit != cmd.payload_rail_bit
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::DeepRoboticsPayloadIoCmd.decode(w24).nil?
or_res = sub.configure_payload_rails(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::DeepRoboticsPayloadIoCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::DeepRoboticsStateTelemetryClient.new(client)
cmd = UwRosV2PlatformRobot::DeepRoboticsStateTelemetry.sample
bad = UwRosV2PlatformRobot::DeepRoboticsStateTelemetry.sample; bad.robot_mode_code = 77
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.decode_imu_and_contact(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::DeepRoboticsStateTelemetry.decode(w24); raise 'dec' if dec.nil? || dec.robot_mode_code != cmd.robot_mode_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::DeepRoboticsStateTelemetry.decode(w24).nil?
or_res = sub.decode_imu_and_contact(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::DeepRoboticsStateTelemetry.decode(ofb[1]).nil?
b1 = UwRosV2PlatformRobot::DeepRoboticsJointTorqueCmd.sample; b3 = UwRosV2PlatformRobot::DeepRoboticsStateTelemetry.sample
bw1 = b1.encode; bw3 = b3.encode; raise 'b48' if bw1.nil? || bw3.nil?
raise 'agp_cnt' unless UwRosV2PlatformRobot.agp_page_count(48, 24) == 2
ap0 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 0, bw1); ap1 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 24, bw3)
raise 'agp_e' if ap0.nil? || ap0.length != 48 || ap1.nil? || ap1.length != 48
raise 'agp_o' unless UwRosV2PlatformRobot.agp_encode_page(1, 48, 25, bw1).nil?
dp0 = UwRosV2PlatformRobot.agp_decode_page(ap0); dp1 = UwRosV2PlatformRobot.agp_decode_page(ap1)
raise 'agp_d' if dp0.nil? || dp1.nil? || dp0[:flags] != 1 || dp0[:total_len] != 48 || dp1[:page_offset] != 24
d1 = UwRosV2PlatformRobot::DeepRoboticsJointTorqueCmd.decode(dp0[:payload]); d3 = UwRosV2PlatformRobot::DeepRoboticsStateTelemetry.decode(dp1[:payload])
raise 'agp_p' if d1.nil? || d3.nil? || d1.leg_index != b1.leg_index || d3.robot_mode_code != b3.robot_mode_code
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
