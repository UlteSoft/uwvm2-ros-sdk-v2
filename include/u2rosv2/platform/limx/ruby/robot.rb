require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.limx.v1".freeze
  DEFAULT_VERSION = 65536
  DEFAULT_PROFILE_ID = 1313700722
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
    "limx.version", "limx.profile", "limx.wire.decode", "limx.wire.encode",
    "limx.feedback.submit", "limx.feedback.take", "limx.command.submit", "limx.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_LIMXSDK_ROS2_1_0_0" => 3293243281, "PROFILE_LIMXSDK_1_0_0" => 1313700722
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO" => 0, "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND" => 1, "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK" => 2, "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING" => 3,
    "CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK" => 0, "CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN" => 1, "CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR" => 2, "CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF" => 6,
    "CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION" => 4, "CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL" => 3, "CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF" => 31, "CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF" => 8,
    "CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ" => 500
  }.freeze
  OFFICIAL_RECORDS = [
    "limxsdk::msg::perception_msgs::HeightEstimateResult", "limxsdk::msg::RobotCmd", "limxsdk::msg::RobotState", "limxsdk::msg::ImuData",
    "limxsdk::msg::SensorJoy", "limxsdk::msg::DiagnosticValue", "limxsdk::msg::TwistCmd", "limxsdk::msg::WheelState",
    "limxsdk::msg::MotorControlParam", "limxsdk::msg::SafetyLimit", "limxsdk::msg::CalibrationRequest", "limxsdk::msg::CalibrationResponse",
    "limxsdk::srv::SetModeRequest", "limxsdk::srv::SetModeResponse", "limxsdk::srv::CalibrateImuRequest", "limxsdk::srv::CalibrateImuResponse",
    "limxsdk::msg::FootContactState", "limxsdk::msg::PowerMetrics"
  ].freeze
  ROUTES = [
    "/limx/read", "/limx/read", "/limx/call", "/limx/publish",
    "/limx/publish", "/limx/call"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/limx/read" => 'feedback',
    "/limx/call" => 'command',
    "/limx/publish" => 'command',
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
  SAMPLE_FRAME = [12, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 228, 63, 5, 0, 0, 0, 102, 114, 97, 109, 101].freeze
  RECORD_FIELDS = [
    { name: :estimate_height, num: 4, idx: 0, off: 21, w: 8, big: false, sample: [0, 0, 0, 0, 0, 0, 228, 63] },
    { name: :header_seq, num: 0, idx: 0, off: 0, w: 4, big: false, sample: [12, 2, 0, 0] },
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
    def version; @transport ? @transport.call("limx.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("limx.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("limx.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("limx.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("limx.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("limx.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("limx.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("limx.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 12
  DOMAIN_CONTROL_HZ = 1000
  LIMX_MODE_IDLE = 0
  LIMX_MODE_STAND = 1
  LIMX_MODE_WALK = 2
  LIMX_MODE_DAMPING = 3
  LIMX_MOTOR_KP_ACTIVE = 1
  LIMX_PERCEPT_FLAT = 0
  LIMX_PERCEPT_STAIRS = 1
  LIMX_IMU_CALIB_OK = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class LimxLocomotionModeCmd
    MAGIC = 1464996609
    attr_accessor :loco_mode_code, :percept_mode_code, :motor_enable_bit, :stand_height_mm, :watchdog_ms
    def initialize(loco_mode_code = 2, percept_mode_code = 1, motor_enable_bit = 1, stand_height_mm = 620, watchdog_ms = 50)
      @loco_mode_code = loco_mode_code; @percept_mode_code = percept_mode_code; @motor_enable_bit = motor_enable_bit; @stand_height_mm = stand_height_mm; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @loco_mode_code.is_a?(Integer) && @loco_mode_code >= 0 && @loco_mode_code <= 5 && @percept_mode_code.is_a?(Integer) && @percept_mode_code >= 0 && @percept_mode_code <= 3 && @motor_enable_bit.is_a?(Integer) && @motor_enable_bit >= 0 && @motor_enable_bit <= 1 && @stand_height_mm.is_a?(Integer) && @stand_height_mm >= 350 && @stand_height_mm <= 850 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 5 && @watchdog_ms <= 2000
    end
    def encode
      return nil unless validate?
      [1, 19, 82, 87, (@loco_mode_code & 0xff), ((@loco_mode_code >> 8) & 0xff), ((@loco_mode_code >> 16) & 0xff), ((@loco_mode_code >> 24) & 0xff), (@percept_mode_code & 0xff), ((@percept_mode_code >> 8) & 0xff), ((@percept_mode_code >> 16) & 0xff), ((@percept_mode_code >> 24) & 0xff), (@motor_enable_bit & 0xff), ((@motor_enable_bit >> 8) & 0xff), ((@motor_enable_bit >> 16) & 0xff), ((@motor_enable_bit >> 24) & 0xff), (@stand_height_mm & 0xff), ((@stand_height_mm >> 8) & 0xff), ((@stand_height_mm >> 16) & 0xff), ((@stand_height_mm >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class LimxPointFootMotorCmd
    MAGIC = 1464996610
    attr_accessor :leg_slot_idx, :motor_idx, :q_des_mrad, :dq_des_mrad_s, :tau_ff_mnm
    def initialize(leg_slot_idx = 0, motor_idx = 2, q_des_mrad = -450, dq_des_mrad_s = 800, tau_ff_mnm = 9500)
      @leg_slot_idx = leg_slot_idx; @motor_idx = motor_idx; @q_des_mrad = q_des_mrad; @dq_des_mrad_s = dq_des_mrad_s; @tau_ff_mnm = tau_ff_mnm
    end
    def self.sample; new; end
    def validate?
      @leg_slot_idx.is_a?(Integer) && @leg_slot_idx >= 0 && @leg_slot_idx <= 1 && @motor_idx.is_a?(Integer) && @motor_idx >= 0 && @motor_idx <= 11 && @q_des_mrad.is_a?(Integer) && @q_des_mrad >= -3142 && @q_des_mrad <= 3142 && @dq_des_mrad_s.is_a?(Integer) && @dq_des_mrad_s >= -12000 && @dq_des_mrad_s <= 12000 && @tau_ff_mnm.is_a?(Integer) && @tau_ff_mnm >= -80000 && @tau_ff_mnm <= 80000
    end
    def encode
      return nil unless validate?
      [2, 19, 82, 87, (@leg_slot_idx & 0xff), ((@leg_slot_idx >> 8) & 0xff), ((@leg_slot_idx >> 16) & 0xff), ((@leg_slot_idx >> 24) & 0xff), (@motor_idx & 0xff), ((@motor_idx >> 8) & 0xff), ((@motor_idx >> 16) & 0xff), ((@motor_idx >> 24) & 0xff), (@q_des_mrad & 0xff), ((@q_des_mrad >> 8) & 0xff), ((@q_des_mrad >> 16) & 0xff), ((@q_des_mrad >> 24) & 0xff), (@dq_des_mrad_s & 0xff), ((@dq_des_mrad_s >> 8) & 0xff), ((@dq_des_mrad_s >> 16) & 0xff), ((@dq_des_mrad_s >> 24) & 0xff), (@tau_ff_mnm & 0xff), ((@tau_ff_mnm >> 8) & 0xff), ((@tau_ff_mnm >> 16) & 0xff), ((@tau_ff_mnm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class LimxSensorCalibCmd
    MAGIC = 1464996611
    attr_accessor :calib_action_code, :height_grid_hz, :imu_rate_hz, :frame_width_cells, :diag_verbose_bit
    def initialize(calib_action_code = 1, height_grid_hz = 30, imu_rate_hz = 500, frame_width_cells = 64, diag_verbose_bit = 1)
      @calib_action_code = calib_action_code; @height_grid_hz = height_grid_hz; @imu_rate_hz = imu_rate_hz; @frame_width_cells = frame_width_cells; @diag_verbose_bit = diag_verbose_bit
    end
    def self.sample; new; end
    def validate?
      @calib_action_code.is_a?(Integer) && @calib_action_code >= 0 && @calib_action_code <= 3 && @height_grid_hz.is_a?(Integer) && @height_grid_hz >= 5 && @height_grid_hz <= 100 && @imu_rate_hz.is_a?(Integer) && @imu_rate_hz >= 100 && @imu_rate_hz <= 1000 && @frame_width_cells.is_a?(Integer) && @frame_width_cells >= 8 && @frame_width_cells <= 256 && @diag_verbose_bit.is_a?(Integer) && @diag_verbose_bit >= 0 && @diag_verbose_bit <= 1
    end
    def encode
      return nil unless validate?
      [3, 19, 82, 87, (@calib_action_code & 0xff), ((@calib_action_code >> 8) & 0xff), ((@calib_action_code >> 16) & 0xff), ((@calib_action_code >> 24) & 0xff), (@height_grid_hz & 0xff), ((@height_grid_hz >> 8) & 0xff), ((@height_grid_hz >> 16) & 0xff), ((@height_grid_hz >> 24) & 0xff), (@imu_rate_hz & 0xff), ((@imu_rate_hz >> 8) & 0xff), ((@imu_rate_hz >> 16) & 0xff), ((@imu_rate_hz >> 24) & 0xff), (@frame_width_cells & 0xff), ((@frame_width_cells >> 8) & 0xff), ((@frame_width_cells >> 16) & 0xff), ((@frame_width_cells >> 24) & 0xff), (@diag_verbose_bit & 0xff), ((@diag_verbose_bit >> 8) & 0xff), ((@diag_verbose_bit >> 16) & 0xff), ((@diag_verbose_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class LimxDiagnosticTelemetry
    MAGIC = 1464996612
    attr_accessor :loco_mode_code, :est_height_mm, :imu_pitch_mrad, :batt_voltage_mv, :diag_fault_mask
    def initialize(loco_mode_code = 2, est_height_mm = 615, imu_pitch_mrad = 10, batt_voltage_mv = 50400, diag_fault_mask = 0)
      @loco_mode_code = loco_mode_code; @est_height_mm = est_height_mm; @imu_pitch_mrad = imu_pitch_mrad; @batt_voltage_mv = batt_voltage_mv; @diag_fault_mask = diag_fault_mask
    end
    def self.sample; new; end
    def validate?
      @loco_mode_code.is_a?(Integer) && @loco_mode_code >= 0 && @loco_mode_code <= 5 && @est_height_mm.is_a?(Integer) && @est_height_mm >= 0 && @est_height_mm <= 1200 && @imu_pitch_mrad.is_a?(Integer) && @imu_pitch_mrad >= -1570 && @imu_pitch_mrad <= 1570 && @batt_voltage_mv.is_a?(Integer) && @batt_voltage_mv >= 36000 && @batt_voltage_mv <= 58800 && @diag_fault_mask.is_a?(Integer) && @diag_fault_mask >= 0 && @diag_fault_mask <= 255
    end
    def encode
      return nil unless validate?
      [4, 19, 82, 87, (@loco_mode_code & 0xff), ((@loco_mode_code >> 8) & 0xff), ((@loco_mode_code >> 16) & 0xff), ((@loco_mode_code >> 24) & 0xff), (@est_height_mm & 0xff), ((@est_height_mm >> 8) & 0xff), ((@est_height_mm >> 16) & 0xff), ((@est_height_mm >> 24) & 0xff), (@imu_pitch_mrad & 0xff), ((@imu_pitch_mrad >> 8) & 0xff), ((@imu_pitch_mrad >> 16) & 0xff), ((@imu_pitch_mrad >> 24) & 0xff), (@batt_voltage_mv & 0xff), ((@batt_voltage_mv >> 8) & 0xff), ((@batt_voltage_mv >> 16) & 0xff), ((@batt_voltage_mv >> 24) & 0xff), (@diag_fault_mask & 0xff), ((@diag_fault_mask >> 8) & 0xff), ((@diag_fault_mask >> 16) & 0xff), ((@diag_fault_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class LimxStandLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def switch_locomotion_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class LimxLowLevelMotorClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_robot_cmd(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class LimxImuCalibrationClient
    def initialize(client); @client = client; @next_seq = 1; end
    def trigger_perception_and_calib(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class LimxDiagnosticTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_height_and_diag(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 13
  MUJOCO_NV = 12
  MUJOCO_NU = 6
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "PointFoot::getInstance" => true,
    "PointFoot::init" => true,
    "PointFoot::subscribeRobotState" => true,
    "PointFoot::publishRobotCmd" => true,
    "PointFoot::subscribeImuData" => true,
    "PointFoot::subscribeSensorJoy" => true,
    "PointFoot::subscribeDiagnosticValue" => true,
    "PointFoot::getMotorNumber" => true,
    "WheeledBiped::init" => true,
    "WheeledBiped::publishRobotCmd" => true,
    "WheeledBiped::subscribeRobotState" => true,
    "Humanoid::init" => true,
    "Humanoid::publishRobotCmd" => true,
    "Humanoid::subscribeRobotState" => true,
    "HeightEstimate::Subscribe" => true,
    "SafetyGuard::CheckLimits" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "limxsdk" => true,
    "limxsdk::msg::perception_msgs" => true,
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
