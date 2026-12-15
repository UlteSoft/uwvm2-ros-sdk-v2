require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.leju.v1".freeze
  DEFAULT_VERSION = 65536
  DEFAULT_PROFILE_ID = 1738202912
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 2
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 17
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 6
  ROUTE_SAMPLE_COUNT = 6
  FEEDBACK_ROUTE_COUNT = 2
  COMMAND_ROUTE_COUNT = 4
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "leju.version", "leju.profile", "leju.wire.decode", "leju.wire.encode",
    "leju.feedback.submit", "leju.feedback.take", "leju.command.submit", "leju.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_KUAVO_ROS2_1_0_0" => 3019308907, "PROFILE_KUAVO_1_0_0" => 1738202912
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_KUAVO_MSGS_BATTERYINFO" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP" => 0, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO" => 1, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN" => 2, "CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING" => 0,
    "CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING" => 1, "CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT" => 0, "CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT" => 1, "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT" => 2,
    "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE" => 0, "CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK" => 1, "CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ" => 500, "CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL" => 3,
    "CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK" => 0
  }.freeze
  OFFICIAL_RECORDS = [
    "kuavo_msgs/BatteryInfo", "kuavo_msgs/msg/BatteryInfo", "kuavo_msgs/msg/sensorsData", "kuavo_msgs/msg/jointCmd",
    "kuavo_msgs/msg/jointData", "kuavo_msgs/msg/imuData", "kuavo_msgs/msg/endEffectorData", "kuavo_msgs/msg/robotHandPosition",
    "kuavo_msgs/msg/robotHeadMotionData", "kuavo_msgs/msg/gaitTimeName", "kuavo_msgs/msg/footPose", "kuavo_msgs/srv/changeArmCtrlMode_Request",
    "kuavo_msgs/srv/changeArmCtrlMode_Response", "kuavo_msgs/srv/changeTorsoCtrlMode_Request", "kuavo_msgs/srv/changeTorsoCtrlMode_Response", "kuavo_msgs/srv/fkSrv_Request",
    "kuavo_msgs/srv/fkSrv_Response"
  ].freeze
  ROUTES = [
    "/leju/read", "/leju/read", "/leju/publish", "/leju/call",
    "/leju/call", "/leju/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/leju/read" => 'feedback',
    "/leju/publish" => 'command',
    "/leju/call" => 'command',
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
  SAMPLE_FRAME = [0, 110, 190, 0, 0, 204, 247, 255, 255, 0, 0, 0, 0, 0, 0, 0, 0, 65, 0, 0, 0, 0, 0, 0, 0, 0, 253, 255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :voltage, num: 1, idx: 0, off: 1, w: 4, big: false, sample: [110, 190, 0, 0] },
    { name: :current, num: 2, idx: 0, off: 5, w: 4, big: false, sample: [204, 247, 255, 255] },
    { name: :percentage, num: 5, idx: 0, off: 17, w: 1, big: false, sample: [65] },
    { name: :temperatures, num: 8, idx: 1, off: 26, w: 2, big: false, sample: [253, 255] },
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
    def version; @transport ? @transport.call("leju.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("leju.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("leju.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("leju.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("leju.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("leju.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("leju.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("leju.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 28
  DOMAIN_CONTROL_HZ = 500
  KUAVO_PHASE_PASSIVE = 0
  KUAVO_PHASE_STAND = 1
  KUAVO_PHASE_TROT_WALK = 2
  KUAVO_PHASE_ARM_TRAJ = 3
  KUAVO_ARM_MODE_AUTO = 2
  KUAVO_HAND_SIDE_LEFT = 0
  KUAVO_HAND_SIDE_RIGHT = 1
  KUAVO_BMS_NORMAL = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class KuavoPhaseModeCmd
    MAGIC = 1464996353
    attr_accessor :gait_phase_code, :arm_ctrl_mode, :chassis_enable_bit, :calib_zero_bit, :watchdog_ms
    def initialize(gait_phase_code = 2, arm_ctrl_mode = 2, chassis_enable_bit = 1, calib_zero_bit = 0, watchdog_ms = 100)
      @gait_phase_code = gait_phase_code; @arm_ctrl_mode = arm_ctrl_mode; @chassis_enable_bit = chassis_enable_bit; @calib_zero_bit = calib_zero_bit; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @gait_phase_code.is_a?(Integer) && @gait_phase_code >= 0 && @gait_phase_code <= 6 && @arm_ctrl_mode.is_a?(Integer) && @arm_ctrl_mode >= 0 && @arm_ctrl_mode <= 3 && @chassis_enable_bit.is_a?(Integer) && @chassis_enable_bit >= 0 && @chassis_enable_bit <= 1 && @calib_zero_bit.is_a?(Integer) && @calib_zero_bit >= 0 && @calib_zero_bit <= 1 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 10 && @watchdog_ms <= 5000
    end
    def encode
      return nil unless validate?
      [1, 18, 82, 87, (@gait_phase_code & 0xff), ((@gait_phase_code >> 8) & 0xff), ((@gait_phase_code >> 16) & 0xff), ((@gait_phase_code >> 24) & 0xff), (@arm_ctrl_mode & 0xff), ((@arm_ctrl_mode >> 8) & 0xff), ((@arm_ctrl_mode >> 16) & 0xff), ((@arm_ctrl_mode >> 24) & 0xff), (@chassis_enable_bit & 0xff), ((@chassis_enable_bit >> 8) & 0xff), ((@chassis_enable_bit >> 16) & 0xff), ((@chassis_enable_bit >> 24) & 0xff), (@calib_zero_bit & 0xff), ((@calib_zero_bit >> 8) & 0xff), ((@calib_zero_bit >> 16) & 0xff), ((@calib_zero_bit >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KuavoWholeBodyJointCmd
    MAGIC = 1464996354
    attr_accessor :joint_slot_idx, :q_des_mrad, :dq_des_mrad_s, :cmd_vx_mm_s, :cmd_wz_mrad_s
    def initialize(joint_slot_idx = 4, q_des_mrad = 320, dq_des_mrad_s = 600, cmd_vx_mm_s = 450, cmd_wz_mrad_s = 0)
      @joint_slot_idx = joint_slot_idx; @q_des_mrad = q_des_mrad; @dq_des_mrad_s = dq_des_mrad_s; @cmd_vx_mm_s = cmd_vx_mm_s; @cmd_wz_mrad_s = cmd_wz_mrad_s
    end
    def self.sample; new; end
    def validate?
      @joint_slot_idx.is_a?(Integer) && @joint_slot_idx >= 0 && @joint_slot_idx <= 27 && @q_des_mrad.is_a?(Integer) && @q_des_mrad >= -3142 && @q_des_mrad <= 3142 && @dq_des_mrad_s.is_a?(Integer) && @dq_des_mrad_s >= -8000 && @dq_des_mrad_s <= 8000 && @cmd_vx_mm_s.is_a?(Integer) && @cmd_vx_mm_s >= -1200 && @cmd_vx_mm_s <= 1500 && @cmd_wz_mrad_s.is_a?(Integer) && @cmd_wz_mrad_s >= -1200 && @cmd_wz_mrad_s <= 1200
    end
    def encode
      return nil unless validate?
      [2, 18, 82, 87, (@joint_slot_idx & 0xff), ((@joint_slot_idx >> 8) & 0xff), ((@joint_slot_idx >> 16) & 0xff), ((@joint_slot_idx >> 24) & 0xff), (@q_des_mrad & 0xff), ((@q_des_mrad >> 8) & 0xff), ((@q_des_mrad >> 16) & 0xff), ((@q_des_mrad >> 24) & 0xff), (@dq_des_mrad_s & 0xff), ((@dq_des_mrad_s >> 8) & 0xff), ((@dq_des_mrad_s >> 16) & 0xff), ((@dq_des_mrad_s >> 24) & 0xff), (@cmd_vx_mm_s & 0xff), ((@cmd_vx_mm_s >> 8) & 0xff), ((@cmd_vx_mm_s >> 16) & 0xff), ((@cmd_vx_mm_s >> 24) & 0xff), (@cmd_wz_mrad_s & 0xff), ((@cmd_wz_mrad_s >> 8) & 0xff), ((@cmd_wz_mrad_s >> 16) & 0xff), ((@cmd_wz_mrad_s >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KuavoDexHandHeadCmd
    MAGIC = 1464996355
    attr_accessor :hand_side_code, :finger_mask, :grasp_permille, :head_yaw_mrad, :head_pitch_mrad
    def initialize(hand_side_code = 1, finger_mask = 31, grasp_permille = 700, head_yaw_mrad = 100, head_pitch_mrad = -150)
      @hand_side_code = hand_side_code; @finger_mask = finger_mask; @grasp_permille = grasp_permille; @head_yaw_mrad = head_yaw_mrad; @head_pitch_mrad = head_pitch_mrad
    end
    def self.sample; new; end
    def validate?
      @hand_side_code.is_a?(Integer) && @hand_side_code >= 0 && @hand_side_code <= 1 && @finger_mask.is_a?(Integer) && @finger_mask >= 0 && @finger_mask <= 63 && @grasp_permille.is_a?(Integer) && @grasp_permille >= 0 && @grasp_permille <= 1000 && @head_yaw_mrad.is_a?(Integer) && @head_yaw_mrad >= -1200 && @head_yaw_mrad <= 1200 && @head_pitch_mrad.is_a?(Integer) && @head_pitch_mrad >= -600 && @head_pitch_mrad <= 600
    end
    def encode
      return nil unless validate?
      [3, 18, 82, 87, (@hand_side_code & 0xff), ((@hand_side_code >> 8) & 0xff), ((@hand_side_code >> 16) & 0xff), ((@hand_side_code >> 24) & 0xff), (@finger_mask & 0xff), ((@finger_mask >> 8) & 0xff), ((@finger_mask >> 16) & 0xff), ((@finger_mask >> 24) & 0xff), (@grasp_permille & 0xff), ((@grasp_permille >> 8) & 0xff), ((@grasp_permille >> 16) & 0xff), ((@grasp_permille >> 24) & 0xff), (@head_yaw_mrad & 0xff), ((@head_yaw_mrad >> 8) & 0xff), ((@head_yaw_mrad >> 16) & 0xff), ((@head_yaw_mrad >> 24) & 0xff), (@head_pitch_mrad & 0xff), ((@head_pitch_mrad >> 8) & 0xff), ((@head_pitch_mrad >> 16) & 0xff), ((@head_pitch_mrad >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KuavoHumanoidTelemetry
    MAGIC = 1464996356
    attr_accessor :gait_phase_code, :pack_voltage_mv, :batt_soc_pct, :joint_q_mrad, :temp_max_mc
    def initialize(gait_phase_code = 2, pack_voltage_mv = 51200, batt_soc_pct = 86, joint_q_mrad = 318, temp_max_mc = 38500)
      @gait_phase_code = gait_phase_code; @pack_voltage_mv = pack_voltage_mv; @batt_soc_pct = batt_soc_pct; @joint_q_mrad = joint_q_mrad; @temp_max_mc = temp_max_mc
    end
    def self.sample; new; end
    def validate?
      @gait_phase_code.is_a?(Integer) && @gait_phase_code >= 0 && @gait_phase_code <= 6 && @pack_voltage_mv.is_a?(Integer) && @pack_voltage_mv >= 38000 && @pack_voltage_mv <= 58800 && @batt_soc_pct.is_a?(Integer) && @batt_soc_pct >= 0 && @batt_soc_pct <= 100 && @joint_q_mrad.is_a?(Integer) && @joint_q_mrad >= -3142 && @joint_q_mrad <= 3142 && @temp_max_mc.is_a?(Integer) && @temp_max_mc >= -10000 && @temp_max_mc <= 90000
    end
    def encode
      return nil unless validate?
      [4, 18, 82, 87, (@gait_phase_code & 0xff), ((@gait_phase_code >> 8) & 0xff), ((@gait_phase_code >> 16) & 0xff), ((@gait_phase_code >> 24) & 0xff), (@pack_voltage_mv & 0xff), ((@pack_voltage_mv >> 8) & 0xff), ((@pack_voltage_mv >> 16) & 0xff), ((@pack_voltage_mv >> 24) & 0xff), (@batt_soc_pct & 0xff), ((@batt_soc_pct >> 8) & 0xff), ((@batt_soc_pct >> 16) & 0xff), ((@batt_soc_pct >> 24) & 0xff), (@joint_q_mrad & 0xff), ((@joint_q_mrad >> 8) & 0xff), ((@joint_q_mrad >> 16) & 0xff), ((@joint_q_mrad >> 24) & 0xff), (@temp_max_mc & 0xff), ((@temp_max_mc >> 8) & 0xff), ((@temp_max_mc >> 16) & 0xff), ((@temp_max_mc >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KuavoPhaseLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def change_gait_phase_and_arm_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KuavoWholeBodyMotionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_whole_body_cmd(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KuavoDexHandHeadClient
    def initialize(client); @client = client; @next_seq = 1; end
    def control_dex_hand_and_head(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KuavoHumanoidTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def read_battery_and_sensors(cmd)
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
  MUJOCO_NV = 13
  MUJOCO_NU = 3
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "KuavoRobot::init" => true,
    "KuavoRobot::controlArm" => true,
    "KuavoRobot::controlHand" => true,
    "KuavoRobot::controlHead" => true,
    "KuavoRobot::walk" => true,
    "KuavoRobot::stance" => true,
    "KuavoRobot::trot" => true,
    "KuavoRobot::changeArmCtrlMode" => true,
    "KuavoRobot::changeTorsoCtrlMode" => true,
    "KuavoRobot::getRobotState" => true,
    "KuavoRobot::getBatteryInfo" => true,
    "KuavoRobot::getImuData" => true,
    "KuavoRobot::solveFK" => true,
    "KuavoRobot::solveIK" => true,
    "KuavoRobot::emergencyStop" => true,
    "KuavoRobot::resetFault" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "kuavo_msgs" => true,
    "kuavo_sdk" => true,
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
