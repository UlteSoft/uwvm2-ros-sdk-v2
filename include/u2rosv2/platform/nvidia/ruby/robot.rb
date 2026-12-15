require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia.v1".freeze
  DEFAULT_VERSION = 196864
  DEFAULT_PROFILE_ID = 4155559655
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
    "nvidia.version", "nvidia.profile", "nvidia.wire.decode", "nvidia.wire.encode",
    "nvidia.feedback.submit", "nvidia.feedback.take", "nvidia.command.submit", "nvidia.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_ISAAC_NOVA_3_1_0" => 4155559655
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED" => 1, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY" => 2, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT" => 0, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT" => 1,
    "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL" => 0, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN" => 1, "CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS" => 2, "CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS" => 1,
    "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT" => 2, "CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER" => 3, "CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS" => 0, "CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP" => 1,
    "CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF" => 2
  }.freeze
  OFFICIAL_RECORDS = [
    "isaac_ros_nova_interfaces/EncoderTicks", "isaac_ros_nova_interfaces/msg/EncoderTicks", "isaac_ros_nova_interfaces/msg/CorrelatedTimestamp", "isaac_ros_nova_interfaces/msg/NovaDiagnostics",
    "sensor_msgs/msg/JointState", "sensor_msgs/msg/Imu", "sensor_msgs/msg/BatteryState", "nav_msgs/msg/Odometry",
    "geometry_msgs/msg/Twist", "geometry_msgs/msg/TwistStamped", "diagnostic_msgs/msg/DiagnosticArray", "std_srvs/srv/SetBool_Request",
    "std_srvs/srv/SetBool_Response", "isaac_ros_nova_interfaces/msg/NovaStatus", "isaac_ros_segway_rmp/msg/SegwayStatus", "isaac_ros_segway_rmp/srv/ResetIntegrator_Request",
    "isaac_ros_segway_rmp/srv/ResetIntegrator_Response", "sensor_msgs/msg/LaserScan", "nav_msgs/msg/Path"
  ].freeze
  ROUTES = [
    "/nvidia/read", "/nvidia/call", "/nvidia/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/nvidia/read" => 'feedback',
    "/nvidia/call" => 'command',
    "/nvidia/publish" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 120, 86, 52, 18, 177, 203, 116, 0, 0, 0, 0, 0, 5, 0, 0, 0, 1, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :left_ticks, num: 3, idx: 0, off: 24, w: 4, big: false, sample: [120, 86, 52, 18] },
    { name: :right_ticks, num: 4, idx: 0, off: 28, w: 4, big: false, sample: [177, 203, 116, 0] },
    { name: :encoder_timestamp, num: 5, idx: 0, off: 36, w: 8, big: false, sample: [5, 0, 0, 0, 1, 0, 0, 0] },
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
    def version; @transport ? @transport.call("nvidia.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("nvidia.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("nvidia.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("nvidia.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("nvidia.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("nvidia.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("nvidia.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("nvidia.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 4
  DOMAIN_CONTROL_HZ = 100
  NOVA_STATE_UNCONFIGURED = 1
  NOVA_STATE_ACTIVE = 3
  NOVA_NAV_TELEOP = 1
  NOVA_NAV_AUTONOMOUS = 2
  NOVA_HAWK_SYNC_ON = 1
  NOVA_LIDAR_XT32 = 2
  NOVA_CORRELATE_OK = 0
  NOVA_FAULT_NONE = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class NovaLifecycleModeCmd
    MAGIC = 1464996865
    attr_accessor :lifecycle_req_code, :nav_mode_code, :rmp_drive_enable, :sensor_rig_mask, :watchdog_ms
    def initialize(lifecycle_req_code = 3, nav_mode_code = 2, rmp_drive_enable = 1, sensor_rig_mask = 15, watchdog_ms = 200)
      @lifecycle_req_code = lifecycle_req_code; @nav_mode_code = nav_mode_code; @rmp_drive_enable = rmp_drive_enable; @sensor_rig_mask = sensor_rig_mask; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @lifecycle_req_code.is_a?(Integer) && @lifecycle_req_code >= 1 && @lifecycle_req_code <= 4 && @nav_mode_code.is_a?(Integer) && @nav_mode_code >= 0 && @nav_mode_code <= 3 && @rmp_drive_enable.is_a?(Integer) && @rmp_drive_enable >= 0 && @rmp_drive_enable <= 1 && @sensor_rig_mask.is_a?(Integer) && @sensor_rig_mask >= 0 && @sensor_rig_mask <= 63 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 20 && @watchdog_ms <= 5000
    end
    def encode
      return nil unless validate?
      [1, 20, 82, 87, (@lifecycle_req_code & 0xff), ((@lifecycle_req_code >> 8) & 0xff), ((@lifecycle_req_code >> 16) & 0xff), ((@lifecycle_req_code >> 24) & 0xff), (@nav_mode_code & 0xff), ((@nav_mode_code >> 8) & 0xff), ((@nav_mode_code >> 16) & 0xff), ((@nav_mode_code >> 24) & 0xff), (@rmp_drive_enable & 0xff), ((@rmp_drive_enable >> 8) & 0xff), ((@rmp_drive_enable >> 16) & 0xff), ((@rmp_drive_enable >> 24) & 0xff), (@sensor_rig_mask & 0xff), ((@sensor_rig_mask >> 8) & 0xff), ((@sensor_rig_mask >> 16) & 0xff), ((@sensor_rig_mask >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class NovaChassisNavCmd
    MAGIC = 1464996866
    attr_accessor :cmd_priority_code, :vx_mm_s, :vy_mm_s, :wz_mrad_s, :wheel_limit_rpm
    def initialize(cmd_priority_code = 2, vx_mm_s = 1100, vy_mm_s = 0, wz_mrad_s = 350, wheel_limit_rpm = 180)
      @cmd_priority_code = cmd_priority_code; @vx_mm_s = vx_mm_s; @vy_mm_s = vy_mm_s; @wz_mrad_s = wz_mrad_s; @wheel_limit_rpm = wheel_limit_rpm
    end
    def self.sample; new; end
    def validate?
      @cmd_priority_code.is_a?(Integer) && @cmd_priority_code >= 0 && @cmd_priority_code <= 4 && @vx_mm_s.is_a?(Integer) && @vx_mm_s >= -2000 && @vx_mm_s <= 2000 && @vy_mm_s.is_a?(Integer) && @vy_mm_s >= -500 && @vy_mm_s <= 500 && @wz_mrad_s.is_a?(Integer) && @wz_mrad_s >= -2500 && @wz_mrad_s <= 2500 && @wheel_limit_rpm.is_a?(Integer) && @wheel_limit_rpm >= 10 && @wheel_limit_rpm <= 400
    end
    def encode
      return nil unless validate?
      [2, 20, 82, 87, (@cmd_priority_code & 0xff), ((@cmd_priority_code >> 8) & 0xff), ((@cmd_priority_code >> 16) & 0xff), ((@cmd_priority_code >> 24) & 0xff), (@vx_mm_s & 0xff), ((@vx_mm_s >> 8) & 0xff), ((@vx_mm_s >> 16) & 0xff), ((@vx_mm_s >> 24) & 0xff), (@vy_mm_s & 0xff), ((@vy_mm_s >> 8) & 0xff), ((@vy_mm_s >> 16) & 0xff), ((@vy_mm_s >> 24) & 0xff), (@wz_mrad_s & 0xff), ((@wz_mrad_s >> 8) & 0xff), ((@wz_mrad_s >> 16) & 0xff), ((@wz_mrad_s >> 24) & 0xff), (@wheel_limit_rpm & 0xff), ((@wheel_limit_rpm >> 8) & 0xff), ((@wheel_limit_rpm >> 16) & 0xff), ((@wheel_limit_rpm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class NovaSensorSyncCmd
    MAGIC = 1464996867
    attr_accessor :sync_enable_bit, :hawk_fps_hz, :lidar_hz, :ptp_offset_us, :exposure_us
    def initialize(sync_enable_bit = 1, hawk_fps_hz = 30, lidar_hz = 10, ptp_offset_us = 12, exposure_us = 8500)
      @sync_enable_bit = sync_enable_bit; @hawk_fps_hz = hawk_fps_hz; @lidar_hz = lidar_hz; @ptp_offset_us = ptp_offset_us; @exposure_us = exposure_us
    end
    def self.sample; new; end
    def validate?
      @sync_enable_bit.is_a?(Integer) && @sync_enable_bit >= 0 && @sync_enable_bit <= 1 && @hawk_fps_hz.is_a?(Integer) && @hawk_fps_hz >= 10 && @hawk_fps_hz <= 60 && @lidar_hz.is_a?(Integer) && @lidar_hz >= 5 && @lidar_hz <= 20 && @ptp_offset_us.is_a?(Integer) && @ptp_offset_us >= -1000 && @ptp_offset_us <= 1000 && @exposure_us.is_a?(Integer) && @exposure_us >= 100 && @exposure_us <= 30000
    end
    def encode
      return nil unless validate?
      [3, 20, 82, 87, (@sync_enable_bit & 0xff), ((@sync_enable_bit >> 8) & 0xff), ((@sync_enable_bit >> 16) & 0xff), ((@sync_enable_bit >> 24) & 0xff), (@hawk_fps_hz & 0xff), ((@hawk_fps_hz >> 8) & 0xff), ((@hawk_fps_hz >> 16) & 0xff), ((@hawk_fps_hz >> 24) & 0xff), (@lidar_hz & 0xff), ((@lidar_hz >> 8) & 0xff), ((@lidar_hz >> 16) & 0xff), ((@lidar_hz >> 24) & 0xff), (@ptp_offset_us & 0xff), ((@ptp_offset_us >> 8) & 0xff), ((@ptp_offset_us >> 16) & 0xff), ((@ptp_offset_us >> 24) & 0xff), (@exposure_us & 0xff), ((@exposure_us >> 8) & 0xff), ((@exposure_us >> 16) & 0xff), ((@exposure_us >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class NovaHealthTelemetry
    MAGIC = 1464996868
    attr_accessor :platform_state_code, :left_ticks_delta, :right_ticks_delta, :correlate_err_us, :orin_temp_mc
    def initialize(platform_state_code = 3, left_ticks_delta = 2048, right_ticks_delta = 2052, correlate_err_us = 45, orin_temp_mc = 54200)
      @platform_state_code = platform_state_code; @left_ticks_delta = left_ticks_delta; @right_ticks_delta = right_ticks_delta; @correlate_err_us = correlate_err_us; @orin_temp_mc = orin_temp_mc
    end
    def self.sample; new; end
    def validate?
      @platform_state_code.is_a?(Integer) && @platform_state_code >= 1 && @platform_state_code <= 4 && @left_ticks_delta.is_a?(Integer) && @left_ticks_delta >= -100000 && @left_ticks_delta <= 100000 && @right_ticks_delta.is_a?(Integer) && @right_ticks_delta >= -100000 && @right_ticks_delta <= 100000 && @correlate_err_us.is_a?(Integer) && @correlate_err_us >= 0 && @correlate_err_us <= 5000 && @orin_temp_mc.is_a?(Integer) && @orin_temp_mc >= 0 && @orin_temp_mc <= 95000
    end
    def encode
      return nil unless validate?
      [4, 20, 82, 87, (@platform_state_code & 0xff), ((@platform_state_code >> 8) & 0xff), ((@platform_state_code >> 16) & 0xff), ((@platform_state_code >> 24) & 0xff), (@left_ticks_delta & 0xff), ((@left_ticks_delta >> 8) & 0xff), ((@left_ticks_delta >> 16) & 0xff), ((@left_ticks_delta >> 24) & 0xff), (@right_ticks_delta & 0xff), ((@right_ticks_delta >> 8) & 0xff), ((@right_ticks_delta >> 16) & 0xff), ((@right_ticks_delta >> 24) & 0xff), (@correlate_err_us & 0xff), ((@correlate_err_us >> 8) & 0xff), ((@correlate_err_us >> 16) & 0xff), ((@correlate_err_us >> 24) & 0xff), (@orin_temp_mc & 0xff), ((@orin_temp_mc >> 8) & 0xff), ((@orin_temp_mc >> 16) & 0xff), ((@orin_temp_mc >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class NovaSystemLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def activate_nova_manager(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class NovaOdometryNavClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_carter_twist_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class NovaHawkSensorSyncClient
    def initialize(client); @client = client; @next_seq = 1; end
    def configure_hawk_ptp_sync(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class NovaHealthTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_encoder_ticks(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 15
  MUJOCO_NV = 14
  MUJOCO_NU = 8
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "NovaNode::OnConfigure" => true,
    "NovaNode::OnActivate" => true,
    "CorrelatedTimestampDriver::Publish" => true,
    "EncoderTicksNode::PublishTicks" => true,
    "HawkDriverNode::StartStream" => true,
    "LidarDriverNode::StartScan" => true,
    "SegwayRmpNode::SendCmdVel" => true,
    "SegwayRmpNode::GetOdometry" => true,
    "SegwayRmpNode::GetBatteryState" => true,
    "NovaPreflightChecker::RunAll" => true,
    "NovaDiagAggregator::Collect" => true,
    "PtpClockSync::CheckOffset" => true,
    "NovaNode::OnDeactivate" => true,
    "SegwayRmpNode::ResetOdometry" => true,
    "CorrelatedTimestampDriver::Sync" => true,
    "PtpClockSync::GetClockState" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "isaac_ros_nova_interfaces" => true,
    "isaac_ros_nova" => true,
    "isaac_ros_segway_rmp" => true,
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
