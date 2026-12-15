require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.ubtech.v1".freeze
  DEFAULT_VERSION = 65536
  DEFAULT_PROFILE_ID = 4288009472
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 1
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 18
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 3
  ROUTE_SAMPLE_COUNT = 3
  FEEDBACK_ROUTE_COUNT = 1
  COMMAND_ROUTE_COUNT = 2
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "ubtech.version", "ubtech.profile", "ubtech.wire.decode", "ubtech.wire.encode",
    "ubtech.feedback.submit", "ubtech.feedback.take", "ubtech.command.submit", "ubtech.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_TK_SDK_1_0_0" => 4288009472
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND" => 0, "CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK" => 1, "CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH" => 2, "CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT" => 0,
    "CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT" => 1, "CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION" => 1, "CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON" => 1, "CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED" => 1,
    "CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP" => 3, "CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY" => 2, "CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE" => 3, "CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF" => 0,
    "CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE" => 0
  }.freeze
  OFFICIAL_RECORDS = [
    "grab_demo_msgs/GraspCandidate", "grab_demo_msgs/msg/GraspCandidate", "walker_msgs/msg/JointState", "walker_msgs/msg/JointCommand",
    "walker_msgs/msg/WalkCommand", "walker_msgs/msg/HandStatus", "walker_msgs/msg/PowerState", "walker_msgs/srv/TaskCall_Request",
    "walker_msgs/srv/TaskCall_Response", "walker_msgs/srv/GetGaitState_Request", "walker_msgs/srv/GetGaitState_Response", "walker_msgs/msg/BimanualPose",
    "walker_msgs/msg/ImuFeedback", "walker_msgs/srv/SetControlMode_Request", "walker_msgs/srv/SetControlMode_Response", "walker_msgs/msg/WalkStatus",
    "walker_msgs/msg/DualArmTrajectory", "walker_msgs/msg/GripperStatus"
  ].freeze
  ROUTES = [
    "/ubtech/read", "/ubtech/call", "/ubtech/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/ubtech/read" => 'feedback',
    "/ubtech/call" => 'command',
    "/ubtech/publish" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 192, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 64, 63, 6, 0, 0, 0, 102, 114, 97, 109, 101, 0].freeze
  RECORD_FIELDS = [
    { name: :confidence, num: 14, idx: 0, off: 112, w: 4, big: false, sample: [0, 0, 64, 63] },
    { name: :pose_pose_position_z, num: 8, idx: 0, off: 60, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 192, 63] },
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
    def version; @transport ? @transport.call("ubtech.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("ubtech.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("ubtech.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("ubtech.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("ubtech.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("ubtech.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("ubtech.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("ubtech.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 32
  DOMAIN_CONTROL_HZ = 500
  WALKER_GAIT_STAND = 0
  WALKER_GAIT_WALK = 1
  WALKER_GAIT_CROUCH = 2
  WALKER_LIMB_UPPER = 1
  WALKER_LIMB_LOWER = 2
  WALKER_HAND_LEFT = 0
  WALKER_HAND_RIGHT = 1
  WALKER_SERVO_ENABLED = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class WalkerGaitModeCmd
    MAGIC = 1464999681
    attr_accessor :gait_mode_code, :servo_power_bit, :walk_step_hz_x10, :step_length_mm, :watchdog_ms
    def initialize(gait_mode_code = 1, servo_power_bit = 1, walk_step_hz_x10 = 15, step_length_mm = 220, watchdog_ms = 100)
      @gait_mode_code = gait_mode_code; @servo_power_bit = servo_power_bit; @walk_step_hz_x10 = walk_step_hz_x10; @step_length_mm = step_length_mm; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @gait_mode_code.is_a?(Integer) && @gait_mode_code >= 0 && @gait_mode_code <= 5 && @servo_power_bit.is_a?(Integer) && @servo_power_bit >= 0 && @servo_power_bit <= 1 && @walk_step_hz_x10.is_a?(Integer) && @walk_step_hz_x10 >= 5 && @walk_step_hz_x10 <= 30 && @step_length_mm.is_a?(Integer) && @step_length_mm >= 0 && @step_length_mm <= 450 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 10 && @watchdog_ms <= 5000
    end
    def encode
      return nil unless validate?
      [1, 31, 82, 87, (@gait_mode_code & 0xff), ((@gait_mode_code >> 8) & 0xff), ((@gait_mode_code >> 16) & 0xff), ((@gait_mode_code >> 24) & 0xff), (@servo_power_bit & 0xff), ((@servo_power_bit >> 8) & 0xff), ((@servo_power_bit >> 16) & 0xff), ((@servo_power_bit >> 24) & 0xff), (@walk_step_hz_x10 & 0xff), ((@walk_step_hz_x10 >> 8) & 0xff), ((@walk_step_hz_x10 >> 16) & 0xff), ((@walk_step_hz_x10 >> 24) & 0xff), (@step_length_mm & 0xff), ((@step_length_mm >> 8) & 0xff), ((@step_length_mm >> 16) & 0xff), ((@step_length_mm >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class WalkerLimbJointCmd
    MAGIC = 1464999682
    attr_accessor :limb_group_code, :joint_index, :pos_q_mrad, :vel_dq_mrad_s, :stiffness_permille
    def initialize(limb_group_code = 1, joint_index = 6, pos_q_mrad = 480, vel_dq_mrad_s = 950, stiffness_permille = 750)
      @limb_group_code = limb_group_code; @joint_index = joint_index; @pos_q_mrad = pos_q_mrad; @vel_dq_mrad_s = vel_dq_mrad_s; @stiffness_permille = stiffness_permille
    end
    def self.sample; new; end
    def validate?
      @limb_group_code.is_a?(Integer) && @limb_group_code >= 1 && @limb_group_code <= 2 && @joint_index.is_a?(Integer) && @joint_index >= 0 && @joint_index <= 31 && @pos_q_mrad.is_a?(Integer) && @pos_q_mrad >= -3142 && @pos_q_mrad <= 3142 && @vel_dq_mrad_s.is_a?(Integer) && @vel_dq_mrad_s >= -6000 && @vel_dq_mrad_s <= 6000 && @stiffness_permille.is_a?(Integer) && @stiffness_permille >= 0 && @stiffness_permille <= 1000
    end
    def encode
      return nil unless validate?
      [2, 31, 82, 87, (@limb_group_code & 0xff), ((@limb_group_code >> 8) & 0xff), ((@limb_group_code >> 16) & 0xff), ((@limb_group_code >> 24) & 0xff), (@joint_index & 0xff), ((@joint_index >> 8) & 0xff), ((@joint_index >> 16) & 0xff), ((@joint_index >> 24) & 0xff), (@pos_q_mrad & 0xff), ((@pos_q_mrad >> 8) & 0xff), ((@pos_q_mrad >> 16) & 0xff), ((@pos_q_mrad >> 24) & 0xff), (@vel_dq_mrad_s & 0xff), ((@vel_dq_mrad_s >> 8) & 0xff), ((@vel_dq_mrad_s >> 16) & 0xff), ((@vel_dq_mrad_s >> 24) & 0xff), (@stiffness_permille & 0xff), ((@stiffness_permille >> 8) & 0xff), ((@stiffness_permille >> 16) & 0xff), ((@stiffness_permille >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class WalkerHandGraspCmd
    MAGIC = 1464999683
    attr_accessor :hand_side_code, :candidate_score_permille, :grasp_width_um, :grasp_force_mn, :object_class_id
    def initialize(hand_side_code = 1, candidate_score_permille = 880, grasp_width_um = 48000, grasp_force_mn = 12000, object_class_id = 12)
      @hand_side_code = hand_side_code; @candidate_score_permille = candidate_score_permille; @grasp_width_um = grasp_width_um; @grasp_force_mn = grasp_force_mn; @object_class_id = object_class_id
    end
    def self.sample; new; end
    def validate?
      @hand_side_code.is_a?(Integer) && @hand_side_code >= 0 && @hand_side_code <= 1 && @candidate_score_permille.is_a?(Integer) && @candidate_score_permille >= 0 && @candidate_score_permille <= 1000 && @grasp_width_um.is_a?(Integer) && @grasp_width_um >= 0 && @grasp_width_um <= 95000 && @grasp_force_mn.is_a?(Integer) && @grasp_force_mn >= 500 && @grasp_force_mn <= 30000 && @object_class_id.is_a?(Integer) && @object_class_id >= 0 && @object_class_id <= 10000
    end
    def encode
      return nil unless validate?
      [3, 31, 82, 87, (@hand_side_code & 0xff), ((@hand_side_code >> 8) & 0xff), ((@hand_side_code >> 16) & 0xff), ((@hand_side_code >> 24) & 0xff), (@candidate_score_permille & 0xff), ((@candidate_score_permille >> 8) & 0xff), ((@candidate_score_permille >> 16) & 0xff), ((@candidate_score_permille >> 24) & 0xff), (@grasp_width_um & 0xff), ((@grasp_width_um >> 8) & 0xff), ((@grasp_width_um >> 16) & 0xff), ((@grasp_width_um >> 24) & 0xff), (@grasp_force_mn & 0xff), ((@grasp_force_mn >> 8) & 0xff), ((@grasp_force_mn >> 16) & 0xff), ((@grasp_force_mn >> 24) & 0xff), (@object_class_id & 0xff), ((@object_class_id >> 8) & 0xff), ((@object_class_id >> 16) & 0xff), ((@object_class_id >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class WalkerHumanoidTelemetry
    MAGIC = 1464999684
    attr_accessor :gait_mode_code, :batt_soc_pct, :joint_q_mrad, :servo_temp_mc, :grasp_contact_bit
    def initialize(gait_mode_code = 1, batt_soc_pct = 84, joint_q_mrad = 479, servo_temp_mc = 39500, grasp_contact_bit = 1)
      @gait_mode_code = gait_mode_code; @batt_soc_pct = batt_soc_pct; @joint_q_mrad = joint_q_mrad; @servo_temp_mc = servo_temp_mc; @grasp_contact_bit = grasp_contact_bit
    end
    def self.sample; new; end
    def validate?
      @gait_mode_code.is_a?(Integer) && @gait_mode_code >= 0 && @gait_mode_code <= 5 && @batt_soc_pct.is_a?(Integer) && @batt_soc_pct >= 0 && @batt_soc_pct <= 100 && @joint_q_mrad.is_a?(Integer) && @joint_q_mrad >= -3142 && @joint_q_mrad <= 3142 && @servo_temp_mc.is_a?(Integer) && @servo_temp_mc >= 0 && @servo_temp_mc <= 90000 && @grasp_contact_bit.is_a?(Integer) && @grasp_contact_bit >= 0 && @grasp_contact_bit <= 1
    end
    def encode
      return nil unless validate?
      [4, 31, 82, 87, (@gait_mode_code & 0xff), ((@gait_mode_code >> 8) & 0xff), ((@gait_mode_code >> 16) & 0xff), ((@gait_mode_code >> 24) & 0xff), (@batt_soc_pct & 0xff), ((@batt_soc_pct >> 8) & 0xff), ((@batt_soc_pct >> 16) & 0xff), ((@batt_soc_pct >> 24) & 0xff), (@joint_q_mrad & 0xff), ((@joint_q_mrad >> 8) & 0xff), ((@joint_q_mrad >> 16) & 0xff), ((@joint_q_mrad >> 24) & 0xff), (@servo_temp_mc & 0xff), ((@servo_temp_mc >> 8) & 0xff), ((@servo_temp_mc >> 16) & 0xff), ((@servo_temp_mc >> 24) & 0xff), (@grasp_contact_bit & 0xff), ((@grasp_contact_bit >> 8) & 0xff), ((@grasp_contact_bit >> 16) & 0xff), ((@grasp_contact_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class WalkerGaitLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def switch_walker_gait_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class WalkerLimbMotionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_limb_joint_target(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class WalkerHandGraspClient
    def initialize(client); @client = client; @next_seq = 1; end
    def execute_grasp_candidate(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class WalkerHumanoidTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_walker_telemetry(cmd)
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
    "WalkerSdk::Connect" => true,
    "WalkerSdk::EnableServos" => true,
    "WalkerSdk::SwitchGaitMode" => true,
    "WalkerSdk::SendWalkVelocity" => true,
    "WalkerSdk::SendUpperLimbCmd" => true,
    "WalkerSdk::SendLowerLimbCmd" => true,
    "WalkerSdk::ExecuteGraspCandidate" => true,
    "WalkerSdk::OpenHand" => true,
    "WalkerSdk::CloseHand" => true,
    "WalkerSdk::GetJointState" => true,
    "WalkerSdk::GetImuFeedback" => true,
    "WalkerSdk::GetPowerState" => true,
    "WalkerSdk::Disconnect" => true,
    "WalkerSdk::GetGaitState" => true,
    "WalkerSdk::StopWalk" => true,
    "WalkerSdk::ResetEmergency" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "grab_demo_msgs" => true,
    "walker_msgs" => true,
    "tk_sdk" => true,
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
