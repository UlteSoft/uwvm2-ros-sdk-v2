require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.wasi.v1".freeze
  DEFAULT_VERSION = 256
  DEFAULT_PROFILE_ID = 127807053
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
  NATIVE_METHOD_COUNT = 18
  OPERATIONS = [
    "wasi.version", "wasi.profile", "wasi.wire.decode", "wasi.wire.encode",
    "wasi.feedback.submit", "wasi.feedback.take", "wasi.command.submit", "wasi.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_WASIP1_0_1_0" => 127807053
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_WASI_FDSTAT_T" => 1
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN" => 0, "CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE" => 1, "CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE" => 2, "CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY" => 3,
    "CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE" => 4, "CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM" => 5, "CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM" => 6, "CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK" => 7,
    "CONST_WASI_FDSTAT_T_FDFLAG_APPEND" => 1, "CONST_WASI_FDSTAT_T_FDFLAG_DSYNC" => 2, "CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK" => 4, "CONST_WASI_FDSTAT_T_FDFLAG_RSYNC" => 8,
    "CONST_WASI_FDSTAT_T_FDFLAG_SYNC" => 16
  }.freeze
  OFFICIAL_RECORDS = [
    "__wasi_fdstat_t", "__wasi_filestat_t", "__wasi_prestat_t", "__wasi_iovec_t",
    "__wasi_ciovec_t", "__wasi_subscription_t", "__wasi_event_t", "__wasi_subscription_clock_t",
    "__wasi_subscription_fd_readwrite_t", "__wasi_dirent_t", "__wasi_fdstat_set_flags_arg", "__wasi_path_open_arg",
    "__wasi_clockid_t", "__wasi_errno_t", "__wasi_rights_t", "__wasi_whence_t",
    "__wasi_prestat_dir_t", "__wasi_exitcode_t"
  ].freeze
  ROUTES = [
    "/wasi/read", "/wasi/publish", "/wasi/call"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/wasi/read" => 'feedback',
    "/wasi/publish" => 'command',
    "/wasi/call" => 'command',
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
  SAMPLE_FRAME = [4, 0, 1, 0, 0, 0, 0, 0, 66, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :fs_filetype, num: 0, idx: 0, off: 0, w: 1, big: false, sample: [4] },
    { name: :fs_flags, num: 2, idx: 0, off: 2, w: 2, big: false, sample: [1, 0] },
    { name: :fs_rights_base, num: 4, idx: 0, off: 8, w: 8, big: false, sample: [66, 0, 0, 0, 0, 0, 0, 0] },
    { name: :fs_rights_inheriting, num: 5, idx: 0, off: 16, w: 8, big: false, sample: [1, 0, 0, 0, 1, 0, 0, 0] },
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
    def version; @transport ? @transport.call("wasi.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("wasi.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("wasi.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("wasi.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("wasi.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("wasi.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("wasi.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("wasi.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 8
  DOMAIN_CONTROL_HZ = 1000
  WASI_RIGHT_FD_READ = 2
  WASI_RIGHT_FD_SEEK = 4
  WASI_RIGHT_FD_WRITE = 64
  WASI_RIGHT_PATH_OPEN = 8192
  WASI_CLOCK_REALTIME = 0
  WASI_CLOCK_MONOTONIC = 1
  WASI_EVENT_CLOCK = 0
  WASI_ERRNO_SUCCESS = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class WasiRightsModeCmd
    MAGIC = 1465000705
    attr_accessor :fd_num, :filetype_code, :fdflags_mask, :rights_base_mask, :noinherit_env_bit
    def initialize(fd_num = 3, filetype_code = 3, fdflags_mask = 4, rights_base_mask = 8198, noinherit_env_bit = 1)
      @fd_num = fd_num; @filetype_code = filetype_code; @fdflags_mask = fdflags_mask; @rights_base_mask = rights_base_mask; @noinherit_env_bit = noinherit_env_bit
    end
    def self.sample; new; end
    def validate?
      @fd_num.is_a?(Integer) && @fd_num >= 0 && @fd_num <= 1024 && @filetype_code.is_a?(Integer) && @filetype_code >= 0 && @filetype_code <= 7 && @fdflags_mask.is_a?(Integer) && @fdflags_mask >= 0 && @fdflags_mask <= 31 && @rights_base_mask.is_a?(Integer) && @rights_base_mask >= 0 && @rights_base_mask <= 65535 && @noinherit_env_bit.is_a?(Integer) && @noinherit_env_bit >= 0 && @noinherit_env_bit <= 1
    end
    def encode
      return nil unless validate?
      [1, 35, 82, 87, (@fd_num & 0xff), ((@fd_num >> 8) & 0xff), ((@fd_num >> 16) & 0xff), ((@fd_num >> 24) & 0xff), (@filetype_code & 0xff), ((@filetype_code >> 8) & 0xff), ((@filetype_code >> 16) & 0xff), ((@filetype_code >> 24) & 0xff), (@fdflags_mask & 0xff), ((@fdflags_mask >> 8) & 0xff), ((@fdflags_mask >> 16) & 0xff), ((@fdflags_mask >> 24) & 0xff), (@rights_base_mask & 0xff), ((@rights_base_mask >> 8) & 0xff), ((@rights_base_mask >> 16) & 0xff), ((@rights_base_mask >> 24) & 0xff), (@noinherit_env_bit & 0xff), ((@noinherit_env_bit >> 8) & 0xff), ((@noinherit_env_bit >> 16) & 0xff), ((@noinherit_env_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class WasiFdReadWriteCmd
    MAGIC = 1465000706
    attr_accessor :fd_num, :io_op_code, :iov_len_bytes, :seek_whence_code, :seek_offset
    def initialize(fd_num = 1, io_op_code = 1, iov_len_bytes = 4096, seek_whence_code = 0, seek_offset = 0)
      @fd_num = fd_num; @io_op_code = io_op_code; @iov_len_bytes = iov_len_bytes; @seek_whence_code = seek_whence_code; @seek_offset = seek_offset
    end
    def self.sample; new; end
    def validate?
      @fd_num.is_a?(Integer) && @fd_num >= 0 && @fd_num <= 1024 && @io_op_code.is_a?(Integer) && @io_op_code >= 0 && @io_op_code <= 3 && @iov_len_bytes.is_a?(Integer) && @iov_len_bytes >= 0 && @iov_len_bytes <= 1048576 && @seek_whence_code.is_a?(Integer) && @seek_whence_code >= 0 && @seek_whence_code <= 2 && @seek_offset.is_a?(Integer) && @seek_offset >= -1048576 && @seek_offset <= 1048576
    end
    def encode
      return nil unless validate?
      [2, 35, 82, 87, (@fd_num & 0xff), ((@fd_num >> 8) & 0xff), ((@fd_num >> 16) & 0xff), ((@fd_num >> 24) & 0xff), (@io_op_code & 0xff), ((@io_op_code >> 8) & 0xff), ((@io_op_code >> 16) & 0xff), ((@io_op_code >> 24) & 0xff), (@iov_len_bytes & 0xff), ((@iov_len_bytes >> 8) & 0xff), ((@iov_len_bytes >> 16) & 0xff), ((@iov_len_bytes >> 24) & 0xff), (@seek_whence_code & 0xff), ((@seek_whence_code >> 8) & 0xff), ((@seek_whence_code >> 16) & 0xff), ((@seek_whence_code >> 24) & 0xff), (@seek_offset & 0xff), ((@seek_offset >> 8) & 0xff), ((@seek_offset >> 16) & 0xff), ((@seek_offset >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class WasiClockPollSubCmd
    MAGIC = 1465000707
    attr_accessor :clock_id, :timeout_us, :precision_us, :abs_time_bit, :sub_tag_id
    def initialize(clock_id = 1, timeout_us = 10000, precision_us = 100, abs_time_bit = 0, sub_tag_id = 42)
      @clock_id = clock_id; @timeout_us = timeout_us; @precision_us = precision_us; @abs_time_bit = abs_time_bit; @sub_tag_id = sub_tag_id
    end
    def self.sample; new; end
    def validate?
      @clock_id.is_a?(Integer) && @clock_id >= 0 && @clock_id <= 3 && @timeout_us.is_a?(Integer) && @timeout_us >= 1 && @timeout_us <= 10000000 && @precision_us.is_a?(Integer) && @precision_us >= 0 && @precision_us <= 100000 && @abs_time_bit.is_a?(Integer) && @abs_time_bit >= 0 && @abs_time_bit <= 1 && @sub_tag_id.is_a?(Integer) && @sub_tag_id >= 1 && @sub_tag_id <= 99999
    end
    def encode
      return nil unless validate?
      [3, 35, 82, 87, (@clock_id & 0xff), ((@clock_id >> 8) & 0xff), ((@clock_id >> 16) & 0xff), ((@clock_id >> 24) & 0xff), (@timeout_us & 0xff), ((@timeout_us >> 8) & 0xff), ((@timeout_us >> 16) & 0xff), ((@timeout_us >> 24) & 0xff), (@precision_us & 0xff), ((@precision_us >> 8) & 0xff), ((@precision_us >> 16) & 0xff), ((@precision_us >> 24) & 0xff), (@abs_time_bit & 0xff), ((@abs_time_bit >> 8) & 0xff), ((@abs_time_bit >> 16) & 0xff), ((@abs_time_bit >> 24) & 0xff), (@sub_tag_id & 0xff), ((@sub_tag_id >> 8) & 0xff), ((@sub_tag_id >> 16) & 0xff), ((@sub_tag_id >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class WasiFdStatTelemetry
    MAGIC = 1465000708
    attr_accessor :fs_filetype_code, :fs_flags_mask, :bytes_xferred, :errno_code, :monotonic_ticks_us
    def initialize(fs_filetype_code = 4, fs_flags_mask = 4, bytes_xferred = 4096, errno_code = 0, monotonic_ticks_us = 12500)
      @fs_filetype_code = fs_filetype_code; @fs_flags_mask = fs_flags_mask; @bytes_xferred = bytes_xferred; @errno_code = errno_code; @monotonic_ticks_us = monotonic_ticks_us
    end
    def self.sample; new; end
    def validate?
      @fs_filetype_code.is_a?(Integer) && @fs_filetype_code >= 0 && @fs_filetype_code <= 7 && @fs_flags_mask.is_a?(Integer) && @fs_flags_mask >= 0 && @fs_flags_mask <= 31 && @bytes_xferred.is_a?(Integer) && @bytes_xferred >= 0 && @bytes_xferred <= 10485760 && @errno_code.is_a?(Integer) && @errno_code >= 0 && @errno_code <= 76 && @monotonic_ticks_us.is_a?(Integer) && @monotonic_ticks_us >= 0 && @monotonic_ticks_us <= 10000000
    end
    def encode
      return nil unless validate?
      [4, 35, 82, 87, (@fs_filetype_code & 0xff), ((@fs_filetype_code >> 8) & 0xff), ((@fs_filetype_code >> 16) & 0xff), ((@fs_filetype_code >> 24) & 0xff), (@fs_flags_mask & 0xff), ((@fs_flags_mask >> 8) & 0xff), ((@fs_flags_mask >> 16) & 0xff), ((@fs_flags_mask >> 24) & 0xff), (@bytes_xferred & 0xff), ((@bytes_xferred >> 8) & 0xff), ((@bytes_xferred >> 16) & 0xff), ((@bytes_xferred >> 24) & 0xff), (@errno_code & 0xff), ((@errno_code >> 8) & 0xff), ((@errno_code >> 16) & 0xff), ((@errno_code >> 24) & 0xff), (@monotonic_ticks_us & 0xff), ((@monotonic_ticks_us >> 8) & 0xff), ((@monotonic_ticks_us >> 16) & 0xff), ((@monotonic_ticks_us >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class WasiCapabilityGrantClient
    def initialize(client); @client = client; @next_seq = 1; end
    def verify_preopen_fd_stat(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class WasiDescriptorIoClient
    def initialize(client); @client = client; @next_seq = 1; end
    def execute_bounded_fd_io(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class WasiClockPollClient
    def initialize(client); @client = client; @next_seq = 1; end
    def sample_clock_and_poll(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class WasiFdStatTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_fd_stat_struct(cmd)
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
    "wasi::args_get" => true,
    "wasi::args_sizes_get" => true,
    "wasi::environ_get" => true,
    "wasi::clock_time_get" => true,
    "wasi::clock_res_get" => true,
    "wasi::fd_close" => true,
    "wasi::fd_fdstat_get" => true,
    "wasi::fd_fdstat_set_flags" => true,
    "wasi::fd_prestat_get" => true,
    "wasi::fd_prestat_dir_name" => true,
    "wasi::fd_read" => true,
    "wasi::fd_readdir" => true,
    "wasi::fd_seek" => true,
    "wasi::fd_write" => true,
    "wasi::path_open" => true,
    "wasi::poll_oneoff" => true,
    "wasi::random_get" => true,
    "wasi::proc_exit" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "wasi_snapshot_preview1" => true,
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
