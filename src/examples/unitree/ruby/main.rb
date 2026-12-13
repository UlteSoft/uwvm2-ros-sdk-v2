require_relative "uwrosv2/platform/unitree/observation"
require_relative "uwrosv2/platform/unitree/robot"
def check_obs(frame)
  expected = UwRosV2PlatformRobot.sample_observation
  actual = UwRosV2PlatformRobot.decode_observation(frame)
  raise 'decode' if actual.nil? || actual != expected
  raise 'trunc' unless UwRosV2PlatformRobot.decode_observation(frame[0...-1]).nil?
end
check_obs(UwRosV2PlatformRobot::SAMPLE_FRAME)
check_obs([0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
raise 'encode' unless UwRosV2PlatformRobot.encode_observation(UwRosV2PlatformRobot.sample_observation) == UwRosV2PlatformRobot::SAMPLE_FRAME
env = UwRosV2PlatformRobot.encode_command_envelope(42, [0x11, 0x22, 0x33, 0x44])
fb = UwRosV2PlatformRobot.decode_feedback_envelope(env)
raise 'env' if fb.nil? || fb[0] != 42 || fb[1] != [0x11, 0x22, 0x33, 0x44]
raise 'short' unless UwRosV2PlatformRobot.decode_feedback_envelope([1, 2, 3]).nil?
client = UwRosV2PlatformRobot::RobotClient.new
raise 'ver' unless client.version == UwRosV2PlatformRobot::DEFAULT_VERSION
raise 'prof' unless client.profile == UwRosV2PlatformRobot::DEFAULT_PROFILE_ID
raise 'dom' unless UwRosV2PlatformRobot::DOMAIN_DOF == 20 && UwRosV2PlatformRobot::DOMAIN_CONTROL_HZ == 1000 && UwRosV2PlatformRobot::UNITREE_SPORT_DAMP == 1001
raise 'par' unless UwRosV2PlatformRobot::WIRE_TYPE_COUNT == 3 && UwRosV2PlatformRobot::OFFICIAL_RECORD_COUNT == 43 && UwRosV2PlatformRobot::ROUTE_COUNT == 3
raise 'neg' if UwRosV2PlatformRobot.has_official_record?('__wros_nonexistent__') || UwRosV2PlatformRobot.has_route?('/__wros_nonexistent__')
raise 'rec' unless UwRosV2PlatformRobot.has_official_record?("unitree_api/msg/Request")
raise 'rte' unless UwRosV2PlatformRobot.has_route?("/unitree/read")
raise 'nm' unless UwRosV2PlatformRobot.has_native_method('SportClient::Init') && !UwRosV2PlatformRobot.has_native_method('__wros_nonexistent__')
raise 'ng' unless UwRosV2PlatformRobot.has_native_group('unitree_api')
sub = UwRosV2PlatformRobot::UnitreeSportClient.new(client)
cmd = UwRosV2PlatformRobot::UnitreeSportModeCmd.sample
bad = UwRosV2PlatformRobot::UnitreeSportModeCmd.sample; bad.sport_api_id = 9999
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.call_sport_api_command(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::UnitreeSportModeCmd.decode(w24); raise 'dec' if dec.nil? || dec.sport_api_id != cmd.sport_api_id
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::UnitreeSportModeCmd.decode(w24).nil?
or_res = sub.call_sport_api_command(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::UnitreeSportModeCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::UnitreeLowLevelMotorClient.new(client)
cmd = UwRosV2PlatformRobot::UnitreeLowMotorCmd.sample
bad = UwRosV2PlatformRobot::UnitreeLowMotorCmd.sample; bad.motor_index = 48
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.publish_low_cmd_motor(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::UnitreeLowMotorCmd.decode(w24); raise 'dec' if dec.nil? || dec.motor_index != cmd.motor_index
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::UnitreeLowMotorCmd.decode(w24).nil?
or_res = sub.publish_low_cmd_motor(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::UnitreeLowMotorCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::UnitreeVuiObstacleClient.new(client)
cmd = UwRosV2PlatformRobot::UnitreeVuiAvoidCmd.sample
bad = UwRosV2PlatformRobot::UnitreeVuiAvoidCmd.sample; bad.vui_volume_lvl = 42
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.configure_vui_and_avoidance(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::UnitreeVuiAvoidCmd.decode(w24); raise 'dec' if dec.nil? || dec.vui_volume_lvl != cmd.vui_volume_lvl
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::UnitreeVuiAvoidCmd.decode(w24).nil?
or_res = sub.configure_vui_and_avoidance(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::UnitreeVuiAvoidCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::UnitreeBmsTelemetryClient.new(client)
cmd = UwRosV2PlatformRobot::UnitreeBmsSportTelemetry.sample
bad = UwRosV2PlatformRobot::UnitreeBmsSportTelemetry.sample; bad.bms_soc_pct = 180
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.decode_bms_and_sport_state(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::UnitreeBmsSportTelemetry.decode(w24); raise 'dec' if dec.nil? || dec.bms_soc_pct != cmd.bms_soc_pct
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::UnitreeBmsSportTelemetry.decode(w24).nil?
or_res = sub.decode_bms_and_sport_state(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::UnitreeBmsSportTelemetry.decode(ofb[1]).nil?
b1 = UwRosV2PlatformRobot::UnitreeLowMotorCmd.sample; b3 = UwRosV2PlatformRobot::UnitreeBmsSportTelemetry.sample
bw1 = b1.encode; bw3 = b3.encode; raise 'b48' if bw1.nil? || bw3.nil?
raise 'agp_cnt' unless UwRosV2PlatformRobot.agp_page_count(48, 24) == 2
ap0 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 0, bw1); ap1 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 24, bw3)
raise 'agp_e' if ap0.nil? || ap0.length != 48 || ap1.nil? || ap1.length != 48
raise 'agp_o' unless UwRosV2PlatformRobot.agp_encode_page(1, 48, 25, bw1).nil?
dp0 = UwRosV2PlatformRobot.agp_decode_page(ap0); dp1 = UwRosV2PlatformRobot.agp_decode_page(ap1)
raise 'agp_d' if dp0.nil? || dp1.nil? || dp0[:flags] != 1 || dp0[:total_len] != 48 || dp1[:page_offset] != 24
d1 = UwRosV2PlatformRobot::UnitreeLowMotorCmd.decode(dp0[:payload]); d3 = UwRosV2PlatformRobot::UnitreeBmsSportTelemetry.decode(dp1[:payload])
raise 'agp_p' if d1.nil? || d3.nil? || d1.motor_index != b1.motor_index || d3.bms_soc_pct != b3.bms_soc_pct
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
