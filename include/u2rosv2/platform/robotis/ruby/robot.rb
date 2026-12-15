require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.robotis.v1".freeze
  DEFAULT_VERSION = 66054
  DEFAULT_PROFILE_ID = 169880558
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 2
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 18
  OFFICIAL_CONSTANT_COUNT = 16
  ROUTE_COUNT = 6
  ROUTE_SAMPLE_COUNT = 6
  FEEDBACK_ROUTE_COUNT = 2
  COMMAND_ROUTE_COUNT = 4
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "robotis.version", "robotis.profile", "robotis.wire.decode", "robotis.wire.encode",
    "robotis.feedback.submit", "robotis.feedback.take", "robotis.command.submit", "robotis.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_TURTLEBOT3_ROS2_2_2_6" => 2017983292, "PROFILE_TURTLEBOT3_1_2_6" => 169880558
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR" => 1,
    "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR" => 1,
    "CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON" => 1, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF" => 2, "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE" => 0,
    "CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE" => 1, "CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0" => 2, "CONST_DYNAMIXEL_SDK_COMM_SUCCESS" => 0, "CONST_DYNAMIXEL_SDK_COMM_TX_FAIL" => -1001
  }.freeze
  OFFICIAL_RECORDS = [
    "turtlebot3_msgs/SensorState", "turtlebot3_msgs/msg/SensorState", "turtlebot3_msgs/msg/Sound", "turtlebot3_msgs/msg/VersionInfo",
    "turtlebot3_msgs/srv/Sound_Request", "turtlebot3_msgs/srv/Sound_Response", "dynamixel_sdk_custom_interfaces/msg/SetPosition", "dynamixel_sdk_custom_interfaces/srv/GetPosition_Request",
    "dynamixel_sdk_custom_interfaces/srv/GetPosition_Response", "dynamixel_workbench_msgs/msg/DynamixelState", "dynamixel_workbench_msgs/msg/DynamixelStateList", "dynamixel_workbench_msgs/srv/DynamixelCommand_Request",
    "dynamixel_workbench_msgs/srv/DynamixelCommand_Response", "dynamixel_workbench_msgs/msg/XM", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request", "dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response",
    "turtlebot3_msgs/srv/TakePanorama_Request", "turtlebot3_msgs/srv/TakePanorama_Response"
  ].freeze
  ROUTES = [
    "/robotis/read", "/robotis/read", "/robotis/call", "/robotis/call",
    "/robotis/publish", "/robotis/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/robotis/read" => 'feedback',
    "/robotis/call" => 'command',
    "/robotis/publish" => 'command',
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
  SAMPLE_FRAME = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 102, 114, 97, 109, 101, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 151, 255, 255, 255, 44, 1, 0, 0, 0, 0, 68, 65].freeze
  RECORD_FIELDS = [
    { name: :bumper, num: 4, idx: 0, off: 21, w: 1, big: false, sample: [3] },
    { name: :left_encoder, num: 11, idx: 0, off: 37, w: 4, big: false, sample: [151, 255, 255, 255] },
    { name: :right_encoder, num: 12, idx: 0, off: 41, w: 4, big: false, sample: [44, 1, 0, 0] },
    { name: :battery, num: 13, idx: 0, off: 45, w: 4, big: false, sample: [0, 0, 68, 65] },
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
    def version; @transport ? @transport.call("robotis.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("robotis.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("robotis.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("robotis.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("robotis.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("robotis.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("robotis.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("robotis.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 250
  DXL_TORQUE_DISABLE = 0
  DXL_TORQUE_ENABLE = 1
  DXL_MODE_CURRENT = 0
  DXL_MODE_VELOCITY = 1
  DXL_MODE_POSITION = 3
  DXL_MODE_EXT_POSITION = 4
  TB3_BUMPER_NONE = 0
  DXL_COMM_SUCCESS = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class DynamixelOperatingModeCmd
    MAGIC = 1464998401
    attr_accessor :dxl_motor_id, :operating_mode, :torque_enable_bit, :protocol_ver, :baudrate_code
    def initialize(dxl_motor_id = 1, operating_mode = 3, torque_enable_bit = 1, protocol_ver = 2, baudrate_code = 3)
      @dxl_motor_id = dxl_motor_id; @operating_mode = operating_mode; @torque_enable_bit = torque_enable_bit; @protocol_ver = protocol_ver; @baudrate_code = baudrate_code
    end
    def self.sample; new; end
    def validate?
      @dxl_motor_id.is_a?(Integer) && @dxl_motor_id >= 1 && @dxl_motor_id <= 252 && @operating_mode.is_a?(Integer) && @operating_mode >= 0 && @operating_mode <= 16 && @torque_enable_bit.is_a?(Integer) && @torque_enable_bit >= 0 && @torque_enable_bit <= 1 && @protocol_ver.is_a?(Integer) && @protocol_ver >= 1 && @protocol_ver <= 2 && @baudrate_code.is_a?(Integer) && @baudrate_code >= 0 && @baudrate_code <= 7
    end
    def encode
      return nil unless validate?
      [1, 26, 82, 87, (@dxl_motor_id & 0xff), ((@dxl_motor_id >> 8) & 0xff), ((@dxl_motor_id >> 16) & 0xff), ((@dxl_motor_id >> 24) & 0xff), (@operating_mode & 0xff), ((@operating_mode >> 8) & 0xff), ((@operating_mode >> 16) & 0xff), ((@operating_mode >> 24) & 0xff), (@torque_enable_bit & 0xff), ((@torque_enable_bit >> 8) & 0xff), ((@torque_enable_bit >> 16) & 0xff), ((@torque_enable_bit >> 24) & 0xff), (@protocol_ver & 0xff), ((@protocol_ver >> 8) & 0xff), ((@protocol_ver >> 16) & 0xff), ((@protocol_ver >> 24) & 0xff), (@baudrate_code & 0xff), ((@baudrate_code >> 8) & 0xff), ((@baudrate_code >> 16) & 0xff), ((@baudrate_code >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DynamixelSyncGoalCmd
    MAGIC = 1464998402
    attr_accessor :servo_count, :target_motor_id, :goal_tick_pos, :profile_vel_ticks, :goal_current_ma
    def initialize(servo_count = 4, target_motor_id = 2, goal_tick_pos = 2048, profile_vel_ticks = 150, goal_current_ma = 600)
      @servo_count = servo_count; @target_motor_id = target_motor_id; @goal_tick_pos = goal_tick_pos; @profile_vel_ticks = profile_vel_ticks; @goal_current_ma = goal_current_ma
    end
    def self.sample; new; end
    def validate?
      @servo_count.is_a?(Integer) && @servo_count >= 1 && @servo_count <= 12 && @target_motor_id.is_a?(Integer) && @target_motor_id >= 1 && @target_motor_id <= 252 && @goal_tick_pos.is_a?(Integer) && @goal_tick_pos >= -1048575 && @goal_tick_pos <= 1048575 && @profile_vel_ticks.is_a?(Integer) && @profile_vel_ticks >= 0 && @profile_vel_ticks <= 32767 && @goal_current_ma.is_a?(Integer) && @goal_current_ma >= -5000 && @goal_current_ma <= 5000
    end
    def encode
      return nil unless validate?
      [2, 26, 82, 87, (@servo_count & 0xff), ((@servo_count >> 8) & 0xff), ((@servo_count >> 16) & 0xff), ((@servo_count >> 24) & 0xff), (@target_motor_id & 0xff), ((@target_motor_id >> 8) & 0xff), ((@target_motor_id >> 16) & 0xff), ((@target_motor_id >> 24) & 0xff), (@goal_tick_pos & 0xff), ((@goal_tick_pos >> 8) & 0xff), ((@goal_tick_pos >> 16) & 0xff), ((@goal_tick_pos >> 24) & 0xff), (@profile_vel_ticks & 0xff), ((@profile_vel_ticks >> 8) & 0xff), ((@profile_vel_ticks >> 16) & 0xff), ((@profile_vel_ticks >> 24) & 0xff), (@goal_current_ma & 0xff), ((@goal_current_ma >> 8) & 0xff), ((@goal_current_ma >> 16) & 0xff), ((@goal_current_ma >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DynamixelRegisterIoCmd
    MAGIC = 1464998403
    attr_accessor :reg_addr, :reg_width_bytes, :reg_val, :tb3_sound_id, :led_status_bit
    def initialize(reg_addr = 116, reg_width_bytes = 4, reg_val = 2048, tb3_sound_id = 1, led_status_bit = 1)
      @reg_addr = reg_addr; @reg_width_bytes = reg_width_bytes; @reg_val = reg_val; @tb3_sound_id = tb3_sound_id; @led_status_bit = led_status_bit
    end
    def self.sample; new; end
    def validate?
      @reg_addr.is_a?(Integer) && @reg_addr >= 0 && @reg_addr <= 650 && @reg_width_bytes.is_a?(Integer) && @reg_width_bytes >= 1 && @reg_width_bytes <= 4 && @reg_val.is_a?(Integer) && @reg_val >= -1000000 && @reg_val <= 1000000 && @tb3_sound_id.is_a?(Integer) && @tb3_sound_id >= 0 && @tb3_sound_id <= 6 && @led_status_bit.is_a?(Integer) && @led_status_bit >= 0 && @led_status_bit <= 1
    end
    def encode
      return nil unless validate?
      [3, 26, 82, 87, (@reg_addr & 0xff), ((@reg_addr >> 8) & 0xff), ((@reg_addr >> 16) & 0xff), ((@reg_addr >> 24) & 0xff), (@reg_width_bytes & 0xff), ((@reg_width_bytes >> 8) & 0xff), ((@reg_width_bytes >> 16) & 0xff), ((@reg_width_bytes >> 24) & 0xff), (@reg_val & 0xff), ((@reg_val >> 8) & 0xff), ((@reg_val >> 16) & 0xff), ((@reg_val >> 24) & 0xff), (@tb3_sound_id & 0xff), ((@tb3_sound_id >> 8) & 0xff), ((@tb3_sound_id >> 16) & 0xff), ((@tb3_sound_id >> 24) & 0xff), (@led_status_bit & 0xff), ((@led_status_bit >> 8) & 0xff), ((@led_status_bit >> 16) & 0xff), ((@led_status_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DynamixelBusTelemetry
    MAGIC = 1464998404
    attr_accessor :bumper_state_mask, :batt_voltage_mv, :left_enc_ticks, :right_enc_ticks, :hw_err_status
    def initialize(bumper_state_mask = 0, batt_voltage_mv = 11800, left_enc_ticks = 4096, right_enc_ticks = 4100, hw_err_status = 0)
      @bumper_state_mask = bumper_state_mask; @batt_voltage_mv = batt_voltage_mv; @left_enc_ticks = left_enc_ticks; @right_enc_ticks = right_enc_ticks; @hw_err_status = hw_err_status
    end
    def self.sample; new; end
    def validate?
      @bumper_state_mask.is_a?(Integer) && @bumper_state_mask >= 0 && @bumper_state_mask <= 15 && @batt_voltage_mv.is_a?(Integer) && @batt_voltage_mv >= 9500 && @batt_voltage_mv <= 13200 && @left_enc_ticks.is_a?(Integer) && @left_enc_ticks >= -10000000 && @left_enc_ticks <= 10000000 && @right_enc_ticks.is_a?(Integer) && @right_enc_ticks >= -10000000 && @right_enc_ticks <= 10000000 && @hw_err_status.is_a?(Integer) && @hw_err_status >= 0 && @hw_err_status <= 255
    end
    def encode
      return nil unless validate?
      [4, 26, 82, 87, (@bumper_state_mask & 0xff), ((@bumper_state_mask >> 8) & 0xff), ((@bumper_state_mask >> 16) & 0xff), ((@bumper_state_mask >> 24) & 0xff), (@batt_voltage_mv & 0xff), ((@batt_voltage_mv >> 8) & 0xff), ((@batt_voltage_mv >> 16) & 0xff), ((@batt_voltage_mv >> 24) & 0xff), (@left_enc_ticks & 0xff), ((@left_enc_ticks >> 8) & 0xff), ((@left_enc_ticks >> 16) & 0xff), ((@left_enc_ticks >> 24) & 0xff), (@right_enc_ticks & 0xff), ((@right_enc_ticks >> 8) & 0xff), ((@right_enc_ticks >> 16) & 0xff), ((@right_enc_ticks >> 24) & 0xff), (@hw_err_status & 0xff), ((@hw_err_status >> 8) & 0xff), ((@hw_err_status >> 16) & 0xff), ((@hw_err_status >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DynamixelTorqueModeClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_operating_mode_and_torque(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DynamixelSyncWriteClient
    def initialize(client); @client = client; @next_seq = 1; end
    def group_sync_write_goal_positions(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DynamixelControlTableClient
    def initialize(client); @client = client; @next_seq = 1; end
    def write_control_table_register(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DynamixelBusTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_turtle_bot3_sensor_state(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 27
  MUJOCO_NV = 26
  MUJOCO_NU = 20
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "PortHandler::openPort" => true,
    "PortHandler::setBaudRate" => true,
    "PacketHandler::ping" => true,
    "PacketHandler::write1ByteTxRx" => true,
    "PacketHandler::write4ByteTxRx" => true,
    "PacketHandler::read4ByteTxRx" => true,
    "GroupSyncWrite::addParam" => true,
    "GroupSyncWrite::txPacket" => true,
    "GroupSyncRead::txRxPacket" => true,
    "GroupBulkWrite::txPacket" => true,
    "GroupBulkRead::txRxPacket" => true,
    "TurtleBot3::drive" => true,
    "TurtleBot3::setSound" => true,
    "TurtleBot3::getSensorState" => true,
    "PortHandler::closePort" => true,
    "PacketHandler::getRxPacketError" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "dynamixel_sdk" => true,
    "turtlebot3_msgs" => true,
    "dynamixel_workbench_msgs" => true,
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
