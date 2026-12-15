require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.universal_robots.v1".freeze
  DEFAULT_VERSION = 459520
  DEFAULT_PROFILE_ID = 3501097133
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 1
  WIRE_TYPE_COUNT = 3
  OFFICIAL_RECORD_COUNT = 96
  OFFICIAL_CONSTANT_COUNT = 114
  ROUTE_COUNT = 3
  ROUTE_SAMPLE_COUNT = 3
  FEEDBACK_ROUTE_COUNT = 1
  COMMAND_ROUTE_COUNT = 2
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "universal_robots.version", "universal_robots.profile", "universal_robots.wire.decode", "universal_robots.wire.encode",
    "universal_robots.feedback.submit", "universal_robots.feedback.take", "universal_robots.command.submit", "universal_robots.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_UR_ROS2_7_3_0" => 3501097133
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS" => 1, "WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE" => 2, "WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE" => 3
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL" => "MANUAL", "CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC" => "AUTOMATIC", "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT" => "DRAFT", "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL" => "FINAL",
    "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED" => "STOPPED", "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING" => "PLAYING", "CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED" => "PAUSED", "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER" => -1,
    "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED" => 0, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY" => 1, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING" => 2, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF" => 3,
    "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON" => 4, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE" => 5, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE" => 6, "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING" => 7,
    "CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE" => 8, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL" => 1, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED" => 2, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP" => 3,
    "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY" => 4, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP" => 5, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP" => 6, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP" => 7,
    "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION" => 8, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT" => 9, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID" => 10, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE" => 11,
    "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP" => 12, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP" => 13, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL" => 1, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED" => 2,
    "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP" => 3, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY" => 4, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP" => 5, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP" => 6,
    "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP" => 7, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION" => 8, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT" => 9, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID" => 10,
    "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE" => 11, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP" => 12, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP" => 13, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP" => 14,
    "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP" => 15, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP" => 16, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS" => 17, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP" => 18,
    "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP" => 19, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP" => 20, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP" => 22, "CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP" => 23,
    "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER" => "PROGRAMMER", "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR" => "OPERATOR", "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE" => "NONE", "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED" => "LOCKED",
    "CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED" => "RESTRICTED", "CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER" => "controller", "CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE" => "software", "CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM" => "system",
    "CONST_UR_MSGS_MSG_ANALOG_CURRENT" => 0, "CONST_UR_MSGS_MSG_ANALOG_VOLTAGE" => 1, "CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT" => 0, "CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE" => 1,
    "CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE" => 249, "CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE" => 253, "CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE" => 255, "CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN" => 1,
    "CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM" => 2, "CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y" => 3, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0" => 0, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1" => 1,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0" => 0, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1" => 1, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2" => 2, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3" => 3,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4" => 4, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5" => 5, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6" => 6, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7" => 7,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0" => 8, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1" => 9, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2" => 10, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3" => 11,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4" => 12, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5" => 13, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6" => 14, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7" => 15,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0" => 16, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1" => 17, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0" => 18, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1" => 19,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2" => 20, "CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3" => 21, "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT" => 1, "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG" => 2,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT" => 3, "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE" => 4, "CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2" => 5, "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF" => 0,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON" => 1, "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V" => 0, "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V" => 12, "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V" => 24,
    "CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V" => 48, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT" => 0, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL" => 0, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL" => -1,
    "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS" => -2, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED" => -4, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
    "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED" => 0, "CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED" => 1
  }.freeze
  OFFICIAL_RECORDS = [
    "ur_dashboard_msgs/msg/OperationalMode", "ur_dashboard_msgs/msg/ProgramInformation", "ur_dashboard_msgs/msg/ProgramState", "ur_dashboard_msgs/msg/RobotMode",
    "ur_dashboard_msgs/msg/SafetyMode", "ur_dashboard_msgs/msg/SafetyStatus", "ur_dashboard_msgs/msg/UserRole", "ur_dashboard_msgs/msg/VersionInformation",
    "ur_dashboard_msgs/srv/AddToLog_Request", "ur_dashboard_msgs/srv/AddToLog_Response", "ur_dashboard_msgs/srv/DownloadProgram_Request", "ur_dashboard_msgs/srv/DownloadProgram_Response",
    "ur_dashboard_msgs/srv/DownloadSupportFile_Request", "ur_dashboard_msgs/srv/DownloadSupportFile_Response", "ur_dashboard_msgs/srv/GenerateFlightReport_Request", "ur_dashboard_msgs/srv/GenerateFlightReport_Response",
    "ur_dashboard_msgs/srv/GenerateSupportFile_Request", "ur_dashboard_msgs/srv/GenerateSupportFile_Response", "ur_dashboard_msgs/srv/GetLoadedProgram_Request", "ur_dashboard_msgs/srv/GetLoadedProgram_Response",
    "ur_dashboard_msgs/srv/GetOperationalMode_Request", "ur_dashboard_msgs/srv/GetOperationalMode_Response", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Request", "ur_dashboard_msgs/srv/GetPolyScopeVersion_Response",
    "ur_dashboard_msgs/srv/GetProgramState_Request", "ur_dashboard_msgs/srv/GetProgramState_Response", "ur_dashboard_msgs/srv/GetPrograms_Request", "ur_dashboard_msgs/srv/GetPrograms_Response",
    "ur_dashboard_msgs/srv/GetRobotMode_Request", "ur_dashboard_msgs/srv/GetRobotMode_Response", "ur_dashboard_msgs/srv/GetRobotModel_Request", "ur_dashboard_msgs/srv/GetRobotModel_Response",
    "ur_dashboard_msgs/srv/GetSafetyMode_Request", "ur_dashboard_msgs/srv/GetSafetyMode_Response", "ur_dashboard_msgs/srv/GetSafetyStatus_Request", "ur_dashboard_msgs/srv/GetSafetyStatus_Response",
    "ur_dashboard_msgs/srv/GetSerialNumber_Request", "ur_dashboard_msgs/srv/GetSerialNumber_Response", "ur_dashboard_msgs/srv/GetUserRole_Request", "ur_dashboard_msgs/srv/GetUserRole_Response",
    "ur_dashboard_msgs/srv/IsInRemoteControl_Request", "ur_dashboard_msgs/srv/IsInRemoteControl_Response", "ur_dashboard_msgs/srv/IsProgramRunning_Request", "ur_dashboard_msgs/srv/IsProgramRunning_Response",
    "ur_dashboard_msgs/srv/IsProgramSaved_Request", "ur_dashboard_msgs/srv/IsProgramSaved_Response", "ur_dashboard_msgs/srv/Load_Request", "ur_dashboard_msgs/srv/Load_Response",
    "ur_dashboard_msgs/srv/Popup_Request", "ur_dashboard_msgs/srv/Popup_Response", "ur_dashboard_msgs/srv/RawRequest_Request", "ur_dashboard_msgs/srv/RawRequest_Response",
    "ur_dashboard_msgs/srv/SetOperationalMode_Request", "ur_dashboard_msgs/srv/SetOperationalMode_Response", "ur_dashboard_msgs/srv/SetUserRole_Request", "ur_dashboard_msgs/srv/SetUserRole_Response",
    "ur_dashboard_msgs/srv/UploadProgram_Request", "ur_dashboard_msgs/srv/UploadProgram_Response", "ur_dashboard_msgs/action/SetMode_Goal", "ur_dashboard_msgs/action/SetMode_Result",
    "ur_dashboard_msgs/action/SetMode_Feedback", "ur_msgs/msg/Analog", "ur_msgs/msg/Digital", "ur_msgs/msg/FrictionModelParameters",
    "ur_msgs/msg/IOStates", "ur_msgs/msg/MasterboardDataMsg", "ur_msgs/msg/RobotModeDataMsg", "ur_msgs/msg/RobotStateRTMsg",
    "ur_msgs/msg/ToolDataMsg", "ur_msgs/msg/ToolDataT1Msg", "ur_msgs/msg/ToolDataT2Msg", "ur_msgs/srv/GetRobotSoftwareVersion_Request",
    "ur_msgs/srv/GetRobotSoftwareVersion_Response", "ur_msgs/srv/SetAnalogOutput_Request", "ur_msgs/srv/SetAnalogOutput_Response", "ur_msgs/srv/SetForceMode_Request",
    "ur_msgs/srv/SetForceMode_Response", "ur_msgs/srv/SetFrictionModelParameters_Request", "ur_msgs/srv/SetFrictionModelParameters_Response", "ur_msgs/srv/SetGravity_Request",
    "ur_msgs/srv/SetGravity_Response", "ur_msgs/srv/SetIO_Request", "ur_msgs/srv/SetIO_Response", "ur_msgs/srv/SetPayload_Request",
    "ur_msgs/srv/SetPayload_Response", "ur_msgs/srv/SetSpeedSliderFraction_Request", "ur_msgs/srv/SetSpeedSliderFraction_Response", "ur_msgs/action/FollowJointTrajectoryUntil_Goal",
    "ur_msgs/action/FollowJointTrajectoryUntil_Result", "ur_msgs/action/FollowJointTrajectoryUntil_Feedback", "ur_msgs/action/SendScript_Goal", "ur_msgs/action/SendScript_Result",
    "ur_msgs/action/SendScript_Feedback", "ur_msgs/action/ToolContact_Goal", "ur_msgs/action/ToolContact_Result", "ur_msgs/action/ToolContact_Feedback"
  ].freeze
  ROUTES = [
    "/universal_robots/read", "/universal_robots/call", "/universal_robots/publish"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/universal_robots/read" => 'feedback',
    "/universal_robots/call" => 'command',
    "/universal_robots/publish" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 3].freeze
  RECORD_FIELDS = [
    { name: :status, num: 0, idx: 0, off: 4, w: 1, big: false, sample: [3] },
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
    def version; @transport ? @transport.call("universal_robots.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("universal_robots.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("universal_robots.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("universal_robots.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("universal_robots.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("universal_robots.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("universal_robots.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("universal_robots.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 500
  UR_MODE_POWER_OFF = 3
  UR_MODE_IDLE = 5
  UR_MODE_RUNNING = 7
  UR_SAFETY_NORMAL = 1
  UR_SAFETY_PROTECTIVE_STOP = 3
  UR_PROG_STOPPED = 0
  UR_PROG_PLAYING = 1
  UR_TOOL_VOLTAGE_24V = 24
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class UrDashboardModeCmd
    MAGIC = 1465000449
    attr_accessor :dashboard_op_code, :robot_mode_target, :safety_reset_bit, :program_slot_id, :speed_slider_pct
    def initialize(dashboard_op_code = 1, robot_mode_target = 7, safety_reset_bit = 1, program_slot_id = 12, speed_slider_pct = 80)
      @dashboard_op_code = dashboard_op_code; @robot_mode_target = robot_mode_target; @safety_reset_bit = safety_reset_bit; @program_slot_id = program_slot_id; @speed_slider_pct = speed_slider_pct
    end
    def self.sample; new; end
    def validate?
      @dashboard_op_code.is_a?(Integer) && @dashboard_op_code >= 0 && @dashboard_op_code <= 8 && @robot_mode_target.is_a?(Integer) && @robot_mode_target >= 0 && @robot_mode_target <= 8 && @safety_reset_bit.is_a?(Integer) && @safety_reset_bit >= 0 && @safety_reset_bit <= 1 && @program_slot_id.is_a?(Integer) && @program_slot_id >= 0 && @program_slot_id <= 1024 && @speed_slider_pct.is_a?(Integer) && @speed_slider_pct >= 1 && @speed_slider_pct <= 100
    end
    def encode
      return nil unless validate?
      [1, 34, 82, 87, (@dashboard_op_code & 0xff), ((@dashboard_op_code >> 8) & 0xff), ((@dashboard_op_code >> 16) & 0xff), ((@dashboard_op_code >> 24) & 0xff), (@robot_mode_target & 0xff), ((@robot_mode_target >> 8) & 0xff), ((@robot_mode_target >> 16) & 0xff), ((@robot_mode_target >> 24) & 0xff), (@safety_reset_bit & 0xff), ((@safety_reset_bit >> 8) & 0xff), ((@safety_reset_bit >> 16) & 0xff), ((@safety_reset_bit >> 24) & 0xff), (@program_slot_id & 0xff), ((@program_slot_id >> 8) & 0xff), ((@program_slot_id >> 16) & 0xff), ((@program_slot_id >> 24) & 0xff), (@speed_slider_pct & 0xff), ((@speed_slider_pct >> 8) & 0xff), ((@speed_slider_pct >> 16) & 0xff), ((@speed_slider_pct >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class UrRtdeServoJCmd
    MAGIC = 1465000450
    attr_accessor :axis_index, :q_des_mrad, :dq_des_mrad_s, :lookahead_ms, :gain_p
    def initialize(axis_index = 2, q_des_mrad = 1570, dq_des_mrad_s = 900, lookahead_ms = 100, gain_p = 300)
      @axis_index = axis_index; @q_des_mrad = q_des_mrad; @dq_des_mrad_s = dq_des_mrad_s; @lookahead_ms = lookahead_ms; @gain_p = gain_p
    end
    def self.sample; new; end
    def validate?
      @axis_index.is_a?(Integer) && @axis_index >= 0 && @axis_index <= 5 && @q_des_mrad.is_a?(Integer) && @q_des_mrad >= -6283 && @q_des_mrad <= 6283 && @dq_des_mrad_s.is_a?(Integer) && @dq_des_mrad_s >= -3300 && @dq_des_mrad_s <= 3300 && @lookahead_ms.is_a?(Integer) && @lookahead_ms >= 30 && @lookahead_ms <= 200 && @gain_p.is_a?(Integer) && @gain_p >= 100 && @gain_p <= 2000
    end
    def encode
      return nil unless validate?
      [2, 34, 82, 87, (@axis_index & 0xff), ((@axis_index >> 8) & 0xff), ((@axis_index >> 16) & 0xff), ((@axis_index >> 24) & 0xff), (@q_des_mrad & 0xff), ((@q_des_mrad >> 8) & 0xff), ((@q_des_mrad >> 16) & 0xff), ((@q_des_mrad >> 24) & 0xff), (@dq_des_mrad_s & 0xff), ((@dq_des_mrad_s >> 8) & 0xff), ((@dq_des_mrad_s >> 16) & 0xff), ((@dq_des_mrad_s >> 24) & 0xff), (@lookahead_ms & 0xff), ((@lookahead_ms >> 8) & 0xff), ((@lookahead_ms >> 16) & 0xff), ((@lookahead_ms >> 24) & 0xff), (@gain_p & 0xff), ((@gain_p >> 8) & 0xff), ((@gain_p >> 16) & 0xff), ((@gain_p >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class UrToolIoPayloadCmd
    MAGIC = 1465000451
    attr_accessor :tool_voltage_v, :dout_pin_idx, :dout_level_bit, :payload_mass_g, :aout_permille
    def initialize(tool_voltage_v = 24, dout_pin_idx = 2, dout_level_bit = 1, payload_mass_g = 1250, aout_permille = 500)
      @tool_voltage_v = tool_voltage_v; @dout_pin_idx = dout_pin_idx; @dout_level_bit = dout_level_bit; @payload_mass_g = payload_mass_g; @aout_permille = aout_permille
    end
    def self.sample; new; end
    def validate?
      @tool_voltage_v.is_a?(Integer) && @tool_voltage_v >= 0 && @tool_voltage_v <= 24 && @dout_pin_idx.is_a?(Integer) && @dout_pin_idx >= 0 && @dout_pin_idx <= 17 && @dout_level_bit.is_a?(Integer) && @dout_level_bit >= 0 && @dout_level_bit <= 1 && @payload_mass_g.is_a?(Integer) && @payload_mass_g >= 0 && @payload_mass_g <= 20000 && @aout_permille.is_a?(Integer) && @aout_permille >= 0 && @aout_permille <= 1000
    end
    def encode
      return nil unless validate?
      [3, 34, 82, 87, (@tool_voltage_v & 0xff), ((@tool_voltage_v >> 8) & 0xff), ((@tool_voltage_v >> 16) & 0xff), ((@tool_voltage_v >> 24) & 0xff), (@dout_pin_idx & 0xff), ((@dout_pin_idx >> 8) & 0xff), ((@dout_pin_idx >> 16) & 0xff), ((@dout_pin_idx >> 24) & 0xff), (@dout_level_bit & 0xff), ((@dout_level_bit >> 8) & 0xff), ((@dout_level_bit >> 16) & 0xff), ((@dout_level_bit >> 24) & 0xff), (@payload_mass_g & 0xff), ((@payload_mass_g >> 8) & 0xff), ((@payload_mass_g >> 16) & 0xff), ((@payload_mass_g >> 24) & 0xff), (@aout_permille & 0xff), ((@aout_permille >> 8) & 0xff), ((@aout_permille >> 16) & 0xff), ((@aout_permille >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class UrRtdeReceiveTelemetry
    MAGIC = 1465000452
    attr_accessor :robot_mode_code, :safety_mode_code, :program_running, :actual_q_mrad, :speed_scaling_pct
    def initialize(robot_mode_code = 7, safety_mode_code = 1, program_running = 1, actual_q_mrad = 1569, speed_scaling_pct = 80)
      @robot_mode_code = robot_mode_code; @safety_mode_code = safety_mode_code; @program_running = program_running; @actual_q_mrad = actual_q_mrad; @speed_scaling_pct = speed_scaling_pct
    end
    def self.sample; new; end
    def validate?
      @robot_mode_code.is_a?(Integer) && @robot_mode_code >= 0 && @robot_mode_code <= 8 && @safety_mode_code.is_a?(Integer) && @safety_mode_code >= 1 && @safety_mode_code <= 11 && @program_running.is_a?(Integer) && @program_running >= 0 && @program_running <= 1 && @actual_q_mrad.is_a?(Integer) && @actual_q_mrad >= -6283 && @actual_q_mrad <= 6283 && @speed_scaling_pct.is_a?(Integer) && @speed_scaling_pct >= 0 && @speed_scaling_pct <= 100
    end
    def encode
      return nil unless validate?
      [4, 34, 82, 87, (@robot_mode_code & 0xff), ((@robot_mode_code >> 8) & 0xff), ((@robot_mode_code >> 16) & 0xff), ((@robot_mode_code >> 24) & 0xff), (@safety_mode_code & 0xff), ((@safety_mode_code >> 8) & 0xff), ((@safety_mode_code >> 16) & 0xff), ((@safety_mode_code >> 24) & 0xff), (@program_running & 0xff), ((@program_running >> 8) & 0xff), ((@program_running >> 16) & 0xff), ((@program_running >> 24) & 0xff), (@actual_q_mrad & 0xff), ((@actual_q_mrad >> 8) & 0xff), ((@actual_q_mrad >> 16) & 0xff), ((@actual_q_mrad >> 24) & 0xff), (@speed_scaling_pct & 0xff), ((@speed_scaling_pct >> 8) & 0xff), ((@speed_scaling_pct >> 16) & 0xff), ((@speed_scaling_pct >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class UrDashboardClient
    def initialize(client); @client = client; @next_seq = 1; end
    def power_on_and_release_brakes(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class UrRtdeControlClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_rtde_servo_j(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class UrToolIoClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_tool_voltage_and_payload(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class UrRtdeReceiveClient
    def initialize(client); @client = client; @next_seq = 1; end
    def read_rtde_and_safety_status(cmd)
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
  MUJOCO_NU = 6
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
    "RTDEControlInterface::moveJ" => true,
    "RTDEControlInterface::moveL" => true,
    "RTDEControlInterface::servoJ" => true,
    "RTDEControlInterface::speedJ" => true,
    "RTDEControlInterface::stopJ" => true,
    "RTDEControlInterface::setPayload" => true,
    "RTDEControlInterface::zeroFtSensor" => true,
    "RTDEReceiveInterface::getActualQ" => true,
    "RTDEReceiveInterface::getRobotMode" => true,
    "RTDEReceiveInterface::getSafetyMode" => true,
    "DashboardClient::powerOn" => true,
    "DashboardClient::brakeRelease" => true,
    "DashboardClient::play" => true,
    "DashboardClient::stop" => true,
    "DashboardClient::unlockProtectiveStop" => true,
    "RTDEIOInterface::setStandardDigitalOut" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "ur_dashboard_msgs" => true,
    "ur_msgs" => true,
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
