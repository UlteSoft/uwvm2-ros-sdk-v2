require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ros.v1".freeze
  DEFAULT_VERSION = 131072
  DEFAULT_PROFILE_ID = 2483816442
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 2
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 16
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 6
  ROUTE_SAMPLE_COUNT = 6
  FEEDBACK_ROUTE_COUNT = 2
  COMMAND_ROUTE_COUNT = 4
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "ros.version", "ros.profile", "ros.wire.decode", "ros.wire.encode",
    "ros.feedback.submit", "ros.feedback.take", "ros.command.submit", "ros.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_COMMON_2_0_0" => 2483816442, "PROFILE_ROS1_1_15_0" => 3097326217
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_GEOMETRY_MSGS_QUATERNION" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2" => 1, "CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1" => 2, "CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL" => 3, "CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES" => 32,
    "CONST_TF2_ROS_TF_STATIC_TRUE" => 1, "CONST_TF2_ROS_TF_STATIC_FALSE" => 0, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING" => 1, "CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE" => 1,
    "CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES" => 56, "CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES" => 56, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING" => 2, "CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL" => 4,
    "CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE" => 0
  }.freeze
  OFFICIAL_RECORDS = [
    "geometry_msgs/Quaternion", "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Vector3", "geometry_msgs/msg/Point",
    "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/Twist", "geometry_msgs/msg/Transform",
    "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/WrenchStamped", "tf2_msgs/msg/TFMessage", "tf2_msgs/srv/FrameGraph_Request",
    "tf2_msgs/srv/FrameGraph_Response", "sensor_msgs/msg/JointState", "nav_msgs/msg/Odometry", "std_msgs/msg/Header"
  ].freeze
  ROUTES = [
    "/ros/read", "/ros/read", "/ros/publish", "/ros/call",
    "/ros/publish", "/ros/call"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/ros/read" => 'feedback',
    "/ros/publish" => 'command',
    "/ros/call" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 224, 191, 0, 0, 0, 0, 0, 0, 224, 63, 0, 0, 0, 0, 0, 0, 224, 63].freeze
  RECORD_FIELDS = [
    { name: :x, num: 0, idx: 0, off: 4, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 224, 63] },
    { name: :y, num: 1, idx: 0, off: 12, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 224, 191] },
    { name: :z, num: 2, idx: 0, off: 20, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 224, 63] },
    { name: :w, num: 3, idx: 0, off: 28, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 224, 63] },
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
      v = UwRosV2PlatformObs.project_bytes(data, n, 3, f[:num], f[:idx], loc)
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
    def version; @transport ? @transport.call("ros.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("ros.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("ros.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("ros.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("ros.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("ros.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("ros.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("ros.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 8
  DOMAIN_CONTROL_HZ = 200
  ROS_BRIDGE_INACTIVE = 0
  ROS_BRIDGE_ROS1_TO_ROS2 = 1
  ROS_BRIDGE_ROS2_TO_ROS1 = 2
  ROS_BRIDGE_BIDIRECTIONAL = 3
  ROS_QOS_RELIABLE = 1
  ROS_QOS_BEST_EFFORT = 2
  ROS_TF_STATIC = 1
  ROS_TF_DYNAMIC = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class RosBridgeRouteModeCmd
    MAGIC = 1464998657
    attr_accessor :bridge_dir_code, :qos_reliability, :latch_durability, :queue_depth, :bridge_channel_id
    def initialize(bridge_dir_code = 3, qos_reliability = 1, latch_durability = 1, queue_depth = 16, bridge_channel_id = 1)
      @bridge_dir_code = bridge_dir_code; @qos_reliability = qos_reliability; @latch_durability = latch_durability; @queue_depth = queue_depth; @bridge_channel_id = bridge_channel_id
    end
    def self.sample; new; end
    def validate?
      @bridge_dir_code.is_a?(Integer) && @bridge_dir_code >= 0 && @bridge_dir_code <= 3 && @qos_reliability.is_a?(Integer) && @qos_reliability >= 1 && @qos_reliability <= 2 && @latch_durability.is_a?(Integer) && @latch_durability >= 0 && @latch_durability <= 2 && @queue_depth.is_a?(Integer) && @queue_depth >= 1 && @queue_depth <= 1024 && @bridge_channel_id.is_a?(Integer) && @bridge_channel_id >= 1 && @bridge_channel_id <= 4096
    end
    def encode
      return nil unless validate?
      [1, 27, 82, 87, (@bridge_dir_code & 0xff), ((@bridge_dir_code >> 8) & 0xff), ((@bridge_dir_code >> 16) & 0xff), ((@bridge_dir_code >> 24) & 0xff), (@qos_reliability & 0xff), ((@qos_reliability >> 8) & 0xff), ((@qos_reliability >> 16) & 0xff), ((@qos_reliability >> 24) & 0xff), (@latch_durability & 0xff), ((@latch_durability >> 8) & 0xff), ((@latch_durability >> 16) & 0xff), ((@latch_durability >> 24) & 0xff), (@queue_depth & 0xff), ((@queue_depth >> 8) & 0xff), ((@queue_depth >> 16) & 0xff), ((@queue_depth >> 24) & 0xff), (@bridge_channel_id & 0xff), ((@bridge_channel_id >> 8) & 0xff), ((@bridge_channel_id >> 16) & 0xff), ((@bridge_channel_id >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class RosTf2TransformFrameCmd
    MAGIC = 1464998658
    attr_accessor :tf_static_bit, :quat_x_milli, :quat_y_milli, :quat_z_milli, :quat_w_milli
    def initialize(tf_static_bit = 0, quat_x_milli = 0, quat_y_milli = 0, quat_z_milli = 707, quat_w_milli = 707)
      @tf_static_bit = tf_static_bit; @quat_x_milli = quat_x_milli; @quat_y_milli = quat_y_milli; @quat_z_milli = quat_z_milli; @quat_w_milli = quat_w_milli
    end
    def self.sample; new; end
    def validate?
      @tf_static_bit.is_a?(Integer) && @tf_static_bit >= 0 && @tf_static_bit <= 1 && @quat_x_milli.is_a?(Integer) && @quat_x_milli >= -1000 && @quat_x_milli <= 1000 && @quat_y_milli.is_a?(Integer) && @quat_y_milli >= -1000 && @quat_y_milli <= 1000 && @quat_z_milli.is_a?(Integer) && @quat_z_milli >= -1000 && @quat_z_milli <= 1000 && @quat_w_milli.is_a?(Integer) && @quat_w_milli >= -1000 && @quat_w_milli <= 1000
    end
    def encode
      return nil unless validate?
      [2, 27, 82, 87, (@tf_static_bit & 0xff), ((@tf_static_bit >> 8) & 0xff), ((@tf_static_bit >> 16) & 0xff), ((@tf_static_bit >> 24) & 0xff), (@quat_x_milli & 0xff), ((@quat_x_milli >> 8) & 0xff), ((@quat_x_milli >> 16) & 0xff), ((@quat_x_milli >> 24) & 0xff), (@quat_y_milli & 0xff), ((@quat_y_milli >> 8) & 0xff), ((@quat_y_milli >> 16) & 0xff), ((@quat_y_milli >> 24) & 0xff), (@quat_z_milli & 0xff), ((@quat_z_milli >> 8) & 0xff), ((@quat_z_milli >> 16) & 0xff), ((@quat_z_milli >> 24) & 0xff), (@quat_w_milli & 0xff), ((@quat_w_milli >> 8) & 0xff), ((@quat_w_milli >> 16) & 0xff), ((@quat_w_milli >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class RosRelayTopicCmd
    MAGIC = 1464998659
    attr_accessor :topic_hash_mod, :payload_cap_bytes, :big_endian_bit, :rmw_wrap_bit, :throttle_hz
    def initialize(topic_hash_mod = 1042, payload_cap_bytes = 512, big_endian_bit = 0, rmw_wrap_bit = 1, throttle_hz = 50)
      @topic_hash_mod = topic_hash_mod; @payload_cap_bytes = payload_cap_bytes; @big_endian_bit = big_endian_bit; @rmw_wrap_bit = rmw_wrap_bit; @throttle_hz = throttle_hz
    end
    def self.sample; new; end
    def validate?
      @topic_hash_mod.is_a?(Integer) && @topic_hash_mod >= 1 && @topic_hash_mod <= 999999 && @payload_cap_bytes.is_a?(Integer) && @payload_cap_bytes >= 8 && @payload_cap_bytes <= 65536 && @big_endian_bit.is_a?(Integer) && @big_endian_bit >= 0 && @big_endian_bit <= 1 && @rmw_wrap_bit.is_a?(Integer) && @rmw_wrap_bit >= 0 && @rmw_wrap_bit <= 1 && @throttle_hz.is_a?(Integer) && @throttle_hz >= 1 && @throttle_hz <= 1000
    end
    def encode
      return nil unless validate?
      [3, 27, 82, 87, (@topic_hash_mod & 0xff), ((@topic_hash_mod >> 8) & 0xff), ((@topic_hash_mod >> 16) & 0xff), ((@topic_hash_mod >> 24) & 0xff), (@payload_cap_bytes & 0xff), ((@payload_cap_bytes >> 8) & 0xff), ((@payload_cap_bytes >> 16) & 0xff), ((@payload_cap_bytes >> 24) & 0xff), (@big_endian_bit & 0xff), ((@big_endian_bit >> 8) & 0xff), ((@big_endian_bit >> 16) & 0xff), ((@big_endian_bit >> 24) & 0xff), (@rmw_wrap_bit & 0xff), ((@rmw_wrap_bit >> 8) & 0xff), ((@rmw_wrap_bit >> 16) & 0xff), ((@rmw_wrap_bit >> 24) & 0xff), (@throttle_hz & 0xff), ((@throttle_hz >> 8) & 0xff), ((@throttle_hz >> 16) & 0xff), ((@throttle_hz >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class RosBridgeTelemetry
    MAGIC = 1464998660
    attr_accessor :bridge_dir_code, :tx_msg_count, :drop_count, :transcode_lat_us, :clock_skew_us
    def initialize(bridge_dir_code = 3, tx_msg_count = 1024, drop_count = 0, transcode_lat_us = 18, clock_skew_us = 4)
      @bridge_dir_code = bridge_dir_code; @tx_msg_count = tx_msg_count; @drop_count = drop_count; @transcode_lat_us = transcode_lat_us; @clock_skew_us = clock_skew_us
    end
    def self.sample; new; end
    def validate?
      @bridge_dir_code.is_a?(Integer) && @bridge_dir_code >= 0 && @bridge_dir_code <= 3 && @tx_msg_count.is_a?(Integer) && @tx_msg_count >= 0 && @tx_msg_count <= 10000000 && @drop_count.is_a?(Integer) && @drop_count >= 0 && @drop_count <= 100000 && @transcode_lat_us.is_a?(Integer) && @transcode_lat_us >= 1 && @transcode_lat_us <= 50000 && @clock_skew_us.is_a?(Integer) && @clock_skew_us >= -100000 && @clock_skew_us <= 100000
    end
    def encode
      return nil unless validate?
      [4, 27, 82, 87, (@bridge_dir_code & 0xff), ((@bridge_dir_code >> 8) & 0xff), ((@bridge_dir_code >> 16) & 0xff), ((@bridge_dir_code >> 24) & 0xff), (@tx_msg_count & 0xff), ((@tx_msg_count >> 8) & 0xff), ((@tx_msg_count >> 16) & 0xff), ((@tx_msg_count >> 24) & 0xff), (@drop_count & 0xff), ((@drop_count >> 8) & 0xff), ((@drop_count >> 16) & 0xff), ((@drop_count >> 24) & 0xff), (@transcode_lat_us & 0xff), ((@transcode_lat_us >> 8) & 0xff), ((@transcode_lat_us >> 16) & 0xff), ((@transcode_lat_us >> 24) & 0xff), (@clock_skew_us & 0xff), ((@clock_skew_us >> 8) & 0xff), ((@clock_skew_us >> 16) & 0xff), ((@clock_skew_us >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class RosBridgeLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def configure_bridge_direction(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class RosTf2TransformClient
    def initialize(client); @client = client; @next_seq = 1; end
    def broadcast_transform_quaternion(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class RosRelayChannelClient
    def initialize(client); @client = client; @next_seq = 1; end
    def transcode_and_relay_topic(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class RosBridgeTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_bridge_health(cmd)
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
  MUJOCO_NU = 7
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "BridgeFactory::create_bridge" => true,
    "BridgeFactory::convert_ros1_to_ros2" => true,
    "BridgeFactory::convert_ros2_to_ros1" => true,
    "TransformBroadcaster::sendTransform" => true,
    "StaticTransformBroadcaster::sendTransform" => true,
    "BufferCore::lookupTransform" => true,
    "Quaternion::normalize" => true,
    "Quaternion::toMatrix" => true,
    "Header::stampNow" => true,
    "Header::setFrameId" => true,
    "Odometry::getPose" => true,
    "BridgeStats::getDroppedCount" => true,
    "BufferCore::canTransform" => true,
    "TransformBroadcaster::sendTransforms" => true,
    "Quaternion::fromRPY" => true,
    "BridgeFactory::destroy_bridge" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "geometry_msgs" => true,
    "tf2_msgs" => true,
    "sensor_msgs" => true,
    "ros1_bridge" => true,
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
