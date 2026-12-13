require_relative "uwrosv2/platform/franka/observation"
require_relative "uwrosv2/platform/franka/robot"
def check_obs(frame)
  expected = UwRosV2PlatformRobot.sample_observation
  actual = UwRosV2PlatformRobot.decode_observation(frame)
  raise 'decode' if actual.nil? || actual != expected
  raise 'trunc' unless UwRosV2PlatformRobot.decode_observation(frame[0...-1]).nil?
end
check_obs(UwRosV2PlatformRobot::SAMPLE_FRAME)
check_obs([0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0])
raise 'encode' unless UwRosV2PlatformRobot.encode_observation(UwRosV2PlatformRobot.sample_observation) == UwRosV2PlatformRobot::SAMPLE_FRAME
env = UwRosV2PlatformRobot.encode_command_envelope(42, [0x11, 0x22, 0x33, 0x44])
fb = UwRosV2PlatformRobot.decode_feedback_envelope(env)
raise 'env' if fb.nil? || fb[0] != 42 || fb[1] != [0x11, 0x22, 0x33, 0x44]
raise 'short' unless UwRosV2PlatformRobot.decode_feedback_envelope([1, 2, 3]).nil?
client = UwRosV2PlatformRobot::RobotClient.new
raise 'ver' unless client.version == UwRosV2PlatformRobot::DEFAULT_VERSION
raise 'prof' unless client.profile == UwRosV2PlatformRobot::DEFAULT_PROFILE_ID
raise 'dom' unless UwRosV2PlatformRobot::DOMAIN_DOF == 7 && UwRosV2PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && UwRosV2PlatformRobot::FRANKA_MODE_OTHER == 0
raise 'par' unless UwRosV2PlatformRobot::WIRE_TYPE_COUNT == 172 && UwRosV2PlatformRobot::OFFICIAL_RECORD_COUNT == 200 && UwRosV2PlatformRobot::ROUTE_COUNT == 13431
raise 'neg' if UwRosV2PlatformRobot.has_official_record?('__wros_nonexistent__') || UwRosV2PlatformRobot.has_route?('/__wros_nonexistent__')
raise 'rec' unless UwRosV2PlatformRobot.has_official_record?("unique_identifier_msgs/msg/UUID")
raise 'rte' unless UwRosV2PlatformRobot.has_route?("/libfranka/Gripper/readOnce_2f7ea1253d54")
raise 'nm' unless UwRosV2PlatformRobot.has_native_method('franka::Torques::Torques') && !UwRosV2PlatformRobot.has_native_method('__wros_nonexistent__')
raise 'ng' unless UwRosV2PlatformRobot.has_native_group('franka::ControllerMode')
sub = UwRosV2PlatformRobot::FrankaModeRecoveryClient.new(client)
cmd = UwRosV2PlatformRobot::FrankaModeCmd.sample
bad = UwRosV2PlatformRobot::FrankaModeCmd.sample; bad.robot_mode_req = 99
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.recover_and_set_collision(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::FrankaModeCmd.decode(w24); raise 'dec' if dec.nil? || dec.robot_mode_req != cmd.robot_mode_req
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::FrankaModeCmd.decode(w24).nil?
or_res = sub.recover_and_set_collision(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::FrankaModeCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::FrankaArmMotionClient.new(client)
cmd = UwRosV2PlatformRobot::FrankaJointMotionCmd.sample
bad = UwRosV2PlatformRobot::FrankaJointMotionCmd.sample; bad.motion_type_code = 25
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.send_rt_joint_command(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::FrankaJointMotionCmd.decode(w24); raise 'dec' if dec.nil? || dec.motion_type_code != cmd.motion_type_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::FrankaJointMotionCmd.decode(w24).nil?
or_res = sub.send_rt_joint_command(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::FrankaJointMotionCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::FrankaGripperClient.new(client)
cmd = UwRosV2PlatformRobot::FrankaGripperGraspCmd.sample
bad = UwRosV2PlatformRobot::FrankaGripperGraspCmd.sample; bad.gripper_op_code = 16
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.execute_grasp_action(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::FrankaGripperGraspCmd.decode(w24); raise 'dec' if dec.nil? || dec.gripper_op_code != cmd.gripper_op_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::FrankaGripperGraspCmd.decode(w24).nil?
or_res = sub.execute_grasp_action(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::FrankaGripperGraspCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::FrankaModelTelemetryClient.new(client)
cmd = UwRosV2PlatformRobot::FrankaModelTelemetry.sample
bad = UwRosV2PlatformRobot::FrankaModelTelemetry.sample; bad.robot_mode_state = 99
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.decode_robot_state_and_elbow(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::FrankaModelTelemetry.decode(w24); raise 'dec' if dec.nil? || dec.robot_mode_state != cmd.robot_mode_state
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::FrankaModelTelemetry.decode(w24).nil?
or_res = sub.decode_robot_state_and_elbow(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::FrankaModelTelemetry.decode(ofb[1]).nil?
b1 = UwRosV2PlatformRobot::FrankaJointMotionCmd.sample; b3 = UwRosV2PlatformRobot::FrankaModelTelemetry.sample
bw1 = b1.encode; bw3 = b3.encode; raise 'b48' if bw1.nil? || bw3.nil?
raise 'agp_cnt' unless UwRosV2PlatformRobot.agp_page_count(48, 24) == 2
ap0 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 0, bw1); ap1 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 24, bw3)
raise 'agp_e' if ap0.nil? || ap0.length != 48 || ap1.nil? || ap1.length != 48
raise 'agp_o' unless UwRosV2PlatformRobot.agp_encode_page(1, 48, 25, bw1).nil?
dp0 = UwRosV2PlatformRobot.agp_decode_page(ap0); dp1 = UwRosV2PlatformRobot.agp_decode_page(ap1)
raise 'agp_d' if dp0.nil? || dp1.nil? || dp0[:flags] != 1 || dp0[:total_len] != 48 || dp1[:page_offset] != 24
d1 = UwRosV2PlatformRobot::FrankaJointMotionCmd.decode(dp0[:payload]); d3 = UwRosV2PlatformRobot::FrankaModelTelemetry.decode(dp1[:payload])
raise 'agp_p' if d1.nil? || d3.nil? || d1.motion_type_code != b1.motion_type_code || d3.robot_mode_state != b3.robot_mode_state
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
