require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.yaskawa.v1".freeze
  DEFAULT_VERSION = 512
  DEFAULT_PROFILE_ID = 2733954916
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 1
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 19
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 3
  ROUTE_SAMPLE_COUNT = 3
  FEEDBACK_ROUTE_COUNT = 1
  COMMAND_ROUTE_COUNT = 2
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "yaskawa.version", "yaskawa.profile", "yaskawa.wire.decode", "yaskawa.wire.encode",
    "yaskawa.feedback.submit", "yaskawa.feedback.take", "yaskawa.command.submit", "yaskawa.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_MOTOROS2_0_2_0" => 2733954916
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY" => 0, "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED" => 1, "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM" => 2, "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD" => 4,
    "CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS" => 0, "CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY" => 1, "CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE" => 1027, "CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK" => 0,
    "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP" => 8, "CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF" => 16, "CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA" => 2, "CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME" => 1028,
    "CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY" => 1
  }.freeze
  OFFICIAL_RECORDS = [
    "motoros2_interfaces/ErrorInfo", "motoros2_interfaces/msg/ErrorInfo", "motoros2_interfaces/msg/MotionReady", "motoros2_interfaces/msg/QueueResultEnum",
    "motoros2_interfaces/srv/StartTrajMode_Request", "motoros2_interfaces/srv/StartTrajMode_Response", "motoros2_interfaces/srv/StopTrajMode_Request", "motoros2_interfaces/srv/StopTrajMode_Response",
    "motoros2_interfaces/srv/ReadSingleIO_Request", "motoros2_interfaces/srv/ReadSingleIO_Response", "motoros2_interfaces/srv/WriteSingleIO_Request", "motoros2_interfaces/srv/WriteSingleIO_Response",
    "motoros2_interfaces/srv/ResetError_Request", "motoros2_interfaces/srv/ResetError_Response", "motoros2_interfaces/msg/LogItem", "motoros2_interfaces/srv/StartPointQueueMode_Request",
    "motoros2_interfaces/srv/StartPointQueueMode_Response", "motoros2_interfaces/srv/SelectTool_Request", "motoros2_interfaces/srv/SelectTool_Response"
  ].freeze
  ROUTES = [
    "/yaskawa/read", "/yaskawa/publish", "/yaskawa/call"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/yaskawa/read" => 'feedback',
    "/yaskawa/publish" => 'command',
    "/yaskawa/call" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 3, 4, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 254, 255, 255, 255, 255, 255, 255, 255, 232, 3, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :number, num: 0, idx: 0, off: 4, w: 4, big: false, sample: [3, 4, 0, 0] },
    { name: :sub_code, num: 2, idx: 0, off: 20, w: 4, big: false, sample: [254, 255, 255, 255] },
    { name: :datetime_sec, num: 3, idx: 0, off: 24, w: 4, big: false, sample: [255, 255, 255, 255] },
    { name: :datetime_nanosec, num: 4, idx: 0, off: 28, w: 4, big: false, sample: [232, 3, 0, 0] },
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
      v = UwRosV2PlatformObs.project_bytes(data, n, 1, f[:num], f[:idx], loc)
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
    def version; @transport ? @transport.call("yaskawa.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("yaskawa.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("yaskawa.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("yaskawa.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("yaskawa.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("yaskawa.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("yaskawa.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("yaskawa.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 250
  MOTOROS2_READY_CODE = 0
  MOTOROS2_SERVOS_ON = 1
  MOTOROS2_TRAJ_ACTIVE = 1
  MOTOROS2_TRAJ_ABORT = 2
  MOTOROS2_ERR_NOT_READY = 1027
  MOTOROS2_IO_INPUT = 0
  MOTOROS2_IO_OUTPUT = 1
  MOTOROS2_GROUP_R1 = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class MotoRos2TrajModeCmd
    MAGIC = 1465000961
    attr_accessor :traj_mode_op, :servo_enable_bit, :motion_group_idx, :clear_alarm_bit, :watchdog_ms
    def initialize(traj_mode_op = 1, servo_enable_bit = 1, motion_group_idx = 0, clear_alarm_bit = 1, watchdog_ms = 100)
      @traj_mode_op = traj_mode_op; @servo_enable_bit = servo_enable_bit; @motion_group_idx = motion_group_idx; @clear_alarm_bit = clear_alarm_bit; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @traj_mode_op.is_a?(Integer) && @traj_mode_op >= 0 && @traj_mode_op <= 3 && @servo_enable_bit.is_a?(Integer) && @servo_enable_bit >= 0 && @servo_enable_bit <= 1 && @motion_group_idx.is_a?(Integer) && @motion_group_idx >= 0 && @motion_group_idx <= 3 && @clear_alarm_bit.is_a?(Integer) && @clear_alarm_bit >= 0 && @clear_alarm_bit <= 1 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 10 && @watchdog_ms <= 5000
    end
    def encode
      return nil unless validate?
      [1, 36, 82, 87, (@traj_mode_op & 0xff), ((@traj_mode_op >> 8) & 0xff), ((@traj_mode_op >> 16) & 0xff), ((@traj_mode_op >> 24) & 0xff), (@servo_enable_bit & 0xff), ((@servo_enable_bit >> 8) & 0xff), ((@servo_enable_bit >> 16) & 0xff), ((@servo_enable_bit >> 24) & 0xff), (@motion_group_idx & 0xff), ((@motion_group_idx >> 8) & 0xff), ((@motion_group_idx >> 16) & 0xff), ((@motion_group_idx >> 24) & 0xff), (@clear_alarm_bit & 0xff), ((@clear_alarm_bit >> 8) & 0xff), ((@clear_alarm_bit >> 16) & 0xff), ((@clear_alarm_bit >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class MotoRos2JointTrajPtCmd
    MAGIC = 1465000962
    attr_accessor :group_idx, :joint_idx, :pos_mrad, :vel_mrad_s, :time_from_start_ms
    def initialize(group_idx = 0, joint_idx = 2, pos_mrad = 523, vel_mrad_s = 800, time_from_start_ms = 40)
      @group_idx = group_idx; @joint_idx = joint_idx; @pos_mrad = pos_mrad; @vel_mrad_s = vel_mrad_s; @time_from_start_ms = time_from_start_ms
    end
    def self.sample; new; end
    def validate?
      @group_idx.is_a?(Integer) && @group_idx >= 0 && @group_idx <= 3 && @joint_idx.is_a?(Integer) && @joint_idx >= 0 && @joint_idx <= 5 && @pos_mrad.is_a?(Integer) && @pos_mrad >= -3142 && @pos_mrad <= 3142 && @vel_mrad_s.is_a?(Integer) && @vel_mrad_s >= -4000 && @vel_mrad_s <= 4000 && @time_from_start_ms.is_a?(Integer) && @time_from_start_ms >= 4 && @time_from_start_ms <= 30000
    end
    def encode
      return nil unless validate?
      [2, 36, 82, 87, (@group_idx & 0xff), ((@group_idx >> 8) & 0xff), ((@group_idx >> 16) & 0xff), ((@group_idx >> 24) & 0xff), (@joint_idx & 0xff), ((@joint_idx >> 8) & 0xff), ((@joint_idx >> 16) & 0xff), ((@joint_idx >> 24) & 0xff), (@pos_mrad & 0xff), ((@pos_mrad >> 8) & 0xff), ((@pos_mrad >> 16) & 0xff), ((@pos_mrad >> 24) & 0xff), (@vel_mrad_s & 0xff), ((@vel_mrad_s >> 8) & 0xff), ((@vel_mrad_s >> 16) & 0xff), ((@vel_mrad_s >> 24) & 0xff), (@time_from_start_ms & 0xff), ((@time_from_start_ms >> 8) & 0xff), ((@time_from_start_ms >> 16) & 0xff), ((@time_from_start_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class MotoRos2SingleIoCmd
    MAGIC = 1465000963
    attr_accessor :io_write_bit, :io_address, :io_byte_val, :group_io_width, :register_val
    def initialize(io_write_bit = 1, io_address = 1001, io_byte_val = 1, group_io_width = 8, register_val = 42)
      @io_write_bit = io_write_bit; @io_address = io_address; @io_byte_val = io_byte_val; @group_io_width = group_io_width; @register_val = register_val
    end
    def self.sample; new; end
    def validate?
      @io_write_bit.is_a?(Integer) && @io_write_bit >= 0 && @io_write_bit <= 1 && @io_address.is_a?(Integer) && @io_address >= 1 && @io_address <= 4096 && @io_byte_val.is_a?(Integer) && @io_byte_val >= 0 && @io_byte_val <= 255 && @group_io_width.is_a?(Integer) && @group_io_width >= 1 && @group_io_width <= 16 && @register_val.is_a?(Integer) && @register_val >= 0 && @register_val <= 65535
    end
    def encode
      return nil unless validate?
      [3, 36, 82, 87, (@io_write_bit & 0xff), ((@io_write_bit >> 8) & 0xff), ((@io_write_bit >> 16) & 0xff), ((@io_write_bit >> 24) & 0xff), (@io_address & 0xff), ((@io_address >> 8) & 0xff), ((@io_address >> 16) & 0xff), ((@io_address >> 24) & 0xff), (@io_byte_val & 0xff), ((@io_byte_val >> 8) & 0xff), ((@io_byte_val >> 16) & 0xff), ((@io_byte_val >> 24) & 0xff), (@group_io_width & 0xff), ((@group_io_width >> 8) & 0xff), ((@group_io_width >> 16) & 0xff), ((@group_io_width >> 24) & 0xff), (@register_val & 0xff), ((@register_val >> 8) & 0xff), ((@register_val >> 16) & 0xff), ((@register_val >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class MotoRos2ControllerTelemetry
    MAGIC = 1465000964
    attr_accessor :motion_ready_bit, :error_code, :servos_on_bit, :meas_q_mrad, :teach_pendant_mode
    def initialize(motion_ready_bit = 1, error_code = 1027, servos_on_bit = 1, meas_q_mrad = 522, teach_pendant_mode = 2)
      @motion_ready_bit = motion_ready_bit; @error_code = error_code; @servos_on_bit = servos_on_bit; @meas_q_mrad = meas_q_mrad; @teach_pendant_mode = teach_pendant_mode
    end
    def self.sample; new; end
    def validate?
      @motion_ready_bit.is_a?(Integer) && @motion_ready_bit >= 0 && @motion_ready_bit <= 1 && @error_code.is_a?(Integer) && @error_code >= 0 && @error_code <= 9999 && @servos_on_bit.is_a?(Integer) && @servos_on_bit >= 0 && @servos_on_bit <= 1 && @meas_q_mrad.is_a?(Integer) && @meas_q_mrad >= -3142 && @meas_q_mrad <= 3142 && @teach_pendant_mode.is_a?(Integer) && @teach_pendant_mode >= 0 && @teach_pendant_mode <= 2
    end
    def encode
      return nil unless validate?
      [4, 36, 82, 87, (@motion_ready_bit & 0xff), ((@motion_ready_bit >> 8) & 0xff), ((@motion_ready_bit >> 16) & 0xff), ((@motion_ready_bit >> 24) & 0xff), (@error_code & 0xff), ((@error_code >> 8) & 0xff), ((@error_code >> 16) & 0xff), ((@error_code >> 24) & 0xff), (@servos_on_bit & 0xff), ((@servos_on_bit >> 8) & 0xff), ((@servos_on_bit >> 16) & 0xff), ((@servos_on_bit >> 24) & 0xff), (@meas_q_mrad & 0xff), ((@meas_q_mrad >> 8) & 0xff), ((@meas_q_mrad >> 16) & 0xff), ((@meas_q_mrad >> 24) & 0xff), (@teach_pendant_mode & 0xff), ((@teach_pendant_mode >> 8) & 0xff), ((@teach_pendant_mode >> 16) & 0xff), ((@teach_pendant_mode >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class MotoRos2ServoModeClient
    def initialize(client); @client = client; @next_seq = 1; end
    def start_trajectory_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class MotoRos2TrajQueueClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_joint_trajectory_point(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class MotoRos2IoRegisterClient
    def initialize(client); @client = client; @next_seq = 1; end
    def write_single_io_address(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class MotoRos2StatusTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_error_info_and_status(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 7
  MUJOCO_NV = 7
  MUJOCO_NU = 0
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "MotoRos2::Init" => true,
    "MotoRos2::StartTrajMode" => true,
    "MotoRos2::StopTrajMode" => true,
    "MotoRos2::ResetError" => true,
    "MotoRos2::StartPointQueueMode" => true,
    "MotoRos2::QueueTrajPoint" => true,
    "MotoRos2::ReadSingleIO" => true,
    "MotoRos2::WriteSingleIO" => true,
    "MotoRos2::ReadGroupIO" => true,
    "MotoRos2::WriteGroupIO" => true,
    "MotoRos2::ReadMRegister" => true,
    "MotoRos2::WriteMRegister" => true,
    "MotoRos2::GetMotionReady" => true,
    "MotoRos2::GetErrorInfo" => true,
    "MotoRos2::SelectTool" => true,
    "MotoRos2::StopPointQueueMode" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "motoros2_interfaces" => true,
    "motoros2_client_interface" => true,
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
