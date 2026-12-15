require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.deep_robotics.v1".freeze
  DEFAULT_VERSION = 65792
  DEFAULT_PROFILE_ID = 247606524
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 21
  WIRE_TYPE_COUNT = 44
  OFFICIAL_RECORD_COUNT = 44
  OFFICIAL_CONSTANT_COUNT = 14
  ROUTE_COUNT = 435
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 197
  COMMAND_ROUTE_COUNT = 238
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "deep_robotics.version", "deep_robotics.profile", "deep_robotics.wire.decode", "deep_robotics.wire.encode",
    "deep_robotics.feedback.submit", "deep_robotics.feedback.take", "deep_robotics.command.submit", "deep_robotics.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_DR02_MONITOR_1_0_0" => 1560655757, "PROFILE_DR02_PRO_SIM_1_2_0" => 4030549708, "PROFILE_DR02_PRO_1_4_0" => 2278995488, "PROFILE_DR02_STD_SIM_1_2_0" => 4005795130,
    "PROFILE_DR02_STD_1_3_0" => 2332643467, "PROFILE_DRDDS_1_1_0" => 247606524, "PROFILE_LITE3_TRANSFER_0_0_0" => 3410881450, "PROFILE_LITE3_UDP_0_1_0" => 2832499959,
    "PROFILE_LITE3_1_3_0" => 3602970516, "PROFILE_M20_MONITOR_1_0_0" => 2963382702, "PROFILE_M20_PRO_1_4_1" => 2960084068, "PROFILE_M20_1_4_1" => 1139889934,
    "PROFILE_M20S_MONITOR_1_0_0" => 3213968151, "PROFILE_M20S_1_4_1" => 13283751, "PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0" => 749285645, "PROFILE_S10_MONITOR_1_0_0" => 3586260183,
    "PROFILE_S10_PIPER_1_0_0" => 1476170863, "PROFILE_S10_1_4_1" => 422194407, "PROFILE_X30_MONITOR_3_0_26" => 4011931858, "PROFILE_X30_ROS1_4_0_0" => 3741754872,
    "PROFILE_X30_UDP_2_2_90" => 83968907
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD" => 6503542, "WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE" => 88451506, "WIRE_TYPE_DRDDS_MSG_NAVSAT" => 320355540, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489,
    "WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE" => 455343043, "WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT" => 500446598, "WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE" => 898730677, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685,
    "WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY" => 1169682312, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121, "WIRE_TYPE_SENSOR_MSGS_MSG_IMU" => 1719955074, "WIRE_TYPE_DRDDS_MSG_IMUDATA" => 1833565664,
    "WIRE_TYPE_DRDDS_MSG_MOTIONINFO" => 2075917733, "WIRE_TYPE_DRDDS_MSG_GAITVALUE" => 2079150903, "WIRE_TYPE_DRDDS_MSG_STDMSGINT32" => 2207489839, "WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE" => 2261145161,
    "WIRE_TYPE_DRDDS_MSG_JOINTSCMD" => 2305776406, "WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE" => 2431855057, "WIRE_TYPE_DRDDS_MSG_JOINTS" => 2447685958, "WIRE_TYPE_DRDDS_MSG_STEERVALUE" => 2508219293,
    "WIRE_TYPE_DRDDS_MSG_JOINTDATACMD" => 2528055727, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_DRDDS_MSG_JOINTSDATA" => 2828764262, "WIRE_TYPE_DRDDS_MSG_STEER" => 2889427812,
    "WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32" => 2891988608, "WIRE_TYPE_DRDDS_MSG_BATTERYDATA" => 2960186268, "WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE" => 2985065866, "WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE" => 3040727479,
    "WIRE_TYPE_DRDDS_MSG_NAVSATVALUE" => 3047259309, "WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE" => 3090543092, "WIRE_TYPE_DRDDS_MSG_JOINTDATA" => 3199845825, "WIRE_TYPE_DRDDS_MSG_STDSTATUS" => 3224625190,
    "WIRE_TYPE_DRDDS_MSG_JOINTVALUE" => 3412194622, "WIRE_TYPE_DRDDS_MSG_NAVCMD" => 3535129880, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_DRDDS_MSG_FAULTEVENT" => 3551257139,
    "WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE" => 3644397911, "WIRE_TYPE_DRDDS_MSG_GAIT" => 3723199382, "WIRE_TYPE_DRDDS_MSG_METATYPE" => 3852858626, "WIRE_TYPE_DRDDS_MSG_MOTIONSTATE" => 3862930198,
    "WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST" => 3865500445, "WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE" => 3920556359, "WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE" => 4030343271, "WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST" => 4082438254
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT" => 6, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL" => 5, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG" => 0, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG" => 7,
    "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR" => 4, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO" => 1, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE" => 2, "CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN" => 3,
    "CONST_DRDDS_MSG_FAULTEVENT_TYPE_START" => 1, "CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP" => 2, "CONST_DRDDS_MSG_GAIT_GAIT_TROT" => 1, "CONST_DRDDS_MSG_GAIT_GAIT_PRONK" => 2,
    "CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND" => 1, "CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING" => 0
  }.freeze
  OFFICIAL_RECORDS = [
    "builtin_interfaces/msg/Time", "drdds/msg/BatteryData", "drdds/msg/BatteryDataValue", "drdds/msg/FaultEvent",
    "drdds/msg/FaultEventArray", "drdds/msg/Gait", "drdds/msg/GaitValue", "drdds/msg/ImuData",
    "drdds/msg/ImuDataValue", "drdds/msg/JointCmdValue", "drdds/msg/JointData", "drdds/msg/JointDataCmd",
    "drdds/msg/JointValue", "drdds/msg/Joints", "drdds/msg/JointsCmd", "drdds/msg/JointsData",
    "drdds/msg/JointsDataCmd", "drdds/msg/JointsDataCmdValue", "drdds/msg/JointsDataValue", "drdds/msg/LedStatusLight",
    "drdds/msg/LedStatusLightValue", "drdds/msg/MetaType", "drdds/msg/MotionInfo", "drdds/msg/MotionInfoValue",
    "drdds/msg/MotionState", "drdds/msg/MotionStateValue", "drdds/msg/NavCmd", "drdds/msg/NavCmdValue",
    "drdds/msg/NavSat", "drdds/msg/NavSatValue", "drdds/msg/StdMsgFloat32", "drdds/msg/StdMsgInt32",
    "drdds/msg/StdStatus", "drdds/msg/Steer", "drdds/msg/SteerValue", "drdds/srv/StdSrvInt32_Request",
    "drdds/srv/StdSrvInt32_Response", "drdds/srv/StdSrvString_Request", "drdds/srv/StdSrvString_Response", "geometry_msgs/msg/Quaternion",
    "geometry_msgs/msg/Vector3", "sensor_msgs/msg/Imu", "std_msgs/msg/Header", "std_msgs/msg/String"
  ].freeze
  ROUTES = [
    "/monitor/3145729/15728640", "/monitor/3145730/15728640", "/monitor/3145828/15728640", "/monitor/3145855/15728640",
    "/IMU_DATA_BASE", "/IMU_DATA_HEAD", "/monitor/3145730/4194305", "/DEVELOPER_MODE",
    "/site_bind/drdds/srv/StdSrvInt32", "/DEVELOPER_MODE", "/site_bind/drdds/srv/StdSrvInt32", "/monitor/3145729/1048578",
    "/monitor/3145729/2097154", "/monitor/3145729/3145730", "/monitor/3145730/4194306", "/monitor/3145828/5"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/monitor/3145729/15728640" => 'feedback',
    "/monitor/3145730/15728640" => 'feedback',
    "/monitor/3145828/15728640" => 'feedback',
    "/monitor/3145855/15728640" => 'feedback',
    "/IMU_DATA_BASE" => 'feedback',
    "/IMU_DATA_HEAD" => 'feedback',
    "/monitor/3145730/4194305" => 'command',
    "/DEVELOPER_MODE" => 'command',
    "/site_bind/drdds/srv/StdSrvInt32" => 'command',
    "/monitor/3145729/1048578" => 'command',
    "/monitor/3145729/2097154" => 'command',
    "/monitor/3145729/3145730" => 'command',
    "/monitor/3145730/4194306" => 'command',
    "/monitor/3145828/5" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 128, 62, 0, 0, 0, 0, 0, 0, 64, 191, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24, 65].freeze
  RECORD_FIELDS = [
    { name: :roll, num: 0, idx: 0, off: 4, w: 4, big: false, sample: [0, 0, 128, 62] },
    { name: :yaw, num: 2, idx: 0, off: 12, w: 4, big: false, sample: [0, 0, 64, 191] },
    { name: :omega_z, num: 5, idx: 0, off: 24, w: 4, big: false, sample: [0, 0, 192, 63] },
    { name: :acc_z, num: 8, idx: 0, off: 36, w: 4, big: false, sample: [0, 0, 24, 65] },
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
    def version; @transport ? @transport.call("deep_robotics.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("deep_robotics.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("deep_robotics.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("deep_robotics.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("deep_robotics.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("deep_robotics.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("deep_robotics.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("deep_robotics.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 12
  DOMAIN_CONTROL_HZ = 1000
  DR_MODE_PASSIVE = 0
  DR_MODE_STAND_UP = 1
  DR_MODE_TROT = 2
  DR_MODE_JOINT_RT = 4
  DR_GAIT_NORMAL = 0
  DR_GAIT_STAIRS = 1
  DR_PAYLOAD_POWER_ON = 1
  DR_IMU_NOMINAL = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class DeepRoboticsGaitModeCmd
    MAGIC = 1464993537
    attr_accessor :robot_mode_code, :gait_type_code, :body_height_mm, :stand_enable_bit, :watchdog_ms
    def initialize(robot_mode_code = 2, gait_type_code = 1, body_height_mm = 320, stand_enable_bit = 1, watchdog_ms = 100)
      @robot_mode_code = robot_mode_code; @gait_type_code = gait_type_code; @body_height_mm = body_height_mm; @stand_enable_bit = stand_enable_bit; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @robot_mode_code.is_a?(Integer) && @robot_mode_code >= 0 && @robot_mode_code <= 6 && @gait_type_code.is_a?(Integer) && @gait_type_code >= 0 && @gait_type_code <= 4 && @body_height_mm.is_a?(Integer) && @body_height_mm >= 180 && @body_height_mm <= 480 && @stand_enable_bit.is_a?(Integer) && @stand_enable_bit >= 0 && @stand_enable_bit <= 1 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 10 && @watchdog_ms <= 2000
    end
    def encode
      return nil unless validate?
      [1, 7, 82, 87, (@robot_mode_code & 0xff), ((@robot_mode_code >> 8) & 0xff), ((@robot_mode_code >> 16) & 0xff), ((@robot_mode_code >> 24) & 0xff), (@gait_type_code & 0xff), ((@gait_type_code >> 8) & 0xff), ((@gait_type_code >> 16) & 0xff), ((@gait_type_code >> 24) & 0xff), (@body_height_mm & 0xff), ((@body_height_mm >> 8) & 0xff), ((@body_height_mm >> 16) & 0xff), ((@body_height_mm >> 24) & 0xff), (@stand_enable_bit & 0xff), ((@stand_enable_bit >> 8) & 0xff), ((@stand_enable_bit >> 16) & 0xff), ((@stand_enable_bit >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DeepRoboticsJointTorqueCmd
    MAGIC = 1464993538
    attr_accessor :leg_index, :joint_index, :pos_q_mrad, :vel_dq_mrad_s, :torque_ff_mnm
    def initialize(leg_index = 0, joint_index = 2, pos_q_mrad = -780, vel_dq_mrad_s = 1500, torque_ff_mnm = 12000)
      @leg_index = leg_index; @joint_index = joint_index; @pos_q_mrad = pos_q_mrad; @vel_dq_mrad_s = vel_dq_mrad_s; @torque_ff_mnm = torque_ff_mnm
    end
    def self.sample; new; end
    def validate?
      @leg_index.is_a?(Integer) && @leg_index >= 0 && @leg_index <= 3 && @joint_index.is_a?(Integer) && @joint_index >= 0 && @joint_index <= 11 && @pos_q_mrad.is_a?(Integer) && @pos_q_mrad >= -3142 && @pos_q_mrad <= 3142 && @vel_dq_mrad_s.is_a?(Integer) && @vel_dq_mrad_s >= -12000 && @vel_dq_mrad_s <= 12000 && @torque_ff_mnm.is_a?(Integer) && @torque_ff_mnm >= -80000 && @torque_ff_mnm <= 80000
    end
    def encode
      return nil unless validate?
      [2, 7, 82, 87, (@leg_index & 0xff), ((@leg_index >> 8) & 0xff), ((@leg_index >> 16) & 0xff), ((@leg_index >> 24) & 0xff), (@joint_index & 0xff), ((@joint_index >> 8) & 0xff), ((@joint_index >> 16) & 0xff), ((@joint_index >> 24) & 0xff), (@pos_q_mrad & 0xff), ((@pos_q_mrad >> 8) & 0xff), ((@pos_q_mrad >> 16) & 0xff), ((@pos_q_mrad >> 24) & 0xff), (@vel_dq_mrad_s & 0xff), ((@vel_dq_mrad_s >> 8) & 0xff), ((@vel_dq_mrad_s >> 16) & 0xff), ((@vel_dq_mrad_s >> 24) & 0xff), (@torque_ff_mnm & 0xff), ((@torque_ff_mnm >> 8) & 0xff), ((@torque_ff_mnm >> 16) & 0xff), ((@torque_ff_mnm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DeepRoboticsPayloadIoCmd
    MAGIC = 1464993539
    attr_accessor :payload_rail_bit, :lidar_power_bit, :headlight_pct, :gait_step_height_mm, :aux_port_idx
    def initialize(payload_rail_bit = 1, lidar_power_bit = 1, headlight_pct = 75, gait_step_height_mm = 90, aux_port_idx = 1)
      @payload_rail_bit = payload_rail_bit; @lidar_power_bit = lidar_power_bit; @headlight_pct = headlight_pct; @gait_step_height_mm = gait_step_height_mm; @aux_port_idx = aux_port_idx
    end
    def self.sample; new; end
    def validate?
      @payload_rail_bit.is_a?(Integer) && @payload_rail_bit >= 0 && @payload_rail_bit <= 1 && @lidar_power_bit.is_a?(Integer) && @lidar_power_bit >= 0 && @lidar_power_bit <= 1 && @headlight_pct.is_a?(Integer) && @headlight_pct >= 0 && @headlight_pct <= 100 && @gait_step_height_mm.is_a?(Integer) && @gait_step_height_mm >= 20 && @gait_step_height_mm <= 180 && @aux_port_idx.is_a?(Integer) && @aux_port_idx >= 0 && @aux_port_idx <= 7
    end
    def encode
      return nil unless validate?
      [3, 7, 82, 87, (@payload_rail_bit & 0xff), ((@payload_rail_bit >> 8) & 0xff), ((@payload_rail_bit >> 16) & 0xff), ((@payload_rail_bit >> 24) & 0xff), (@lidar_power_bit & 0xff), ((@lidar_power_bit >> 8) & 0xff), ((@lidar_power_bit >> 16) & 0xff), ((@lidar_power_bit >> 24) & 0xff), (@headlight_pct & 0xff), ((@headlight_pct >> 8) & 0xff), ((@headlight_pct >> 16) & 0xff), ((@headlight_pct >> 24) & 0xff), (@gait_step_height_mm & 0xff), ((@gait_step_height_mm >> 8) & 0xff), ((@gait_step_height_mm >> 16) & 0xff), ((@gait_step_height_mm >> 24) & 0xff), (@aux_port_idx & 0xff), ((@aux_port_idx >> 8) & 0xff), ((@aux_port_idx >> 16) & 0xff), ((@aux_port_idx >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DeepRoboticsStateTelemetry
    MAGIC = 1464993540
    attr_accessor :robot_mode_code, :imu_roll_mrad, :foot_contact_mask, :batt_voltage_mv, :joint_temp_mc
    def initialize(robot_mode_code = 2, imu_roll_mrad = 8, foot_contact_mask = 10, batt_voltage_mv = 49500, joint_temp_mc = 43000)
      @robot_mode_code = robot_mode_code; @imu_roll_mrad = imu_roll_mrad; @foot_contact_mask = foot_contact_mask; @batt_voltage_mv = batt_voltage_mv; @joint_temp_mc = joint_temp_mc
    end
    def self.sample; new; end
    def validate?
      @robot_mode_code.is_a?(Integer) && @robot_mode_code >= 0 && @robot_mode_code <= 6 && @imu_roll_mrad.is_a?(Integer) && @imu_roll_mrad >= -1570 && @imu_roll_mrad <= 1570 && @foot_contact_mask.is_a?(Integer) && @foot_contact_mask >= 0 && @foot_contact_mask <= 15 && @batt_voltage_mv.is_a?(Integer) && @batt_voltage_mv >= 36000 && @batt_voltage_mv <= 58800 && @joint_temp_mc.is_a?(Integer) && @joint_temp_mc >= -10000 && @joint_temp_mc <= 95000
    end
    def encode
      return nil unless validate?
      [4, 7, 82, 87, (@robot_mode_code & 0xff), ((@robot_mode_code >> 8) & 0xff), ((@robot_mode_code >> 16) & 0xff), ((@robot_mode_code >> 24) & 0xff), (@imu_roll_mrad & 0xff), ((@imu_roll_mrad >> 8) & 0xff), ((@imu_roll_mrad >> 16) & 0xff), ((@imu_roll_mrad >> 24) & 0xff), (@foot_contact_mask & 0xff), ((@foot_contact_mask >> 8) & 0xff), ((@foot_contact_mask >> 16) & 0xff), ((@foot_contact_mask >> 24) & 0xff), (@batt_voltage_mv & 0xff), ((@batt_voltage_mv >> 8) & 0xff), ((@batt_voltage_mv >> 16) & 0xff), ((@batt_voltage_mv >> 24) & 0xff), (@joint_temp_mc & 0xff), ((@joint_temp_mc >> 8) & 0xff), ((@joint_temp_mc >> 16) & 0xff), ((@joint_temp_mc >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DeepRoboticsGaitModeClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_locomotion_gait(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DeepRoboticsJointTorqueClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_leg_joint_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DeepRoboticsPayloadIoClient
    def initialize(client); @client = client; @next_seq = 1; end
    def configure_payload_rails(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DeepRoboticsStateTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_imu_and_contact(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 19
  MUJOCO_NV = 18
  MUJOCO_NU = 12
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "Sender::SendCmd" => true,
    "Sender::RobotCtl" => true,
    "Sender::AllJointBackZero" => true,
    "Receiver::GetRobotData" => true,
    "Receiver::GetImuData" => true,
    "Receiver::GetJointData" => true,
    "ParseCommand::SetGait" => true,
    "ParseCommand::SendMove" => true,
    "ParseCommand::StandUp" => true,
    "ParseCommand::LieDown" => true,
    "ParseCommand::TriggerDamping" => true,
    "ParseCommand::SetPayloadPower" => true,
    "ParseCommand::YawTurn" => true,
    "ParseCommand::RollPitch" => true,
    "Receiver::GetBatteryData" => true,
    "Receiver::GetFaultEvents" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "drdds" => true,
    "dr_sdk" => true,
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
