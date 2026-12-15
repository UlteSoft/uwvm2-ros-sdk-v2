require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.unitree.v1".freeze
  DEFAULT_VERSION = 131072
  DEFAULT_PROFILE_ID = 3146355910
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 1
  WIRE_TYPE_COUNT = 3
  OFFICIAL_RECORD_COUNT = 43
  OFFICIAL_CONSTANT_COUNT = 12
  ROUTE_COUNT = 3
  ROUTE_SAMPLE_COUNT = 3
  FEEDBACK_ROUTE_COUNT = 1
  COMMAND_ROUTE_COUNT = 2
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "unitree.version", "unitree.profile", "unitree.wire.decode", "unitree.wire.encode",
    "unitree.feedback.submit", "unitree.feedback.take", "unitree.command.submit", "unitree.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_UNITREE_ROS2_2_0_0" => 3146355910
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_UNITREE_GO_BMSSTATE" => 1, "WIRE_TYPE_UNITREE_GO_IMUSTATE" => 2, "WIRE_TYPE_UNITREE_GO_AUXFLOAT32" => 3
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES" => 1054, "CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES" => 44, "CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT" => 20, "CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES" => 1987,
    "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP" => 1001, "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND" => 1002, "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP" => 1004, "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN" => 1005,
    "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE" => 1008, "CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT" => 1009, "CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT" => 20, "CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT" => 8
  }.freeze
  OFFICIAL_RECORDS = [
    "unitree_api/msg/Request", "unitree_api/msg/RequestHeader", "unitree_api/msg/RequestIdentity", "unitree_api/msg/RequestLease",
    "unitree_api/msg/RequestPolicy", "unitree_api/msg/Response", "unitree_api/msg/ResponseHeader", "unitree_api/msg/ResponseStatus",
    "unitree_go/msg/AudioData", "unitree_go/msg/BmsCmd", "unitree_go/msg/BmsState", "unitree_go/msg/Error",
    "unitree_go/msg/Go2FrontVideoData", "unitree_go/msg/HeightMap", "unitree_go/msg/IMUState", "unitree_go/msg/InterfaceConfig",
    "unitree_go/msg/LidarState", "unitree_go/msg/LowCmd", "unitree_go/msg/LowState", "unitree_go/msg/MotorCmd",
    "unitree_go/msg/MotorCmds", "unitree_go/msg/MotorState", "unitree_go/msg/MotorStates", "unitree_go/msg/PathPoint",
    "unitree_go/msg/Req", "unitree_go/msg/Res", "unitree_go/msg/SportModeCmd", "unitree_go/msg/SportModeState",
    "unitree_go/msg/TimeSpec", "unitree_go/msg/UwbState", "unitree_go/msg/UwbSwitch", "unitree_go/msg/WirelessController",
    "unitree_hg/msg/BmsCmd", "unitree_hg/msg/BmsState", "unitree_hg/msg/HandCmd", "unitree_hg/msg/HandState",
    "unitree_hg/msg/IMUState", "unitree_hg/msg/LowCmd", "unitree_hg/msg/LowState", "unitree_hg/msg/MainBoardState",
    "unitree_hg/msg/MotorCmd", "unitree_hg/msg/MotorState", "unitree_hg/msg/PressSensorState"
  ].freeze
  ROUTES = [
    "/unitree/read", "/unitree/call", "/unitree/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/unitree/read" => 'feedback',
    "/unitree/call" => 'command',
    "/unitree/publish" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 0, 0, 85, 30, 251, 255, 255, 42, 0, 0, 0, 0, 0, 0, 0, 140, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :soc, num: 3, idx: 0, off: 7, w: 1, big: false, sample: [85] },
    { name: :current, num: 4, idx: 0, off: 8, w: 4, big: false, sample: [30, 251, 255, 255] },
    { name: :cycle, num: 5, idx: 0, off: 12, w: 2, big: false, sample: [42, 0] },
    { name: :cell_vol, num: 8, idx: 1, off: 20, w: 2, big: false, sample: [140, 15] },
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
    def version; @transport ? @transport.call("unitree.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("unitree.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("unitree.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("unitree.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("unitree.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("unitree.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("unitree.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("unitree.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 20
  DOMAIN_CONTROL_HZ = 1000
  UNITREE_SPORT_DAMP = 1001
  UNITREE_SPORT_BALANCE_STAND = 1002
  UNITREE_SPORT_STAND_UP = 1004
  UNITREE_SPORT_SIT = 1009
  UNITREE_SPORT_SPEED_LEVEL = 1015
  UNITREE_MOTOR_POS_STOP = 21460000
  UNITREE_VUI_GREEN = 2
  UNITREE_BMS_ACTIVE = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class UnitreeSportModeCmd
    MAGIC = 1465000193
    attr_accessor :sport_api_id, :speed_level, :vx_mm_s, :vy_mm_s, :vyaw_mrad_s
    def initialize(sport_api_id = 1004, speed_level = 1, vx_mm_s = 800, vy_mm_s = 0, vyaw_mrad_s = 500)
      @sport_api_id = sport_api_id; @speed_level = speed_level; @vx_mm_s = vx_mm_s; @vy_mm_s = vy_mm_s; @vyaw_mrad_s = vyaw_mrad_s
    end
    def self.sample; new; end
    def validate?
      @sport_api_id.is_a?(Integer) && @sport_api_id >= 1001 && @sport_api_id <= 1050 && @speed_level.is_a?(Integer) && @speed_level >= -1 && @speed_level <= 1 && @vx_mm_s.is_a?(Integer) && @vx_mm_s >= -2500 && @vx_mm_s <= 3500 && @vy_mm_s.is_a?(Integer) && @vy_mm_s >= -1500 && @vy_mm_s <= 1500 && @vyaw_mrad_s.is_a?(Integer) && @vyaw_mrad_s >= -4000 && @vyaw_mrad_s <= 4000
    end
    def encode
      return nil unless validate?
      [1, 33, 82, 87, (@sport_api_id & 0xff), ((@sport_api_id >> 8) & 0xff), ((@sport_api_id >> 16) & 0xff), ((@sport_api_id >> 24) & 0xff), (@speed_level & 0xff), ((@speed_level >> 8) & 0xff), ((@speed_level >> 16) & 0xff), ((@speed_level >> 24) & 0xff), (@vx_mm_s & 0xff), ((@vx_mm_s >> 8) & 0xff), ((@vx_mm_s >> 16) & 0xff), ((@vx_mm_s >> 24) & 0xff), (@vy_mm_s & 0xff), ((@vy_mm_s >> 8) & 0xff), ((@vy_mm_s >> 16) & 0xff), ((@vy_mm_s >> 24) & 0xff), (@vyaw_mrad_s & 0xff), ((@vyaw_mrad_s >> 8) & 0xff), ((@vyaw_mrad_s >> 16) & 0xff), ((@vyaw_mrad_s >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class UnitreeLowMotorCmd
    MAGIC = 1465000194
    attr_accessor :motor_index, :q_mrad, :dq_mrad_s, :tau_mnm, :kp_milli
    def initialize(motor_index = 0, q_mrad = 125, dq_mrad_s = 600, tau_mnm = 3200, kp_milli = 20000)
      @motor_index = motor_index; @q_mrad = q_mrad; @dq_mrad_s = dq_mrad_s; @tau_mnm = tau_mnm; @kp_milli = kp_milli
    end
    def self.sample; new; end
    def validate?
      @motor_index.is_a?(Integer) && @motor_index >= 0 && @motor_index <= 19 && @q_mrad.is_a?(Integer) && @q_mrad >= -3142 && @q_mrad <= 3142 && @dq_mrad_s.is_a?(Integer) && @dq_mrad_s >= -12000 && @dq_mrad_s <= 12000 && @tau_mnm.is_a?(Integer) && @tau_mnm >= -45000 && @tau_mnm <= 45000 && @kp_milli.is_a?(Integer) && @kp_milli >= 0 && @kp_milli <= 200000
    end
    def encode
      return nil unless validate?
      [2, 33, 82, 87, (@motor_index & 0xff), ((@motor_index >> 8) & 0xff), ((@motor_index >> 16) & 0xff), ((@motor_index >> 24) & 0xff), (@q_mrad & 0xff), ((@q_mrad >> 8) & 0xff), ((@q_mrad >> 16) & 0xff), ((@q_mrad >> 24) & 0xff), (@dq_mrad_s & 0xff), ((@dq_mrad_s >> 8) & 0xff), ((@dq_mrad_s >> 16) & 0xff), ((@dq_mrad_s >> 24) & 0xff), (@tau_mnm & 0xff), ((@tau_mnm >> 8) & 0xff), ((@tau_mnm >> 16) & 0xff), ((@tau_mnm >> 24) & 0xff), (@kp_milli & 0xff), ((@kp_milli >> 8) & 0xff), ((@kp_milli >> 16) & 0xff), ((@kp_milli >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class UnitreeVuiAvoidCmd
    MAGIC = 1465000195
    attr_accessor :vui_volume_lvl, :led_brightness, :led_color_code, :avoid_enable_bit, :radar_freq_hz
    def initialize(vui_volume_lvl = 6, led_brightness = 8, led_color_code = 2, avoid_enable_bit = 1, radar_freq_hz = 15)
      @vui_volume_lvl = vui_volume_lvl; @led_brightness = led_brightness; @led_color_code = led_color_code; @avoid_enable_bit = avoid_enable_bit; @radar_freq_hz = radar_freq_hz
    end
    def self.sample; new; end
    def validate?
      @vui_volume_lvl.is_a?(Integer) && @vui_volume_lvl >= 0 && @vui_volume_lvl <= 10 && @led_brightness.is_a?(Integer) && @led_brightness >= 0 && @led_brightness <= 10 && @led_color_code.is_a?(Integer) && @led_color_code >= 0 && @led_color_code <= 6 && @avoid_enable_bit.is_a?(Integer) && @avoid_enable_bit >= 0 && @avoid_enable_bit <= 1 && @radar_freq_hz.is_a?(Integer) && @radar_freq_hz >= 5 && @radar_freq_hz <= 30
    end
    def encode
      return nil unless validate?
      [3, 33, 82, 87, (@vui_volume_lvl & 0xff), ((@vui_volume_lvl >> 8) & 0xff), ((@vui_volume_lvl >> 16) & 0xff), ((@vui_volume_lvl >> 24) & 0xff), (@led_brightness & 0xff), ((@led_brightness >> 8) & 0xff), ((@led_brightness >> 16) & 0xff), ((@led_brightness >> 24) & 0xff), (@led_color_code & 0xff), ((@led_color_code >> 8) & 0xff), ((@led_color_code >> 16) & 0xff), ((@led_color_code >> 24) & 0xff), (@avoid_enable_bit & 0xff), ((@avoid_enable_bit >> 8) & 0xff), ((@avoid_enable_bit >> 16) & 0xff), ((@avoid_enable_bit >> 24) & 0xff), (@radar_freq_hz & 0xff), ((@radar_freq_hz >> 8) & 0xff), ((@radar_freq_hz >> 16) & 0xff), ((@radar_freq_hz >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class UnitreeBmsSportTelemetry
    MAGIC = 1465000196
    attr_accessor :bms_soc_pct, :bms_current_ma, :bms_cycle_cnt, :cell_temp_c, :tick_ms
    def initialize(bms_soc_pct = 92, bms_current_ma = -4200, bms_cycle_cnt = 38, cell_temp_c = 29, tick_ms = 41347)
      @bms_soc_pct = bms_soc_pct; @bms_current_ma = bms_current_ma; @bms_cycle_cnt = bms_cycle_cnt; @cell_temp_c = cell_temp_c; @tick_ms = tick_ms
    end
    def self.sample; new; end
    def validate?
      @bms_soc_pct.is_a?(Integer) && @bms_soc_pct >= 0 && @bms_soc_pct <= 100 && @bms_current_ma.is_a?(Integer) && @bms_current_ma >= -60000 && @bms_current_ma <= 60000 && @bms_cycle_cnt.is_a?(Integer) && @bms_cycle_cnt >= 0 && @bms_cycle_cnt <= 5000 && @cell_temp_c.is_a?(Integer) && @cell_temp_c >= -20 && @cell_temp_c <= 80 && @tick_ms.is_a?(Integer) && @tick_ms >= 0 && @tick_ms <= 10000000
    end
    def encode
      return nil unless validate?
      [4, 33, 82, 87, (@bms_soc_pct & 0xff), ((@bms_soc_pct >> 8) & 0xff), ((@bms_soc_pct >> 16) & 0xff), ((@bms_soc_pct >> 24) & 0xff), (@bms_current_ma & 0xff), ((@bms_current_ma >> 8) & 0xff), ((@bms_current_ma >> 16) & 0xff), ((@bms_current_ma >> 24) & 0xff), (@bms_cycle_cnt & 0xff), ((@bms_cycle_cnt >> 8) & 0xff), ((@bms_cycle_cnt >> 16) & 0xff), ((@bms_cycle_cnt >> 24) & 0xff), (@cell_temp_c & 0xff), ((@cell_temp_c >> 8) & 0xff), ((@cell_temp_c >> 16) & 0xff), ((@cell_temp_c >> 24) & 0xff), (@tick_ms & 0xff), ((@tick_ms >> 8) & 0xff), ((@tick_ms >> 16) & 0xff), ((@tick_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class UnitreeSportClient
    def initialize(client); @client = client; @next_seq = 1; end
    def call_sport_api_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class UnitreeLowLevelMotorClient
    def initialize(client); @client = client; @next_seq = 1; end
    def publish_low_cmd_motor(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class UnitreeVuiObstacleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def configure_vui_and_avoidance(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class UnitreeBmsTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_bms_and_sport_state(cmd)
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
    "SportClient::Init" => true,
    "SportClient::Damp" => true,
    "SportClient::BalanceStand" => true,
    "SportClient::StandUp" => true,
    "SportClient::StandDown" => true,
    "SportClient::Move" => true,
    "SportClient::Sit" => true,
    "SportClient::RecoveryStand" => true,
    "SportClient::SpeedLevel" => true,
    "VuiClient::SetBrightness" => true,
    "VuiClient::SetVolume" => true,
    "ObstaclesAvoidClient::SwitchSet" => true,
    "LowClient::PublishLowCmd" => true,
    "LowStateSubscriber::Read" => true,
    "BmsStateSubscriber::Read" => true,
    "ImuStateSubscriber::Read" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "unitree_api" => true,
    "unitree_go" => true,
    "unitree_hg" => true,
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
