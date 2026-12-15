require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.agilex.v1".freeze
  DEFAULT_VERSION = 771
  DEFAULT_PROFILE_ID = 3566125322
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 14
  WIRE_TYPE_COUNT = 20
  OFFICIAL_RECORD_COUNT = 20
  OFFICIAL_CONSTANT_COUNT = 14
  ROUTE_COUNT = 89
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 66
  COMMAND_ROUTE_COUNT = 23
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "agilex.version", "agilex.profile", "agilex.wire.decode", "agilex.wire.encode",
    "agilex.feedback.submit", "agilex.feedback.take", "agilex.command.submit", "agilex.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_BUNKER_ROS2_0_1_0" => 4088204024, "PROFILE_BUNKER_ROS_0_3_3" => 1158266563, "PROFILE_HUNTER_ROS2_0_0_0" => 602953770, "PROFILE_HUNTER_ROS_0_0_0" => 2556491372,
    "PROFILE_LIMO_ROS2_0_0_1" => 1803409470, "PROFILE_LIMO_ROS_0_0_0" => 2011160489, "PROFILE_RANGER_ROS2_0_0_1" => 3843848140, "PROFILE_RANGER_ROS_0_1_0" => 1994716960,
    "PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3" => 3115481864, "PROFILE_SCOUT_ROS2_0_1_0" => 2966649747, "PROFILE_SCOUT_ROS_0_3_3" => 3566125322, "PROFILE_TITAN_ROS_0_1_0" => 371417601,
    "PROFILE_TRACER_ROS2_0_1_0" => 3984242740, "PROFILE_TRACER_ROS_0_0_0" => 1704217659
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS" => 756478153, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258,
    "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS" => 1545351409, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" => 1872740098, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE" => 1904982770,
    "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673,
    "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE" => 3246500489, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD" => 3284720527, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE" => 3772078606, "WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS" => 4263365726
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH" => 2, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM" => 3,
    "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT" => 1, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT" => 0,
    "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT" => 3, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT" => 2, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP" => 1,
    "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC" => 0, "CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN" => 1
  }.freeze
  OFFICIAL_RECORDS = [
    "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "scout_msgs/msg/ScoutBmsStatus",
    "scout_msgs/msg/ScoutDriverState", "scout_msgs/msg/ScoutLightCmd", "scout_msgs/msg/ScoutLightState", "scout_msgs/msg/ScoutMotorState",
    "scout_msgs/msg/ScoutRsStatus", "scout_msgs/msg/ScoutStatus", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
  ].freeze
  ROUTES = [
    "/bunker_rc_state", "/bunker_status", "/odom", "/tf",
    "/bms_status_msg", "/bunker_status", "/reset_odom_integrator", "/ranger_light_control",
    "/scout_light_control", "/light_control", "/scout_light_control", "/cmd_vel",
    "/cmd_vel", "/cmd_vel", "/cmd_vel", "/cmd_vel"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/bunker_rc_state" => 'feedback',
    "/bunker_status" => 'feedback',
    "/odom" => 'feedback',
    "/tf" => 'feedback',
    "/bms_status_msg" => 'feedback',
    "/reset_odom_integrator" => 'command',
    "/ranger_light_control" => 'command',
    "/scout_light_control" => 'command',
    "/light_control" => 'command',
    "/cmd_vel" => 'command',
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
  SAMPLE_FRAME = [0, 0, 0, 0, 0, 96, 82, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 32, 72, 64, 0, 0, 0, 0, 0, 0, 248, 191, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :soc, num: 0, idx: 0, off: 0, w: 8, big: false, sample: [0, 0, 0, 0, 0, 96, 82, 64] },
    { name: :battery_voltage, num: 2, idx: 0, off: 16, w: 8, big: false, sample: [0, 0, 0, 0, 0, 32, 72, 64] },
    { name: :battery_current, num: 3, idx: 0, off: 24, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 248, 191] },
    { name: :alarm_status_1, num: 5, idx: 0, off: 40, w: 1, big: false, sample: [2] },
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
    def version; @transport ? @transport.call("agilex.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("agilex.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("agilex.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("agilex.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("agilex.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("agilex.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("agilex.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("agilex.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 200
  AGILEX_CTRL_IDLE = 0
  AGILEX_CTRL_CAN = 1
  AGILEX_CTRL_RC = 2
  AGILEX_LIGHT_CONST_ON = 1
  AGILEX_LIGHT_BREATH = 2
  AGILEX_PARK_OFF = 0
  AGILEX_PARK_ON = 1
  AGILEX_GRIPPER_ENABLE = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class AgilexChassisModeCmd
    MAGIC = 1464992513
    attr_accessor :ctrl_mode_code, :park_brake_flag, :can_bus_idx, :base_state_req, :watchdog_ms
    def initialize(ctrl_mode_code = 1, park_brake_flag = 0, can_bus_idx = 0, base_state_req = 1, watchdog_ms = 100)
      @ctrl_mode_code = ctrl_mode_code; @park_brake_flag = park_brake_flag; @can_bus_idx = can_bus_idx; @base_state_req = base_state_req; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @ctrl_mode_code.is_a?(Integer) && @ctrl_mode_code >= 0 && @ctrl_mode_code <= 3 && @park_brake_flag.is_a?(Integer) && @park_brake_flag >= 0 && @park_brake_flag <= 1 && @can_bus_idx.is_a?(Integer) && @can_bus_idx >= 0 && @can_bus_idx <= 3 && @base_state_req.is_a?(Integer) && @base_state_req >= 0 && @base_state_req <= 4 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 20 && @watchdog_ms <= 2000
    end
    def encode
      return nil unless validate?
      [1, 3, 82, 87, (@ctrl_mode_code & 0xff), ((@ctrl_mode_code >> 8) & 0xff), ((@ctrl_mode_code >> 16) & 0xff), ((@ctrl_mode_code >> 24) & 0xff), (@park_brake_flag & 0xff), ((@park_brake_flag >> 8) & 0xff), ((@park_brake_flag >> 16) & 0xff), ((@park_brake_flag >> 24) & 0xff), (@can_bus_idx & 0xff), ((@can_bus_idx >> 8) & 0xff), ((@can_bus_idx >> 16) & 0xff), ((@can_bus_idx >> 24) & 0xff), (@base_state_req & 0xff), ((@base_state_req >> 8) & 0xff), ((@base_state_req >> 16) & 0xff), ((@base_state_req >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AgilexTwistArmCmd
    MAGIC = 1464992514
    attr_accessor :drive_mode_code, :arm_joint_idx, :linear_x_mm_s, :angular_z_mrad_s, :joint_pos_mrad
    def initialize(drive_mode_code = 1, arm_joint_idx = 0, linear_x_mm_s = 600, angular_z_mrad_s = 300, joint_pos_mrad = 420)
      @drive_mode_code = drive_mode_code; @arm_joint_idx = arm_joint_idx; @linear_x_mm_s = linear_x_mm_s; @angular_z_mrad_s = angular_z_mrad_s; @joint_pos_mrad = joint_pos_mrad
    end
    def self.sample; new; end
    def validate?
      @drive_mode_code.is_a?(Integer) && @drive_mode_code >= 0 && @drive_mode_code <= 3 && @arm_joint_idx.is_a?(Integer) && @arm_joint_idx >= 0 && @arm_joint_idx <= 5 && @linear_x_mm_s.is_a?(Integer) && @linear_x_mm_s >= -3000 && @linear_x_mm_s <= 3000 && @angular_z_mrad_s.is_a?(Integer) && @angular_z_mrad_s >= -2500 && @angular_z_mrad_s <= 2500 && @joint_pos_mrad.is_a?(Integer) && @joint_pos_mrad >= -3142 && @joint_pos_mrad <= 3142
    end
    def encode
      return nil unless validate?
      [2, 3, 82, 87, (@drive_mode_code & 0xff), ((@drive_mode_code >> 8) & 0xff), ((@drive_mode_code >> 16) & 0xff), ((@drive_mode_code >> 24) & 0xff), (@arm_joint_idx & 0xff), ((@arm_joint_idx >> 8) & 0xff), ((@arm_joint_idx >> 16) & 0xff), ((@arm_joint_idx >> 24) & 0xff), (@linear_x_mm_s & 0xff), ((@linear_x_mm_s >> 8) & 0xff), ((@linear_x_mm_s >> 16) & 0xff), ((@linear_x_mm_s >> 24) & 0xff), (@angular_z_mrad_s & 0xff), ((@angular_z_mrad_s >> 8) & 0xff), ((@angular_z_mrad_s >> 16) & 0xff), ((@angular_z_mrad_s >> 24) & 0xff), (@joint_pos_mrad & 0xff), ((@joint_pos_mrad >> 8) & 0xff), ((@joint_pos_mrad >> 16) & 0xff), ((@joint_pos_mrad >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AgilexPiperGripperCmd
    MAGIC = 1464992515
    attr_accessor :gripper_enable_flag, :stroke_um, :effort_mn, :light_mode_code, :light_pct
    def initialize(gripper_enable_flag = 1, stroke_um = 35000, effort_mn = 15000, light_mode_code = 1, light_pct = 80)
      @gripper_enable_flag = gripper_enable_flag; @stroke_um = stroke_um; @effort_mn = effort_mn; @light_mode_code = light_mode_code; @light_pct = light_pct
    end
    def self.sample; new; end
    def validate?
      @gripper_enable_flag.is_a?(Integer) && @gripper_enable_flag >= 0 && @gripper_enable_flag <= 1 && @stroke_um.is_a?(Integer) && @stroke_um >= 0 && @stroke_um <= 70000 && @effort_mn.is_a?(Integer) && @effort_mn >= 500 && @effort_mn <= 50000 && @light_mode_code.is_a?(Integer) && @light_mode_code >= 0 && @light_mode_code <= 3 && @light_pct.is_a?(Integer) && @light_pct >= 0 && @light_pct <= 100
    end
    def encode
      return nil unless validate?
      [3, 3, 82, 87, (@gripper_enable_flag & 0xff), ((@gripper_enable_flag >> 8) & 0xff), ((@gripper_enable_flag >> 16) & 0xff), ((@gripper_enable_flag >> 24) & 0xff), (@stroke_um & 0xff), ((@stroke_um >> 8) & 0xff), ((@stroke_um >> 16) & 0xff), ((@stroke_um >> 24) & 0xff), (@effort_mn & 0xff), ((@effort_mn >> 8) & 0xff), ((@effort_mn >> 16) & 0xff), ((@effort_mn >> 24) & 0xff), (@light_mode_code & 0xff), ((@light_mode_code >> 8) & 0xff), ((@light_mode_code >> 16) & 0xff), ((@light_mode_code >> 24) & 0xff), (@light_pct & 0xff), ((@light_pct >> 8) & 0xff), ((@light_pct >> 16) & 0xff), ((@light_pct >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AgilexPlatformTelemetry
    MAGIC = 1464992516
    attr_accessor :ctrl_mode_code, :bms_voltage_mv, :bms_current_ma, :meas_vel_mm_s, :fault_code_word
    def initialize(ctrl_mode_code = 1, bms_voltage_mv = 26400, bms_current_ma = 3200, meas_vel_mm_s = 595, fault_code_word = 0)
      @ctrl_mode_code = ctrl_mode_code; @bms_voltage_mv = bms_voltage_mv; @bms_current_ma = bms_current_ma; @meas_vel_mm_s = meas_vel_mm_s; @fault_code_word = fault_code_word
    end
    def self.sample; new; end
    def validate?
      @ctrl_mode_code.is_a?(Integer) && @ctrl_mode_code >= 0 && @ctrl_mode_code <= 3 && @bms_voltage_mv.is_a?(Integer) && @bms_voltage_mv >= 20000 && @bms_voltage_mv <= 30500 && @bms_current_ma.is_a?(Integer) && @bms_current_ma >= -50000 && @bms_current_ma <= 50000 && @meas_vel_mm_s.is_a?(Integer) && @meas_vel_mm_s >= -3000 && @meas_vel_mm_s <= 3000 && @fault_code_word.is_a?(Integer) && @fault_code_word >= 0 && @fault_code_word <= 65535
    end
    def encode
      return nil unless validate?
      [4, 3, 82, 87, (@ctrl_mode_code & 0xff), ((@ctrl_mode_code >> 8) & 0xff), ((@ctrl_mode_code >> 16) & 0xff), ((@ctrl_mode_code >> 24) & 0xff), (@bms_voltage_mv & 0xff), ((@bms_voltage_mv >> 8) & 0xff), ((@bms_voltage_mv >> 16) & 0xff), ((@bms_voltage_mv >> 24) & 0xff), (@bms_current_ma & 0xff), ((@bms_current_ma >> 8) & 0xff), ((@bms_current_ma >> 16) & 0xff), ((@bms_current_ma >> 24) & 0xff), (@meas_vel_mm_s & 0xff), ((@meas_vel_mm_s >> 8) & 0xff), ((@meas_vel_mm_s >> 16) & 0xff), ((@meas_vel_mm_s >> 24) & 0xff), (@fault_code_word & 0xff), ((@fault_code_word >> 8) & 0xff), ((@fault_code_word >> 16) & 0xff), ((@fault_code_word >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class AgilexChassisModeClient
    def initialize(client); @client = client; @next_seq = 1; end
    def enable_can_control_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AgilexMobilityArmClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_motion_twist_or_joint(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AgilexPiperGripperClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_gripper_and_lights(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class AgilexPlatformTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_bms_and_motion(cmd)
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
    "ScoutBase::Connect" => true,
    "ScoutBase::EnableCommandedMode" => true,
    "ScoutBase::SetMotionCommand" => true,
    "ScoutBase::SetLightCommand" => true,
    "ScoutBase::GetRobotState" => true,
    "ScoutBase::GetActuatorState" => true,
    "ScoutBase::GetBmsStatus" => true,
    "ScoutBase::ResetErrorStatus" => true,
    "PiperInterface::EnableArm" => true,
    "PiperInterface::DisableArm" => true,
    "PiperInterface::JointCtrl" => true,
    "PiperInterface::EndPoseCtrl" => true,
    "PiperInterface::GripperCtrl" => true,
    "PiperInterface::EmergencyStop" => true,
    "PiperInterface::GetArmStatus" => true,
    "PiperInterface::GetJointFeedback" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "scout_msgs" => true,
    "piper_msgs" => true,
    "ugv_sdk" => true,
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
