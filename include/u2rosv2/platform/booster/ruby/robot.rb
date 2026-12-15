require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.booster.v1".freeze
  DEFAULT_VERSION = 0
  DEFAULT_PROFILE_ID = 1381128135
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 3
  WIRE_TYPE_COUNT = 44
  OFFICIAL_RECORD_COUNT = 44
  OFFICIAL_CONSTANT_COUNT = 22
  ROUTE_COUNT = 256
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 77
  COMMAND_ROUTE_COUNT = 179
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "booster.version", "booster.profile", "booster.wire.decode", "booster.wire.encode",
    "booster.feedback.submit", "booster.feedback.take", "booster.command.submit", "booster.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_DDS_0_1_0" => 2156572553, "PROFILE_ROBOCUP_0_0_0" => 3719475107, "PROFILE_ROS2_0_0_0" => 1381128135
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER" => 133884411, "WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" => 232456162, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG" => 921379441,
    "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE" => 1212298560, "WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO" => 1264000006, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND" => 1328383740,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2" => 1505041768, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG" => 1539807115, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE" => 1566055396,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD" => 1574650312, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE" => 1590628540, "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074,
    "WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD" => 1741710169, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG" => 1759816953, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID" => 1794595277, "WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE" => 1872740098,
    "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS" => 1896550415, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE" => 1912194301, "WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY" => 1939916691, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS" => 2035415419,
    "WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST" => 2356305858, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST" => 2423911084, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE" => 2430634955, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG" => 2625770875,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST" => 2949663358,
    "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG" => 3202059037, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE" => 3345205692, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM" => 3398891788, "WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD" => 3512663715,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE" => 3617021779, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE" => 3714408117,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE" => 3785134926, "WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE" => 3951959874, "WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG" => 4207518768
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START" => 1,
    "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP" => 1, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK" => 0, "CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK" => 0,
    "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN" => 2, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING" => 1, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP" => 3, "CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY" => 0,
    "CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL" => 0, "CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32" => 7, "CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64" => 8,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16" => 3, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32" => 5, "CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8" => 1, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16" => 4,
    "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32" => 6, "CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8" => 2
  }.freeze
  OFFICIAL_RECORDS = [
    "booster_interface/msg/BoosterApiReqMsg", "booster_interface/msg/BoosterApiRespMsg", "booster_interface/msg/ButtonEventMsg", "booster_interface/msg/FallDownState",
    "booster_interface/msg/HandActionStatus", "booster_interface/msg/HandCommand", "booster_interface/msg/HandDdsMsg", "booster_interface/msg/HandParam",
    "booster_interface/msg/ImuState", "booster_interface/msg/LowCmd", "booster_interface/msg/LowState", "booster_interface/msg/MotorCmd",
    "booster_interface/msg/MotorState", "booster_interface/msg/Odometer", "booster_interface/msg/ProneBodyControlStatus", "booster_interface/msg/RawBytesMsg",
    "booster_interface/msg/RemoteControllerState", "booster_interface/msg/RobotReplayTrajID", "booster_interface/msg/RobotStatesMsg", "booster_interface/msg/Subtitle",
    "booster_interface/srv/AgentService_Request", "booster_interface/srv/AgentService_Response", "booster_interface/srv/RpcService_Request", "booster_interface/srv/RpcService_Response",
    "builtin_interfaces/msg/Time", "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseWithCovariance",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
    "geometry_msgs/msg/TwistWithCovariance", "geometry_msgs/msg/Vector3", "nav_msgs/msg/Odometry", "sensor_msgs/msg/CameraInfo",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/Imu", "sensor_msgs/msg/JointState", "sensor_msgs/msg/PointCloud2",
    "sensor_msgs/msg/PointField", "sensor_msgs/msg/RegionOfInterest", "std_msgs/msg/Header", "tf2_msgs/msg/TFMessage"
  ].freeze
  ROUTES = [
    "/ai_subtitle", "/battery_state", "/booster/audio/bluetooth_events", "/booster/audio/errors",
    "/booster/audio/events", "/booster/audio/progress", "/CameraApiTopic", "/HandEyeCalibApiTopic",
    "/HandEyeCalibApiTopic", "/HandEyeCalibApiTopic", "/LightControlApiTopic", "/HandEyeCalibApiTopic",
    "/HandEyeCalibApiTopic", "/booster_rpc_service", "/booster_rpc_service", "/booster_rpc_service"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/ai_subtitle" => 'feedback',
    "/battery_state" => 'feedback',
    "/booster/audio/bluetooth_events" => 'feedback',
    "/booster/audio/errors" => 'feedback',
    "/booster/audio/events" => 'feedback',
    "/booster/audio/progress" => 'feedback',
    "/CameraApiTopic" => 'command',
    "/HandEyeCalibApiTopic" => 'command',
    "/LightControlApiTopic" => 'command',
    "/booster_rpc_service" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 28, 65, 0, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :rpy, num: 0, idx: 1, off: 8, w: 4, big: false, sample: [0, 0, 128, 62] },
    { name: :gyro, num: 1, idx: 1, off: 20, w: 4, big: false, sample: [0, 0, 192, 191] },
    { name: :acc, num: 2, idx: 1, off: 32, w: 4, big: false, sample: [0, 0, 28, 65] },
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
    def version; @transport ? @transport.call("booster.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("booster.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("booster.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("booster.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("booster.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("booster.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("booster.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("booster.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 23
  DOMAIN_CONTROL_HZ = 500
  BOOSTER_MODE_DAMPING = 0
  BOOSTER_MODE_PREPARE = 1
  BOOSTER_MODE_WALKING = 2
  BOOSTER_MODE_CUSTOM = 3
  BOOSTER_HAND_LEFT = 0
  BOOSTER_HAND_RIGHT = 1
  BOOSTER_LED_READY = 2
  BOOSTER_SUBTITLE_EN = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class BoosterLocoModeCmd
    MAGIC = 1464992769
    attr_accessor :loco_mode_code, :prepare_height_mm, :gait_enable_bit, :recover_trigger_bit, :api_token_id
    def initialize(loco_mode_code = 2, prepare_height_mm = 680, gait_enable_bit = 1, recover_trigger_bit = 0, api_token_id = 2001)
      @loco_mode_code = loco_mode_code; @prepare_height_mm = prepare_height_mm; @gait_enable_bit = gait_enable_bit; @recover_trigger_bit = recover_trigger_bit; @api_token_id = api_token_id
    end
    def self.sample; new; end
    def validate?
      @loco_mode_code.is_a?(Integer) && @loco_mode_code >= 0 && @loco_mode_code <= 5 && @prepare_height_mm.is_a?(Integer) && @prepare_height_mm >= 200 && @prepare_height_mm <= 900 && @gait_enable_bit.is_a?(Integer) && @gait_enable_bit >= 0 && @gait_enable_bit <= 1 && @recover_trigger_bit.is_a?(Integer) && @recover_trigger_bit >= 0 && @recover_trigger_bit <= 1 && @api_token_id.is_a?(Integer) && @api_token_id >= 1000 && @api_token_id <= 9999
    end
    def encode
      return nil unless validate?
      [1, 4, 82, 87, (@loco_mode_code & 0xff), ((@loco_mode_code >> 8) & 0xff), ((@loco_mode_code >> 16) & 0xff), ((@loco_mode_code >> 24) & 0xff), (@prepare_height_mm & 0xff), ((@prepare_height_mm >> 8) & 0xff), ((@prepare_height_mm >> 16) & 0xff), ((@prepare_height_mm >> 24) & 0xff), (@gait_enable_bit & 0xff), ((@gait_enable_bit >> 8) & 0xff), ((@gait_enable_bit >> 16) & 0xff), ((@gait_enable_bit >> 24) & 0xff), (@recover_trigger_bit & 0xff), ((@recover_trigger_bit >> 8) & 0xff), ((@recover_trigger_bit >> 16) & 0xff), ((@recover_trigger_bit >> 24) & 0xff), (@api_token_id & 0xff), ((@api_token_id >> 8) & 0xff), ((@api_token_id >> 16) & 0xff), ((@api_token_id >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class BoosterLowMotorCmd
    MAGIC = 1464992770
    attr_accessor :motor_slot_idx, :pos_q_mrad, :vel_dq_mrad_s, :kp_gain_milli, :kd_gain_milli
    def initialize(motor_slot_idx = 4, pos_q_mrad = 350, vel_dq_mrad_s = 900, kp_gain_milli = 45000, kd_gain_milli = 2500)
      @motor_slot_idx = motor_slot_idx; @pos_q_mrad = pos_q_mrad; @vel_dq_mrad_s = vel_dq_mrad_s; @kp_gain_milli = kp_gain_milli; @kd_gain_milli = kd_gain_milli
    end
    def self.sample; new; end
    def validate?
      @motor_slot_idx.is_a?(Integer) && @motor_slot_idx >= 0 && @motor_slot_idx <= 22 && @pos_q_mrad.is_a?(Integer) && @pos_q_mrad >= -3142 && @pos_q_mrad <= 3142 && @vel_dq_mrad_s.is_a?(Integer) && @vel_dq_mrad_s >= -8000 && @vel_dq_mrad_s <= 8000 && @kp_gain_milli.is_a?(Integer) && @kp_gain_milli >= 0 && @kp_gain_milli <= 500000 && @kd_gain_milli.is_a?(Integer) && @kd_gain_milli >= 0 && @kd_gain_milli <= 50000
    end
    def encode
      return nil unless validate?
      [2, 4, 82, 87, (@motor_slot_idx & 0xff), ((@motor_slot_idx >> 8) & 0xff), ((@motor_slot_idx >> 16) & 0xff), ((@motor_slot_idx >> 24) & 0xff), (@pos_q_mrad & 0xff), ((@pos_q_mrad >> 8) & 0xff), ((@pos_q_mrad >> 16) & 0xff), ((@pos_q_mrad >> 24) & 0xff), (@vel_dq_mrad_s & 0xff), ((@vel_dq_mrad_s >> 8) & 0xff), ((@vel_dq_mrad_s >> 16) & 0xff), ((@vel_dq_mrad_s >> 24) & 0xff), (@kp_gain_milli & 0xff), ((@kp_gain_milli >> 8) & 0xff), ((@kp_gain_milli >> 16) & 0xff), ((@kp_gain_milli >> 24) & 0xff), (@kd_gain_milli & 0xff), ((@kd_gain_milli >> 8) & 0xff), ((@kd_gain_milli >> 16) & 0xff), ((@kd_gain_milli >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class BoosterHeadHandAuxCmd
    MAGIC = 1464992771
    attr_accessor :hand_side_code, :head_pitch_mrad, :head_yaw_mrad, :hand_close_permille, :led_pattern_code
    def initialize(hand_side_code = 0, head_pitch_mrad = 150, head_yaw_mrad = -100, hand_close_permille = 500, led_pattern_code = 2)
      @hand_side_code = hand_side_code; @head_pitch_mrad = head_pitch_mrad; @head_yaw_mrad = head_yaw_mrad; @hand_close_permille = hand_close_permille; @led_pattern_code = led_pattern_code
    end
    def self.sample; new; end
    def validate?
      @hand_side_code.is_a?(Integer) && @hand_side_code >= 0 && @hand_side_code <= 1 && @head_pitch_mrad.is_a?(Integer) && @head_pitch_mrad >= -600 && @head_pitch_mrad <= 600 && @head_yaw_mrad.is_a?(Integer) && @head_yaw_mrad >= -1200 && @head_yaw_mrad <= 1200 && @hand_close_permille.is_a?(Integer) && @hand_close_permille >= 0 && @hand_close_permille <= 1000 && @led_pattern_code.is_a?(Integer) && @led_pattern_code >= 0 && @led_pattern_code <= 7
    end
    def encode
      return nil unless validate?
      [3, 4, 82, 87, (@hand_side_code & 0xff), ((@hand_side_code >> 8) & 0xff), ((@hand_side_code >> 16) & 0xff), ((@hand_side_code >> 24) & 0xff), (@head_pitch_mrad & 0xff), ((@head_pitch_mrad >> 8) & 0xff), ((@head_pitch_mrad >> 16) & 0xff), ((@head_pitch_mrad >> 24) & 0xff), (@head_yaw_mrad & 0xff), ((@head_yaw_mrad >> 8) & 0xff), ((@head_yaw_mrad >> 16) & 0xff), ((@head_yaw_mrad >> 24) & 0xff), (@hand_close_permille & 0xff), ((@hand_close_permille >> 8) & 0xff), ((@hand_close_permille >> 16) & 0xff), ((@hand_close_permille >> 24) & 0xff), (@led_pattern_code & 0xff), ((@led_pattern_code >> 8) & 0xff), ((@led_pattern_code >> 16) & 0xff), ((@led_pattern_code >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class BoosterDiagTelemetry
    MAGIC = 1464992772
    attr_accessor :loco_mode_code, :imu_pitch_mrad, :body_vx_mm_s, :batt_soc_pct, :temp_max_mc
    def initialize(loco_mode_code = 2, imu_pitch_mrad = 12, body_vx_mm_s = 800, batt_soc_pct = 89, temp_max_mc = 41200)
      @loco_mode_code = loco_mode_code; @imu_pitch_mrad = imu_pitch_mrad; @body_vx_mm_s = body_vx_mm_s; @batt_soc_pct = batt_soc_pct; @temp_max_mc = temp_max_mc
    end
    def self.sample; new; end
    def validate?
      @loco_mode_code.is_a?(Integer) && @loco_mode_code >= 0 && @loco_mode_code <= 5 && @imu_pitch_mrad.is_a?(Integer) && @imu_pitch_mrad >= -1570 && @imu_pitch_mrad <= 1570 && @body_vx_mm_s.is_a?(Integer) && @body_vx_mm_s >= -2000 && @body_vx_mm_s <= 2500 && @batt_soc_pct.is_a?(Integer) && @batt_soc_pct >= 0 && @batt_soc_pct <= 100 && @temp_max_mc.is_a?(Integer) && @temp_max_mc >= -10000 && @temp_max_mc <= 95000
    end
    def encode
      return nil unless validate?
      [4, 4, 82, 87, (@loco_mode_code & 0xff), ((@loco_mode_code >> 8) & 0xff), ((@loco_mode_code >> 16) & 0xff), ((@loco_mode_code >> 24) & 0xff), (@imu_pitch_mrad & 0xff), ((@imu_pitch_mrad >> 8) & 0xff), ((@imu_pitch_mrad >> 16) & 0xff), ((@imu_pitch_mrad >> 24) & 0xff), (@body_vx_mm_s & 0xff), ((@body_vx_mm_s >> 8) & 0xff), ((@body_vx_mm_s >> 16) & 0xff), ((@body_vx_mm_s >> 24) & 0xff), (@batt_soc_pct & 0xff), ((@batt_soc_pct >> 8) & 0xff), ((@batt_soc_pct >> 16) & 0xff), ((@batt_soc_pct >> 24) & 0xff), (@temp_max_mc & 0xff), ((@temp_max_mc >> 8) & 0xff), ((@temp_max_mc >> 16) & 0xff), ((@temp_max_mc >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class BoosterLocoModeClient
    def initialize(client); @client = client; @next_seq = 1; end
    def change_locomotion_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class BoosterLowMotorClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_low_level_motor_cmd(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class BoosterHeadHandAuxClient
    def initialize(client); @client = client; @next_seq = 1; end
    def rotate_head_and_control_hand(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class BoosterDiagTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_imu_and_motor_diag(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 30
  MUJOCO_NV = 29
  MUJOCO_NU = 23
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "B1LocoClient::Init" => true,
    "B1LocoClient::ChangeMode" => true,
    "B1LocoClient::Move" => true,
    "B1LocoClient::RotateHead" => true,
    "B1LocoClient::GetMode" => true,
    "B1LocoClient::ControlDexterousHand" => true,
    "B1LocoClient::WaveHand" => true,
    "B1LocoClient::Handshake" => true,
    "B1LocoClient::SwitchHandEndEffectorControlMode" => true,
    "B1LocoClient::SendApiRequest" => true,
    "B1LowClient::Init" => true,
    "B1LowClient::PublishLowCmd" => true,
    "B1LowClient::SubscribeLowState" => true,
    "B1LowClient::SubscribeImu" => true,
    "B1LowClient::SubscribeOdometer" => true,
    "B1AudioClient::SubscribeSubtitle" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "booster_interface" => true,
    "booster_robotics_sdk" => true,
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
