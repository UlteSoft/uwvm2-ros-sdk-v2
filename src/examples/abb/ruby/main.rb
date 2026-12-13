require_relative "uwrosv2/platform/abb/observation"
require_relative "uwrosv2/platform/abb/robot"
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
raise 'dom' unless UwRosV2PlatformRobot::DOMAIN_DOF == 6 && UwRosV2PlatformRobot::DOMAIN_CONTROL_HZ == 250 && UwRosV2PlatformRobot::ABB_RWS_OPMODE_INIT == 0
raise 'par' unless UwRosV2PlatformRobot::WIRE_TYPE_COUNT == 3 && UwRosV2PlatformRobot::OFFICIAL_RECORD_COUNT == 139 && UwRosV2PlatformRobot::ROUTE_COUNT == 6
raise 'neg' if UwRosV2PlatformRobot.has_official_record?('__wros_nonexistent__') || UwRosV2PlatformRobot.has_route?('/__wros_nonexistent__')
raise 'rec' unless UwRosV2PlatformRobot.has_official_record?("std_msgs/Header")
raise 'rte' unless UwRosV2PlatformRobot.has_route?("/abb/read")
raise 'nm' unless UwRosV2PlatformRobot.has_native_method('Channel::getMechanicalUnitGroupName') && !UwRosV2PlatformRobot.has_native_method('__wros_nonexistent__')
raise 'ng' unless UwRosV2PlatformRobot.has_native_group('std_msgs')
sub = UwRosV2PlatformRobot::AbbRwsStateMachineClient.new(client)
cmd = UwRosV2PlatformRobot::AbbRwsStateCmd.sample
bad = UwRosV2PlatformRobot::AbbRwsStateCmd.sample; bad.op_mode_code = 99
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.set_auto_motors_and_rapid(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::AbbRwsStateCmd.decode(w24); raise 'dec' if dec.nil? || dec.op_mode_code != cmd.op_mode_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::AbbRwsStateCmd.decode(w24).nil?
or_res = sub.set_auto_motors_and_rapid(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::AbbRwsStateCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::AbbEgmGuidanceClient.new(client)
cmd = UwRosV2PlatformRobot::AbbEgmJointCmd.sample
bad = UwRosV2PlatformRobot::AbbEgmJointCmd.sample; bad.egm_channel_idx = 16
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.send_egm_joint_reference(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::AbbEgmJointCmd.decode(w24); raise 'dec' if dec.nil? || dec.egm_channel_idx != cmd.egm_channel_idx
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::AbbEgmJointCmd.decode(w24).nil?
or_res = sub.send_egm_joint_reference(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::AbbEgmJointCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::AbbRapidIoClient.new(client)
cmd = UwRosV2PlatformRobot::AbbRapidIoCmd.sample
bad = UwRosV2PlatformRobot::AbbRapidIoCmd.sample; bad.signal_port_idx = 512
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.write_signal_and_symbol(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::AbbRapidIoCmd.decode(w24); raise 'dec' if dec.nil? || dec.signal_port_idx != cmd.signal_port_idx
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::AbbRapidIoCmd.decode(w24).nil?
or_res = sub.write_signal_and_symbol(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::AbbRapidIoCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::AbbControllerMonitorClient.new(client)
cmd = UwRosV2PlatformRobot::AbbEgmControllerTelemetry.sample
bad = UwRosV2PlatformRobot::AbbEgmControllerTelemetry.sample; bad.ctrl_mode_code = 99
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.monitor_controller_state(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::AbbEgmControllerTelemetry.decode(w24); raise 'dec' if dec.nil? || dec.ctrl_mode_code != cmd.ctrl_mode_code
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::AbbEgmControllerTelemetry.decode(w24).nil?
or_res = sub.monitor_controller_state(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::AbbEgmControllerTelemetry.decode(ofb[1]).nil?
b1 = UwRosV2PlatformRobot::AbbEgmJointCmd.sample; b3 = UwRosV2PlatformRobot::AbbEgmControllerTelemetry.sample
bw1 = b1.encode; bw3 = b3.encode; raise 'b48' if bw1.nil? || bw3.nil?
raise 'agp_cnt' unless UwRosV2PlatformRobot.agp_page_count(48, 24) == 2
ap0 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 0, bw1); ap1 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 24, bw3)
raise 'agp_e' if ap0.nil? || ap0.length != 48 || ap1.nil? || ap1.length != 48
raise 'agp_o' unless UwRosV2PlatformRobot.agp_encode_page(1, 48, 25, bw1).nil?
dp0 = UwRosV2PlatformRobot.agp_decode_page(ap0); dp1 = UwRosV2PlatformRobot.agp_decode_page(ap1)
raise 'agp_d' if dp0.nil? || dp1.nil? || dp0[:flags] != 1 || dp0[:total_len] != 48 || dp1[:page_offset] != 24
d1 = UwRosV2PlatformRobot::AbbEgmJointCmd.decode(dp0[:payload]); d3 = UwRosV2PlatformRobot::AbbEgmControllerTelemetry.decode(dp1[:payload])
raise 'agp_p' if d1.nil? || d3.nil? || d1.egm_channel_idx != b1.egm_channel_idx || d3.ctrl_mode_code != b3.ctrl_mode_code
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
