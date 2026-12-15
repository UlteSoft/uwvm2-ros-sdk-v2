require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.pal.v1".freeze
  DEFAULT_VERSION = 3840
  DEFAULT_PROFILE_ID = 3372065317
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 2
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 18
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 6
  ROUTE_SAMPLE_COUNT = 6
  FEEDBACK_ROUTE_COUNT = 2
  COMMAND_ROUTE_COUNT = 4
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "pal.version", "pal.profile", "pal.wire.decode", "pal.wire.encode",
    "pal.feedback.submit", "pal.feedback.take", "pal.command.submit", "pal.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_PAL_MSGS_0_15_0" => 3372065317, "PROFILE_PAL_MSGS_ROS2_2_0_0" => 3179888030
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL" => 5, "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH" => 4, "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM" => 3, "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW" => 2,
    "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW" => 1, "CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED" => 1, "CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND" => -1, "CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE" => 100,
    "CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN" => 0, "CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT" => -2, "CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION" => -3, "CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE" => 10,
    "CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF" => 7
  }.freeze
  OFFICIAL_RECORDS = [
    "pal_device_msgs/BatteryState", "pal_device_msgs/msg/BatteryState", "pal_device_msgs/msg/LedBlinkParams", "pal_device_msgs/msg/LedDataArrayParams",
    "pal_device_msgs/srv/TimedColourEffect_Request", "pal_device_msgs/srv/TimedColourEffect_Response", "play_motion_msgs/action/PlayMotion_Goal", "play_motion_msgs/action/PlayMotion_Result",
    "play_motion_msgs/action/PlayMotion_Feedback", "pal_interaction_msgs/msg/TtsMark", "pal_interaction_msgs/action/Tts_Goal", "pal_interaction_msgs/action/Tts_Result",
    "pal_control_msgs/msg/ActuatorCurrentLimit", "pal_device_msgs/msg/BumperState", "pal_device_msgs/msg/ShutdownAndWakeUpParams", "pal_control_msgs/msg/MotionCurrentLimit",
    "control_msgs/action/FollowJointTrajectory_Goal", "control_msgs/action/FollowJointTrajectory_Result"
  ].freeze
  ROUTES = [
    "/pal/read", "/pal/read", "/pal/call", "/pal/publish",
    "/pal/call", "/pal/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/pal/read" => 'feedback',
    "/pal/call" => 'command',
    "/pal/publish" => 'command',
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
  SAMPLE_FRAME = [3, 0, 0, 135, 66].freeze
  RECORD_FIELDS = [
    { name: :charge_state, num: 0, idx: 0, off: 0, w: 1, big: false, sample: [3] },
    { name: :battery_percentage, num: 1, idx: 0, off: 1, w: 4, big: false, sample: [0, 0, 135, 66] },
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
    def version; @transport ? @transport.call("pal.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("pal.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("pal.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("pal.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("pal.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("pal.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("pal.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("pal.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 14
  DOMAIN_CONTROL_HZ = 200
  PAL_CHARGE_FULL = 5
  PAL_CHARGE_HIGH = 4
  PAL_CHARGE_MEDIUM = 3
  PAL_CHARGE_LOW = 2
  PAL_MOTION_STOPPED = 0
  PAL_MOTION_ACTIVE = 2
  PAL_GRIPPER_OPEN = 1
  PAL_TTS_EN = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class PalPlayMotionModeCmd
    MAGIC = 1464997889
    attr_accessor :motion_preset_code, :skip_planning_bit, :controller_slot_idx, :activate_ctrl_bit, :watchdog_ms
    def initialize(motion_preset_code = 2, skip_planning_bit = 0, controller_slot_idx = 1, activate_ctrl_bit = 1, watchdog_ms = 250)
      @motion_preset_code = motion_preset_code; @skip_planning_bit = skip_planning_bit; @controller_slot_idx = controller_slot_idx; @activate_ctrl_bit = activate_ctrl_bit; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @motion_preset_code.is_a?(Integer) && @motion_preset_code >= 0 && @motion_preset_code <= 12 && @skip_planning_bit.is_a?(Integer) && @skip_planning_bit >= 0 && @skip_planning_bit <= 1 && @controller_slot_idx.is_a?(Integer) && @controller_slot_idx >= 0 && @controller_slot_idx <= 7 && @activate_ctrl_bit.is_a?(Integer) && @activate_ctrl_bit >= 0 && @activate_ctrl_bit <= 1 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 20 && @watchdog_ms <= 5000
    end
    def encode
      return nil unless validate?
      [1, 24, 82, 87, (@motion_preset_code & 0xff), ((@motion_preset_code >> 8) & 0xff), ((@motion_preset_code >> 16) & 0xff), ((@motion_preset_code >> 24) & 0xff), (@skip_planning_bit & 0xff), ((@skip_planning_bit >> 8) & 0xff), ((@skip_planning_bit >> 16) & 0xff), ((@skip_planning_bit >> 24) & 0xff), (@controller_slot_idx & 0xff), ((@controller_slot_idx >> 8) & 0xff), ((@controller_slot_idx >> 16) & 0xff), ((@controller_slot_idx >> 24) & 0xff), (@activate_ctrl_bit & 0xff), ((@activate_ctrl_bit >> 8) & 0xff), ((@activate_ctrl_bit >> 16) & 0xff), ((@activate_ctrl_bit >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class PalWholeBodyJointCmd
    MAGIC = 1464997890
    attr_accessor :group_idx, :joint_idx, :torso_lift_mm, :arm_q_mrad, :base_vx_mm_s
    def initialize(group_idx = 1, joint_idx = 3, torso_lift_mm = 200, arm_q_mrad = 650, base_vx_mm_s = 300)
      @group_idx = group_idx; @joint_idx = joint_idx; @torso_lift_mm = torso_lift_mm; @arm_q_mrad = arm_q_mrad; @base_vx_mm_s = base_vx_mm_s
    end
    def self.sample; new; end
    def validate?
      @group_idx.is_a?(Integer) && @group_idx >= 0 && @group_idx <= 3 && @joint_idx.is_a?(Integer) && @joint_idx >= 0 && @joint_idx <= 13 && @torso_lift_mm.is_a?(Integer) && @torso_lift_mm >= 0 && @torso_lift_mm <= 350 && @arm_q_mrad.is_a?(Integer) && @arm_q_mrad >= -2749 && @arm_q_mrad <= 2749 && @base_vx_mm_s.is_a?(Integer) && @base_vx_mm_s >= -1000 && @base_vx_mm_s <= 1000
    end
    def encode
      return nil unless validate?
      [2, 24, 82, 87, (@group_idx & 0xff), ((@group_idx >> 8) & 0xff), ((@group_idx >> 16) & 0xff), ((@group_idx >> 24) & 0xff), (@joint_idx & 0xff), ((@joint_idx >> 8) & 0xff), ((@joint_idx >> 16) & 0xff), ((@joint_idx >> 24) & 0xff), (@torso_lift_mm & 0xff), ((@torso_lift_mm >> 8) & 0xff), ((@torso_lift_mm >> 16) & 0xff), ((@torso_lift_mm >> 24) & 0xff), (@arm_q_mrad & 0xff), ((@arm_q_mrad >> 8) & 0xff), ((@arm_q_mrad >> 16) & 0xff), ((@arm_q_mrad >> 24) & 0xff), (@base_vx_mm_s & 0xff), ((@base_vx_mm_s >> 8) & 0xff), ((@base_vx_mm_s >> 16) & 0xff), ((@base_vx_mm_s >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class PalGripperSpeechCmd
    MAGIC = 1464997891
    attr_accessor :gripper_op_code, :finger_gap_um, :effort_mn, :tts_phrase_id, :head_tilt_mrad
    def initialize(gripper_op_code = 1, finger_gap_um = 45000, effort_mn = 18000, tts_phrase_id = 12, head_tilt_mrad = -200)
      @gripper_op_code = gripper_op_code; @finger_gap_um = finger_gap_um; @effort_mn = effort_mn; @tts_phrase_id = tts_phrase_id; @head_tilt_mrad = head_tilt_mrad
    end
    def self.sample; new; end
    def validate?
      @gripper_op_code.is_a?(Integer) && @gripper_op_code >= 0 && @gripper_op_code <= 2 && @finger_gap_um.is_a?(Integer) && @finger_gap_um >= 0 && @finger_gap_um <= 90000 && @effort_mn.is_a?(Integer) && @effort_mn >= 500 && @effort_mn <= 45000 && @tts_phrase_id.is_a?(Integer) && @tts_phrase_id >= 0 && @tts_phrase_id <= 1024 && @head_tilt_mrad.is_a?(Integer) && @head_tilt_mrad >= -980 && @head_tilt_mrad <= 790
    end
    def encode
      return nil unless validate?
      [3, 24, 82, 87, (@gripper_op_code & 0xff), ((@gripper_op_code >> 8) & 0xff), ((@gripper_op_code >> 16) & 0xff), ((@gripper_op_code >> 24) & 0xff), (@finger_gap_um & 0xff), ((@finger_gap_um >> 8) & 0xff), ((@finger_gap_um >> 16) & 0xff), ((@finger_gap_um >> 24) & 0xff), (@effort_mn & 0xff), ((@effort_mn >> 8) & 0xff), ((@effort_mn >> 16) & 0xff), ((@effort_mn >> 24) & 0xff), (@tts_phrase_id & 0xff), ((@tts_phrase_id >> 8) & 0xff), ((@tts_phrase_id >> 16) & 0xff), ((@tts_phrase_id >> 24) & 0xff), (@head_tilt_mrad & 0xff), ((@head_tilt_mrad >> 8) & 0xff), ((@head_tilt_mrad >> 16) & 0xff), ((@head_tilt_mrad >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class PalControllerTelemetry
    MAGIC = 1464997892
    attr_accessor :charge_level_code, :batt_voltage_mv, :torso_meas_mm, :arm_meas_mrad, :estop_active_bit
    def initialize(charge_level_code = 4, batt_voltage_mv = 25200, torso_meas_mm = 199, arm_meas_mrad = 648, estop_active_bit = 0)
      @charge_level_code = charge_level_code; @batt_voltage_mv = batt_voltage_mv; @torso_meas_mm = torso_meas_mm; @arm_meas_mrad = arm_meas_mrad; @estop_active_bit = estop_active_bit
    end
    def self.sample; new; end
    def validate?
      @charge_level_code.is_a?(Integer) && @charge_level_code >= 0 && @charge_level_code <= 5 && @batt_voltage_mv.is_a?(Integer) && @batt_voltage_mv >= 21000 && @batt_voltage_mv <= 29400 && @torso_meas_mm.is_a?(Integer) && @torso_meas_mm >= 0 && @torso_meas_mm <= 350 && @arm_meas_mrad.is_a?(Integer) && @arm_meas_mrad >= -2749 && @arm_meas_mrad <= 2749 && @estop_active_bit.is_a?(Integer) && @estop_active_bit >= 0 && @estop_active_bit <= 1
    end
    def encode
      return nil unless validate?
      [4, 24, 82, 87, (@charge_level_code & 0xff), ((@charge_level_code >> 8) & 0xff), ((@charge_level_code >> 16) & 0xff), ((@charge_level_code >> 24) & 0xff), (@batt_voltage_mv & 0xff), ((@batt_voltage_mv >> 8) & 0xff), ((@batt_voltage_mv >> 16) & 0xff), ((@batt_voltage_mv >> 24) & 0xff), (@torso_meas_mm & 0xff), ((@torso_meas_mm >> 8) & 0xff), ((@torso_meas_mm >> 16) & 0xff), ((@torso_meas_mm >> 24) & 0xff), (@arm_meas_mrad & 0xff), ((@arm_meas_mrad >> 8) & 0xff), ((@arm_meas_mrad >> 16) & 0xff), ((@arm_meas_mrad >> 24) & 0xff), (@estop_active_bit & 0xff), ((@estop_active_bit >> 8) & 0xff), ((@estop_active_bit >> 16) & 0xff), ((@estop_active_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class PalMotionManagerClient
    def initialize(client); @client = client; @next_seq = 1; end
    def execute_play_motion_preset(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class PalWholeBodyTrajClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_torso_and_arm_goal(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class PalGripperTtsClient
    def initialize(client); @client = client; @next_seq = 1; end
    def command_gripper_and_tts(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class PalDiagnosticsClient
    def initialize(client); @client = client; @next_seq = 1; end
    def read_battery_and_diagnostics(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 29
  MUJOCO_NV = 28
  MUJOCO_NU = 14
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "PlayMotionClient::sendGoal" => true,
    "PlayMotionClient::cancelMotion" => true,
    "PlayMotionClient::isMotionAvailable" => true,
    "ControllerManager::switchControllers" => true,
    "TorsoController::sendPositionGoal" => true,
    "ArmController::followJointTrajectory" => true,
    "GripperController::setGapWidth" => true,
    "HeadController::pointHeadAt" => true,
    "TtsActionClient::speakText" => true,
    "BatteryMonitor::getBatteryLevel" => true,
    "LedManager::setColourEffect" => true,
    "SafetyMonitor::getEmergencyStop" => true,
    "PlayMotionClient::listMotions" => true,
    "HeadController::getHeadPosition" => true,
    "GripperController::getGapWidth" => true,
    "BatteryMonitor::getPowerSource" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "pal_device_msgs" => true,
    "play_motion_msgs" => true,
    "pal_interaction_msgs" => true,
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
