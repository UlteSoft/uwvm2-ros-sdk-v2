require_relative "uwrosv2/platform/robotis/observation"
require_relative "uwrosv2/platform/robotis/robot"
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
raise 'dom' unless UwRosV2PlatformRobot::DOMAIN_DOF == 6 && UwRosV2PlatformRobot::DOMAIN_CONTROL_HZ == 250 && UwRosV2PlatformRobot::DXL_TORQUE_DISABLE == 0
raise 'par' unless UwRosV2PlatformRobot::WIRE_TYPE_COUNT == 1 && UwRosV2PlatformRobot::OFFICIAL_RECORD_COUNT == 18 && UwRosV2PlatformRobot::ROUTE_COUNT == 6
raise 'neg' if UwRosV2PlatformRobot.has_official_record?('__wros_nonexistent__') || UwRosV2PlatformRobot.has_route?('/__wros_nonexistent__')
raise 'rec' unless UwRosV2PlatformRobot.has_official_record?("turtlebot3_msgs/SensorState")
raise 'rte' unless UwRosV2PlatformRobot.has_route?("/robotis/read")
raise 'nm' unless UwRosV2PlatformRobot.has_native_method('PortHandler::openPort') && !UwRosV2PlatformRobot.has_native_method('__wros_nonexistent__')
raise 'ng' unless UwRosV2PlatformRobot.has_native_group('dynamixel_sdk')
sub = UwRosV2PlatformRobot::DynamixelTorqueModeClient.new(client)
cmd = UwRosV2PlatformRobot::DynamixelOperatingModeCmd.sample
bad = UwRosV2PlatformRobot::DynamixelOperatingModeCmd.sample; bad.dxl_motor_id = 300
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.set_operating_mode_and_torque(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::DynamixelOperatingModeCmd.decode(w24); raise 'dec' if dec.nil? || dec.dxl_motor_id != cmd.dxl_motor_id
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::DynamixelOperatingModeCmd.decode(w24).nil?
or_res = sub.set_operating_mode_and_torque(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::DynamixelOperatingModeCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::DynamixelSyncWriteClient.new(client)
cmd = UwRosV2PlatformRobot::DynamixelSyncGoalCmd.sample
bad = UwRosV2PlatformRobot::DynamixelSyncGoalCmd.sample; bad.servo_count = 64
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.group_sync_write_goal_positions(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::DynamixelSyncGoalCmd.decode(w24); raise 'dec' if dec.nil? || dec.servo_count != cmd.servo_count
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::DynamixelSyncGoalCmd.decode(w24).nil?
or_res = sub.group_sync_write_goal_positions(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::DynamixelSyncGoalCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::DynamixelControlTableClient.new(client)
cmd = UwRosV2PlatformRobot::DynamixelRegisterIoCmd.sample
bad = UwRosV2PlatformRobot::DynamixelRegisterIoCmd.sample; bad.reg_addr = 4096
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.write_control_table_register(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::DynamixelRegisterIoCmd.decode(w24); raise 'dec' if dec.nil? || dec.reg_addr != cmd.reg_addr
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::DynamixelRegisterIoCmd.decode(w24).nil?
or_res = sub.write_control_table_register(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::DynamixelRegisterIoCmd.decode(ofb[1]).nil?
sub = UwRosV2PlatformRobot::DynamixelBusTelemetryClient.new(client)
cmd = UwRosV2PlatformRobot::DynamixelBusTelemetry.sample
bad = UwRosV2PlatformRobot::DynamixelBusTelemetry.sample; bad.bumper_state_mask = 128
raise 'bad' if bad.validate? || !bad.encode.nil?
br = sub.decode_turtle_bot3_sensor_state(bad); raise 'sbad' unless br[0] == 22
w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24
dec = UwRosV2PlatformRobot::DynamixelBusTelemetry.decode(w24); raise 'dec' if dec.nil? || dec.bumper_state_mask != cmd.bumper_state_mask
w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::DynamixelBusTelemetry.decode(w24).nil?
or_res = sub.decode_turtle_bot3_sensor_state(cmd); raise 'sok' unless or_res[0] == 0
ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::DynamixelBusTelemetry.decode(ofb[1]).nil?
b1 = UwRosV2PlatformRobot::DynamixelSyncGoalCmd.sample; b3 = UwRosV2PlatformRobot::DynamixelBusTelemetry.sample
bw1 = b1.encode; bw3 = b3.encode; raise 'b48' if bw1.nil? || bw3.nil?
raise 'agp_cnt' unless UwRosV2PlatformRobot.agp_page_count(48, 24) == 2
ap0 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 0, bw1); ap1 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 24, bw3)
raise 'agp_e' if ap0.nil? || ap0.length != 48 || ap1.nil? || ap1.length != 48
raise 'agp_o' unless UwRosV2PlatformRobot.agp_encode_page(1, 48, 25, bw1).nil?
dp0 = UwRosV2PlatformRobot.agp_decode_page(ap0); dp1 = UwRosV2PlatformRobot.agp_decode_page(ap1)
raise 'agp_d' if dp0.nil? || dp1.nil? || dp0[:flags] != 1 || dp0[:total_len] != 48 || dp1[:page_offset] != 24
d1 = UwRosV2PlatformRobot::DynamixelSyncGoalCmd.decode(dp0[:payload]); d3 = UwRosV2PlatformRobot::DynamixelBusTelemetry.decode(dp1[:payload])
raise 'agp_p' if d1.nil? || d3.nil? || d1.servo_count != b1.servo_count || d3.bumper_state_mask != b3.bumper_state_mask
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
