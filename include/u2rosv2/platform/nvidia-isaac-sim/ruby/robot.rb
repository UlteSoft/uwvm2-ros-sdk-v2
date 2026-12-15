require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1".freeze
  DEFAULT_VERSION = 262656
  DEFAULT_PROFILE_ID = 3884460128
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 1
  WIRE_TYPE_COUNT = 1
  OFFICIAL_RECORD_COUNT = 19
  OFFICIAL_CONSTANT_COUNT = 13
  ROUTE_COUNT = 3
  ROUTE_SAMPLE_COUNT = 3
  FEEDBACK_ROUTE_COUNT = 1
  COMMAND_ROUTE_COUNT = 2
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "nvidia_isaac_sim.version", "nvidia_isaac_sim.profile", "nvidia_isaac_sim.wire.decode", "nvidia_isaac_sim.wire.encode",
    "nvidia_isaac_sim.feedback.submit", "nvidia_isaac_sim.feedback.take", "nvidia_isaac_sim.command.submit", "nvidia_isaac_sim.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_ISAAC_SIM_4_2_0" => 3884460128
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_ROSGRAPH_MSGS_CLOCK" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED" => 0, "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING" => 1, "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED" => 2, "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING" => 3,
    "CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE" => 1, "CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ" => 240, "CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED" => 1, "CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH" => 4,
    "CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING" => 4, "CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ" => 60, "CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED" => 1, "CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF" => 21,
    "CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH" => 4
  }.freeze
  OFFICIAL_RECORDS = [
    "rosgraph_msgs/Clock", "Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock", "rosgraph_msgs/msg/Clock", "builtin_interfaces/msg/Time",
    "simulation_interfaces/msg/SimulationState", "simulation_interfaces/srv/SetSimulationState_Request", "simulation_interfaces/srv/SetSimulationState_Response", "simulation_interfaces/srv/StepSimulation_Request",
    "simulation_interfaces/srv/StepSimulation_Response", "simulation_interfaces/srv/GetEntityState_Request", "simulation_interfaces/srv/GetEntityState_Response", "sensor_msgs/msg/JointState",
    "sensor_msgs/msg/Image", "sensor_msgs/msg/PointCloud2", "simulation_interfaces/srv/GetSimulationState_Request", "simulation_interfaces/srv/GetSimulationState_Response",
    "simulation_interfaces/srv/ResetSimulation_Request", "simulation_interfaces/srv/ResetSimulation_Response", "rosgraph_msgs/msg/TopicStatistics"
  ].freeze
  ROUTES = [
    "/nvidia_isaac_sim/read", "/nvidia_isaac_sim/call", "/nvidia_isaac_sim/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/nvidia_isaac_sim/read" => 'feedback',
    "/nvidia_isaac_sim/call" => 'command',
    "/nvidia_isaac_sim/publish" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 5, 0, 0, 0, 160, 172, 185, 3].freeze
  RECORD_FIELDS = [
    { name: :clock_sec, num: 0, idx: 0, off: 4, w: 4, big: false, sample: [5, 0, 0, 0] },
    { name: :clock_nanosec, num: 1, idx: 0, off: 8, w: 4, big: false, sample: [160, 172, 185, 3] },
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
    def version; @transport ? @transport.call("nvidia_isaac_sim.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("nvidia_isaac_sim.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("nvidia_isaac_sim.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("nvidia_isaac_sim.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("nvidia_isaac_sim.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("nvidia_isaac_sim.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("nvidia_isaac_sim.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("nvidia_isaac_sim.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 8
  DOMAIN_CONTROL_HZ = 240
  ISAAC_SIM_TIMELINE_STOP = 0
  ISAAC_SIM_TIMELINE_PLAY = 1
  ISAAC_SIM_TIMELINE_PAUSE = 2
  ISAAC_SIM_CTRL_POSITION = 1
  ISAAC_SIM_CTRL_VELOCITY = 2
  ISAAC_SIM_SENSOR_RGBD = 1
  ISAAC_SIM_PHYSX_GPU = 1
  ISAAC_SIM_STEP_OK = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class IsaacSimStepModeCmd
    MAGIC = 1464997633
    attr_accessor :timeline_state_code, :physx_gpu_bit, :physics_dt_us, :substeps_cnt, :step_frames_cnt
    def initialize(timeline_state_code = 1, physx_gpu_bit = 1, physics_dt_us = 4166, substeps_cnt = 2, step_frames_cnt = 1)
      @timeline_state_code = timeline_state_code; @physx_gpu_bit = physx_gpu_bit; @physics_dt_us = physics_dt_us; @substeps_cnt = substeps_cnt; @step_frames_cnt = step_frames_cnt
    end
    def self.sample; new; end
    def validate?
      @timeline_state_code.is_a?(Integer) && @timeline_state_code >= 0 && @timeline_state_code <= 3 && @physx_gpu_bit.is_a?(Integer) && @physx_gpu_bit >= 0 && @physx_gpu_bit <= 1 && @physics_dt_us.is_a?(Integer) && @physics_dt_us >= 1000 && @physics_dt_us <= 50000 && @substeps_cnt.is_a?(Integer) && @substeps_cnt >= 1 && @substeps_cnt <= 32 && @step_frames_cnt.is_a?(Integer) && @step_frames_cnt >= 0 && @step_frames_cnt <= 1000
    end
    def encode
      return nil unless validate?
      [1, 23, 82, 87, (@timeline_state_code & 0xff), ((@timeline_state_code >> 8) & 0xff), ((@timeline_state_code >> 16) & 0xff), ((@timeline_state_code >> 24) & 0xff), (@physx_gpu_bit & 0xff), ((@physx_gpu_bit >> 8) & 0xff), ((@physx_gpu_bit >> 16) & 0xff), ((@physx_gpu_bit >> 24) & 0xff), (@physics_dt_us & 0xff), ((@physics_dt_us >> 8) & 0xff), ((@physics_dt_us >> 16) & 0xff), ((@physics_dt_us >> 24) & 0xff), (@substeps_cnt & 0xff), ((@substeps_cnt >> 8) & 0xff), ((@substeps_cnt >> 16) & 0xff), ((@substeps_cnt >> 24) & 0xff), (@step_frames_cnt & 0xff), ((@step_frames_cnt >> 8) & 0xff), ((@step_frames_cnt >> 16) & 0xff), ((@step_frames_cnt >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class IsaacSimArticulationCmd
    MAGIC = 1464997634
    attr_accessor :drive_mode_code, :joint_index, :target_pos_mrad, :target_vel_mrad_s, :max_effort_mnm
    def initialize(drive_mode_code = 1, joint_index = 3, target_pos_mrad = 785, target_vel_mrad_s = 1200, max_effort_mnm = 25000)
      @drive_mode_code = drive_mode_code; @joint_index = joint_index; @target_pos_mrad = target_pos_mrad; @target_vel_mrad_s = target_vel_mrad_s; @max_effort_mnm = max_effort_mnm
    end
    def self.sample; new; end
    def validate?
      @drive_mode_code.is_a?(Integer) && @drive_mode_code >= 1 && @drive_mode_code <= 3 && @joint_index.is_a?(Integer) && @joint_index >= 0 && @joint_index <= 31 && @target_pos_mrad.is_a?(Integer) && @target_pos_mrad >= -3142 && @target_pos_mrad <= 3142 && @target_vel_mrad_s.is_a?(Integer) && @target_vel_mrad_s >= -8000 && @target_vel_mrad_s <= 8000 && @max_effort_mnm.is_a?(Integer) && @max_effort_mnm >= 0 && @max_effort_mnm <= 200000
    end
    def encode
      return nil unless validate?
      [2, 23, 82, 87, (@drive_mode_code & 0xff), ((@drive_mode_code >> 8) & 0xff), ((@drive_mode_code >> 16) & 0xff), ((@drive_mode_code >> 24) & 0xff), (@joint_index & 0xff), ((@joint_index >> 8) & 0xff), ((@joint_index >> 16) & 0xff), ((@joint_index >> 24) & 0xff), (@target_pos_mrad & 0xff), ((@target_pos_mrad >> 8) & 0xff), ((@target_pos_mrad >> 16) & 0xff), ((@target_pos_mrad >> 24) & 0xff), (@target_vel_mrad_s & 0xff), ((@target_vel_mrad_s >> 8) & 0xff), ((@target_vel_mrad_s >> 16) & 0xff), ((@target_vel_mrad_s >> 24) & 0xff), (@max_effort_mnm & 0xff), ((@max_effort_mnm >> 8) & 0xff), ((@max_effort_mnm >> 16) & 0xff), ((@max_effort_mnm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class IsaacSimSensorRigCmd
    MAGIC = 1464997635
    attr_accessor :rtx_lidar_enable, :rgbd_camera_enable, :render_width_px, :render_height_px, :publish_fps_hz
    def initialize(rtx_lidar_enable = 1, rgbd_camera_enable = 1, render_width_px = 640, render_height_px = 480, publish_fps_hz = 30)
      @rtx_lidar_enable = rtx_lidar_enable; @rgbd_camera_enable = rgbd_camera_enable; @render_width_px = render_width_px; @render_height_px = render_height_px; @publish_fps_hz = publish_fps_hz
    end
    def self.sample; new; end
    def validate?
      @rtx_lidar_enable.is_a?(Integer) && @rtx_lidar_enable >= 0 && @rtx_lidar_enable <= 1 && @rgbd_camera_enable.is_a?(Integer) && @rgbd_camera_enable >= 0 && @rgbd_camera_enable <= 1 && @render_width_px.is_a?(Integer) && @render_width_px >= 64 && @render_width_px <= 1920 && @render_height_px.is_a?(Integer) && @render_height_px >= 64 && @render_height_px <= 1080 && @publish_fps_hz.is_a?(Integer) && @publish_fps_hz >= 5 && @publish_fps_hz <= 120
    end
    def encode
      return nil unless validate?
      [3, 23, 82, 87, (@rtx_lidar_enable & 0xff), ((@rtx_lidar_enable >> 8) & 0xff), ((@rtx_lidar_enable >> 16) & 0xff), ((@rtx_lidar_enable >> 24) & 0xff), (@rgbd_camera_enable & 0xff), ((@rgbd_camera_enable >> 8) & 0xff), ((@rgbd_camera_enable >> 16) & 0xff), ((@rgbd_camera_enable >> 24) & 0xff), (@render_width_px & 0xff), ((@render_width_px >> 8) & 0xff), ((@render_width_px >> 16) & 0xff), ((@render_width_px >> 24) & 0xff), (@render_height_px & 0xff), ((@render_height_px >> 8) & 0xff), ((@render_height_px >> 16) & 0xff), ((@render_height_px >> 24) & 0xff), (@publish_fps_hz & 0xff), ((@publish_fps_hz >> 8) & 0xff), ((@publish_fps_hz >> 16) & 0xff), ((@publish_fps_hz >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class IsaacSimPhysicsTelemetry
    MAGIC = 1464997636
    attr_accessor :timeline_state_code, :sim_sec, :sim_subsec_us, :physx_step_us, :active_contacts
    def initialize(timeline_state_code = 1, sim_sec = 42, sim_subsec_us = 50000, physx_step_us = 1250, active_contacts = 4)
      @timeline_state_code = timeline_state_code; @sim_sec = sim_sec; @sim_subsec_us = sim_subsec_us; @physx_step_us = physx_step_us; @active_contacts = active_contacts
    end
    def self.sample; new; end
    def validate?
      @timeline_state_code.is_a?(Integer) && @timeline_state_code >= 0 && @timeline_state_code <= 3 && @sim_sec.is_a?(Integer) && @sim_sec >= 0 && @sim_sec <= 8640000 && @sim_subsec_us.is_a?(Integer) && @sim_subsec_us >= 0 && @sim_subsec_us <= 999999 && @physx_step_us.is_a?(Integer) && @physx_step_us >= 10 && @physx_step_us <= 50000 && @active_contacts.is_a?(Integer) && @active_contacts >= 0 && @active_contacts <= 10000
    end
    def encode
      return nil unless validate?
      [4, 23, 82, 87, (@timeline_state_code & 0xff), ((@timeline_state_code >> 8) & 0xff), ((@timeline_state_code >> 16) & 0xff), ((@timeline_state_code >> 24) & 0xff), (@sim_sec & 0xff), ((@sim_sec >> 8) & 0xff), ((@sim_sec >> 16) & 0xff), ((@sim_sec >> 24) & 0xff), (@sim_subsec_us & 0xff), ((@sim_subsec_us >> 8) & 0xff), ((@sim_subsec_us >> 16) & 0xff), ((@sim_subsec_us >> 24) & 0xff), (@physx_step_us & 0xff), ((@physx_step_us >> 8) & 0xff), ((@physx_step_us >> 16) & 0xff), ((@physx_step_us >> 24) & 0xff), (@active_contacts & 0xff), ((@active_contacts >> 8) & 0xff), ((@active_contacts >> 16) & 0xff), ((@active_contacts >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class IsaacSimTimelineClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_simulation_timeline(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class IsaacSimArticulationClient
    def initialize(client); @client = client; @next_seq = 1; end
    def command_articulation_joints(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class IsaacSimSensorCaptureClient
    def initialize(client); @client = client; @next_seq = 1; end
    def configure_rtx_sensor_rig(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class IsaacSimPhysicsTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_sim_clock_telemetry(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 28
  MUJOCO_NV = 27
  MUJOCO_NU = 21
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "SimulationContext::play" => true,
    "SimulationContext::pause" => true,
    "SimulationContext::step" => true,
    "SimulationContext::reset" => true,
    "Articulation::apply_action" => true,
    "Articulation::get_joint_positions" => true,
    "Articulation::get_joint_velocities" => true,
    "Articulation::set_joint_gains" => true,
    "RtxLidar::initialize" => true,
    "RtxLidar::attach_ros2_publisher" => true,
    "Camera::initialize" => true,
    "OmniGraphRos2Clock::publish_sim_time" => true,
    "SimulationContext::stop" => true,
    "Articulation::get_applied_actions" => true,
    "Articulation::set_joint_positions" => true,
    "OmniGraphRos2Clock::reset" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "simulation_interfaces" => true,
    "rosgraph_msgs" => true,
    "omni.isaac.ros2_bridge" => true,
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
