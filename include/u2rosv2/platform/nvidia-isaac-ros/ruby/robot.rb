require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1".freeze
  DEFAULT_VERSION = 196864
  DEFAULT_PROFILE_ID = 3259767355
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
    "nvidia_isaac_ros.version", "nvidia_isaac_ros.profile", "nvidia_isaac_ros.wire.decode", "nvidia_isaac_ros.wire.encode",
    "nvidia_isaac_ros.feedback.submit", "nvidia_isaac_ros.feedback.take", "nvidia_isaac_ros.command.submit", "nvidia_isaac_ros.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_ISAAC_ROS_3_1_0" => 3259767355
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN" => 0, "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS" => 1, "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED" => 2, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32" => 9,
    "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8" => 2, "CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST" => 1000, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT" => 2, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED" => 1,
    "CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST" => 3, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64" => 10, "CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32" => 5, "CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED" => 0,
    "CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST" => 0
  }.freeze
  OFFICIAL_RECORDS = [
    "isaac_ros_tensor_list_interfaces/TensorShape", "isaac_ros_tensor_list_interfaces/msg/TensorShape", "isaac_ros_tensor_list_interfaces/msg/Tensor", "isaac_ros_tensor_list_interfaces/msg/TensorList",
    "isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus", "isaac_ros_visual_slam_interfaces/srv/Reset_Request", "isaac_ros_visual_slam_interfaces/srv/Reset_Response", "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request",
    "isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response", "isaac_ros_apriltag_interfaces/msg/AprilTagDetection", "isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray", "nvblox_msgs/msg/DistanceMapSlice",
    "nvblox_msgs/msg/Mesh", "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request", "isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response", "nvblox_msgs/srv/FilePath_Request",
    "nvblox_msgs/srv/FilePath_Response", "isaac_ros_apriltag_interfaces/msg/AprilTagInfo"
  ].freeze
  ROUTES = [
    "/nvidia_isaac_ros/read", "/nvidia_isaac_ros/call", "/nvidia_isaac_ros/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/nvidia_isaac_ros/read" => 'feedback',
    "/nvidia_isaac_ros/call" => 'command',
    "/nvidia_isaac_ros/publish" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 128, 2, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :rank, num: 0, idx: 0, off: 4, w: 1, big: false, sample: [2] },
    { name: :dims, num: 1, idx: 1, off: 16, w: 4, big: false, sample: [128, 2, 0, 0] },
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
    def version; @transport ? @transport.call("nvidia_isaac_ros.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("nvidia_isaac_ros.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("nvidia_isaac_ros.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("nvidia_isaac_ros.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("nvidia_isaac_ros.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("nvidia_isaac_ros.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("nvidia_isaac_ros.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("nvidia_isaac_ros.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 8
  DOMAIN_CONTROL_HZ = 120
  NITROS_GRAPH_UNCONFIGURED = 1
  NITROS_GRAPH_ACTIVE = 3
  NITROS_GPU_ZERO_COPY = 1
  VSLAM_TRACKING_OK = 1
  VSLAM_TRACKING_LOST = 2
  NVBLOX_ESDF_READY = 1
  APRILTAG_DETECTOR_ON = 1
  ISAAC_ROS_SUCCESS = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class NitrosGraphConfigCmd
    MAGIC = 1464997377
    attr_accessor :graph_state_req, :zero_copy_gpu_bit, :pool_slots_cnt, :cuda_device_idx, :fps_target_hz
    def initialize(graph_state_req = 3, zero_copy_gpu_bit = 1, pool_slots_cnt = 32, cuda_device_idx = 0, fps_target_hz = 60)
      @graph_state_req = graph_state_req; @zero_copy_gpu_bit = zero_copy_gpu_bit; @pool_slots_cnt = pool_slots_cnt; @cuda_device_idx = cuda_device_idx; @fps_target_hz = fps_target_hz
    end
    def self.sample; new; end
    def validate?
      @graph_state_req.is_a?(Integer) && @graph_state_req >= 1 && @graph_state_req <= 4 && @zero_copy_gpu_bit.is_a?(Integer) && @zero_copy_gpu_bit >= 0 && @zero_copy_gpu_bit <= 1 && @pool_slots_cnt.is_a?(Integer) && @pool_slots_cnt >= 4 && @pool_slots_cnt <= 128 && @cuda_device_idx.is_a?(Integer) && @cuda_device_idx >= 0 && @cuda_device_idx <= 7 && @fps_target_hz.is_a?(Integer) && @fps_target_hz >= 10 && @fps_target_hz <= 240
    end
    def encode
      return nil unless validate?
      [1, 22, 82, 87, (@graph_state_req & 0xff), ((@graph_state_req >> 8) & 0xff), ((@graph_state_req >> 16) & 0xff), ((@graph_state_req >> 24) & 0xff), (@zero_copy_gpu_bit & 0xff), ((@zero_copy_gpu_bit >> 8) & 0xff), ((@zero_copy_gpu_bit >> 16) & 0xff), ((@zero_copy_gpu_bit >> 24) & 0xff), (@pool_slots_cnt & 0xff), ((@pool_slots_cnt >> 8) & 0xff), ((@pool_slots_cnt >> 16) & 0xff), ((@pool_slots_cnt >> 24) & 0xff), (@cuda_device_idx & 0xff), ((@cuda_device_idx >> 8) & 0xff), ((@cuda_device_idx >> 16) & 0xff), ((@cuda_device_idx >> 24) & 0xff), (@fps_target_hz & 0xff), ((@fps_target_hz >> 8) & 0xff), ((@fps_target_hz >> 16) & 0xff), ((@fps_target_hz >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class VisualSlamPoseQueryCmd
    MAGIC = 1464997378
    attr_accessor :tracking_op_code, :imu_fusion_bit, :init_x_mm, :init_y_mm, :init_yaw_mrad
    def initialize(tracking_op_code = 1, imu_fusion_bit = 1, init_x_mm = 0, init_y_mm = 0, init_yaw_mrad = 0)
      @tracking_op_code = tracking_op_code; @imu_fusion_bit = imu_fusion_bit; @init_x_mm = init_x_mm; @init_y_mm = init_y_mm; @init_yaw_mrad = init_yaw_mrad
    end
    def self.sample; new; end
    def validate?
      @tracking_op_code.is_a?(Integer) && @tracking_op_code >= 0 && @tracking_op_code <= 4 && @imu_fusion_bit.is_a?(Integer) && @imu_fusion_bit >= 0 && @imu_fusion_bit <= 1 && @init_x_mm.is_a?(Integer) && @init_x_mm >= -100000 && @init_x_mm <= 100000 && @init_y_mm.is_a?(Integer) && @init_y_mm >= -100000 && @init_y_mm <= 100000 && @init_yaw_mrad.is_a?(Integer) && @init_yaw_mrad >= -3142 && @init_yaw_mrad <= 3142
    end
    def encode
      return nil unless validate?
      [2, 22, 82, 87, (@tracking_op_code & 0xff), ((@tracking_op_code >> 8) & 0xff), ((@tracking_op_code >> 16) & 0xff), ((@tracking_op_code >> 24) & 0xff), (@imu_fusion_bit & 0xff), ((@imu_fusion_bit >> 8) & 0xff), ((@imu_fusion_bit >> 16) & 0xff), ((@imu_fusion_bit >> 24) & 0xff), (@init_x_mm & 0xff), ((@init_x_mm >> 8) & 0xff), ((@init_x_mm >> 16) & 0xff), ((@init_x_mm >> 24) & 0xff), (@init_y_mm & 0xff), ((@init_y_mm >> 8) & 0xff), ((@init_y_mm >> 16) & 0xff), ((@init_y_mm >> 24) & 0xff), (@init_yaw_mrad & 0xff), ((@init_yaw_mrad >> 8) & 0xff), ((@init_yaw_mrad >> 16) & 0xff), ((@init_yaw_mrad >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class NvbloxMeshSliceCmd
    MAGIC = 1464997379
    attr_accessor :esdf_slice_enable, :voxel_size_mm, :slice_height_mm, :clear_radius_mm, :mesh_rate_hz
    def initialize(esdf_slice_enable = 1, voxel_size_mm = 50, slice_height_mm = 450, clear_radius_mm = 8000, mesh_rate_hz = 10)
      @esdf_slice_enable = esdf_slice_enable; @voxel_size_mm = voxel_size_mm; @slice_height_mm = slice_height_mm; @clear_radius_mm = clear_radius_mm; @mesh_rate_hz = mesh_rate_hz
    end
    def self.sample; new; end
    def validate?
      @esdf_slice_enable.is_a?(Integer) && @esdf_slice_enable >= 0 && @esdf_slice_enable <= 1 && @voxel_size_mm.is_a?(Integer) && @voxel_size_mm >= 10 && @voxel_size_mm <= 500 && @slice_height_mm.is_a?(Integer) && @slice_height_mm >= -500 && @slice_height_mm <= 3000 && @clear_radius_mm.is_a?(Integer) && @clear_radius_mm >= 500 && @clear_radius_mm <= 50000 && @mesh_rate_hz.is_a?(Integer) && @mesh_rate_hz >= 1 && @mesh_rate_hz <= 60
    end
    def encode
      return nil unless validate?
      [3, 22, 82, 87, (@esdf_slice_enable & 0xff), ((@esdf_slice_enable >> 8) & 0xff), ((@esdf_slice_enable >> 16) & 0xff), ((@esdf_slice_enable >> 24) & 0xff), (@voxel_size_mm & 0xff), ((@voxel_size_mm >> 8) & 0xff), ((@voxel_size_mm >> 16) & 0xff), ((@voxel_size_mm >> 24) & 0xff), (@slice_height_mm & 0xff), ((@slice_height_mm >> 8) & 0xff), ((@slice_height_mm >> 16) & 0xff), ((@slice_height_mm >> 24) & 0xff), (@clear_radius_mm & 0xff), ((@clear_radius_mm >> 8) & 0xff), ((@clear_radius_mm >> 16) & 0xff), ((@clear_radius_mm >> 24) & 0xff), (@mesh_rate_hz & 0xff), ((@mesh_rate_hz >> 8) & 0xff), ((@mesh_rate_hz >> 16) & 0xff), ((@mesh_rate_hz >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class NitrosPerfTelemetry
    MAGIC = 1464997380
    attr_accessor :vslam_state_code, :tracked_features, :tensor_height_px, :tensor_width_px, :pipeline_lat_us
    def initialize(vslam_state_code = 1, tracked_features = 420, tensor_height_px = 480, tensor_width_px = 640, pipeline_lat_us = 4800)
      @vslam_state_code = vslam_state_code; @tracked_features = tracked_features; @tensor_height_px = tensor_height_px; @tensor_width_px = tensor_width_px; @pipeline_lat_us = pipeline_lat_us
    end
    def self.sample; new; end
    def validate?
      @vslam_state_code.is_a?(Integer) && @vslam_state_code >= 0 && @vslam_state_code <= 4 && @tracked_features.is_a?(Integer) && @tracked_features >= 0 && @tracked_features <= 8192 && @tensor_height_px.is_a?(Integer) && @tensor_height_px >= 64 && @tensor_height_px <= 4096 && @tensor_width_px.is_a?(Integer) && @tensor_width_px >= 64 && @tensor_width_px <= 4096 && @pipeline_lat_us.is_a?(Integer) && @pipeline_lat_us >= 100 && @pipeline_lat_us <= 100000
    end
    def encode
      return nil unless validate?
      [4, 22, 82, 87, (@vslam_state_code & 0xff), ((@vslam_state_code >> 8) & 0xff), ((@vslam_state_code >> 16) & 0xff), ((@vslam_state_code >> 24) & 0xff), (@tracked_features & 0xff), ((@tracked_features >> 8) & 0xff), ((@tracked_features >> 16) & 0xff), ((@tracked_features >> 24) & 0xff), (@tensor_height_px & 0xff), ((@tensor_height_px >> 8) & 0xff), ((@tensor_height_px >> 16) & 0xff), ((@tensor_height_px >> 24) & 0xff), (@tensor_width_px & 0xff), ((@tensor_width_px >> 8) & 0xff), ((@tensor_width_px >> 16) & 0xff), ((@tensor_width_px >> 24) & 0xff), (@pipeline_lat_us & 0xff), ((@pipeline_lat_us >> 8) & 0xff), ((@pipeline_lat_us >> 16) & 0xff), ((@pipeline_lat_us >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class NitrosGraphLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def activate_nitros_pipeline(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class VisualSlamTrackingClient
    def initialize(client); @client = client; @next_seq = 1; end
    def run_visual_slam_reset(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class NvbloxReconstructionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def update_nvblox_esdf_slice(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class NitrosPerfTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_tensor_and_slam_metrics(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_feedback_seq(seq, wire)
    end
  end
  MUJOCO_SUBMIT_BYTES = 288
  MUJOCO_RESULT_BYTES = 40
  MUJOCO_STATUS_OUT_OF_RANGE = 13
  MUJOCO_NQ = 7
  MUJOCO_NV = 7
  MUJOCO_NU = 7
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "NitrosNode::onConfigure" => true,
    "NitrosNode::onActivate" => true,
    "NitrosNode::registerSupportedType" => true,
    "VisualSlamNode::RegisterImu" => true,
    "VisualSlamNode::SetOdometryPose" => true,
    "VisualSlamNode::CallbackStereoPair" => true,
    "VisualSlamNode::ResetTracker" => true,
    "NvbloxNode::ProcessDepthImage" => true,
    "NvbloxNode::PublishEsdfSlice" => true,
    "NvbloxNode::SavePlyMap" => true,
    "AprilTagNode::DetectTags" => true,
    "TensorRtNode::Infer" => true,
    "NitrosNode::onDeactivate" => true,
    "VisualSlamNode::GetAllPoses" => true,
    "NvbloxNode::ClearMap" => true,
    "AprilTagNode::GetDetections" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "isaac_ros_nitros" => true,
    "isaac_ros_visual_slam" => true,
    "nvblox_ros" => true,
    "isaac_ros_tensor_list_interfaces" => true,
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
