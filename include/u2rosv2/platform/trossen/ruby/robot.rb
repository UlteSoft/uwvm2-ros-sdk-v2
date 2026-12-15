require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.trossen.v1".freeze
  DEFAULT_VERSION = 65536
  DEFAULT_PROFILE_ID = 2513120984
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 2
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 19
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 6
  ROUTE_SAMPLE_COUNT = 6
  FEEDBACK_ROUTE_COUNT = 2
  COMMAND_ROUTE_COUNT = 4
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "trossen.version", "trossen.profile", "trossen.wire.decode", "trossen.wire.encode",
    "trossen.feedback.submit", "trossen.feedback.take", "trossen.command.submit", "trossen.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_INTERBOTIX_ROS2_2_0_0" => 3548952230, "PROFILE_INTERBOTIX_1_0_0" => 2513120984
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION" => 0, "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION" => 1, "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY" => 2, "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM" => 3,
    "CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP" => 0, "CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE" => 1, "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C" => 80, "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM" => 250,
    "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT" => 4, "CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS" => 5, "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C" => 70, "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM" => 150,
    "CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM" => 350
  }.freeze
  OFFICIAL_RECORDS = [
    "interbotix_xs_msgs/JointTemps", "interbotix_xs_msgs/msg/JointTemps", "interbotix_xs_msgs/msg/JointGroupCommand", "interbotix_xs_msgs/msg/JointSingleCommand",
    "interbotix_xs_msgs/msg/JointTrajectoryCommand", "interbotix_xs_msgs/msg/ArmJoy", "interbotix_xs_msgs/srv/OperatingModes_Request", "interbotix_xs_msgs/srv/OperatingModes_Response",
    "interbotix_xs_msgs/srv/TorqueEnable_Request", "interbotix_xs_msgs/srv/TorqueEnable_Response", "interbotix_xs_msgs/srv/RegisterValues_Request", "interbotix_xs_msgs/srv/RegisterValues_Response",
    "interbotix_xs_msgs/srv/RobotInfo_Request", "interbotix_xs_msgs/srv/RobotInfo_Response", "interbotix_xs_msgs/msg/TurretJoy", "interbotix_xs_msgs/msg/LocobotJoy",
    "interbotix_xs_msgs/msg/HexJoy", "interbotix_xs_msgs/srv/Reboot_Request", "interbotix_xs_msgs/srv/Reboot_Response"
  ].freeze
  ROUTES = [
    "/trossen/read", "/trossen/read", "/trossen/publish", "/trossen/call",
    "/trossen/call", "/trossen/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/trossen/read" => 'feedback',
    "/trossen/publish" => 'command',
    "/trossen/call" => 'command',
  }.freeze
  OFFICIAL_RECORD_SET = OFFICIAL_RECORDS.each_with_object({}) { |k, h| h[k] = true }.freeze
  ROUTE_SET = ROUTES.each_with_object({}) { |k, h| h[k] = true }.freeze
  def self.has_official_record?(name); name.is_a?(String) && OFFICIAL_RECORD_SET.key?(name); end
  def self.has_route?(ep); ep.is_a?(String) && ROUTE_SET.key?(ep); end
  def self.route_role(ep); ep.is_a?(String) ? ROUTE_ROLES[ep] : nil; end
  def self.agp_page_count(total_len, page_cap); (total_len.is_a?(Integer) && page_cap.is_a?(Integer) && total_len > 0 && total_len <= 0xffffffffffffffff && page_cap > 0 && page_cap <= 0xffffffff) ? ((total_len - 1) / page_cap + 1) : 0; end
  def self.rt_op_name(tid); tid.is_a?(Integer) ? RT_OPERATIONS[tid] : nil; end
  def self.agp_encode_page(flags, total_len, page_offset, payload)
    return nil unless flags.is_a?(Integer) && flags >= 0 && flags <= 0xffffffff
    return nil unless total_len.is_a?(Integer) && total_len >= 0 && total_len <= 0xffffffffffffffff
    return nil unless page_offset.is_a?(Integer) && page_offset >= 0 && page_offset <= 0xffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    plen = payload ? payload.length : 0
    return nil if plen > 0xffffffff || (page_offset + plen) > total_len
    out = [0x41, 0x47, 0x50, 0x01]
    4.times { |i| out << ((flags >> (8 * i)) & 0xff) }
    8.times { |i| out << ((total_len >> (8 * i)) & 0xff) }
    4.times { |i| out << ((page_offset >> (8 * i)) & 0xff) }
    4.times { |i| out << ((plen >> (8 * i)) & 0xff) }
    payload.each { |b| out << b } if plen > 0
    out
  end
  def self.agp_decode_page(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    return nil if frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01
    fl = 0; tl = 0; off = 0; pl = 0
    4.times { |i| fl |= frame[4 + i] << (8 * i) }
    8.times { |i| tl |= frame[8 + i] << (8 * i) }
    4.times { |i| off |= frame[16 + i] << (8 * i) }
    4.times { |i| pl |= frame[20 + i] << (8 * i) }
    return nil if (24 + pl) != frame.length || (off + pl) > tl
    { flags: fl, total_len: tl, page_offset: off, page_len: pl, payload: frame[24..-1] }
  end
  SAMPLE_FRAME = [2, 0, 0, 0, 6, 0, 0, 0, 106, 111, 105, 110, 116, 48, 6, 0, 0, 0, 106, 111, 105, 110, 116, 49, 2, 0, 0, 0, 0, 0, 0, 0, 41, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :temps, num: 1, idx: 1, off: 32, w: 4, big: false, sample: [41, 0, 0, 0] },
  ].freeze

  def self.sample_observation
    rec = {}
    RECORD_FIELDS.each { |f| rec[f[:name]] = f[:sample].dup }
    rec
  end

  def self.decode_observation(data)
    return nil unless data.is_a?(Array)
    n = data.length
    rec = { _wire: data.dup, _positions: {} }
    RECORD_FIELDS.each do |f|
      loc = []
      v = UwRosV2PlatformObs.project_bytes(data, n, 0, f[:num], f[:idx], loc)
      return nil if v.nil?
      rec[f[:name]] = v
      rec[:_positions][f[:name]] = loc
    end
    rec
  end

  def self.encode_observation(rec)
    return nil unless rec.is_a?(Hash)
    out = (rec[:_wire] || SAMPLE_FRAME).dup
    RECORD_FIELDS.each do |f|
      v = rec[f[:name]]
      return nil unless v.is_a?(Array) && v.length == f[:w]
      off, big = rec.dig(:_positions, f[:name]) || [f[:off], f[:big]]
      f[:w].times do |k|
        si = big ? (f[:w] - 1 - k) : k
        out[off + k] = v[si] & 0xff
      end
    end
    out
  end

  def self.encode_command_envelope(seq, payload)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff
    unless payload.nil?
      return nil unless payload.is_a?(Array)
      payload.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    end
    out = []
    s = seq
    8.times { out << (s & 0xff); s >>= 8 }
    payload.each { |b| out << b } if payload
    out
  end

  def self.decode_feedback_envelope(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 8
    frame.each { |b| return nil unless b.is_a?(Integer) && b >= 0 && b <= 255 }
    seq = 0
    8.times { |i| seq |= frame[i] << (i * 8) }
    [seq, frame[8..-1]]
  end

  class RobotClient
    attr_reader :memory_index, :capability
    def initialize(memory_index = 0, capability = 0, transport = nil)
      @memory_index = memory_index
      @capability = capability
      @transport = transport
    end
    def version; @transport ? @transport.call("trossen.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("trossen.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("trossen.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("trossen.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("trossen.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("trossen.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("trossen.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("trossen.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 200
  INTERBOTIX_OP_POSITION = 0
  INTERBOTIX_OP_EXT_POSITION = 1
  INTERBOTIX_OP_VELOCITY = 2
  INTERBOTIX_OP_PWM = 3
  INTERBOTIX_TORQUE_ON = 1
  INTERBOTIX_TORQUE_OFF = 0
  INTERBOTIX_GRIPPER_RELEASE = 0
  INTERBOTIX_GRIPPER_GRASP = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class InterbotixOperatingModeCmd
    MAGIC = 1464999425
    attr_accessor :cmd_target_type, :operating_mode, :torque_enable_bit, :profile_vel_ms, :profile_acc_ms
    def initialize(cmd_target_type = 0, operating_mode = 0, torque_enable_bit = 1, profile_vel_ms = 1200, profile_acc_ms = 300)
      @cmd_target_type = cmd_target_type; @operating_mode = operating_mode; @torque_enable_bit = torque_enable_bit; @profile_vel_ms = profile_vel_ms; @profile_acc_ms = profile_acc_ms
    end
    def self.sample; new; end
    def validate?
      @cmd_target_type.is_a?(Integer) && @cmd_target_type >= 0 && @cmd_target_type <= 2 && @operating_mode.is_a?(Integer) && @operating_mode >= 0 && @operating_mode <= 5 && @torque_enable_bit.is_a?(Integer) && @torque_enable_bit >= 0 && @torque_enable_bit <= 1 && @profile_vel_ms.is_a?(Integer) && @profile_vel_ms >= 0 && @profile_vel_ms <= 10000 && @profile_acc_ms.is_a?(Integer) && @profile_acc_ms >= 0 && @profile_acc_ms <= 5000
    end
    def encode
      return nil unless validate?
      [1, 30, 82, 87, (@cmd_target_type & 0xff), ((@cmd_target_type >> 8) & 0xff), ((@cmd_target_type >> 16) & 0xff), ((@cmd_target_type >> 24) & 0xff), (@operating_mode & 0xff), ((@operating_mode >> 8) & 0xff), ((@operating_mode >> 16) & 0xff), ((@operating_mode >> 24) & 0xff), (@torque_enable_bit & 0xff), ((@torque_enable_bit >> 8) & 0xff), ((@torque_enable_bit >> 16) & 0xff), ((@torque_enable_bit >> 24) & 0xff), (@profile_vel_ms & 0xff), ((@profile_vel_ms >> 8) & 0xff), ((@profile_vel_ms >> 16) & 0xff), ((@profile_vel_ms >> 24) & 0xff), (@profile_acc_ms & 0xff), ((@profile_acc_ms >> 8) & 0xff), ((@profile_acc_ms >> 16) & 0xff), ((@profile_acc_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class InterbotixJointGroupCmd
    MAGIC = 1464999426
    attr_accessor :group_idx, :joint_idx, :angle_mrad, :moving_time_ms, :accel_time_ms
    def initialize(group_idx = 0, joint_idx = 1, angle_mrad = 520, moving_time_ms = 1500, accel_time_ms = 300)
      @group_idx = group_idx; @joint_idx = joint_idx; @angle_mrad = angle_mrad; @moving_time_ms = moving_time_ms; @accel_time_ms = accel_time_ms
    end
    def self.sample; new; end
    def validate?
      @group_idx.is_a?(Integer) && @group_idx >= 0 && @group_idx <= 4 && @joint_idx.is_a?(Integer) && @joint_idx >= 0 && @joint_idx <= 5 && @angle_mrad.is_a?(Integer) && @angle_mrad >= -3142 && @angle_mrad <= 3142 && @moving_time_ms.is_a?(Integer) && @moving_time_ms >= 10 && @moving_time_ms <= 30000 && @accel_time_ms.is_a?(Integer) && @accel_time_ms >= 0 && @accel_time_ms <= 10000
    end
    def encode
      return nil unless validate?
      [2, 30, 82, 87, (@group_idx & 0xff), ((@group_idx >> 8) & 0xff), ((@group_idx >> 16) & 0xff), ((@group_idx >> 24) & 0xff), (@joint_idx & 0xff), ((@joint_idx >> 8) & 0xff), ((@joint_idx >> 16) & 0xff), ((@joint_idx >> 24) & 0xff), (@angle_mrad & 0xff), ((@angle_mrad >> 8) & 0xff), ((@angle_mrad >> 16) & 0xff), ((@angle_mrad >> 24) & 0xff), (@moving_time_ms & 0xff), ((@moving_time_ms >> 8) & 0xff), ((@moving_time_ms >> 16) & 0xff), ((@moving_time_ms >> 24) & 0xff), (@accel_time_ms & 0xff), ((@accel_time_ms >> 8) & 0xff), ((@accel_time_ms >> 16) & 0xff), ((@accel_time_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class InterbotixGripperPwmCmd
    MAGIC = 1464999427
    attr_accessor :gripper_mode_code, :pwm_cmd_ticks, :delay_ms, :pressure_permille, :sleep_pose_bit
    def initialize(gripper_mode_code = 1, pwm_cmd_ticks = 250, delay_ms = 400, pressure_permille = 550, sleep_pose_bit = 0)
      @gripper_mode_code = gripper_mode_code; @pwm_cmd_ticks = pwm_cmd_ticks; @delay_ms = delay_ms; @pressure_permille = pressure_permille; @sleep_pose_bit = sleep_pose_bit
    end
    def self.sample; new; end
    def validate?
      @gripper_mode_code.is_a?(Integer) && @gripper_mode_code >= 0 && @gripper_mode_code <= 2 && @pwm_cmd_ticks.is_a?(Integer) && @pwm_cmd_ticks >= -500 && @pwm_cmd_ticks <= 500 && @delay_ms.is_a?(Integer) && @delay_ms >= 0 && @delay_ms <= 5000 && @pressure_permille.is_a?(Integer) && @pressure_permille >= 100 && @pressure_permille <= 1000 && @sleep_pose_bit.is_a?(Integer) && @sleep_pose_bit >= 0 && @sleep_pose_bit <= 1
    end
    def encode
      return nil unless validate?
      [3, 30, 82, 87, (@gripper_mode_code & 0xff), ((@gripper_mode_code >> 8) & 0xff), ((@gripper_mode_code >> 16) & 0xff), ((@gripper_mode_code >> 24) & 0xff), (@pwm_cmd_ticks & 0xff), ((@pwm_cmd_ticks >> 8) & 0xff), ((@pwm_cmd_ticks >> 16) & 0xff), ((@pwm_cmd_ticks >> 24) & 0xff), (@delay_ms & 0xff), ((@delay_ms >> 8) & 0xff), ((@delay_ms >> 16) & 0xff), ((@delay_ms >> 24) & 0xff), (@pressure_permille & 0xff), ((@pressure_permille >> 8) & 0xff), ((@pressure_permille >> 16) & 0xff), ((@pressure_permille >> 24) & 0xff), (@sleep_pose_bit & 0xff), ((@sleep_pose_bit >> 8) & 0xff), ((@sleep_pose_bit >> 16) & 0xff), ((@sleep_pose_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class InterbotixArmTelemetry
    MAGIC = 1464999428
    attr_accessor :joint_count, :waist_temp_c, :shoulder_temp_c, :meas_q_mrad, :torque_enabled_bit
    def initialize(joint_count = 6, waist_temp_c = 41, shoulder_temp_c = 43, meas_q_mrad = 518, torque_enabled_bit = 1)
      @joint_count = joint_count; @waist_temp_c = waist_temp_c; @shoulder_temp_c = shoulder_temp_c; @meas_q_mrad = meas_q_mrad; @torque_enabled_bit = torque_enabled_bit
    end
    def self.sample; new; end
    def validate?
      @joint_count.is_a?(Integer) && @joint_count >= 1 && @joint_count <= 8 && @waist_temp_c.is_a?(Integer) && @waist_temp_c >= 0 && @waist_temp_c <= 85 && @shoulder_temp_c.is_a?(Integer) && @shoulder_temp_c >= 0 && @shoulder_temp_c <= 85 && @meas_q_mrad.is_a?(Integer) && @meas_q_mrad >= -3142 && @meas_q_mrad <= 3142 && @torque_enabled_bit.is_a?(Integer) && @torque_enabled_bit >= 0 && @torque_enabled_bit <= 1
    end
    def encode
      return nil unless validate?
      [4, 30, 82, 87, (@joint_count & 0xff), ((@joint_count >> 8) & 0xff), ((@joint_count >> 16) & 0xff), ((@joint_count >> 24) & 0xff), (@waist_temp_c & 0xff), ((@waist_temp_c >> 8) & 0xff), ((@waist_temp_c >> 16) & 0xff), ((@waist_temp_c >> 24) & 0xff), (@shoulder_temp_c & 0xff), ((@shoulder_temp_c >> 8) & 0xff), ((@shoulder_temp_c >> 16) & 0xff), ((@shoulder_temp_c >> 24) & 0xff), (@meas_q_mrad & 0xff), ((@meas_q_mrad >> 8) & 0xff), ((@meas_q_mrad >> 16) & 0xff), ((@meas_q_mrad >> 24) & 0xff), (@torque_enabled_bit & 0xff), ((@torque_enabled_bit >> 8) & 0xff), ((@torque_enabled_bit >> 16) & 0xff), ((@torque_enabled_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class InterbotixModeConfigClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_operating_mode_and_torque(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class InterbotixJointGroupClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_joint_group_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class InterbotixGripperPwmClient
    def initialize(client); @client = client; @next_seq = 1; end
    def actuate_gripper_pwm(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class InterbotixArmTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def read_joint_temps_and_loads(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 8
  MUJOCO_NV = 8
  MUJOCO_NU = 7
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "InterbotixManipulatorXS::start_robot" => true,
    "InterbotixArmXSInterface::set_ee_pose_components" => true,
    "InterbotixArmXSInterface::set_joint_positions" => true,
    "InterbotixArmXSInterface::go_to_home_pose" => true,
    "InterbotixArmXSInterface::go_to_sleep_pose" => true,
    "InterbotixGripperXSInterface::grasp" => true,
    "InterbotixGripperXSInterface::release" => true,
    "InterbotixRobotXSCore::robot_set_operating_modes" => true,
    "InterbotixRobotXSCore::robot_torque_enable" => true,
    "InterbotixRobotXSCore::robot_set_motor_registers" => true,
    "InterbotixRobotXSCore::robot_get_motor_registers" => true,
    "InterbotixRobotXSCore::robot_write_commands" => true,
    "InterbotixManipulatorXS::stop_robot" => true,
    "InterbotixArmXSInterface::set_joint_velocities" => true,
    "InterbotixRobotXSCore::robot_reboot_motors" => true,
    "InterbotixGripperXSInterface::set_pressure" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "interbotix_xs_msgs" => true,
    "interbotix_xs_modules" => true,
  }.freeze
  def self.has_native_method(name)
    name.is_a?(String) && NATIVE_METHOD_SET.key?(name)
  end
  def self.has_native_group(name)
    name.is_a?(String) && NATIVE_GROUP_SET.key?(name)
  end
  MUJOCO_SUBMIT_TEMPLATE_288 = [
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
    0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
    0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
    0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
    0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
    0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
  ]
  def self.write_u64_le(out, off, v)
    cur = v.to_i
    8.times { |i| out[off + i] = cur & 0xff; cur >>= 8 }
  end
  def self.read_u64_le(b, off)
    r = 0
    8.times { |i| r |= (b[off + i].to_i & 0xff) << (8 * i) }
    r
  end
  def self.mrad_f64_le_bytes(angle_mrad)
    a = angle_mrad.to_i
    return [0, 0, 0, 0, 0, 0, 0, 0] if a == 0
    sign = a < 0 ? 1 : 0
    n = a < 0 ? -a : a
    d = 1000; e = 0
    while n >= d * 2; d *= 2; e += 1; end
    while n < d; n *= 2; e -= 1; end
    n -= d
    hi20 = 0; mid16 = 0; lo16 = 0
    20.times { n *= 2; hi20 *= 2; if n >= d; hi20 += 1; n -= d; end }
    16.times { n *= 2; mid16 *= 2; if n >= d; mid16 += 1; n -= d; end }
    16.times { n *= 2; lo16 *= 2; if n >= d; lo16 += 1; n -= d; end }
    if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1)
      lo16 += 1
      if lo16 == 65536; lo16 = 0; mid16 += 1; if mid16 == 65536; mid16 = 0; hi20 += 1; if hi20 == 1048576; hi20 = 0; e += 1; end; end; end
    end
    b45 = hi20 & 65535
    b67 = (sign * 2048 + (e + 1023)) * 16 + (hi20 >> 16)
    [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]
  end
  def self.mujoco_admit_target_mrad(angle_mrad)
    angle_mrad.is_a?(Integer) && angle_mrad >= -1000 && angle_mrad <= 1000
  end
  def self.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    return nil unless target_mrad.is_a?(Integer) && qpos_mrad.is_a?(Integer) && qvel_mrad_s.is_a?(Integer)
    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    mag = (num < 0 ? -num : num) / 1000
    q = num < 0 ? -mag : mag
    return 1000 if q > 1000
    return -1000 if q < -1000
    q
  end
  def self.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff && deadline_ns.is_a?(Integer) && deadline_ns >= 0 && deadline_ns <= 0xffffffffffffffff && mujoco_admit_target_mrad(angle_mrad)
    out = MUJOCO_SUBMIT_TEMPLATE_288.dup
    write_u64_le(out, 0, seq)
    write_u64_le(out, 8, deadline_ns)
    write_u64_le(out, 32, seq)
    fb = mrad_f64_le_bytes(angle_mrad)
    8.times { |i| out[256 + i] = fb[i] }
    write_u64_le(out, 280, deadline_ns)
    out
  end
  def self.mujoco_decode_driver_result(frame)
    return nil unless frame.is_a?(Array) && frame.length >= 24
    24.times { |i| x = frame[i]; return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
    { remote_status: read_u64_le(frame, 0), body_len: read_u64_le(frame, 8), echoed_seq: read_u64_le(frame, 16) }
  end
end
