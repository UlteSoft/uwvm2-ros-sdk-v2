require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.realman.v1".freeze
  DEFAULT_VERSION = 131584
  DEFAULT_PROFILE_ID = 1788676199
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
    "realman.version", "realman.profile", "realman.wire.decode", "realman.wire.encode",
    "realman.feedback.submit", "realman.feedback.take", "realman.command.submit", "realman.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_RM_ROS2_2_2_0" => 1788676199
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65" => 6, "CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75" => 7, "CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT" => 100, "CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE" => 350,
    "CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN" => 1, "CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP" => 2, "CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2" => 2, "CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT" => 1,
    "CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT" => 20, "CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED" => 500, "CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5" => 5, "CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10" => 10,
    "CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP" => 0
  }.freeze
  OFFICIAL_RECORDS = [
    "rm_ros_interfaces/Jointerrorcode", "rm_ros_interfaces/msg/Jointerrorcode", "rm_ros_interfaces/msg/Movej", "rm_ros_interfaces/msg/Movel",
    "rm_ros_interfaces/msg/Movec", "rm_ros_interfaces/msg/Jointpos", "rm_ros_interfaces/msg/Gripperpick", "rm_ros_interfaces/msg/Gripperset",
    "rm_ros_interfaces/msg/Handposture", "rm_ros_interfaces/msg/Sixforce", "rm_ros_interfaces/msg/Armcurrentstate", "rm_ros_interfaces/msg/Setrealtimepush",
    "rm_ros_interfaces/msg/Stop", "rm_ros_interfaces/msg/Jointspeed", "rm_ros_interfaces/msg/Cartepos", "rm_ros_interfaces/msg/Liftstate",
    "rm_ros_interfaces/srv/Getarmstate_Request", "rm_ros_interfaces/srv/Getarmstate_Response"
  ].freeze
  ROUTES = [
    "/realman/read", "/realman/call", "/realman/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/realman/read" => 'feedback',
    "/realman/call" => 'command',
    "/realman/publish" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 2, 0, 0, 0, 0, 0, 2, 1, 2].freeze
  RECORD_FIELDS = [
    { name: :joint_error, num: 0, idx: 1, off: 10, w: 2, big: false, sample: [2, 1] },
    { name: :dof, num: 1, idx: 0, off: 12, w: 1, big: false, sample: [2] },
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
    def version; @transport ? @transport.call("realman.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("realman.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("realman.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("realman.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("realman.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("realman.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("realman.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("realman.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 7
  DOMAIN_CONTROL_HZ = 500
  REALMAN_ARM_DISABLED = 0
  REALMAN_ARM_ENABLED = 1
  REALMAN_MOVE_JOINT = 1
  REALMAN_MOVE_CANFD = 2
  REALMAN_GRIPPER_RELEASE = 0
  REALMAN_GRIPPER_PICK = 1
  REALMAN_COLLISION_STAGE_2 = 2
  REALMAN_ERR_NONE = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class RealmanArmEnableCmd
    MAGIC = 1464998145
    attr_accessor :arm_enable_bit, :clear_err_bit, :collision_stage, :work_frame_idx, :tool_frame_idx
    def initialize(arm_enable_bit = 1, clear_err_bit = 1, collision_stage = 3, work_frame_idx = 0, tool_frame_idx = 1)
      @arm_enable_bit = arm_enable_bit; @clear_err_bit = clear_err_bit; @collision_stage = collision_stage; @work_frame_idx = work_frame_idx; @tool_frame_idx = tool_frame_idx
    end
    def self.sample; new; end
    def validate?
      @arm_enable_bit.is_a?(Integer) && @arm_enable_bit >= 0 && @arm_enable_bit <= 1 && @clear_err_bit.is_a?(Integer) && @clear_err_bit >= 0 && @clear_err_bit <= 1 && @collision_stage.is_a?(Integer) && @collision_stage >= 0 && @collision_stage <= 8 && @work_frame_idx.is_a?(Integer) && @work_frame_idx >= 0 && @work_frame_idx <= 10 && @tool_frame_idx.is_a?(Integer) && @tool_frame_idx >= 0 && @tool_frame_idx <= 10
    end
    def encode
      return nil unless validate?
      [1, 25, 82, 87, (@arm_enable_bit & 0xff), ((@arm_enable_bit >> 8) & 0xff), ((@arm_enable_bit >> 16) & 0xff), ((@arm_enable_bit >> 24) & 0xff), (@clear_err_bit & 0xff), ((@clear_err_bit >> 8) & 0xff), ((@clear_err_bit >> 16) & 0xff), ((@clear_err_bit >> 24) & 0xff), (@collision_stage & 0xff), ((@collision_stage >> 8) & 0xff), ((@collision_stage >> 16) & 0xff), ((@collision_stage >> 24) & 0xff), (@work_frame_idx & 0xff), ((@work_frame_idx >> 8) & 0xff), ((@work_frame_idx >> 16) & 0xff), ((@work_frame_idx >> 24) & 0xff), (@tool_frame_idx & 0xff), ((@tool_frame_idx >> 8) & 0xff), ((@tool_frame_idx >> 16) & 0xff), ((@tool_frame_idx >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class RealmanMoveJServoCmd
    MAGIC = 1464998146
    attr_accessor :cmd_kind_code, :joint_idx, :angle_mdeg, :speed_pct, :follow_flag_bit
    def initialize(cmd_kind_code = 2, joint_idx = 2, angle_mdeg = 45000, speed_pct = 40, follow_flag_bit = 1)
      @cmd_kind_code = cmd_kind_code; @joint_idx = joint_idx; @angle_mdeg = angle_mdeg; @speed_pct = speed_pct; @follow_flag_bit = follow_flag_bit
    end
    def self.sample; new; end
    def validate?
      @cmd_kind_code.is_a?(Integer) && @cmd_kind_code >= 1 && @cmd_kind_code <= 3 && @joint_idx.is_a?(Integer) && @joint_idx >= 0 && @joint_idx <= 6 && @angle_mdeg.is_a?(Integer) && @angle_mdeg >= -360000 && @angle_mdeg <= 360000 && @speed_pct.is_a?(Integer) && @speed_pct >= 1 && @speed_pct <= 100 && @follow_flag_bit.is_a?(Integer) && @follow_flag_bit >= 0 && @follow_flag_bit <= 1
    end
    def encode
      return nil unless validate?
      [2, 25, 82, 87, (@cmd_kind_code & 0xff), ((@cmd_kind_code >> 8) & 0xff), ((@cmd_kind_code >> 16) & 0xff), ((@cmd_kind_code >> 24) & 0xff), (@joint_idx & 0xff), ((@joint_idx >> 8) & 0xff), ((@joint_idx >> 16) & 0xff), ((@joint_idx >> 24) & 0xff), (@angle_mdeg & 0xff), ((@angle_mdeg >> 8) & 0xff), ((@angle_mdeg >> 16) & 0xff), ((@angle_mdeg >> 24) & 0xff), (@speed_pct & 0xff), ((@speed_pct >> 8) & 0xff), ((@speed_pct >> 16) & 0xff), ((@speed_pct >> 24) & 0xff), (@follow_flag_bit & 0xff), ((@follow_flag_bit >> 8) & 0xff), ((@follow_flag_bit >> 16) & 0xff), ((@follow_flag_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class RealmanForceGripperCmd
    MAGIC = 1464998147
    attr_accessor :effector_op_code, :gripper_speed_u16, :gripper_force_u16, :force_zero_bit, :hand_posture_idx
    def initialize(effector_op_code = 1, gripper_speed_u16 = 500, gripper_force_u16 = 350, force_zero_bit = 1, hand_posture_idx = 2)
      @effector_op_code = effector_op_code; @gripper_speed_u16 = gripper_speed_u16; @gripper_force_u16 = gripper_force_u16; @force_zero_bit = force_zero_bit; @hand_posture_idx = hand_posture_idx
    end
    def self.sample; new; end
    def validate?
      @effector_op_code.is_a?(Integer) && @effector_op_code >= 0 && @effector_op_code <= 3 && @gripper_speed_u16.is_a?(Integer) && @gripper_speed_u16 >= 1 && @gripper_speed_u16 <= 1000 && @gripper_force_u16.is_a?(Integer) && @gripper_force_u16 >= 50 && @gripper_force_u16 <= 1000 && @force_zero_bit.is_a?(Integer) && @force_zero_bit >= 0 && @force_zero_bit <= 1 && @hand_posture_idx.is_a?(Integer) && @hand_posture_idx >= 0 && @hand_posture_idx <= 40
    end
    def encode
      return nil unless validate?
      [3, 25, 82, 87, (@effector_op_code & 0xff), ((@effector_op_code >> 8) & 0xff), ((@effector_op_code >> 16) & 0xff), ((@effector_op_code >> 24) & 0xff), (@gripper_speed_u16 & 0xff), ((@gripper_speed_u16 >> 8) & 0xff), ((@gripper_speed_u16 >> 16) & 0xff), ((@gripper_speed_u16 >> 24) & 0xff), (@gripper_force_u16 & 0xff), ((@gripper_force_u16 >> 8) & 0xff), ((@gripper_force_u16 >> 16) & 0xff), ((@gripper_force_u16 >> 24) & 0xff), (@force_zero_bit & 0xff), ((@force_zero_bit >> 8) & 0xff), ((@force_zero_bit >> 16) & 0xff), ((@force_zero_bit >> 24) & 0xff), (@hand_posture_idx & 0xff), ((@hand_posture_idx >> 8) & 0xff), ((@hand_posture_idx >> 16) & 0xff), ((@hand_posture_idx >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class RealmanArmTelemetry
    MAGIC = 1464998148
    attr_accessor :arm_err_code, :joint_err_mask, :meas_angle_mdeg, :joint_current_ma, :force_fz_mn
    def initialize(arm_err_code = 0, joint_err_mask = 0, meas_angle_mdeg = 44990, joint_current_ma = 1600, force_fz_mn = 2400)
      @arm_err_code = arm_err_code; @joint_err_mask = joint_err_mask; @meas_angle_mdeg = meas_angle_mdeg; @joint_current_ma = joint_current_ma; @force_fz_mn = force_fz_mn
    end
    def self.sample; new; end
    def validate?
      @arm_err_code.is_a?(Integer) && @arm_err_code >= 0 && @arm_err_code <= 65535 && @joint_err_mask.is_a?(Integer) && @joint_err_mask >= 0 && @joint_err_mask <= 255 && @meas_angle_mdeg.is_a?(Integer) && @meas_angle_mdeg >= -360000 && @meas_angle_mdeg <= 360000 && @joint_current_ma.is_a?(Integer) && @joint_current_ma >= -20000 && @joint_current_ma <= 20000 && @force_fz_mn.is_a?(Integer) && @force_fz_mn >= -200000 && @force_fz_mn <= 200000
    end
    def encode
      return nil unless validate?
      [4, 25, 82, 87, (@arm_err_code & 0xff), ((@arm_err_code >> 8) & 0xff), ((@arm_err_code >> 16) & 0xff), ((@arm_err_code >> 24) & 0xff), (@joint_err_mask & 0xff), ((@joint_err_mask >> 8) & 0xff), ((@joint_err_mask >> 16) & 0xff), ((@joint_err_mask >> 24) & 0xff), (@meas_angle_mdeg & 0xff), ((@meas_angle_mdeg >> 8) & 0xff), ((@meas_angle_mdeg >> 16) & 0xff), ((@meas_angle_mdeg >> 24) & 0xff), (@joint_current_ma & 0xff), ((@joint_current_ma >> 8) & 0xff), ((@joint_current_ma >> 16) & 0xff), ((@joint_current_ma >> 24) & 0xff), (@force_fz_mn & 0xff), ((@force_fz_mn >> 8) & 0xff), ((@force_fz_mn >> 16) & 0xff), ((@force_fz_mn >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class RealmanArmStateClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_arm_power_and_collision(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class RealmanCanfdMoveClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_movej_canfd(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class RealmanForceGripperClient
    def initialize(client); @client = client; @next_seq = 1; end
    def pick_gripper_and_zero_force(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class RealmanRealtimeTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_joint_error_and_state(cmd)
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
  MUJOCO_NU = 0
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "RM_Arm::rm_create_robot_arm" => true,
    "RM_Arm::rm_get_arm_software_info" => true,
    "RM_Arm::rm_movej" => true,
    "RM_Arm::rm_movel" => true,
    "RM_Arm::rm_movec" => true,
    "RM_Arm::rm_movej_canfd" => true,
    "RM_Arm::rm_movep_canfd" => true,
    "RM_Arm::rm_set_arm_stop" => true,
    "RM_Arm::rm_clear_system_err" => true,
    "RM_Arm::rm_set_gripper_pick" => true,
    "RM_Arm::rm_set_gripper_position" => true,
    "RM_Arm::rm_set_hand_posture" => true,
    "RM_Arm::rm_get_joint_err_flag" => true,
    "RM_Arm::rm_get_force_data" => true,
    "RM_Arm::rm_zero_force_data" => true,
    "RM_Arm::rm_set_collision_stage" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "rm_ros_interfaces" => true,
    "rm_driver" => true,
    "rm_control" => true,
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
