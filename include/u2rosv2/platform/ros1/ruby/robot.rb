require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros1.v1".freeze
  DEFAULT_VERSION = 69376
  DEFAULT_PROFILE_ID = 2787983830
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 1
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 20
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 3
  ROUTE_SAMPLE_COUNT = 3
  FEEDBACK_ROUTE_COUNT = 1
  COMMAND_ROUTE_COUNT = 2
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "ros1.version", "ros1.profile", "ros1.wire.decode", "ros1.wire.encode",
    "ros1.feedback.submit", "ros1.feedback.take", "ros1.command.submit", "ros1.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_NOETIC_1_15_0" => 2787983830
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_STD_MSGS_TIME" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING" => 0, "CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE" => 1, "CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED" => 2, "CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED" => 3,
    "CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED" => 4, "CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED" => 5, "CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY" => 1, "CONST_STD_MSGS_TIME_TIME_WIRE_BYTES" => 8,
    "CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING" => 7, "CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED" => 8, "CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST" => 9, "CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE" => 2,
    "CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES" => 8
  }.freeze
  OFFICIAL_RECORDS = [
    "std_msgs/Time", "std_msgs/Duration", "std_msgs/Header", "std_msgs/String",
    "std_msgs/Bool", "std_msgs/Float64MultiArray", "std_srvs/EmptyRequest", "std_srvs/EmptyResponse",
    "std_srvs/SetBoolRequest", "std_srvs/SetBoolResponse", "std_srvs/TriggerRequest", "std_srvs/TriggerResponse",
    "actionlib_msgs/GoalID", "actionlib_msgs/GoalStatus", "actionlib_msgs/GoalStatusArray", "std_srvs/SetBool",
    "std_srvs/Trigger", "actionlib_msgs/GoalIDArray", "rosgraph_msgs/Log", "geometry_msgs/Twist"
  ].freeze
  ROUTES = [
    "/ros1/read", "/ros1/call", "/ros1/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/ros1/read" => 'feedback',
    "/ros1/call" => 'command',
    "/ros1/publish" => 'command',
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
  SAMPLE_FRAME = [45, 1, 0, 0, 128, 23, 180, 44].freeze
  RECORD_FIELDS = [
    { name: :data_sec, num: 0, idx: 0, off: 0, w: 4, big: false, sample: [45, 1, 0, 0] },
    { name: :data_nsec, num: 1, idx: 0, off: 4, w: 4, big: false, sample: [128, 23, 180, 44] },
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
    def version; @transport ? @transport.call("ros1.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("ros1.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("ros1.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("ros1.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("ros1.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("ros1.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("ros1.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("ros1.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 8
  DOMAIN_CONTROL_HZ = 200
  ROS1_NODE_STOPPED = 0
  ROS1_NODE_SPINNING = 1
  ROS1_TCP_NODELAY = 1
  ROS1_LATCH_TRUE = 1
  ROS1_GOAL_PENDING = 0
  ROS1_GOAL_ACTIVE = 1
  ROS1_GOAL_SUCCEEDED = 3
  ROS1_PARAM_FOUND = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class Ros1NodeLifecycleCmd
    MAGIC = 1464998913
    attr_accessor :spin_mode_code, :spin_rate_hz, :tcp_nodelay_bit, :param_cache_kb, :master_poll_ms
    def initialize(spin_mode_code = 1, spin_rate_hz = 100, tcp_nodelay_bit = 1, param_cache_kb = 64, master_poll_ms = 500)
      @spin_mode_code = spin_mode_code; @spin_rate_hz = spin_rate_hz; @tcp_nodelay_bit = tcp_nodelay_bit; @param_cache_kb = param_cache_kb; @master_poll_ms = master_poll_ms
    end
    def self.sample; new; end
    def validate?
      @spin_mode_code.is_a?(Integer) && @spin_mode_code >= 0 && @spin_mode_code <= 2 && @spin_rate_hz.is_a?(Integer) && @spin_rate_hz >= 1 && @spin_rate_hz <= 1000 && @tcp_nodelay_bit.is_a?(Integer) && @tcp_nodelay_bit >= 0 && @tcp_nodelay_bit <= 1 && @param_cache_kb.is_a?(Integer) && @param_cache_kb >= 1 && @param_cache_kb <= 4096 && @master_poll_ms.is_a?(Integer) && @master_poll_ms >= 10 && @master_poll_ms <= 10000
    end
    def encode
      return nil unless validate?
      [1, 28, 82, 87, (@spin_mode_code & 0xff), ((@spin_mode_code >> 8) & 0xff), ((@spin_mode_code >> 16) & 0xff), ((@spin_mode_code >> 24) & 0xff), (@spin_rate_hz & 0xff), ((@spin_rate_hz >> 8) & 0xff), ((@spin_rate_hz >> 16) & 0xff), ((@spin_rate_hz >> 24) & 0xff), (@tcp_nodelay_bit & 0xff), ((@tcp_nodelay_bit >> 8) & 0xff), ((@tcp_nodelay_bit >> 16) & 0xff), ((@tcp_nodelay_bit >> 24) & 0xff), (@param_cache_kb & 0xff), ((@param_cache_kb >> 8) & 0xff), ((@param_cache_kb >> 16) & 0xff), ((@param_cache_kb >> 24) & 0xff), (@master_poll_ms & 0xff), ((@master_poll_ms >> 8) & 0xff), ((@master_poll_ms >> 16) & 0xff), ((@master_poll_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class Ros1TopicPublishCmd
    MAGIC = 1464998914
    attr_accessor :queue_size_msgs, :latch_flag_bit, :header_seq_num, :stamp_sec, :stamp_subsec_us
    def initialize(queue_size_msgs = 10, latch_flag_bit = 0, header_seq_num = 42, stamp_sec = 1700000, stamp_subsec_us = 25000)
      @queue_size_msgs = queue_size_msgs; @latch_flag_bit = latch_flag_bit; @header_seq_num = header_seq_num; @stamp_sec = stamp_sec; @stamp_subsec_us = stamp_subsec_us
    end
    def self.sample; new; end
    def validate?
      @queue_size_msgs.is_a?(Integer) && @queue_size_msgs >= 1 && @queue_size_msgs <= 1024 && @latch_flag_bit.is_a?(Integer) && @latch_flag_bit >= 0 && @latch_flag_bit <= 1 && @header_seq_num.is_a?(Integer) && @header_seq_num >= 0 && @header_seq_num <= 10000000 && @stamp_sec.is_a?(Integer) && @stamp_sec >= 0 && @stamp_sec <= 10000000 && @stamp_subsec_us.is_a?(Integer) && @stamp_subsec_us >= 0 && @stamp_subsec_us <= 999999
    end
    def encode
      return nil unless validate?
      [2, 28, 82, 87, (@queue_size_msgs & 0xff), ((@queue_size_msgs >> 8) & 0xff), ((@queue_size_msgs >> 16) & 0xff), ((@queue_size_msgs >> 24) & 0xff), (@latch_flag_bit & 0xff), ((@latch_flag_bit >> 8) & 0xff), ((@latch_flag_bit >> 16) & 0xff), ((@latch_flag_bit >> 24) & 0xff), (@header_seq_num & 0xff), ((@header_seq_num >> 8) & 0xff), ((@header_seq_num >> 16) & 0xff), ((@header_seq_num >> 24) & 0xff), (@stamp_sec & 0xff), ((@stamp_sec >> 8) & 0xff), ((@stamp_sec >> 16) & 0xff), ((@stamp_sec >> 24) & 0xff), (@stamp_subsec_us & 0xff), ((@stamp_subsec_us >> 8) & 0xff), ((@stamp_subsec_us >> 16) & 0xff), ((@stamp_subsec_us >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class Ros1ServiceGoalCmd
    MAGIC = 1464998915
    attr_accessor :rpc_kind_code, :goal_id_num, :wait_timeout_ms, :persistent_bit, :preempt_req_bit
    def initialize(rpc_kind_code = 1, goal_id_num = 77, wait_timeout_ms = 2000, persistent_bit = 1, preempt_req_bit = 0)
      @rpc_kind_code = rpc_kind_code; @goal_id_num = goal_id_num; @wait_timeout_ms = wait_timeout_ms; @persistent_bit = persistent_bit; @preempt_req_bit = preempt_req_bit
    end
    def self.sample; new; end
    def validate?
      @rpc_kind_code.is_a?(Integer) && @rpc_kind_code >= 1 && @rpc_kind_code <= 2 && @goal_id_num.is_a?(Integer) && @goal_id_num >= 1 && @goal_id_num <= 999999 && @wait_timeout_ms.is_a?(Integer) && @wait_timeout_ms >= 10 && @wait_timeout_ms <= 60000 && @persistent_bit.is_a?(Integer) && @persistent_bit >= 0 && @persistent_bit <= 1 && @preempt_req_bit.is_a?(Integer) && @preempt_req_bit >= 0 && @preempt_req_bit <= 1
    end
    def encode
      return nil unless validate?
      [3, 28, 82, 87, (@rpc_kind_code & 0xff), ((@rpc_kind_code >> 8) & 0xff), ((@rpc_kind_code >> 16) & 0xff), ((@rpc_kind_code >> 24) & 0xff), (@goal_id_num & 0xff), ((@goal_id_num >> 8) & 0xff), ((@goal_id_num >> 16) & 0xff), ((@goal_id_num >> 24) & 0xff), (@wait_timeout_ms & 0xff), ((@wait_timeout_ms >> 8) & 0xff), ((@wait_timeout_ms >> 16) & 0xff), ((@wait_timeout_ms >> 24) & 0xff), (@persistent_bit & 0xff), ((@persistent_bit >> 8) & 0xff), ((@persistent_bit >> 16) & 0xff), ((@persistent_bit >> 24) & 0xff), (@preempt_req_bit & 0xff), ((@preempt_req_bit >> 8) & 0xff), ((@preempt_req_bit >> 16) & 0xff), ((@preempt_req_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class Ros1MasterGraphTelemetry
    MAGIC = 1464998916
    attr_accessor :node_state_code, :time_sec, :time_subsec_us, :sub_count, :dropped_msgs
    def initialize(node_state_code = 1, time_sec = 1700000, time_subsec_us = 50000, sub_count = 4, dropped_msgs = 0)
      @node_state_code = node_state_code; @time_sec = time_sec; @time_subsec_us = time_subsec_us; @sub_count = sub_count; @dropped_msgs = dropped_msgs
    end
    def self.sample; new; end
    def validate?
      @node_state_code.is_a?(Integer) && @node_state_code >= 0 && @node_state_code <= 2 && @time_sec.is_a?(Integer) && @time_sec >= 0 && @time_sec <= 10000000 && @time_subsec_us.is_a?(Integer) && @time_subsec_us >= 0 && @time_subsec_us <= 999999 && @sub_count.is_a?(Integer) && @sub_count >= 0 && @sub_count <= 512 && @dropped_msgs.is_a?(Integer) && @dropped_msgs >= 0 && @dropped_msgs <= 100000
    end
    def encode
      return nil unless validate?
      [4, 28, 82, 87, (@node_state_code & 0xff), ((@node_state_code >> 8) & 0xff), ((@node_state_code >> 16) & 0xff), ((@node_state_code >> 24) & 0xff), (@time_sec & 0xff), ((@time_sec >> 8) & 0xff), ((@time_sec >> 16) & 0xff), ((@time_sec >> 24) & 0xff), (@time_subsec_us & 0xff), ((@time_subsec_us >> 8) & 0xff), ((@time_subsec_us >> 16) & 0xff), ((@time_subsec_us >> 24) & 0xff), (@sub_count & 0xff), ((@sub_count >> 8) & 0xff), ((@sub_count >> 16) & 0xff), ((@sub_count >> 24) & 0xff), (@dropped_msgs & 0xff), ((@dropped_msgs >> 8) & 0xff), ((@dropped_msgs >> 16) & 0xff), ((@dropped_msgs >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class Ros1NodeHandleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def init_node_handle_and_rate(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class Ros1TopicPublisherClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_ros1_message(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class Ros1ServiceActionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def call_service_or_action_goal(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class Ros1GraphTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_ros1_time_and_stats(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 6
  MUJOCO_NV = 6
  MUJOCO_NU = 6
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "ros::init" => true,
    "ros::NodeHandle::advertise" => true,
    "ros::NodeHandle::subscribe" => true,
    "ros::NodeHandle::serviceClient" => true,
    "ros::NodeHandle::advertiseService" => true,
    "ros::NodeHandle::getParam" => true,
    "ros::NodeHandle::setParam" => true,
    "ros::Publisher::publish" => true,
    "ros::ServiceClient::call" => true,
    "ros::Time::now" => true,
    "ros::Rate::sleep" => true,
    "ros::spinOnce" => true,
    "actionlib::SimpleActionClient::sendGoal" => true,
    "actionlib::SimpleActionClient::waitForResult" => true,
    "ros::shutdown" => true,
    "ros::Duration::sleep" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "roscpp" => true,
    "std_msgs" => true,
    "std_srvs" => true,
    "actionlib_msgs" => true,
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
