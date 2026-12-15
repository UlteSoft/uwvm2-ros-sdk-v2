require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.flexiv.v1".freeze
  DEFAULT_VERSION = 131328
  DEFAULT_PROFILE_ID = 4005340290
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 38
  WIRE_TYPE_COUNT = 80
  OFFICIAL_RECORD_COUNT = 80
  OFFICIAL_CONSTANT_COUNT = 34
  ROUTE_COUNT = 4915
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 977
  COMMAND_ROUTE_COUNT = 3938
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 55
  OPERATIONS = [
    "flexiv.version", "flexiv.profile", "flexiv.wire.decode", "flexiv.wire.encode",
    "flexiv.feedback.submit", "flexiv.feedback.take", "flexiv.command.submit", "flexiv.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_FOXY_HEAD_0_9_0" => 1266375369, "PROFILE_FOXY_0_6_0" => 1190304571, "PROFILE_FOXY_0_6_1" => 1173526952, "PROFILE_FOXY_0_7_0" => 1612016852,
    "PROFILE_FOXY_0_8_0" => 3464912213, "PROFILE_FOXY_0_9_0" => 3886624494, "PROFILE_HUMBLE_V1_HEAD_1_9_4" => 1920793017, "PROFILE_HUMBLE_0_10_0" => 2516920271,
    "PROFILE_HUMBLE_0_8_0" => 1324895238, "PROFILE_HUMBLE_0_9_1" => 3570721210, "PROFILE_HUMBLE_1_4_0" => 1633839325, "PROFILE_HUMBLE_1_5_0" => 1508325206,
    "PROFILE_HUMBLE_1_5_1" => 1525102825, "PROFILE_HUMBLE_1_6_0" => 3066256519, "PROFILE_HUMBLE_1_7_0" => 2956307872, "PROFILE_HUMBLE_1_8_0" => 353748297,
    "PROFILE_HUMBLE_1_9_0" => 775460578, "PROFILE_HUMBLE_1_9_1" => 792238197, "PROFILE_HUMBLE_1_9_3" => 758682959, "PROFILE_HUMBLE_1_9_4" => 708350102,
    "PROFILE_HUMBLE_2_0_0" => 3154917560, "PROFILE_HUMBLE_2_1_0" => 585670047, "PROFILE_JAZZY_V1_HEAD_1_9_4" => 2661580080, "PROFILE_JAZZY_1_8_0" => 3577699592,
    "PROFILE_JAZZY_1_9_0" => 998109487, "PROFILE_JAZZY_1_9_1" => 981331868, "PROFILE_JAZZY_1_9_3" => 1014887106, "PROFILE_JAZZY_1_9_4" => 930999011,
    "PROFILE_JAZZY_2_0_0" => 1436092777, "PROFILE_JAZZY_2_1_0" => 4005340290, "PROFILE_LYRICAL_V1_HEAD_1_9_4" => 84290, "PROFILE_LYRICAL_1_9_4" => 373838385,
    "PROFILE_MAIN_HEAD_0_10_0" => 284276998, "PROFILE_NOETIC_0_10_0" => 3574946932, "PROFILE_NOETIC_0_6_1" => 1762553342, "PROFILE_NOETIC_0_7_0" => 53611178,
    "PROFILE_NOETIC_0_8_0" => 2634148287, "PROFILE_NOETIC_0_9_0" => 3055860568
  }.freeze
  WIRE_TYPES = {
    "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043, "WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE" => 197772519, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE" => 233314272,
    "WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE" => 278190254, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND" => 386927652, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED" => 400168000,
    "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL" => 406361709, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE" => 444847766, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE" => 504552599, "WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST" => 584285883,
    "WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST" => 619031929, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846, "WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT" => 946705105,
    "WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST" => 953873090, "WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND" => 962767339, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533,
    "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338, "WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE" => 1358283133, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258,
    "WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES" => 1457557399, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND" => 1733319775,
    "WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE" => 1788634425, "WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST" => 1797818901, "WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS" => 1860562381, "WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT" => 1896446479,
    "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT" => 2159287147,
    "WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES" => 2162092298, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST" => 2164356777, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265, "WIRE_TYPE_FLEXIV_MSGS_MSG_MODE" => 2190926896,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" => 2294980202, "WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE" => 2338475580, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK" => 2443909577, "WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND" => 2454548332,
    "WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST" => 2478991880, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST" => 2481692989, "WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE" => 2612483939, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861,
    "WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE" => 2710083051, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE" => 2792403301,
    "WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE" => 2793640100, "WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL" => 2814043129, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" => 2848275800,
    "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED" => 2868157576, "WIRE_TYPE_STD_MSGS_MSG_BOOL" => 2889004680, "WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK" => 2896592893, "WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL" => 2917857312,
    "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862, "WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL" => 3018271517, "WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE" => 3423280686, "WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS" => 3481344324,
    "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368, "WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL" => 3495628699, "WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE" => 3505427558, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987,
    "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015, "WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES" => 3644633318,
    "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991, "WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS" => 3998284360, "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049,
    "WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK" => 4103074159, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345, "WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST" => 4120596831, "WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST" => 4123542794
  }.freeze
  OFFICIAL_CONSTANTS = {
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
    "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
    "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
    "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
    "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
    "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE" => 0, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE" => 9,
    "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE" => 3, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION" => 5, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION" => 6, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION" => 7,
    "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE" => 10, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE" => 8, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE" => 2, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION" => 4,
    "CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE" => 1, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN" => -1
  }.freeze
  OFFICIAL_RECORDS = [
    "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
    "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
    "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
    "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/action/GripperCommand_Feedback",
    "control_msgs/action/GripperCommand_FeedbackMessage", "control_msgs/action/GripperCommand_GetResult_Request", "control_msgs/action/GripperCommand_GetResult_Response", "control_msgs/action/GripperCommand_Goal",
    "control_msgs/action/GripperCommand_Result", "control_msgs/action/GripperCommand_SendGoal_Request", "control_msgs/action/GripperCommand_SendGoal_Response", "control_msgs/msg/GripperCommand",
    "control_msgs/msg/JointComponentTolerance", "control_msgs/msg/JointTolerance", "control_msgs/msg/JointTrajectoryControllerState", "control_msgs/srv/QueryTrajectoryState_Request",
    "control_msgs/srv/QueryTrajectoryState_Response", "flexiv_msgs/action/Grasp_Feedback", "flexiv_msgs/action/Grasp_FeedbackMessage", "flexiv_msgs/action/Grasp_GetResult_Request",
    "flexiv_msgs/action/Grasp_GetResult_Response", "flexiv_msgs/action/Grasp_Goal", "flexiv_msgs/action/Grasp_Result", "flexiv_msgs/action/Grasp_SendGoal_Request",
    "flexiv_msgs/action/Grasp_SendGoal_Response", "flexiv_msgs/action/Move_Feedback", "flexiv_msgs/action/Move_FeedbackMessage", "flexiv_msgs/action/Move_GetResult_Request",
    "flexiv_msgs/action/Move_GetResult_Response", "flexiv_msgs/action/Move_Goal", "flexiv_msgs/action/Move_Result", "flexiv_msgs/action/Move_SendGoal_Request",
    "flexiv_msgs/action/Move_SendGoal_Response", "flexiv_msgs/msg/Digital", "flexiv_msgs/msg/GPIOStates", "flexiv_msgs/msg/JointPosVel",
    "flexiv_msgs/msg/Mode", "flexiv_msgs/msg/RobotStates", "flexiv_rdk/msg/CartesianCommand", "flexiv_rdk/msg/CartesianCommands",
    "flexiv_rdk/msg/JointPositionCommand", "flexiv_rdk/msg/JointPositionCommands", "flexiv_rdk/msg/JointTorqueCommand", "flexiv_rdk/msg/JointTorqueCommands",
    "flexiv_rdk/msg/RobotState", "flexiv_rdk/msg/RobotStates", "flexiv_rdk/srv/Invoke_Request", "flexiv_rdk/srv/Invoke_Response",
    "geometry_msgs/msg/Point", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped", "geometry_msgs/msg/Quaternion",
    "geometry_msgs/msg/Transform", "geometry_msgs/msg/Twist", "geometry_msgs/msg/TwistStamped", "geometry_msgs/msg/Vector3",
    "geometry_msgs/msg/Wrench", "geometry_msgs/msg/WrenchStamped", "sensor_msgs/msg/JointState", "std_msgs/msg/Bool",
    "std_msgs/msg/Header", "std_srvs/srv/Trigger_Request", "std_srvs/srv/Trigger_Response", "trajectory_msgs/msg/JointTrajectory",
    "trajectory_msgs/msg/JointTrajectoryPoint", "trajectory_msgs/msg/MultiDOFJointTrajectory", "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID"
  ].freeze
  ROUTES = [
    "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
    "/joint_states", "/rdk/getRobotStates", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result",
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates",
    "/rdk/Gripper/grasp", "/rdk/Gripper/move", "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
    "/dynamic_joint_states" => 'feedback',
    "/external_wrench_in_base_broadcaster/external_wrench_in_base" => 'feedback',
    "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp" => 'feedback',
    "/force_torque_sensor_broadcaster/wrench" => 'feedback',
    "/joint_states" => 'feedback',
    "/rdk/getRobotStates" => 'feedback',
    "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" => 'command',
    "/rdk/Gripper/getGripperStates" => 'command',
    "/rdk/Gripper/grasp" => 'command',
    "/rdk/Gripper/move" => 'command',
    "/rdk/Gripper/stop" => 'command',
    "/rdk/Model/getCoriolisForce" => 'command',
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
  SAMPLE_FRAME = [0, 1, 0, 0, 6, 1].freeze
  RECORD_FIELDS = [
    { name: :pin, num: 0, idx: 0, off: 4, w: 1, big: false, sample: [6] },
    { name: :state, num: 1, idx: 0, off: 5, w: 1, big: false, sample: [1] },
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
    def version; @transport ? @transport.call("flexiv.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("flexiv.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("flexiv.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("flexiv.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("flexiv.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("flexiv.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("flexiv.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("flexiv.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 7
  DOMAIN_CONTROL_HZ = 1000
  FLEXIV_MODE_IDLE = 0
  FLEXIV_MODE_RT_JOINT_POSITION = 1
  FLEXIV_MODE_RT_JOINT_TORQUE = 2
  FLEXIV_MODE_NRT_CARTESIAN = 4
  FLEXIV_MODE_NRT_PLAN_EXEC = 5
  FLEXIV_GRIPPER_MOVE = 1
  FLEXIV_GRIPPER_GRASP = 2
  FLEXIV_FAULT_NONE = 0
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class FlexivOperationalModeCmd
    MAGIC = 1464994817
    attr_accessor :rdk_mode_code, :enable_drive_bit, :clear_fault_bit, :plan_index_id, :watchdog_ms
    def initialize(rdk_mode_code = 2, enable_drive_bit = 1, clear_fault_bit = 1, plan_index_id = 0, watchdog_ms = 100)
      @rdk_mode_code = rdk_mode_code; @enable_drive_bit = enable_drive_bit; @clear_fault_bit = clear_fault_bit; @plan_index_id = plan_index_id; @watchdog_ms = watchdog_ms
    end
    def self.sample; new; end
    def validate?
      @rdk_mode_code.is_a?(Integer) && @rdk_mode_code >= 0 && @rdk_mode_code <= 7 && @enable_drive_bit.is_a?(Integer) && @enable_drive_bit >= 0 && @enable_drive_bit <= 1 && @clear_fault_bit.is_a?(Integer) && @clear_fault_bit >= 0 && @clear_fault_bit <= 1 && @plan_index_id.is_a?(Integer) && @plan_index_id >= 0 && @plan_index_id <= 255 && @watchdog_ms.is_a?(Integer) && @watchdog_ms >= 1 && @watchdog_ms <= 2000
    end
    def encode
      return nil unless validate?
      [1, 12, 82, 87, (@rdk_mode_code & 0xff), ((@rdk_mode_code >> 8) & 0xff), ((@rdk_mode_code >> 16) & 0xff), ((@rdk_mode_code >> 24) & 0xff), (@enable_drive_bit & 0xff), ((@enable_drive_bit >> 8) & 0xff), ((@enable_drive_bit >> 16) & 0xff), ((@enable_drive_bit >> 24) & 0xff), (@clear_fault_bit & 0xff), ((@clear_fault_bit >> 8) & 0xff), ((@clear_fault_bit >> 16) & 0xff), ((@clear_fault_bit >> 24) & 0xff), (@plan_index_id & 0xff), ((@plan_index_id >> 8) & 0xff), ((@plan_index_id >> 16) & 0xff), ((@plan_index_id >> 24) & 0xff), (@watchdog_ms & 0xff), ((@watchdog_ms >> 8) & 0xff), ((@watchdog_ms >> 16) & 0xff), ((@watchdog_ms >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FlexivRtJointTorqueCmd
    MAGIC = 1464994818
    attr_accessor :control_mode_code, :axis_index, :pos_q_mrad, :torque_mnm, :max_vel_mrad_s
    def initialize(control_mode_code = 2, axis_index = 3, pos_q_mrad = 400, torque_mnm = 6500, max_vel_mrad_s = 1500)
      @control_mode_code = control_mode_code; @axis_index = axis_index; @pos_q_mrad = pos_q_mrad; @torque_mnm = torque_mnm; @max_vel_mrad_s = max_vel_mrad_s
    end
    def self.sample; new; end
    def validate?
      @control_mode_code.is_a?(Integer) && @control_mode_code >= 1 && @control_mode_code <= 3 && @axis_index.is_a?(Integer) && @axis_index >= 0 && @axis_index <= 6 && @pos_q_mrad.is_a?(Integer) && @pos_q_mrad >= -3142 && @pos_q_mrad <= 3142 && @torque_mnm.is_a?(Integer) && @torque_mnm >= -120000 && @torque_mnm <= 120000 && @max_vel_mrad_s.is_a?(Integer) && @max_vel_mrad_s >= 50 && @max_vel_mrad_s <= 4000
    end
    def encode
      return nil unless validate?
      [2, 12, 82, 87, (@control_mode_code & 0xff), ((@control_mode_code >> 8) & 0xff), ((@control_mode_code >> 16) & 0xff), ((@control_mode_code >> 24) & 0xff), (@axis_index & 0xff), ((@axis_index >> 8) & 0xff), ((@axis_index >> 16) & 0xff), ((@axis_index >> 24) & 0xff), (@pos_q_mrad & 0xff), ((@pos_q_mrad >> 8) & 0xff), ((@pos_q_mrad >> 16) & 0xff), ((@pos_q_mrad >> 24) & 0xff), (@torque_mnm & 0xff), ((@torque_mnm >> 8) & 0xff), ((@torque_mnm >> 16) & 0xff), ((@torque_mnm >> 24) & 0xff), (@max_vel_mrad_s & 0xff), ((@max_vel_mrad_s >> 8) & 0xff), ((@max_vel_mrad_s >> 16) & 0xff), ((@max_vel_mrad_s >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FlexivCartesianImpedanceCmd
    MAGIC = 1464994819
    attr_accessor :gripper_op_code, :width_um, :force_limit_mn, :trans_stiff_n_m, :do_port_mask
    def initialize(gripper_op_code = 2, width_um = 42000, force_limit_mn = 25000, trans_stiff_n_m = 2500, do_port_mask = 1)
      @gripper_op_code = gripper_op_code; @width_um = width_um; @force_limit_mn = force_limit_mn; @trans_stiff_n_m = trans_stiff_n_m; @do_port_mask = do_port_mask
    end
    def self.sample; new; end
    def validate?
      @gripper_op_code.is_a?(Integer) && @gripper_op_code >= 0 && @gripper_op_code <= 3 && @width_um.is_a?(Integer) && @width_um >= 0 && @width_um <= 100000 && @force_limit_mn.is_a?(Integer) && @force_limit_mn >= 1000 && @force_limit_mn <= 60000 && @trans_stiff_n_m.is_a?(Integer) && @trans_stiff_n_m >= 100 && @trans_stiff_n_m <= 10000 && @do_port_mask.is_a?(Integer) && @do_port_mask >= 0 && @do_port_mask <= 65535
    end
    def encode
      return nil unless validate?
      [3, 12, 82, 87, (@gripper_op_code & 0xff), ((@gripper_op_code >> 8) & 0xff), ((@gripper_op_code >> 16) & 0xff), ((@gripper_op_code >> 24) & 0xff), (@width_um & 0xff), ((@width_um >> 8) & 0xff), ((@width_um >> 16) & 0xff), ((@width_um >> 24) & 0xff), (@force_limit_mn & 0xff), ((@force_limit_mn >> 8) & 0xff), ((@force_limit_mn >> 16) & 0xff), ((@force_limit_mn >> 24) & 0xff), (@trans_stiff_n_m & 0xff), ((@trans_stiff_n_m >> 8) & 0xff), ((@trans_stiff_n_m >> 16) & 0xff), ((@trans_stiff_n_m >> 24) & 0xff), (@do_port_mask & 0xff), ((@do_port_mask >> 8) & 0xff), ((@do_port_mask >> 16) & 0xff), ((@do_port_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FlexivRobotStatesTelemetry
    MAGIC = 1464994820
    attr_accessor :rdk_mode_code, :fault_state_bit, :joint_q_mrad, :ext_force_mn, :digital_in_mask
    def initialize(rdk_mode_code = 2, fault_state_bit = 0, joint_q_mrad = 398, ext_force_mn = 1250, digital_in_mask = 5)
      @rdk_mode_code = rdk_mode_code; @fault_state_bit = fault_state_bit; @joint_q_mrad = joint_q_mrad; @ext_force_mn = ext_force_mn; @digital_in_mask = digital_in_mask
    end
    def self.sample; new; end
    def validate?
      @rdk_mode_code.is_a?(Integer) && @rdk_mode_code >= 0 && @rdk_mode_code <= 7 && @fault_state_bit.is_a?(Integer) && @fault_state_bit >= 0 && @fault_state_bit <= 1 && @joint_q_mrad.is_a?(Integer) && @joint_q_mrad >= -3142 && @joint_q_mrad <= 3142 && @ext_force_mn.is_a?(Integer) && @ext_force_mn >= -200000 && @ext_force_mn <= 200000 && @digital_in_mask.is_a?(Integer) && @digital_in_mask >= 0 && @digital_in_mask <= 65535
    end
    def encode
      return nil unless validate?
      [4, 12, 82, 87, (@rdk_mode_code & 0xff), ((@rdk_mode_code >> 8) & 0xff), ((@rdk_mode_code >> 16) & 0xff), ((@rdk_mode_code >> 24) & 0xff), (@fault_state_bit & 0xff), ((@fault_state_bit >> 8) & 0xff), ((@fault_state_bit >> 16) & 0xff), ((@fault_state_bit >> 24) & 0xff), (@joint_q_mrad & 0xff), ((@joint_q_mrad >> 8) & 0xff), ((@joint_q_mrad >> 16) & 0xff), ((@joint_q_mrad >> 24) & 0xff), (@ext_force_mn & 0xff), ((@ext_force_mn >> 8) & 0xff), ((@ext_force_mn >> 16) & 0xff), ((@ext_force_mn >> 24) & 0xff), (@digital_in_mask & 0xff), ((@digital_in_mask >> 8) & 0xff), ((@digital_in_mask >> 16) & 0xff), ((@digital_in_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class FlexivModeLifecycleClient
    def initialize(client); @client = client; @next_seq = 1; end
    def enable_and_set_rdk_mode(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FlexivRtTorqueMotionClient
    def initialize(client); @client = client; @next_seq = 1; end
    def stream_joint_torque_command(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FlexivCartesianGripperClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_cartesian_stiffness_and_gripper(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class FlexivRobotStatesClient
    def initialize(client); @client = client; @next_seq = 1; end
    def decode_robot_states_and_digital_io(cmd)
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
    "Gripper.getGripperStates" => true,
    "Gripper.grasp" => true,
    "Gripper.move" => true,
    "Gripper.stop" => true,
    "Model.getCoriolisForce" => true,
    "Model.getCoriolisMatrix" => true,
    "Model.getGravityForce" => true,
    "Model.getJacobian" => true,
    "Model.getJacobianDot" => true,
    "Model.getMassMatrix" => true,
    "Model.reload" => true,
    "Model.update" => true,
    "Robot.clearFault" => true,
    "Robot.connect" => true,
    "Robot.disconnect" => true,
    "Robot.enable" => true,
    "Robot.executePlan" => true,
    "Robot.executePrimitive" => true,
    "Robot.getGlobalVariables" => true,
    "Robot.getMode" => true,
    "Robot.getPlanInfo" => true,
    "Robot.getPlanNameList" => true,
    "Robot.getPrimitiveStates" => true,
    "Robot.info" => true,
    "Robot.isBusy" => true,
    "Robot.isConnected" => true,
    "Robot.isEnablingButtonPressed" => true,
    "Robot.isEstopReleased" => true,
    "Robot.isFault" => true,
    "Robot.isOperational" => true,
    "Robot.isRecoveryState" => true,
    "Robot.isStopped" => true,
    "Robot.pausePlan" => true,
    "Robot.readDigitalInput" => true,
    "Robot.resetCartesianStiffness" => true,
    "Robot.resetMaxContactWrench" => true,
    "Robot.resetNullSpacePosture" => true,
    "Robot.runAutoRecovery" => true,
    "Robot.sendCartesianMotionForce" => true,
    "Robot.sendJointPosition" => true,
    "Robot.setCartesianStiffness" => true,
    "Robot.setForceControlAxis" => true,
    "Robot.setForceControlFrame" => true,
    "Robot.setGlobalVariables" => true,
    "Robot.setMaxContactWrench" => true,
    "Robot.setMode" => true,
    "Robot.setNullSpacePosture" => true,
    "Robot.setPassiveForceControl" => true,
    "Robot.stop" => true,
    "Robot.switchTcp" => true,
    "Robot.writeDigitalOutput" => true,
    "getRobotStates" => true,
    "streamCartesianMotionForce" => true,
    "streamJointPosition" => true,
    "streamJointTorque" => true,
  }.freeze
  NATIVE_GROUP_SET = {
    "flexiv_rdk" => true,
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
