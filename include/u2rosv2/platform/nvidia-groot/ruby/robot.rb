require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-groot.v1".freeze
  DEFAULT_VERSION = 65536
  DEFAULT_PROFILE_ID = 3366076661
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
    "nvidia_groot.version", "nvidia_groot.profile", "nvidia_groot.wire.decode", "nvidia_groot.wire.encode",
    "nvidia_groot.feedback.submit", "nvidia_groot.feedback.take", "nvidia_groot.command.submit", "nvidia_groot.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_GROOT_1_0_0" => 3366076661
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_DROID_OBSERVATION_STATE" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_GR00T_EMBODIMENTTAG_GR1" => 1, "CONST_GR00T_EMBODIMENTTAG_OXE_DROID" => 2, "CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT" => 31, "CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON" => 16,
    "CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST" => 4, "CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES" => 68, "CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE" => 1, "CONST_GR00T_ACTIONCHUNK_MAX_DOF" => 32,
    "CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID" => 24, "CONST_GR00T_EMBODIMENTTAG_UNITREE_G1" => 28, "CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS" => 16, "CONST_GR00T_POLICYMETADATA_INFERENCE_HZ" => 50,
    "CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE" => 0
  }.freeze
  OFFICIAL_RECORDS = [
    "DROID observation.state", "gr00t/ObservationBatch", "gr00t/ActionChunk", "gr00t/PolicyMetadata",
    "gr00t/EmbodimentTag", "gr00t/VideoFrameToken", "gr00t/LanguageInstruction", "gr00t/ProprioState32",
    "gr00t/ActionHorizon16", "gr00t/SafetyActionClamp", "gr00t/GetActionRequest", "gr00t/GetActionResponse",
    "gr00t/EmbodimentStats", "gr00t/ModalityConfig", "gr00t/JointStateFrame", "gr00t/DenoisingSchedule",
    "gr00t/ResetPolicyRequest", "gr00t/ResetPolicyResponse"
  ].freeze
  ROUTES = [
    "/nvidia_groot/read", "/nvidia_groot/publish", "/nvidia_groot/call"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/nvidia_groot/read" => 'feedback',
    "/nvidia_groot/publish" => 'command',
    "/nvidia_groot/call" => 'command',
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
  SAMPLE_FRAME = [0, 0, 0, 0, 0, 0, 0, 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 64, 63, 0, 0, 0, 0, 0, 0, 128, 190, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :eef_9d, num: 0, idx: 1, off: 4, w: 4, big: false, sample: [0, 0, 0, 62] },
    { name: :gripper_position, num: 1, idx: 0, off: 36, w: 4, big: false, sample: [0, 0, 64, 63] },
    { name: :joint_position, num: 2, idx: 1, off: 44, w: 4, big: false, sample: [0, 0, 128, 190] },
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
    def version; @transport ? @transport.call("nvidia_groot.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("nvidia_groot.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("nvidia_groot.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("nvidia_groot.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("nvidia_groot.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("nvidia_groot.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("nvidia_groot.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("nvidia_groot.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 16
  DOMAIN_CONTROL_HZ = 100
  GROOT_POLICY_IDLE = 0
  GROOT_POLICY_WARMUP = 1
  GROOT_POLICY_INFER = 2
  GROOT_EMBODIMENT_GR1 = 1
  GROOT_EMBODIMENT_FRANKA = 2
  GROOT_DIFFUSION_STEPS_4 = 4
  GROOT_CHUNK_READY = 1
  GROOT_SAFETY_CLAMP_ON = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class GrootPolicyConfigCmd
    MAGIC = 1464997121
    attr_accessor :policy_mode_code, :embodiment_id, :denoising_steps, :action_horizon, :safety_clamp_bit
    def initialize(policy_mode_code = 2, embodiment_id = 1, denoising_steps = 4, action_horizon = 16, safety_clamp_bit = 1)
      @policy_mode_code = policy_mode_code; @embodiment_id = embodiment_id; @denoising_steps = denoising_steps; @action_horizon = action_horizon; @safety_clamp_bit = safety_clamp_bit
    end
    def self.sample; new; end
    def validate?
      @policy_mode_code.is_a?(Integer) && @policy_mode_code >= 0 && @policy_mode_code <= 3 && @embodiment_id.is_a?(Integer) && @embodiment_id >= 1 && @embodiment_id <= 16 && @denoising_steps.is_a?(Integer) && @denoising_steps >= 1 && @denoising_steps <= 16 && @action_horizon.is_a?(Integer) && @action_horizon >= 1 && @action_horizon <= 32 && @safety_clamp_bit.is_a?(Integer) && @safety_clamp_bit >= 0 && @safety_clamp_bit <= 1
    end
    def encode
      return nil unless validate?
      [1, 21, 82, 87, (@policy_mode_code & 0xff), ((@policy_mode_code >> 8) & 0xff), ((@policy_mode_code >> 16) & 0xff), ((@policy_mode_code >> 24) & 0xff), (@embodiment_id & 0xff), ((@embodiment_id >> 8) & 0xff), ((@embodiment_id >> 16) & 0xff), ((@embodiment_id >> 24) & 0xff), (@denoising_steps & 0xff), ((@denoising_steps >> 8) & 0xff), ((@denoising_steps >> 16) & 0xff), ((@denoising_steps >> 24) & 0xff), (@action_horizon & 0xff), ((@action_horizon >> 8) & 0xff), ((@action_horizon >> 16) & 0xff), ((@action_horizon >> 24) & 0xff), (@safety_clamp_bit & 0xff), ((@safety_clamp_bit >> 8) & 0xff), ((@safety_clamp_bit >> 16) & 0xff), ((@safety_clamp_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class GrootActionChunkCmd
    MAGIC = 1464997122
    attr_accessor :horizon_step_idx, :dof_channel_idx, :delta_q_mrad, :eef_vel_mm_s, :confidence_permille
    def initialize(horizon_step_idx = 0, dof_channel_idx = 2, delta_q_mrad = 85, eef_vel_mm_s = 220, confidence_permille = 940)
      @horizon_step_idx = horizon_step_idx; @dof_channel_idx = dof_channel_idx; @delta_q_mrad = delta_q_mrad; @eef_vel_mm_s = eef_vel_mm_s; @confidence_permille = confidence_permille
    end
    def self.sample; new; end
    def validate?
      @horizon_step_idx.is_a?(Integer) && @horizon_step_idx >= 0 && @horizon_step_idx <= 15 && @dof_channel_idx.is_a?(Integer) && @dof_channel_idx >= 0 && @dof_channel_idx <= 15 && @delta_q_mrad.is_a?(Integer) && @delta_q_mrad >= -500 && @delta_q_mrad <= 500 && @eef_vel_mm_s.is_a?(Integer) && @eef_vel_mm_s >= -800 && @eef_vel_mm_s <= 800 && @confidence_permille.is_a?(Integer) && @confidence_permille >= 100 && @confidence_permille <= 1000
    end
    def encode
      return nil unless validate?
      [2, 21, 82, 87, (@horizon_step_idx & 0xff), ((@horizon_step_idx >> 8) & 0xff), ((@horizon_step_idx >> 16) & 0xff), ((@horizon_step_idx >> 24) & 0xff), (@dof_channel_idx & 0xff), ((@dof_channel_idx >> 8) & 0xff), ((@dof_channel_idx >> 16) & 0xff), ((@dof_channel_idx >> 24) & 0xff), (@delta_q_mrad & 0xff), ((@delta_q_mrad >> 8) & 0xff), ((@delta_q_mrad >> 16) & 0xff), ((@delta_q_mrad >> 24) & 0xff), (@eef_vel_mm_s & 0xff), ((@eef_vel_mm_s >> 8) & 0xff), ((@eef_vel_mm_s >> 16) & 0xff), ((@eef_vel_mm_s >> 24) & 0xff), (@confidence_permille & 0xff), ((@confidence_permille >> 8) & 0xff), ((@confidence_permille >> 16) & 0xff), ((@confidence_permille >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class GrootObservationTokenCmd
    MAGIC = 1464997123
    attr_accessor :camera_rig_mask, :img_width_px, :img_height_px, :proprio_dim, :prompt_hash_id
    def initialize(camera_rig_mask = 3, img_width_px = 224, img_height_px = 224, proprio_dim = 17, prompt_hash_id = 4201)
      @camera_rig_mask = camera_rig_mask; @img_width_px = img_width_px; @img_height_px = img_height_px; @proprio_dim = proprio_dim; @prompt_hash_id = prompt_hash_id
    end
    def self.sample; new; end
    def validate?
      @camera_rig_mask.is_a?(Integer) && @camera_rig_mask >= 1 && @camera_rig_mask <= 15 && @img_width_px.is_a?(Integer) && @img_width_px >= 64 && @img_width_px <= 1280 && @img_height_px.is_a?(Integer) && @img_height_px >= 64 && @img_height_px <= 720 && @proprio_dim.is_a?(Integer) && @proprio_dim >= 7 && @proprio_dim <= 64 && @prompt_hash_id.is_a?(Integer) && @prompt_hash_id >= 1 && @prompt_hash_id <= 999999
    end
    def encode
      return nil unless validate?
      [3, 21, 82, 87, (@camera_rig_mask & 0xff), ((@camera_rig_mask >> 8) & 0xff), ((@camera_rig_mask >> 16) & 0xff), ((@camera_rig_mask >> 24) & 0xff), (@img_width_px & 0xff), ((@img_width_px >> 8) & 0xff), ((@img_width_px >> 16) & 0xff), ((@img_width_px >> 24) & 0xff), (@img_height_px & 0xff), ((@img_height_px >> 8) & 0xff), ((@img_height_px >> 16) & 0xff), ((@img_height_px >> 24) & 0xff), (@proprio_dim & 0xff), ((@proprio_dim >> 8) & 0xff), ((@proprio_dim >> 16) & 0xff), ((@proprio_dim >> 24) & 0xff), (@prompt_hash_id & 0xff), ((@prompt_hash_id >> 8) & 0xff), ((@prompt_hash_id >> 16) & 0xff), ((@prompt_hash_id >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class GrootInferenceTelemetry
    MAGIC = 1464997124
    attr_accessor :policy_state_code, :infer_latency_us, :active_horizon_len, :proprio_q_mrad, :clamp_triggered_bit
    def initialize(policy_state_code = 2, infer_latency_us = 14500, active_horizon_len = 16, proprio_q_mrad = 410, clamp_triggered_bit = 0)
      @policy_state_code = policy_state_code; @infer_latency_us = infer_latency_us; @active_horizon_len = active_horizon_len; @proprio_q_mrad = proprio_q_mrad; @clamp_triggered_bit = clamp_triggered_bit
    end
    def self.sample; new; end
    def validate?
      @policy_state_code.is_a?(Integer) && @policy_state_code >= 0 && @policy_state_code <= 3 && @infer_latency_us.is_a?(Integer) && @infer_latency_us >= 100 && @infer_latency_us <= 100000 && @active_horizon_len.is_a?(Integer) && @active_horizon_len >= 1 && @active_horizon_len <= 32 && @proprio_q_mrad.is_a?(Integer) && @proprio_q_mrad >= -3142 && @proprio_q_mrad <= 3142 && @clamp_triggered_bit.is_a?(Integer) && @clamp_triggered_bit >= 0 && @clamp_triggered_bit <= 1
    end
    def encode
      return nil unless validate?
      [4, 21, 82, 87, (@policy_state_code & 0xff), ((@policy_state_code >> 8) & 0xff), ((@policy_state_code >> 16) & 0xff), ((@policy_state_code >> 24) & 0xff), (@infer_latency_us & 0xff), ((@infer_latency_us >> 8) & 0xff), ((@infer_latency_us >> 16) & 0xff), ((@infer_latency_us >> 24) & 0xff), (@active_horizon_len & 0xff), ((@active_horizon_len >> 8) & 0xff), ((@active_horizon_len >> 16) & 0xff), ((@active_horizon_len >> 24) & 0xff), (@proprio_q_mrad & 0xff), ((@proprio_q_mrad >> 8) & 0xff), ((@proprio_q_mrad >> 16) & 0xff), ((@proprio_q_mrad >> 24) & 0xff), (@clamp_triggered_bit & 0xff), ((@clamp_triggered_bit >> 8) & 0xff), ((@clamp_triggered_bit >> 16) & 0xff), ((@clamp_triggered_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class GrootPolicyLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def load_and_warmup_policy(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class GrootActionChunkClient
    def initialize(client); @client = client; @next_seq = 1; end
    def validate_and_dispatch_action_chunk(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class GrootObservationTokenClient
    def initialize(client); @client = client; @next_seq = 1; end
    def encode_multi_modal_observation(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class GrootInferenceTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def monitor_policy_latency(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 36
  MUJOCO_NV = 35
  MUJOCO_NU = 29
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "Gr00tPolicy::load_from_pretrained" => true,
    "Gr00tPolicy::get_action" => true,
    "Gr00tPolicy::reset" => true,
    "Gr00tPolicy::get_modality_config" => true,
    "RobotInferenceServer::start" => true,
    "RobotInferenceClient::get_action" => true,
    "ObservationEncoder::encode_video" => true,
    "ObservationEncoder::encode_state" => true,
    "ObservationEncoder::encode_language" => true,
    "ActionHead::denoise_step" => true,
    "ActionHead::unnormalize_action" => true,
    "SafetyFilter::clamp_joint_deltas" => true,
    "Gr00tPolicy::eval_action" => true,
    "RobotInferenceClient::ping" => true,
    "RobotInferenceServer::stop" => true,
    "ActionHead::sample_action" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "gr00t.model.policy" => true,
    "gr00t.eval.service" => true,
    "DROID" => true,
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
