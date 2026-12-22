require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kinova.v1".freeze
  DEFAULT_VERSION = 518
  DEFAULT_PROFILE_ID = 1530776326
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 55
  WIRE_TYPE_COUNT = 55
  OFFICIAL_RECORD_COUNT = 55
  OFFICIAL_CONSTANT_COUNT = 22
  ROUTE_COUNT = 11489
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 1921
  COMMAND_ROUTE_COUNT = 9568
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 601
  OPERATIONS = [
    "kinova.version", "kinova.profile", "kinova.wire.decode", "kinova.wire.encode",
    "kinova.feedback.submit", "kinova.feedback.take", "kinova.command.submit", "kinova.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_JACO_1_0_0_1_0_0" => 996754363, "PROFILE_JACO_1_0_1_1_0_1" => 4252020531, "PROFILE_JACO_INDIGO_0_0_1" => 2517841796, "PROFILE_JACO_JACO_0_0_1_0_0_1" => 1537690239,
    "PROFILE_JACO_KINETIC_0_0_1" => 1110659435, "PROFILE_JACO_MELODIC_0_0_1" => 2070572997, "PROFILE_JACO_NOETIC_0_0_1" => 1004187800, "PROFILE_JACO_V1_1_0_1_1_0" => 2626538407,
    "PROFILE_JACO_V1_1_1_1_1_1" => 3778592903, "PROFILE_JACO_V1_2_1_1_2_1" => 237490063, "PROFILE_KORTEX_2_0_0" => 1316056010, "PROFILE_KORTEX_2_1_0" => 894343729,
    "PROFILE_KORTEX_2_2_0" => 2764038676, "PROFILE_KORTEX_2_3_0" => 2342326395, "PROFILE_KORTEX_2_5_0" => 161479101, "PROFILE_KORTEX_2_6_0" => 3631379712,
    "PROFILE_KORTEX_2_7_0" => 3762116711, "PROFILE_KORTEX_2_8_0" => 3618856002, "PROFILE_KORTEX_3_2_0" => 654712647, "PROFILE_KORTEX_3_3_0" => 544764000,
    "PROFILE_KORTEX_3_4_0" => 4250127377, "PROFILE_LINK6_HUMBLE_1_0_0" => 1324670092, "PROFILE_LINK6_JAZZY_1_0_0" => 1330559455, "PROFILE_MOVO_KINETIC_1_0_0" => 1002977135,
    "PROFILE_MOVO_MASTER_1_0_0" => 551253184, "PROFILE_MOVO_V1_0_0_1_0_0" => 395688067, "PROFILE_MOVO_V1_1_0_1_1_0" => 1701847651, "PROFILE_ROS1_1_1_4_1_1_4" => 2728073951,
    "PROFILE_ROS1_KINETIC_2_2_2" => 233354514, "PROFILE_ROS1_MELODIC_2_2_2" => 3908212288, "PROFILE_ROS1_NOETIC_2_2_2" => 1737363909, "PROFILE_ROS1_V1_1_6_1_1_6" => 1224086875,
    "PROFILE_ROS1_V2_0_0_2_0_0" => 2412909835, "PROFILE_ROS1_V2_1_0_2_1_0" => 3121615379, "PROFILE_ROS1_V2_1_1_2_1_1" => 1120935907, "PROFILE_ROS1_V2_2_0_2_2_0" => 523281883,
    "PROFILE_ROS1_V2_2_1_2_2_1" => 1445346019, "PROFILE_ROS1_V2_2_2_2_2_2" => 3150080011, "PROFILE_ROS1_V2_3_0_2_3_0" => 3458421539, "PROFILE_ROS1_V2_5_2_2_5_2" => 3913900867,
    "PROFILE_ROS2_0_1_0_0_1_0" => 1953192282, "PROFILE_ROS2_0_2_0_0_2_0" => 2493831218, "PROFILE_ROS2_0_2_1_0_2_1" => 532909482, "PROFILE_ROS2_0_2_2_0_2_2" => 1078484162,
    "PROFILE_ROS2_0_2_3_0_2_3" => 3236675610, "PROFILE_ROS2_0_2_4_0_2_4" => 3299391026, "PROFILE_ROS2_0_2_5_0_2_5" => 462246282, "PROFILE_ROS2_0_2_6_0_2_6" => 1379672706,
    "PROFILE_ROS2_04_24_2023_FREEZE_0_1_0" => 957899054, "PROFILE_ROS2_HUMBLE_0_2_3" => 3128152166, "PROFILE_ROS2_JAZZY_0_2_6" => 1530776326, "PROFILE_ROS2_MAIN_0_2_5" => 826630046,
    "PROFILE_VISION1_1_1_4_1_1_4" => 3432281237, "PROFILE_VISION1_MASTER_1_0_0" => 2160365658, "PROFILE_VISION2_ROS2_1_0_0" => 1004327165
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL" => 73513993, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE" => 233314272,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST" => 384301588, "WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND" => 386927652, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL" => 406361709,
    "WIRE_TYPE_STD_MSGS_MSG_FLOAT64" => 429464344, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE" => 444847766, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE" => 504552599, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851,
    "WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE" => 676667939, "WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST" => 828386813, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846, "WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE" => 966192562,
    "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533, "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338, "WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" => 1303890382,
    "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807, "WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT" => 1954551322, "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" => 2007778622,
    "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT" => 2159287147,
    "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST" => 2164356777, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK" => 2443909577, "WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST" => 2478991880,
    "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST" => 2481692989, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE" => 2612483939, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210,
    "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE" => 2793640100, "WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST" => 2795060334, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008,
    "WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL" => 2875813468, "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862, "WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE" => 2989102479, "WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK" => 3026667480,
    "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" => 3073711352, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE" => 3604609272,
    "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273,
    "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991, "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
    "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
    "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
    "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
    "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3
  }.freeze
  OFFICIAL_RECORDS = [
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
    "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
    "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/action/GripperCommand_Feedback",
    "control_msgs/action/GripperCommand_FeedbackMessage", "control_msgs/action/GripperCommand_GetResult_Request", "control_msgs/action/GripperCommand_GetResult_Response", "control_msgs/action/GripperCommand_Goal",
    "control_msgs/action/GripperCommand_Result", "control_msgs/action/GripperCommand_SendGoal_Request", "control_msgs/action/GripperCommand_SendGoal_Response", "control_msgs/action/ParallelGripperCommand_Feedback",
    "control_msgs/action/ParallelGripperCommand_FeedbackMessage", "control_msgs/action/ParallelGripperCommand_GetResult_Request", "control_msgs/action/ParallelGripperCommand_GetResult_Response", "control_msgs/action/ParallelGripperCommand_Goal",
    "control_msgs/action/ParallelGripperCommand_Result", "control_msgs/action/ParallelGripperCommand_SendGoal_Request", "control_msgs/action/ParallelGripperCommand_SendGoal_Response", "control_msgs/msg/GripperCommand",
    "control_msgs/msg/JointComponentTolerance", "control_msgs/msg/JointTolerance", "control_msgs/msg/JointTrajectoryControllerState", "control_msgs/srv/QueryTrajectoryState_Request",
    "control_msgs/srv/QueryTrajectoryState_Response", "example_interfaces/msg/Bool", "example_interfaces/srv/Trigger_Request", "example_interfaces/srv/Trigger_Response",
    "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/Twist", "geometry_msgs/msg/Vector3",
    "sensor_msgs/msg/JointState", "std_msgs/msg/Float64", "std_msgs/msg/Float64MultiArray", "std_msgs/msg/Header",
    "std_msgs/msg/MultiArrayDimension", "std_msgs/msg/MultiArrayLayout", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint",
    "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID"
  ].freeze
  ROUTES = [
    "/arm_joint_angles/feedback", "/arm_joint_angles/result", "/arm_joint_angles/status", "/arm_pose/feedback",
    "/arm_pose/result", "/arm_pose/status", "/classic/comm/GetDeviceCount", "/classic/comm/GetDevices",
    "/classic/usbcommand/GetAPIVersion", "/classic/usbcommand/GetActualTrajectoryInfo", "/classic/usbcommand/GetActuatorAcceleration", "/classic/comm/CloseCommunication",
    "/classic/comm/InitCommunication", "/classic/comm/ScanForNewDevice", "/classic/comm/SendPacket", "/classic/comm/SetActiveDevice"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/arm_joint_angles/feedback" => 'feedback',
    "/arm_joint_angles/result" => 'feedback',
    "/arm_joint_angles/status" => 'feedback',
    "/arm_pose/feedback" => 'feedback',
    "/arm_pose/result" => 'feedback',
    "/arm_pose/status" => 'feedback',
    "/classic/comm/GetDeviceCount" => 'command',
    "/classic/comm/GetDevices" => 'command',
    "/classic/usbcommand/GetAPIVersion" => 'command',
    "/classic/usbcommand/GetActualTrajectoryInfo" => 'command',
    "/classic/usbcommand/GetActuatorAcceleration" => 'command',
    "/classic/comm/CloseCommunication" => 'command',
    "/classic/comm/InitCommunication" => 'command',
    "/classic/comm/ScanForNewDevice" => 'command',
    "/classic/comm/SendPacket" => 'command',
    "/classic/comm/SetActiveDevice" => 'command',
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
  SAMPLE_FRAME = [210, 4, 0, 0, 0, 0, 0, 0, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 62, 66, 0, 0, 41, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0].freeze
  RECORD_FIELDS = [
    { name: :feedback_id_identifier, num: 0, idx: 0, off: 0, w: 4, big: false, sample: [210, 4, 0, 0] },
    { name: :jitter_comm, num: 2, idx: 0, off: 8, w: 4, big: false, sample: [150, 0, 0, 0] },
    { name: :voltage, num: 7, idx: 0, off: 28, w: 4, big: false, sample: [0, 0, 62, 66] },
    { name: :temperature_motor, num: 8, idx: 0, off: 32, w: 4, big: false, sample: [0, 0, 41, 66] },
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
    def version; @transport ? @transport.call("kinova.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("kinova.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("kinova.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("kinova.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("kinova.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("kinova.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("kinova.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("kinova.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 7
  DOMAIN_CONTROL_HZ = 1000
  KORTEX_SERVO_SINGLE_LEVEL = 2
  KORTEX_SERVO_LOW_LEVEL = 3
  KORTEX_ARM_READY = 3
  KORTEX_FAULT_CLEAR = 1
  KORTEX_CTRL_POSITION = 1
  KORTEX_CTRL_TORQUE = 3
  KORTEX_GRIPPER_POSITION = 3
  KORTEX_TOOL_TWIST = 2
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class KortexServoingModeCmd
    MAGIC = 1464995841
    attr_accessor :servoing_mode_code, :ctrl_mode_code, :clear_faults_bit, :brake_engage_bit, :session_id
    def initialize(servoing_mode_code = 3, ctrl_mode_code = 1, clear_faults_bit = 1, brake_engage_bit = 0, session_id = 100)
      @servoing_mode_code = servoing_mode_code; @ctrl_mode_code = ctrl_mode_code; @clear_faults_bit = clear_faults_bit; @brake_engage_bit = brake_engage_bit; @session_id = session_id
    end
    def self.sample; new; end
    def validate?
      @servoing_mode_code.is_a?(Integer) && @servoing_mode_code >= 0 && @servoing_mode_code <= 4 && @ctrl_mode_code.is_a?(Integer) && @ctrl_mode_code >= 0 && @ctrl_mode_code <= 4 && @clear_faults_bit.is_a?(Integer) && @clear_faults_bit >= 0 && @clear_faults_bit <= 1 && @brake_engage_bit.is_a?(Integer) && @brake_engage_bit >= 0 && @brake_engage_bit <= 1 && @session_id.is_a?(Integer) && @session_id >= 1 && @session_id <= 99999
    end
    def encode
      return nil unless validate?
      [1, 16, 82, 87, (@servoing_mode_code & 0xff), ((@servoing_mode_code >> 8) & 0xff), ((@servoing_mode_code >> 16) & 0xff), ((@servoing_mode_code >> 24) & 0xff), (@ctrl_mode_code & 0xff), ((@ctrl_mode_code >> 8) & 0xff), ((@ctrl_mode_code >> 16) & 0xff), ((@ctrl_mode_code >> 24) & 0xff), (@clear_faults_bit & 0xff), ((@clear_faults_bit >> 8) & 0xff), ((@clear_faults_bit >> 16) & 0xff), ((@clear_faults_bit >> 24) & 0xff), (@brake_engage_bit & 0xff), ((@brake_engage_bit >> 8) & 0xff), ((@brake_engage_bit >> 16) & 0xff), ((@brake_engage_bit >> 24) & 0xff), (@session_id & 0xff), ((@session_id >> 8) & 0xff), ((@session_id >> 16) & 0xff), ((@session_id >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KortexCyclicActuatorCmd
    MAGIC = 1464995842
    attr_accessor :actuator_idx, :cmd_flags, :position_mdeg, :velocity_mdeg_s, :torque_mnm
    def initialize(actuator_idx = 2, cmd_flags = 1, position_mdeg = 90000, velocity_mdeg_s = 12000, torque_mnm = 4200)
      @actuator_idx = actuator_idx; @cmd_flags = cmd_flags; @position_mdeg = position_mdeg; @velocity_mdeg_s = velocity_mdeg_s; @torque_mnm = torque_mnm
    end
    def self.sample; new; end
    def validate?
      @actuator_idx.is_a?(Integer) && @actuator_idx >= 0 && @actuator_idx <= 6 && @cmd_flags.is_a?(Integer) && @cmd_flags >= 0 && @cmd_flags <= 15 && @position_mdeg.is_a?(Integer) && @position_mdeg >= 0 && @position_mdeg <= 360000 && @velocity_mdeg_s.is_a?(Integer) && @velocity_mdeg_s >= -80000 && @velocity_mdeg_s <= 80000 && @torque_mnm.is_a?(Integer) && @torque_mnm >= -50000 && @torque_mnm <= 50000
    end
    def encode
      return nil unless validate?
      [2, 16, 82, 87, (@actuator_idx & 0xff), ((@actuator_idx >> 8) & 0xff), ((@actuator_idx >> 16) & 0xff), ((@actuator_idx >> 24) & 0xff), (@cmd_flags & 0xff), ((@cmd_flags >> 8) & 0xff), ((@cmd_flags >> 16) & 0xff), ((@cmd_flags >> 24) & 0xff), (@position_mdeg & 0xff), ((@position_mdeg >> 8) & 0xff), ((@position_mdeg >> 16) & 0xff), ((@position_mdeg >> 24) & 0xff), (@velocity_mdeg_s & 0xff), ((@velocity_mdeg_s >> 8) & 0xff), ((@velocity_mdeg_s >> 16) & 0xff), ((@velocity_mdeg_s >> 24) & 0xff), (@torque_mnm & 0xff), ((@torque_mnm >> 8) & 0xff), ((@torque_mnm >> 16) & 0xff), ((@torque_mnm >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KortexGripperFingerCmd
    MAGIC = 1464995843
    attr_accessor :gripper_mode_code, :finger_id, :position_permille, :speed_permille, :force_permille
    def initialize(gripper_mode_code = 3, finger_id = 0, position_permille = 480, speed_permille = 500, force_permille = 350)
      @gripper_mode_code = gripper_mode_code; @finger_id = finger_id; @position_permille = position_permille; @speed_permille = speed_permille; @force_permille = force_permille
    end
    def self.sample; new; end
    def validate?
      @gripper_mode_code.is_a?(Integer) && @gripper_mode_code >= 1 && @gripper_mode_code <= 3 && @finger_id.is_a?(Integer) && @finger_id >= 0 && @finger_id <= 1 && @position_permille.is_a?(Integer) && @position_permille >= 0 && @position_permille <= 1000 && @speed_permille.is_a?(Integer) && @speed_permille >= 0 && @speed_permille <= 1000 && @force_permille.is_a?(Integer) && @force_permille >= 0 && @force_permille <= 1000
    end
    def encode
      return nil unless validate?
      [3, 16, 82, 87, (@gripper_mode_code & 0xff), ((@gripper_mode_code >> 8) & 0xff), ((@gripper_mode_code >> 16) & 0xff), ((@gripper_mode_code >> 24) & 0xff), (@finger_id & 0xff), ((@finger_id >> 8) & 0xff), ((@finger_id >> 16) & 0xff), ((@finger_id >> 24) & 0xff), (@position_permille & 0xff), ((@position_permille >> 8) & 0xff), ((@position_permille >> 16) & 0xff), ((@position_permille >> 24) & 0xff), (@speed_permille & 0xff), ((@speed_permille >> 8) & 0xff), ((@speed_permille >> 16) & 0xff), ((@speed_permille >> 24) & 0xff), (@force_permille & 0xff), ((@force_permille >> 8) & 0xff), ((@force_permille >> 16) & 0xff), ((@force_permille >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KortexCyclicTelemetry
    MAGIC = 1464995844
    attr_accessor :arm_state_code, :bus_voltage_mv, :actuator_pos_mdeg, :motor_current_ma, :fault_bank_a
    def initialize(arm_state_code = 3, bus_voltage_mv = 24100, actuator_pos_mdeg = 89980, motor_current_ma = 1450, fault_bank_a = 0)
      @arm_state_code = arm_state_code; @bus_voltage_mv = bus_voltage_mv; @actuator_pos_mdeg = actuator_pos_mdeg; @motor_current_ma = motor_current_ma; @fault_bank_a = fault_bank_a
    end
    def self.sample; new; end
    def validate?
      @arm_state_code.is_a?(Integer) && @arm_state_code >= 0 && @arm_state_code <= 8 && @bus_voltage_mv.is_a?(Integer) && @bus_voltage_mv >= 18000 && @bus_voltage_mv <= 29000 && @actuator_pos_mdeg.is_a?(Integer) && @actuator_pos_mdeg >= 0 && @actuator_pos_mdeg <= 360000 && @motor_current_ma.is_a?(Integer) && @motor_current_ma >= -10000 && @motor_current_ma <= 10000 && @fault_bank_a.is_a?(Integer) && @fault_bank_a >= 0 && @fault_bank_a <= 65535
    end
    def encode
      return nil unless validate?
      [4, 16, 82, 87, (@arm_state_code & 0xff), ((@arm_state_code >> 8) & 0xff), ((@arm_state_code >> 16) & 0xff), ((@arm_state_code >> 24) & 0xff), (@bus_voltage_mv & 0xff), ((@bus_voltage_mv >> 8) & 0xff), ((@bus_voltage_mv >> 16) & 0xff), ((@bus_voltage_mv >> 24) & 0xff), (@actuator_pos_mdeg & 0xff), ((@actuator_pos_mdeg >> 8) & 0xff), ((@actuator_pos_mdeg >> 16) & 0xff), ((@actuator_pos_mdeg >> 24) & 0xff), (@motor_current_ma & 0xff), ((@motor_current_ma >> 8) & 0xff), ((@motor_current_ma >> 16) & 0xff), ((@motor_current_ma >> 24) & 0xff), (@fault_bank_a & 0xff), ((@fault_bank_a >> 8) & 0xff), ((@fault_bank_a >> 16) & 0xff), ((@fault_bank_a >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class KortexBaseConfigClient
    def initialize(client); @client = client; @next_seq = 1; end
    def configure_servoing_and_faults(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KortexBaseCyclicClient
    def initialize(client); @client = client; @next_seq = 1; end
    def refresh_cyclic_actuator_cmd(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KortexGripperClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_gripper_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class KortexFeedbackTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_actuator_cyclic_feedback(cmd)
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
    "ethcomm.Ethernet_Communication_BroadcastSendPacket" => true,
    "ethcomm.Ethernet_Communication_CloseCommunication" => true,
    "ethcomm.Ethernet_Communication_GetActiveDevice" => true,
    "ethcomm.Ethernet_Communication_GetDeviceCount" => true,
    "ethcomm.Ethernet_Communication_GetDevices" => true,
    "ethcomm.Ethernet_Communication_InitCommunication" => true,
    "ethcomm.Ethernet_Communication_InitCommunicationEthernet" => true,
    "ethcomm.Ethernet_Communication_InitDataStructures" => true,
    "ethcomm.Ethernet_Communication_OpenRS485_Activate" => true,
    "ethcomm.Ethernet_Communication_OpenRS485_Read" => true,
    "ethcomm.Ethernet_Communication_OpenRS485_Write" => true,
    "ethcomm.Ethernet_Communication_ScanForNewDevice" => true,
    "ethcomm.Ethernet_Communication_SendPacket" => true,
    "ethcomm.Ethernet_Communication_SendPacketList" => true,
    "ethcomm.Ethernet_Communication_SetActiveDevice" => true,
    "ethcommand.Ethernet_ActivateCollisionAutomaticAvoidance" => true,
    "ethcommand.Ethernet_ActivateExtraProtectionPinchingWrist" => true,
    "ethcommand.Ethernet_ActivateSingularityAutomaticAvoidance" => true,
    "ethcommand.Ethernet_ClearErrorLog" => true,
    "ethcommand.Ethernet_CloseAPI" => true,
    "ethcommand.Ethernet_EraseAllProtectionZones" => true,
    "ethcommand.Ethernet_EraseAllTrajectories" => true,
    "ethcommand.Ethernet_GetAPIVersion" => true,
    "ethcommand.Ethernet_GetActualTrajectoryInfo" => true,
    "ethcommand.Ethernet_GetActuatorAcceleration" => true,
    "ethcommand.Ethernet_GetActuatorsPosition" => true,
    "ethcommand.Ethernet_GetAllRobotIdentity" => true,
    "ethcommand.Ethernet_GetAngularCommand" => true,
    "ethcommand.Ethernet_GetAngularCurrent" => true,
    "ethcommand.Ethernet_GetAngularCurrentMotor" => true,
    "ethcommand.Ethernet_GetAngularForce" => true,
    "ethcommand.Ethernet_GetAngularForceGravityFree" => true,
    "ethcommand.Ethernet_GetAngularPosition" => true,
    "ethcommand.Ethernet_GetAngularTorqueCommand" => true,
    "ethcommand.Ethernet_GetAngularTorqueGravityEstimation" => true,
    "ethcommand.Ethernet_GetAngularVelocity" => true,
    "ethcommand.Ethernet_GetCartesianCommand" => true,
    "ethcommand.Ethernet_GetCartesianForce" => true,
    "ethcommand.Ethernet_GetCartesianPosition" => true,
    "ethcommand.Ethernet_GetClientConfigurations" => true,
    "ethcommand.Ethernet_GetCodeVersion" => true,
    "ethcommand.Ethernet_GetCommandVelocity" => true,
    "ethcommand.Ethernet_GetControlMapping" => true,
    "ethcommand.Ethernet_GetControlType" => true,
    "ethcommand.Ethernet_GetDevValue" => true,
    "ethcommand.Ethernet_GetDevices" => true,
    "ethcommand.Ethernet_GetEndEffectorOffset" => true,
    "ethcommand.Ethernet_GetEthernetConfiguration" => true,
    "ethcommand.Ethernet_GetForcesInfo" => true,
    "ethcommand.Ethernet_GetGeneralInformations" => true,
    "ethcommand.Ethernet_GetGlobalTrajectoryInfo" => true,
    "ethcommand.Ethernet_GetGripperStatus" => true,
    "ethcommand.Ethernet_GetJoystickValue" => true,
    "ethcommand.Ethernet_GetPeripheralInventory" => true,
    "ethcommand.Ethernet_GetPositionCurrentActuators" => true,
    "ethcommand.Ethernet_GetProtectionZone" => true,
    "ethcommand.Ethernet_GetQuickStatus" => true,
    "ethcommand.Ethernet_GetRobotIdentity" => true,
    "ethcommand.Ethernet_GetSensorsInfo" => true,
    "ethcommand.Ethernet_GetSingularityVector" => true,
    "ethcommand.Ethernet_GetSpasmFilterValues" => true,
    "ethcommand.Ethernet_GetSystemError" => true,
    "ethcommand.Ethernet_GetSystemErrorCount" => true,
    "ethcommand.Ethernet_GetTrajectoryTorqueMode" => true,
    "ethcommand.Ethernet_InitAPI" => true,
    "ethcommand.Ethernet_InitEthernetAPI" => true,
    "ethcommand.Ethernet_InitFingers" => true,
    "ethcommand.Ethernet_MoveHome" => true,
    "ethcommand.Ethernet_ProgramFlash" => true,
    "ethcommand.Ethernet_RefresDevicesList" => true,
    "ethcommand.Ethernet_RestoreFactoryDefault" => true,
    "ethcommand.Ethernet_RunGravityZEstimationSequence" => true,
    "ethcommand.Ethernet_RunGravityZEstimationSequence7DOF" => true,
    "ethcommand.Ethernet_SendAdvanceTrajectory" => true,
    "ethcommand.Ethernet_SendAngularTorqueCommand" => true,
    "ethcommand.Ethernet_SendBasicTrajectory" => true,
    "ethcommand.Ethernet_SendCartesianForceCommand" => true,
    "ethcommand.Ethernet_SendJoystickCommand" => true,
    "ethcommand.Ethernet_SetActiveDevice" => true,
    "ethcommand.Ethernet_SetActiveDeviceEthernet" => true,
    "ethcommand.Ethernet_SetActuatorAddress" => true,
    "ethcommand.Ethernet_SetActuatorMaxVelocity" => true,
    "ethcommand.Ethernet_SetActuatorPID" => true,
    "ethcommand.Ethernet_SetActuatorPIDFilter" => true,
    "ethcommand.Ethernet_SetAngularControl" => true,
    "ethcommand.Ethernet_SetAngularInertiaDamping" => true,
    "ethcommand.Ethernet_SetAngularTorqueMinMax" => true,
    "ethcommand.Ethernet_SetCartesianControl" => true,
    "ethcommand.Ethernet_SetCartesianForceMinMax" => true,
    "ethcommand.Ethernet_SetCartesianInertiaDamping" => true,
    "ethcommand.Ethernet_SetClientConfigurations" => true,
    "ethcommand.Ethernet_SetControlMapping" => true,
    "ethcommand.Ethernet_SetDefaultGravityParam" => true,
    "ethcommand.Ethernet_SetDevValue" => true,
    "ethcommand.Ethernet_SetEndEffectorOffset" => true,
    "ethcommand.Ethernet_SetEthernetConfiguration" => true,
    "ethcommand.Ethernet_SetFrameType" => true,
    "ethcommand.Ethernet_SetGravityManualInputParam" => true,
    "ethcommand.Ethernet_SetGravityOptimalZParam" => true,
    "ethcommand.Ethernet_SetGravityPayload" => true,
    "ethcommand.Ethernet_SetGravityType" => true,
    "ethcommand.Ethernet_SetGravityVector" => true,
    "ethcommand.Ethernet_SetJointZero" => true,
    "ethcommand.Ethernet_SetLocalMACAddress" => true,
    "ethcommand.Ethernet_SetModel" => true,
    "ethcommand.Ethernet_SetPositionLimitDistance" => true,
    "ethcommand.Ethernet_SetProtectionZone" => true,
    "ethcommand.Ethernet_SetRobotConfiguration" => true,
    "ethcommand.Ethernet_SetSerialNumber" => true,
    "ethcommand.Ethernet_SetSpasmFilterValues" => true,
    "ethcommand.Ethernet_SetSwitchThreshold" => true,
    "ethcommand.Ethernet_SetTorqueActuatorDamping" => true,
    "ethcommand.Ethernet_SetTorqueActuatorGain" => true,
    "ethcommand.Ethernet_SetTorqueBrake" => true,
    "ethcommand.Ethernet_SetTorqueCommandMax" => true,
    "ethcommand.Ethernet_SetTorqueControlType" => true,
    "ethcommand.Ethernet_SetTorqueDampingMax" => true,
    "ethcommand.Ethernet_SetTorqueErrorDeadband" => true,
    "ethcommand.Ethernet_SetTorqueErrorResend" => true,
    "ethcommand.Ethernet_SetTorqueFeedCurrent" => true,
    "ethcommand.Ethernet_SetTorqueFeedCurrentVoltage" => true,
    "ethcommand.Ethernet_SetTorqueFeedFilter" => true,
    "ethcommand.Ethernet_SetTorqueFeedVelocity" => true,
    "ethcommand.Ethernet_SetTorqueFeedVelocityUnderGain" => true,
    "ethcommand.Ethernet_SetTorqueFilterControlEffort" => true,
    "ethcommand.Ethernet_SetTorqueFilterError" => true,
    "ethcommand.Ethernet_SetTorqueFilterMeasuredTorque" => true,
    "ethcommand.Ethernet_SetTorqueFilterVelocity" => true,
    "ethcommand.Ethernet_SetTorqueGain" => true,
    "ethcommand.Ethernet_SetTorqueGainMax" => true,
    "ethcommand.Ethernet_SetTorqueInactivityTimeActuator" => true,
    "ethcommand.Ethernet_SetTorqueInactivityTimeMainController" => true,
    "ethcommand.Ethernet_SetTorqueInactivityType" => true,
    "ethcommand.Ethernet_SetTorquePositionLimitDampingGain" => true,
    "ethcommand.Ethernet_SetTorquePositionLimitDampingMax" => true,
    "ethcommand.Ethernet_SetTorquePositionLimitRepulsGain" => true,
    "ethcommand.Ethernet_SetTorquePositionLimitRepulsMax" => true,
    "ethcommand.Ethernet_SetTorqueRateLimiter" => true,
    "ethcommand.Ethernet_SetTorqueRobotProtection" => true,
    "ethcommand.Ethernet_SetTorqueSafetyFactor" => true,
    "ethcommand.Ethernet_SetTorqueStaticFriction" => true,
    "ethcommand.Ethernet_SetTorqueStaticFrictionMax" => true,
    "ethcommand.Ethernet_SetTorqueVelocityLimitFilter" => true,
    "ethcommand.Ethernet_SetTorqueVibrationController" => true,
    "ethcommand.Ethernet_SetTorqueZero" => true,
    "ethcommand.Ethernet_StartControlAPI" => true,
    "ethcommand.Ethernet_StartCurrentLimitation" => true,
    "ethcommand.Ethernet_StartForceControl" => true,
    "ethcommand.Ethernet_StartRedundantJointNullSpaceMotion" => true,
    "ethcommand.Ethernet_StopControlAPI" => true,
    "ethcommand.Ethernet_StopCurrentLimitation" => true,
    "ethcommand.Ethernet_StopForceControl" => true,
    "ethcommand.Ethernet_StopRedundantJointNullSpaceMotion" => true,
    "ethcommand.Ethernet_SwitchTrajectoryTorque" => true,
    "usbcomm.BroadcastSendPacket" => true,
    "usbcomm.CloseCommunication" => true,
    "usbcomm.GetActiveDevice" => true,
    "usbcomm.GetDeviceCount" => true,
    "usbcomm.GetDevices" => true,
    "usbcomm.InitCommunication" => true,
    "usbcomm.InitCommunicationEthernet" => true,
    "usbcomm.InitDataStructures" => true,
    "usbcomm.OpenRS485_Activate" => true,
    "usbcomm.OpenRS485_Read" => true,
    "usbcomm.OpenRS485_Write" => true,
    "usbcomm.ScanForNewDevice" => true,
    "usbcomm.SendPacket" => true,
    "usbcomm.SendPacketList" => true,
    "usbcomm.SetActiveDevice" => true,
    "usbcommand.ActivateCollisionAutomaticAvoidance" => true,
    "usbcommand.ActivateExtraProtectionPinchingWrist" => true,
    "usbcommand.ActivateSingularityAutomaticAvoidance" => true,
    "usbcommand.ClearErrorLog" => true,
    "usbcommand.CloseAPI" => true,
    "usbcommand.EraseAllProtectionZones" => true,
    "usbcommand.EraseAllTrajectories" => true,
    "usbcommand.GetAPIVersion" => true,
    "usbcommand.GetActualTrajectoryInfo" => true,
    "usbcommand.GetActuatorAcceleration" => true,
    "usbcommand.GetActuatorsPosition" => true,
    "usbcommand.GetAllRobotIdentity" => true,
    "usbcommand.GetAngularCommand" => true,
    "usbcommand.GetAngularCurrent" => true,
    "usbcommand.GetAngularCurrentMotor" => true,
    "usbcommand.GetAngularForce" => true,
    "usbcommand.GetAngularForceGravityFree" => true,
    "usbcommand.GetAngularPosition" => true,
    "usbcommand.GetAngularTorqueCommand" => true,
    "usbcommand.GetAngularTorqueGravityEstimation" => true,
    "usbcommand.GetAngularVelocity" => true,
    "usbcommand.GetCartesianCommand" => true,
    "usbcommand.GetCartesianForce" => true,
    "usbcommand.GetCartesianPosition" => true,
    "usbcommand.GetClientConfigurations" => true,
    "usbcommand.GetCodeVersion" => true,
    "usbcommand.GetCommandVelocity" => true,
    "usbcommand.GetControlMapping" => true,
    "usbcommand.GetControlType" => true,
    "usbcommand.GetDevValue" => true,
    "usbcommand.GetDevices" => true,
    "usbcommand.GetEndEffectorOffset" => true,
    "usbcommand.GetEthernetConfiguration" => true,
    "usbcommand.GetForcesInfo" => true,
    "usbcommand.GetGeneralInformations" => true,
    "usbcommand.GetGlobalTrajectoryInfo" => true,
    "usbcommand.GetGripperStatus" => true,
    "usbcommand.GetJoystickValue" => true,
    "usbcommand.GetPeripheralInventory" => true,
    "usbcommand.GetPositionCurrentActuators" => true,
    "usbcommand.GetProtectionZone" => true,
    "usbcommand.GetQuickStatus" => true,
    "usbcommand.GetRobotIdentity" => true,
    "usbcommand.GetSensorsInfo" => true,
    "usbcommand.GetSingularityVector" => true,
    "usbcommand.GetSpasmFilterValues" => true,
    "usbcommand.GetSystemError" => true,
    "usbcommand.GetSystemErrorCount" => true,
    "usbcommand.GetTrajectoryTorqueMode" => true,
    "usbcommand.InitAPI" => true,
    "usbcommand.InitEthernetAPI" => true,
    "usbcommand.InitFingers" => true,
    "usbcommand.MoveHome" => true,
    "usbcommand.ProgramFlash" => true,
    "usbcommand.RefresDevicesList" => true,
    "usbcommand.RestoreFactoryDefault" => true,
    "usbcommand.RunGravityZEstimationSequence" => true,
    "usbcommand.RunGravityZEstimationSequence7DOF" => true,
    "usbcommand.SendAdvanceTrajectory" => true,
    "usbcommand.SendAngularTorqueCommand" => true,
    "usbcommand.SendBasicTrajectory" => true,
    "usbcommand.SendCartesianForceCommand" => true,
    "usbcommand.SendJoystickCommand" => true,
    "usbcommand.SetActiveDevice" => true,
    "usbcommand.SetActiveDeviceEthernet" => true,
    "usbcommand.SetActuatorAddress" => true,
    "usbcommand.SetActuatorMaxVelocity" => true,
    "usbcommand.SetActuatorPID" => true,
    "usbcommand.SetActuatorPIDFilter" => true,
    "usbcommand.SetAngularControl" => true,
    "usbcommand.SetAngularInertiaDamping" => true,
    "usbcommand.SetAngularTorqueMinMax" => true,
    "usbcommand.SetCartesianControl" => true,
    "usbcommand.SetCartesianForceMinMax" => true,
    "usbcommand.SetCartesianInertiaDamping" => true,
    "usbcommand.SetClientConfigurations" => true,
    "usbcommand.SetControlMapping" => true,
    "usbcommand.SetDefaultGravityParam" => true,
    "usbcommand.SetDevValue" => true,
    "usbcommand.SetEndEffectorOffset" => true,
    "usbcommand.SetEthernetConfiguration" => true,
    "usbcommand.SetFrameType" => true,
    "usbcommand.SetGravityManualInputParam" => true,
    "usbcommand.SetGravityOptimalZParam" => true,
    "usbcommand.SetGravityPayload" => true,
    "usbcommand.SetGravityType" => true,
    "usbcommand.SetGravityVector" => true,
    "usbcommand.SetJointZero" => true,
    "usbcommand.SetLocalMACAddress" => true,
    "usbcommand.SetModel" => true,
    "usbcommand.SetPositionLimitDistance" => true,
    "usbcommand.SetProtectionZone" => true,
    "usbcommand.SetRobotConfiguration" => true,
    "usbcommand.SetSerialNumber" => true,
    "usbcommand.SetSpasmFilterValues" => true,
    "usbcommand.SetSwitchThreshold" => true,
    "usbcommand.SetTorqueActuatorDamping" => true,
    "usbcommand.SetTorqueActuatorGain" => true,
    "usbcommand.SetTorqueBrake" => true,
    "usbcommand.SetTorqueCommandMax" => true,
    "usbcommand.SetTorqueControlType" => true,
    "usbcommand.SetTorqueDampingMax" => true,
    "usbcommand.SetTorqueErrorDeadband" => true,
    "usbcommand.SetTorqueErrorResend" => true,
    "usbcommand.SetTorqueFeedCurrent" => true,
    "usbcommand.SetTorqueFeedCurrentVoltage" => true,
    "usbcommand.SetTorqueFeedFilter" => true,
    "usbcommand.SetTorqueFeedVelocity" => true,
    "usbcommand.SetTorqueFeedVelocityUnderGain" => true,
    "usbcommand.SetTorqueFilterControlEffort" => true,
    "usbcommand.SetTorqueFilterError" => true,
    "usbcommand.SetTorqueFilterMeasuredTorque" => true,
    "usbcommand.SetTorqueFilterVelocity" => true,
    "usbcommand.SetTorqueGain" => true,
    "usbcommand.SetTorqueGainMax" => true,
    "usbcommand.SetTorqueInactivityTimeActuator" => true,
    "usbcommand.SetTorqueInactivityTimeMainController" => true,
    "usbcommand.SetTorqueInactivityType" => true,
    "usbcommand.SetTorquePositionLimitDampingGain" => true,
    "usbcommand.SetTorquePositionLimitDampingMax" => true,
    "usbcommand.SetTorquePositionLimitRepulsGain" => true,
    "usbcommand.SetTorquePositionLimitRepulsMax" => true,
    "usbcommand.SetTorqueRateLimiter" => true,
    "usbcommand.SetTorqueRobotProtection" => true,
    "usbcommand.SetTorqueSafetyFactor" => true,
    "usbcommand.SetTorqueStaticFriction" => true,
    "usbcommand.SetTorqueStaticFrictionMax" => true,
    "usbcommand.SetTorqueVelocityLimitFilter" => true,
    "usbcommand.SetTorqueVibrationController" => true,
    "usbcommand.SetTorqueZero" => true,
    "usbcommand.StartControlAPI" => true,
    "usbcommand.StartCurrentLimitation" => true,
    "usbcommand.StartForceControl" => true,
    "usbcommand.StartRedundantJointNullSpaceMotion" => true,
    "usbcommand.StopControlAPI" => true,
    "usbcommand.StopCurrentLimitation" => true,
    "usbcommand.StopForceControl" => true,
    "usbcommand.StopRedundantJointNullSpaceMotion" => true,
    "usbcommand.SwitchTrajectoryTorque" => true,
    "Base/ActivateRobot" => true,
    "Base/ApplyQuickStop" => true,
    "Base/ChangePassword" => true,
    "Base/ClearFaults" => true,
    "Base/ComputeForwardKinematics" => true,
    "Base/ComputeInverseKinematics" => true,
    "Base/CreateUserProfile" => true,
    "Base/DeactivateRobot" => true,
    "Base/DeleteUserProfile" => true,
    "Base/ExecuteAction" => true,
    "Base/ExecuteWaypointTrajectory" => true,
    "Base/ExitRecoveryState" => true,
    "Base/FileRead" => true,
    "Base/FileSystemList" => true,
    "Base/FileWrite" => true,
    "Base/GetActuatorCount" => true,
    "Base/GetArmState" => true,
    "Base/GetCurrentOperatingMode" => true,
    "Base/GetFirmwareBundleVersions" => true,
    "Base/GetHandGuidingMode" => true,
    "Base/GetIPv4Configuration" => true,
    "Base/GetIPv4Information" => true,
    "Base/GetLastRecordedJointAngles" => true,
    "Base/GetMeasuredCartesianPose" => true,
    "Base/GetMeasuredJointAngles" => true,
    "Base/GetProductConfiguration" => true,
    "Base/GetServoingMode" => true,
    "Base/GetStorageList" => true,
    "Base/GetTrajectoryErrorReport" => true,
    "Base/GetUpdatingMode" => true,
    "Base/OnNotificationAcknowledgeActionTopic" => true,
    "Base/OnNotificationActionTopic" => true,
    "Base/OnNotificationArmStateTopic" => true,
    "Base/OnNotificationConfigurationChangeTopic" => true,
    "Base/OnNotificationControllerTopic" => true,
    "Base/OnNotificationEnablingDeviceTopic" => true,
    "Base/OnNotificationHandGuidingModeTopic" => true,
    "Base/OnNotificationMotionTopic" => true,
    "Base/OnNotificationOperatingModeTopic" => true,
    "Base/OnNotificationProgramRequestTopic" => true,
    "Base/OnNotificationRobotEventTopic" => true,
    "Base/OnNotificationServoingModeTopic" => true,
    "Base/OnNotificationUpdatingModeTopic" => true,
    "Base/PauseAction" => true,
    "Base/ReadAllUserProfiles" => true,
    "Base/ReadAllUserRoles" => true,
    "Base/ReadAllUsers" => true,
    "Base/ReadUserProfile" => true,
    "Base/Reboot" => true,
    "Base/ResumeAction" => true,
    "Base/SelectOperatingMode" => true,
    "Base/SendJointSpeedsCommand" => true,
    "Base/SendJointSpeedsJoystickCommand" => true,
    "Base/SendSelectedJointSpeedCommand" => true,
    "Base/SendSelectedJointSpeedJoystickCommand" => true,
    "Base/SendTwistCommand" => true,
    "Base/SendTwistJoystickCommand" => true,
    "Base/SetHandGuidingMode" => true,
    "Base/SetServoingMode" => true,
    "Base/SetUpdatingMode" => true,
    "Base/Stop" => true,
    "Base/StopAction" => true,
    "Base/Unsubscribe" => true,
    "Base/UpdateUserProfile" => true,
    "Base/ValidateWaypointList" => true,
    "BaseCyclic/Refresh" => true,
    "BaseCyclic/RefreshFeedback" => true,
    "ControlConfig/GetAllCollisionDetectionLimits" => true,
    "ControlConfig/GetAllEnergyLimits" => true,
    "ControlConfig/GetArmSpeedFactor" => true,
    "ControlConfig/GetCartesianReferenceFrame" => true,
    "ControlConfig/GetCollisionDetectionRangesList" => true,
    "ControlConfig/GetControlMode" => true,
    "ControlConfig/GetDesiredSpeeds" => true,
    "ControlConfig/GetEnergyLimitsRangesList" => true,
    "ControlConfig/GetGravityVector" => true,
    "ControlConfig/GetKinematicHardLimits" => true,
    "ControlConfig/GetLockedCartesianAxes" => true,
    "ControlConfig/GetPayloadInformation" => true,
    "ControlConfig/GetTcpTranslationSpeedSaturation" => true,
    "ControlConfig/GetToolConfiguration" => true,
    "ControlConfig/OnNotificationArmSpeedFactorTopic" => true,
    "ControlConfig/OnNotificationControlConfigurationTopic" => true,
    "ControlConfig/OnNotificationControlModeTopic" => true,
    "ControlConfig/ResetExternalWrenchFromFTSensor" => true,
    "ControlConfig/ResetGravityVector" => true,
    "ControlConfig/ResetPayloadInformation" => true,
    "ControlConfig/SetAllCollisionDetectionLimits" => true,
    "ControlConfig/SetAllEnergyLimits" => true,
    "ControlConfig/SetArmSpeedFactor" => true,
    "ControlConfig/SetCartesianReferenceFrame" => true,
    "ControlConfig/SetDesiredAngularTwist" => true,
    "ControlConfig/SetDesiredJointSpeeds" => true,
    "ControlConfig/SetDesiredLinearTwist" => true,
    "ControlConfig/SetGravityVector" => true,
    "ControlConfig/SetLockedCartesianAxes" => true,
    "ControlConfig/SetPayloadInformation" => true,
    "ControlConfig/Unsubscribe" => true,
    "ControlConfig/ZeroExternalWrenchFromFTSensor" => true,
    "ControllerDevices/Unsubscribe" => true,
    "DeviceConfig/GetBootloaderVersion" => true,
    "DeviceConfig/GetDeviceType" => true,
    "DeviceConfig/GetFirmwareVersion" => true,
    "DeviceConfig/GetMACAddress" => true,
    "DeviceConfig/GetModelNumber" => true,
    "DeviceConfig/GetPartNumber" => true,
    "DeviceConfig/GetPartNumberRevision" => true,
    "DeviceConfig/GetSerialNumber" => true,
    "DeviceManager/ReadAllDevices" => true,
    "EditingContext/SetEditingContext" => true,
    "EditingContext/UnsetEditingContext" => true,
    "EventBroker/ClearAllEvents" => true,
    "EventBroker/ClearEvent" => true,
    "EventBroker/GetEvents" => true,
    "EventBroker/LogEvent" => true,
    "EventBroker/LogEvents" => true,
    "EventBroker/OnNotificationEventTopic" => true,
    "EventBroker/Unsubscribe" => true,
    "IndustrialIO/ClearFaults" => true,
    "IndustrialIO/GetAllAnalogIOInfo" => true,
    "IndustrialIO/GetAllDigitalInputInfo" => true,
    "IndustrialIO/GetAllDigitalOutputInfo" => true,
    "IndustrialIO/GetAnalogIOConfiguration" => true,
    "IndustrialIO/GetAnalogIOInfo" => true,
    "IndustrialIO/GetDigitalInputConfiguration" => true,
    "IndustrialIO/GetDigitalInputInfo" => true,
    "IndustrialIO/GetDigitalOutputConfiguration" => true,
    "IndustrialIO/GetDigitalOutputInfo" => true,
    "IndustrialIO/OnNotificationAnalogIOChangeTopic" => true,
    "IndustrialIO/OnNotificationDigitalInputChangeTopic" => true,
    "IndustrialIO/OnNotificationDigitalOutputChangeTopic" => true,
    "IndustrialIO/OnNotificationWristAnalogIOChangeTopic" => true,
    "IndustrialIO/SetAnalogIOConfiguration" => true,
    "IndustrialIO/SetAnalogValue" => true,
    "IndustrialIO/SetDigitalInputConfiguration" => true,
    "IndustrialIO/SetDigitalOutputConfiguration" => true,
    "IndustrialIO/SetDigitalOutputHighState" => true,
    "IndustrialIO/SetDigitalOutputLowState" => true,
    "IndustrialIO/Unsubscribe" => true,
    "Modbus/CloseConnection" => true,
    "Modbus/InitConnection" => true,
    "Modbus/ReadCoils" => true,
    "Modbus/ReadDiscreteInputs" => true,
    "Modbus/ReadHoldingRegisters" => true,
    "Modbus/ReadInputRegisters" => true,
    "Modbus/WriteMultipleCoils" => true,
    "Modbus/WriteMultipleHoldRegisters" => true,
    "Modbus/WriteSingleCoil" => true,
    "Modbus/WriteSingleHoldRegister" => true,
    "Plugin/GetActionTypes" => true,
    "Plugin/GetConfiguration" => true,
    "Plugin/GetConfigurationSchema" => true,
    "Plugin/GetFeedback" => true,
    "Plugin/GetFeedbackSchema" => true,
    "Plugin/GetMetaData" => true,
    "Plugin/GetStatus" => true,
    "Plugin/GetVisualizers" => true,
    "Plugin/OnNotificationActionTopic" => true,
    "Plugin/OnNotificationConfigurationChangeTopic" => true,
    "Plugin/OnNotificationInfoChangeTopic" => true,
    "Plugin/OnNotificationStateTopic" => true,
    "Plugin/PauseAction" => true,
    "Plugin/ResetConfiguration" => true,
    "Plugin/ResumeAction" => true,
    "Plugin/SetConfiguration" => true,
    "Plugin/StartAction" => true,
    "Plugin/StopAction" => true,
    "Plugin/Unsubscribe" => true,
    "PluginManager/GetPluginInfo" => true,
    "PluginManager/GetPluginsList" => true,
    "PluginManager/LaunchPlugin" => true,
    "PluginManager/OnNotificationPluginInstallationTopic" => true,
    "PluginManager/OnNotificationPluginUpdatedTopic" => true,
    "PluginManager/ShutDownAllPlugins" => true,
    "PluginManager/ShutDownPlugin" => true,
    "PluginManager/Unsubscribe" => true,
    "ProgramRunner/CreateProgram" => true,
    "ProgramRunner/DeleteProgram" => true,
    "ProgramRunner/ExportProgram" => true,
    "ProgramRunner/GetStatus" => true,
    "ProgramRunner/ImportProgram" => true,
    "ProgramRunner/MigrateAllPrograms" => true,
    "ProgramRunner/MigrateProgram" => true,
    "ProgramRunner/OnNotificationConfigurationChangeTopic" => true,
    "ProgramRunner/OnNotificationExecutionEventTopic" => true,
    "ProgramRunner/OnNotificationStateChangeTopic" => true,
    "ProgramRunner/OnNotificationStatusChangeTopic" => true,
    "ProgramRunner/Pause" => true,
    "ProgramRunner/ReadAllPrograms" => true,
    "ProgramRunner/ReadProgram" => true,
    "ProgramRunner/Resume" => true,
    "ProgramRunner/Start" => true,
    "ProgramRunner/StartActions" => true,
    "ProgramRunner/Stop" => true,
    "ProgramRunner/Unsubscribe" => true,
    "ProgramRunner/UpdateProgram" => true,
    "ProgramRunner/ValidateProgram" => true,
    "ProtectionZone/CreateProtectionZone" => true,
    "ProtectionZone/DeleteProtectionZone" => true,
    "ProtectionZone/GetToolSphere" => true,
    "ProtectionZone/OnNotificationProtectionZoneChangeTopic" => true,
    "ProtectionZone/OnNotificationToolSphereChangeTopic" => true,
    "ProtectionZone/ReadAllProtectionZones" => true,
    "ProtectionZone/ReadProtectionZone" => true,
    "ProtectionZone/SetToolSphere" => true,
    "ProtectionZone/Unsubscribe" => true,
    "ProtectionZone/UpdateProtectionZone" => true,
    "SafetyControlUnitConfig/Unsubscribe" => true,
    "SafetyFunctions/GetAllElbowSpeedLimit" => true,
    "SafetyFunctions/GetAllJointPositionLimits" => true,
    "SafetyFunctions/GetAllJointSpeedLimit" => true,
    "SafetyFunctions/GetAllTcpSpeedLimits" => true,
    "SafetyFunctions/GetElbowSpeedLimit" => true,
    "SafetyFunctions/GetJointPositionLimits" => true,
    "SafetyFunctions/GetJointSpeedLimit" => true,
    "SafetyFunctions/GetProtectiveStopStatus" => true,
    "SafetyFunctions/GetSafetyFunctionsLimits" => true,
    "SafetyFunctions/GetSafetyFunctionsLimitsRange" => true,
    "SafetyFunctions/GetSafetyFunctionsStatus" => true,
    "SafetyFunctions/GetSafetySystemMode" => true,
    "SafetyFunctions/GetTcpSpeedLimits" => true,
    "SafetyFunctions/OnNotificationProtectiveStopChangeTopic" => true,
    "SafetyFunctions/OnNotificationSafetyFunctionChangeTopic" => true,
    "SafetyFunctions/OnNotificationSafetyModeChangeTopic" => true,
    "SafetyFunctions/SetAllElbowSpeedLimit" => true,
    "SafetyFunctions/SetAllJointPositionLimits" => true,
    "SafetyFunctions/SetAllJointSpeedLimit" => true,
    "SafetyFunctions/SetAllTcpSpeedLimits" => true,
    "SafetyFunctions/SetElbowSpeedLimit" => true,
    "SafetyFunctions/SetJointPositionLimits" => true,
    "SafetyFunctions/SetJointSpeedLimit" => true,
    "SafetyFunctions/SetSafetySystemMode" => true,
    "SafetyFunctions/SetTcpSpeedLimits" => true,
    "SafetyFunctions/Unsubscribe" => true,
    "SafetyIO/GetAllSafetyIOConfiguration" => true,
    "SafetyIO/GetSafetyIOConfiguration" => true,
    "SafetyIO/GetSafetyIOStatus" => true,
    "SafetyIO/OnNotificationSafetyIOChangeTopic" => true,
    "SafetyIO/SetAllSafetyIOConfiguration" => true,
    "SafetyIO/SetSafetyIOConfiguration" => true,
    "SafetyIO/Unsubscribe" => true,
    "Session/AddTemporaryUserRole" => true,
    "Session/CloseSession" => true,
    "Session/CreateSession" => true,
    "Session/GetConnections" => true,
    "Session/KeepAlive" => true,
    "Session/RemoveTemporaryUserRole" => true,
    "ToolManager/CreateCustomTool" => true,
    "ToolManager/DeleteCustomTool" => true,
    "ToolManager/GetActiveToolInformationList" => true,
    "ToolManager/GetAllToolsInformation" => true,
    "ToolManager/GetToolInformation" => true,
    "ToolManager/OnNotificationActiveToolInformationChangedTopic" => true,
    "ToolManager/OnNotificationToolInformationTopic" => true,
    "ToolManager/SelectActiveToolList" => true,
    "ToolManager/Unsubscribe" => true,
    "ToolManager/UpdateToolInformation" => true,
    "ToolPlugin/GetToolFeedback" => true,
    "ToolPlugin/GetToolInformation" => true,
    "ToolPlugin/GetToolsInformation" => true,
    "ToolPlugin/Jog" => true,
    "ToolPlugin/MoveRelative" => true,
    "ToolPlugin/OnNotificationToolInformationTopic" => true,
    "ToolPlugin/Unsubscribe" => true,
    "VariableManager/CreateNamespace" => true,
    "VariableManager/DeleteNamespace" => true,
    "VariableManager/DeleteVariable" => true,
    "VariableManager/GetAllNamespaces" => true,
    "VariableManager/GetAllVariableJsonSchemas" => true,
    "VariableManager/GetAllVariables" => true,
    "VariableManager/GetVariable" => true,
    "VariableManager/Interpolate" => true,
    "VariableManager/OnNotificationVariableChangeTopic" => true,
    "VariableManager/OnNotificationVariableJsonSchemasChangedTopic" => true,
    "VariableManager/SetVariable" => true,
    "VariableManager/Unsubscribe" => true,
    "WristConfigC61/ClearFaults" => true,
    "WristConfigC61/GetAllAnalogIOInfo" => true,
    "WristConfigC61/GetAllDigitalIOInfo" => true,
    "WristConfigC61/GetAnalogIOConfiguration" => true,
    "WristConfigC61/GetAnalogIOInfo" => true,
    "WristConfigC61/GetArmSerialNumber" => true,
    "WristConfigC61/GetDigitalIOConfiguration" => true,
    "WristConfigC61/GetDigitalIOInfo" => true,
    "WristConfigC61/GetPowerSupply24VState" => true,
    "WristConfigC61/GetRS485Configuration" => true,
    "WristConfigC61/SetAnalogIOConfiguration" => true,
    "WristConfigC61/SetAnalogValue" => true,
    "WristConfigC61/SetDigitalIOConfiguration" => true,
    "WristConfigC61/SetDigitalOutputHighState" => true,
    "WristConfigC61/SetDigitalOutputLowState" => true,
    "WristConfigC61/SetPowerSupply24VState" => true,
    "WristConfigC61/SetRS485Configuration" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "kinova_classic" => true,
    "kinova_cyclic" => true,
    "vendor_native" => true,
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
