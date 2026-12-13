require_relative "uwrosv2/platform/fanuc/observation"
require_relative "uwrosv2/platform/fanuc/robot"
def check_obs(frame)
  expected = UwRosV2PlatformRobot.sample_observation
  actual = UwRosV2PlatformRobot.decode_observation(frame)
  raise 'decode' if actual.nil? || actual != expected
  raise 'trunc' unless UwRosV2PlatformRobot.decode_observation(frame[0...-1]).nil?
end
check_obs(UwRosV2PlatformRobot::SAMPLE_FRAME)
check_obs([0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2])
raise 'encode' unless UwRosV2PlatformRobot.encode_observation(UwRosV2PlatformRobot.sample_observation) == UwRosV2PlatformRobot::SAMPLE_FRAME
env = UwRosV2PlatformRobot.encode_command_envelope(42, [0x11, 0x22, 0x33, 0x44])
fb = UwRosV2PlatformRobot.decode_feedback_envelope(env)
raise 'env' if fb.nil? || fb[0] != 42 || fb[1] != [0x11, 0x22, 0x33, 0x44]
raise 'short' unless UwRosV2PlatformRobot.decode_feedback_envelope([1, 2, 3]).nil?
client = UwRosV2PlatformRobot::RobotClient.new
raise 'ver' unless client.version == UwRosV2PlatformRobot::DEFAULT_VERSION
raise 'prof' unless client.profile == UwRosV2PlatformRobot::DEFAULT_PROFILE_ID
raise 'dom' unless UwRosV2PlatformRobot::DOMAIN_DOF == 6 && UwRosV2PlatformRobot::DOMAIN_CONTROL_HZ == 125 && UwRosV2PlatformRobot::FANUC_RMI_CONNECT == 1
raise 'par' unless UwRosV2PlatformRobot::WIRE_TYPE_COUNT == 151 && UwRosV2PlatformRobot::OFFICIAL_RECORD_COUNT == 151 && UwRosV2PlatformRobot::ROUTE_COUNT == 1274
raise 'neg' if UwRosV2PlatformRobot.has_official_record?('__wros_nonexistent__') || UwRosV2PlatformRobot.has_route?('/__wros_nonexistent__')
raise 'rec' unless UwRosV2PlatformRobot.has_official_record?("action_msgs/msg/GoalInfo")
raise 'rte' unless UwRosV2PlatformRobot.has_route?("/feedback_states")
raise 'nm' unless UwRosV2PlatformRobot.has_native_method('fanuc_stream/msg/CommandPacket') && !UwRosV2PlatformRobot.has_native_method('__wros_nonexistent__')
raise 'ng' unless UwRosV2PlatformRobot.has_native_group('fanuc_stream')
sub = UwRosV2PlatformRobot::FanucRmiControllerClient.new(client)
cmd = UwRosV2PlatformRobot::FanucRmiModeCmd.sample
bad = UwRosV2PlatformRobot::FanucRmiModeCmd.sample; bad.rmi_op_code = 88
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.initialize_rmi_and_start_stream(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::FanucRmiModeCmd.decode(w24); raise 'dec' if dec.nil? || dec.rmi_op_code != cmd.rmi_op_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::FanucRmiModeCmd.decode(w24).nil?
or_res = sub.initialize_rmi_and_start_stream(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::FanucRmiModeCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::FanucStreamMotionClient.new(client)
cmd = UwRosV2PlatformRobot::FanucStreamJointCmd.sample
bad = UwRosV2PlatformRobot::FanucStreamJointCmd.sample; bad.coord_select_code = 9
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.send_stream_joint_command(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::FanucStreamJointCmd.decode(w24); raise 'dec' if dec.nil? || dec.coord_select_code != cmd.coord_select_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::FanucStreamJointCmd.decode(w24).nil?
or_res = sub.send_stream_joint_command(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::FanucStreamJointCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::FanucToolIoRegisterClient.new(client)
cmd = UwRosV2PlatformRobot::FanucToolIoRegCmd.sample
bad = UwRosV2PlatformRobot::FanucToolIoRegCmd.sample; bad.reg_kind_code = 25
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.write_register_or_dout(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::FanucToolIoRegCmd.decode(w24); raise 'dec' if dec.nil? || dec.reg_kind_code != cmd.reg_kind_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::FanucToolIoRegCmd.decode(w24).nil?
or_res = sub.write_register_or_dout(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::FanucToolIoRegCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::FanucStreamStatusClient.new(client)
cmd = UwRosV2PlatformRobot::FanucStreamStatusTelemetry.sample
bad = UwRosV2PlatformRobot::FanucStreamStatusTelemetry.sample; bad.stream_status_code = 77
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.read_force_and_stream_status(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::FanucStreamStatusTelemetry.decode(w24); raise 'dec' if dec.nil? || dec.stream_status_code != cmd.stream_status_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::FanucStreamStatusTelemetry.decode(w24).nil?
or_res = sub.read_force_and_stream_status(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::FanucStreamStatusTelemetry.decode(ofb[1]).nil?
b1 = UwRosV2PlatformRobot::FanucStreamJointCmd.sample; b3 = UwRosV2PlatformRobot::FanucStreamStatusTelemetry.sample
bw1 = b1.encode; bw3 = b3.encode; raise 'b48' if bw1.nil? || bw3.nil?
raise 'agp_cnt' unless UwRosV2PlatformRobot.agp_page_count(48, 24) == 2
ap0 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 0, bw1); ap1 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 24, bw3)
raise 'agp_e' if ap0.nil? || ap0.length != 48 || ap1.nil? || ap1.length != 48
raise 'agp_o' unless UwRosV2PlatformRobot.agp_encode_page(1, 48, 25, bw1).nil?
dp0 = UwRosV2PlatformRobot.agp_decode_page(ap0); dp1 = UwRosV2PlatformRobot.agp_decode_page(ap1)
raise 'agp_d' if dp0.nil? || dp1.nil? || dp0[:flags] != 1 || dp0[:total_len] != 48 || dp1[:page_offset] != 24
d1 = UwRosV2PlatformRobot::FanucStreamJointCmd.decode(dp0[:payload]); d3 = UwRosV2PlatformRobot::FanucStreamStatusTelemetry.decode(dp1[:payload])
raise 'agp_p' if d1.nil? || d3.nil? || d1.coord_select_code != b1.coord_select_code || d3.stream_status_code != b3.stream_status_code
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
