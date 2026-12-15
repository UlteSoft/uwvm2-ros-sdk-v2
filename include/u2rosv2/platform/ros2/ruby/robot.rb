require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros2.v1".freeze
  DEFAULT_VERSION = 131072
  DEFAULT_PROFILE_ID = 1436092777
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 4
  WIRE_TYPE_COUNT = 6
  OFFICIAL_RECORD_COUNT = 21
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 17
  ROUTE_SAMPLE_COUNT = 12
  FEEDBACK_ROUTE_COUNT = 13
  COMMAND_ROUTE_COUNT = 4
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "ros2.version", "ros2.profile", "ros2.wire.decode", "ros2.wire.encode",
    "ros2.feedback.submit", "ros2.feedback.take", "ros2.command.submit", "ros2.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_HUMBLE_2_0_0" => 3154917560, "PROFILE_JAZZY_2_0_0" => 1436092777, "PROFILE_KHI_ROS2_1_0_0" => 2383469745, "PROFILE_MELFA_ROS2_1_0_0" => 1090713434
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_BUILTIN_INTERFACES_DURATION" => 1, "WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT" => 391925530, "WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO" => 1673698667, "WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE" => 3875915072,
    "WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE" => 3450438218, "WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE" => 1865653082
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED" => 1, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE" => 2, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE" => 3, "CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED" => 4,
    "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE" => 1, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE" => 3, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4,
    "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE" => 4, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP" => 2, "CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0,
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6
  }.freeze
  OFFICIAL_RECORDS = [
    "builtin_interfaces/Duration", "khi_msgs/msg/ActualCurrent", "khi_msgs/msg/ErrorInfo", "melfa_msgs/msg/ControlMode",
    "melfa_msgs/msg/ControllerType", "melfa_msgs/msg/GpioState", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time",
    "rcl_interfaces/msg/Parameter", "rcl_interfaces/msg/ParameterValue", "rcl_interfaces/srv/SetParameters_Request", "rcl_interfaces/srv/SetParameters_Response",
    "lifecycle_msgs/msg/State", "lifecycle_msgs/msg/Transition", "lifecycle_msgs/srv/ChangeState_Request", "lifecycle_msgs/srv/ChangeState_Response",
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/srv/CancelGoal_Request", "action_msgs/srv/CancelGoal_Response",
    "unique_identifier_msgs/msg/UUID"
  ].freeze
  ROUTES = [
    "/ros2/read", "/ros2/read", "/ros2/publish", "/ros2/publish",
    "/ros2/call", "/ros2/call", "/khi_controller0/khi_publisher/actual_current", "/khi_controller0/khi_publisher/error_info",
    "/gpio_controller/controller_type", "/gpio_controller/hand_io_state", "/gpio_controller/io_control_mode", "/gpio_controller/io_unit_state"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/ros2/read" => 'feedback',
    "/khi_controller0/khi_publisher/actual_current" => 'feedback',
    "/khi_controller0/khi_publisher/error_info" => 'feedback',
    "/gpio_controller/controller_type" => 'feedback',
    "/gpio_controller/hand_io_state" => 'feedback',
    "/gpio_controller/io_control_mode" => 'feedback',
    "/gpio_controller/io_unit_state" => 'feedback',
    "/ros2/publish" => 'command',
    "/ros2/call" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 254, 255, 255, 255, 0, 163, 225, 17].freeze
  RECORD_FIELDS = [
    { name: :sec, num: 0, idx: 0, off: 4, w: 4, big: false, sample: [254, 255, 255, 255] },
    { name: :nanosec, num: 1, idx: 0, off: 8, w: 4, big: false, sample: [0, 163, 225, 17] },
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
    def version; @transport ? @transport.call("ros2.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("ros2.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("ros2.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("ros2.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("ros2.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("ros2.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("ros2.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("ros2.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 8
  DOMAIN_CONTROL_HZ = 500
  ROS2_LC_UNCONFIGURED = 1
  ROS2_LC_INACTIVE = 2
  ROS2_LC_ACTIVE = 3
  ROS2_LC_FINALIZED = 4
  ROS2_QOS_SYSTEM_DEFAULT = 0
  ROS2_QOS_SENSOR_DATA = 1
  ROS2_QOS_RELIABLE = 1
  ROS2_ACTION_EXECUTING = 2
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class Ros2LifecycleTransitionCmd
    MAGIC = 1464999169
    attr_accessor :transition_id, :target_state_id, :intra_process_bit, :executor_threads, :liveliness_ms
    def initialize(transition_id = 3, target_state_id = 3, intra_process_bit = 1, executor_threads = 1, liveliness_ms = 500)
      @transition_id = transition_id; @target_state_id = target_state_id; @intra_process_bit = intra_process_bit; @executor_threads = executor_threads; @liveliness_ms = liveliness_ms
    end
    def self.sample; new; end
    def validate?
      @transition_id.is_a?(Integer) && @transition_id >= 1 && @transition_id <= 7 && @target_state_id.is_a?(Integer) && @target_state_id >= 1 && @target_state_id <= 4 && @intra_process_bit.is_a?(Integer) && @intra_process_bit >= 0 && @intra_process_bit <= 1 && @executor_threads.is_a?(Integer) && @executor_threads >= 1 && @executor_threads <= 16 && @liveliness_ms.is_a?(Integer) && @liveliness_ms >= 10 && @liveliness_ms <= 10000
    end
    def encode
      return nil unless validate?
      [1, 29, 82, 87, (@transition_id & 0xff), ((@transition_id >> 8) & 0xff), ((@transition_id >> 16) & 0xff), ((@transition_id >> 24) & 0xff), (@target_state_id & 0xff), ((@target_state_id >> 8) & 0xff), ((@target_state_id >> 16) & 0xff), ((@target_state_id >> 24) & 0xff), (@intra_process_bit & 0xff), ((@intra_process_bit >> 8) & 0xff), ((@intra_process_bit >> 16) & 0xff), ((@intra_process_bit >> 24) & 0xff), (@executor_threads & 0xff), ((@executor_threads >> 8) & 0xff), ((@executor_threads >> 16) & 0xff), ((@executor_threads >> 24) & 0xff), (@liveliness_ms & 0xff), ((@liveliness_ms >> 8) & 0xff), ((@liveliness_ms >> 16) & 0xff), ((@liveliness_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class Ros2QosPublishCmd
    MAGIC = 1464999170
    attr_accessor :reliability_code, :durability_code, :history_depth, :deadline_ms, :duration_sec
    def initialize(reliability_code = 1, durability_code = 1, history_depth = 10, deadline_ms = 20, duration_sec = 2)
      @reliability_code = reliability_code; @durability_code = durability_code; @history_depth = history_depth; @deadline_ms = deadline_ms; @duration_sec = duration_sec
    end
    def self.sample; new; end
    def validate?
      @reliability_code.is_a?(Integer) && @reliability_code >= 0 && @reliability_code <= 2 && @durability_code.is_a?(Integer) && @durability_code >= 0 && @durability_code <= 2 && @history_depth.is_a?(Integer) && @history_depth >= 1 && @history_depth <= 1024 && @deadline_ms.is_a?(Integer) && @deadline_ms >= 1 && @deadline_ms <= 10000 && @duration_sec.is_a?(Integer) && @duration_sec >= 0 && @duration_sec <= 86400
    end
    def encode
      return nil unless validate?
      [2, 29, 82, 87, (@reliability_code & 0xff), ((@reliability_code >> 8) & 0xff), ((@reliability_code >> 16) & 0xff), ((@reliability_code >> 24) & 0xff), (@durability_code & 0xff), ((@durability_code >> 8) & 0xff), ((@durability_code >> 16) & 0xff), ((@durability_code >> 24) & 0xff), (@history_depth & 0xff), ((@history_depth >> 8) & 0xff), ((@history_depth >> 16) & 0xff), ((@history_depth >> 24) & 0xff), (@deadline_ms & 0xff), ((@deadline_ms >> 8) & 0xff), ((@deadline_ms >> 16) & 0xff), ((@deadline_ms >> 24) & 0xff), (@duration_sec & 0xff), ((@duration_sec >> 8) & 0xff), ((@duration_sec >> 16) & 0xff), ((@duration_sec >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class Ros2ActionGoalCmd
    MAGIC = 1464999171
    attr_accessor :goal_op_code, :uuid_tag_hi, :feedback_rate_hz, :timeout_ms, :cancel_all_bit
    def initialize(goal_op_code = 1, uuid_tag_hi = 2048, feedback_rate_hz = 50, timeout_ms = 5000, cancel_all_bit = 0)
      @goal_op_code = goal_op_code; @uuid_tag_hi = uuid_tag_hi; @feedback_rate_hz = feedback_rate_hz; @timeout_ms = timeout_ms; @cancel_all_bit = cancel_all_bit
    end
    def self.sample; new; end
    def validate?
      @goal_op_code.is_a?(Integer) && @goal_op_code >= 1 && @goal_op_code <= 4 && @uuid_tag_hi.is_a?(Integer) && @uuid_tag_hi >= 1 && @uuid_tag_hi <= 999999 && @feedback_rate_hz.is_a?(Integer) && @feedback_rate_hz >= 1 && @feedback_rate_hz <= 500 && @timeout_ms.is_a?(Integer) && @timeout_ms >= 10 && @timeout_ms <= 60000 && @cancel_all_bit.is_a?(Integer) && @cancel_all_bit >= 0 && @cancel_all_bit <= 1
    end
    def encode
      return nil unless validate?
      [3, 29, 82, 87, (@goal_op_code & 0xff), ((@goal_op_code >> 8) & 0xff), ((@goal_op_code >> 16) & 0xff), ((@goal_op_code >> 24) & 0xff), (@uuid_tag_hi & 0xff), ((@uuid_tag_hi >> 8) & 0xff), ((@uuid_tag_hi >> 16) & 0xff), ((@uuid_tag_hi >> 24) & 0xff), (@feedback_rate_hz & 0xff), ((@feedback_rate_hz >> 8) & 0xff), ((@feedback_rate_hz >> 16) & 0xff), ((@feedback_rate_hz >> 24) & 0xff), (@timeout_ms & 0xff), ((@timeout_ms >> 8) & 0xff), ((@timeout_ms >> 16) & 0xff), ((@timeout_ms >> 24) & 0xff), (@cancel_all_bit & 0xff), ((@cancel_all_bit >> 8) & 0xff), ((@cancel_all_bit >> 16) & 0xff), ((@cancel_all_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class Ros2ExecutorTelemetry
    MAGIC = 1464999172
    attr_accessor :lifecycle_state_id, :dur_sec, :dur_subsec_us, :qos_deadline_missed, :executor_jitter_us
    def initialize(lifecycle_state_id = 3, dur_sec = 4, dur_subsec_us = 50000, qos_deadline_missed = 0, executor_jitter_us = 42)
      @lifecycle_state_id = lifecycle_state_id; @dur_sec = dur_sec; @dur_subsec_us = dur_subsec_us; @qos_deadline_missed = qos_deadline_missed; @executor_jitter_us = executor_jitter_us
    end
    def self.sample; new; end
    def validate?
      @lifecycle_state_id.is_a?(Integer) && @lifecycle_state_id >= 1 && @lifecycle_state_id <= 4 && @dur_sec.is_a?(Integer) && @dur_sec >= -1000000 && @dur_sec <= 1000000 && @dur_subsec_us.is_a?(Integer) && @dur_subsec_us >= 0 && @dur_subsec_us <= 999999 && @qos_deadline_missed.is_a?(Integer) && @qos_deadline_missed >= 0 && @qos_deadline_missed <= 10000 && @executor_jitter_us.is_a?(Integer) && @executor_jitter_us >= 0 && @executor_jitter_us <= 50000
    end
    def encode
      return nil unless validate?
      [4, 29, 82, 87, (@lifecycle_state_id & 0xff), ((@lifecycle_state_id >> 8) & 0xff), ((@lifecycle_state_id >> 16) & 0xff), ((@lifecycle_state_id >> 24) & 0xff), (@dur_sec & 0xff), ((@dur_sec >> 8) & 0xff), ((@dur_sec >> 16) & 0xff), ((@dur_sec >> 24) & 0xff), (@dur_subsec_us & 0xff), ((@dur_subsec_us >> 8) & 0xff), ((@dur_subsec_us >> 16) & 0xff), ((@dur_subsec_us >> 24) & 0xff), (@qos_deadline_missed & 0xff), ((@qos_deadline_missed >> 8) & 0xff), ((@qos_deadline_missed >> 16) & 0xff), ((@qos_deadline_missed >> 24) & 0xff), (@executor_jitter_us & 0xff), ((@executor_jitter_us >> 8) & 0xff), ((@executor_jitter_us >> 16) & 0xff), ((@executor_jitter_us >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class Ros2LifecycleNodeClient
    def initialize(client); @client = client; @next_seq = 1; end
    def trigger_lifecycle_transition(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class Ros2QosPublisherClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_with_qos_profile(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class Ros2ActionServiceClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_goal_or_cancel_action(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class Ros2ExecutorTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def read_duration_and_qos_metrics(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 13
  MUJOCO_NV = 13
  MUJOCO_NU = 8
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "rclcpp::Node::create_publisher" => true,
    "rclcpp::Node::create_subscription" => true,
    "rclcpp::Node::create_client" => true,
    "rclcpp::Node::create_service" => true,
    "rclcpp::Node::create_wall_timer" => true,
    "rclcpp::Node::declare_parameter" => true,
    "LifecycleNode::on_configure" => true,
    "LifecycleNode::on_activate" => true,
    "LifecycleNode::trigger_transition" => true,
    "rclcpp_action::Client::async_send_goal" => true,
    "rclcpp_action::Client::async_cancel_goal" => true,
    "SingleThreadedExecutor::spin" => true,
    "rclcpp::init" => true,
    "rclcpp::shutdown" => true,
    "LifecycleNode::on_deactivate" => true,
    "LifecycleNode::on_cleanup" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "rclcpp" => true,
    "rclcpp_lifecycle" => true,
    "rclcpp_action" => true,
    "builtin_interfaces" => true,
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
