<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.flexiv.v1";
    public const DEFAULT_VERSION = 131328;
    public const DEFAULT_PROFILE_ID = 4005340290;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 38;
    public const WIRE_TYPE_COUNT = 80;
    public const OFFICIAL_RECORD_COUNT = 80;
    public const OFFICIAL_CONSTANT_COUNT = 34;
    public const ROUTE_COUNT = 4915;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 977;
    public const COMMAND_ROUTE_COUNT = 3938;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 55;
    public const OPERATIONS = [
        "flexiv.version", "flexiv.profile", "flexiv.wire.decode", "flexiv.wire.encode",
        "flexiv.feedback.submit", "flexiv.feedback.take", "flexiv.command.submit", "flexiv.command.result"
    ];
    public const PROFILES = [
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
    ];
    public const WIRE_TYPES = [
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
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
        "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
        "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE" => 0, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE" => 9,
        "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE" => 3, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION" => 5, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION" => 6, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION" => 7,
        "CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE" => 10, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE" => 8, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE" => 2, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION" => 4,
        "CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE" => 1, "CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN" => -1
    ];
    public const OFFICIAL_RECORDS = [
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
    ];
    public const ROUTES = [
        "/dynamic_joint_states", "/external_wrench_in_base_broadcaster/external_wrench_in_base", "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp", "/force_torque_sensor_broadcaster/wrench",
        "/joint_states", "/rdk/getRobotStates", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result",
        "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rizon_arm_controller/follow_joint_trajectory/_action/get_result", "/rdk/Gripper/getGripperStates",
        "/rdk/Gripper/grasp", "/rdk/Gripper/move", "/rdk/Gripper/stop", "/rdk/Model/getCoriolisForce"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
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
    ];
    private const OFFICIAL_RECORD_SET = [
        "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true, "action_msgs/msg/GoalStatusArray" => true, "action_msgs/srv/CancelGoal_Request" => true,
        "action_msgs/srv/CancelGoal_Response" => true, "builtin_interfaces/msg/Duration" => true, "builtin_interfaces/msg/Time" => true, "control_msgs/action/FollowJointTrajectory_Feedback" => true,
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Request" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Response" => true, "control_msgs/action/FollowJointTrajectory_Goal" => true,
        "control_msgs/action/FollowJointTrajectory_Result" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Request" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Response" => true, "control_msgs/action/GripperCommand_Feedback" => true,
        "control_msgs/action/GripperCommand_FeedbackMessage" => true, "control_msgs/action/GripperCommand_GetResult_Request" => true, "control_msgs/action/GripperCommand_GetResult_Response" => true, "control_msgs/action/GripperCommand_Goal" => true,
        "control_msgs/action/GripperCommand_Result" => true, "control_msgs/action/GripperCommand_SendGoal_Request" => true, "control_msgs/action/GripperCommand_SendGoal_Response" => true, "control_msgs/msg/GripperCommand" => true,
        "control_msgs/msg/JointComponentTolerance" => true, "control_msgs/msg/JointTolerance" => true, "control_msgs/msg/JointTrajectoryControllerState" => true, "control_msgs/srv/QueryTrajectoryState_Request" => true,
        "control_msgs/srv/QueryTrajectoryState_Response" => true, "flexiv_msgs/action/Grasp_Feedback" => true, "flexiv_msgs/action/Grasp_FeedbackMessage" => true, "flexiv_msgs/action/Grasp_GetResult_Request" => true,
        "flexiv_msgs/action/Grasp_GetResult_Response" => true, "flexiv_msgs/action/Grasp_Goal" => true, "flexiv_msgs/action/Grasp_Result" => true, "flexiv_msgs/action/Grasp_SendGoal_Request" => true,
        "flexiv_msgs/action/Grasp_SendGoal_Response" => true, "flexiv_msgs/action/Move_Feedback" => true, "flexiv_msgs/action/Move_FeedbackMessage" => true, "flexiv_msgs/action/Move_GetResult_Request" => true,
        "flexiv_msgs/action/Move_GetResult_Response" => true, "flexiv_msgs/action/Move_Goal" => true, "flexiv_msgs/action/Move_Result" => true, "flexiv_msgs/action/Move_SendGoal_Request" => true,
        "flexiv_msgs/action/Move_SendGoal_Response" => true, "flexiv_msgs/msg/Digital" => true, "flexiv_msgs/msg/GPIOStates" => true, "flexiv_msgs/msg/JointPosVel" => true,
        "flexiv_msgs/msg/Mode" => true, "flexiv_msgs/msg/RobotStates" => true, "flexiv_rdk/msg/CartesianCommand" => true, "flexiv_rdk/msg/CartesianCommands" => true,
        "flexiv_rdk/msg/JointPositionCommand" => true, "flexiv_rdk/msg/JointPositionCommands" => true, "flexiv_rdk/msg/JointTorqueCommand" => true, "flexiv_rdk/msg/JointTorqueCommands" => true,
        "flexiv_rdk/msg/RobotState" => true, "flexiv_rdk/msg/RobotStates" => true, "flexiv_rdk/srv/Invoke_Request" => true, "flexiv_rdk/srv/Invoke_Response" => true,
        "geometry_msgs/msg/Point" => true, "geometry_msgs/msg/Pose" => true, "geometry_msgs/msg/PoseStamped" => true, "geometry_msgs/msg/Quaternion" => true,
        "geometry_msgs/msg/Transform" => true, "geometry_msgs/msg/Twist" => true, "geometry_msgs/msg/TwistStamped" => true, "geometry_msgs/msg/Vector3" => true,
        "geometry_msgs/msg/Wrench" => true, "geometry_msgs/msg/WrenchStamped" => true, "sensor_msgs/msg/JointState" => true, "std_msgs/msg/Bool" => true,
        "std_msgs/msg/Header" => true, "std_srvs/srv/Trigger_Request" => true, "std_srvs/srv/Trigger_Response" => true, "trajectory_msgs/msg/JointTrajectory" => true,
        "trajectory_msgs/msg/JointTrajectoryPoint" => true, "trajectory_msgs/msg/MultiDOFJointTrajectory" => true, "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" => true, "unique_identifier_msgs/msg/UUID" => true
    ];
    private const ROUTE_SET = [
        "/dynamic_joint_states" => true, "/external_wrench_in_base_broadcaster/external_wrench_in_base" => true, "/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp" => true, "/force_torque_sensor_broadcaster/wrench" => true,
        "/joint_states" => true, "/rdk/getRobotStates" => true, "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" => true, "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" => true,
        "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" => true, "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" => true, "/rizon_arm_controller/follow_joint_trajectory/_action/get_result" => true, "/rdk/Gripper/getGripperStates" => true,
        "/rdk/Gripper/grasp" => true, "/rdk/Gripper/move" => true, "/rdk/Gripper/stop" => true, "/rdk/Model/getCoriolisForce" => true
    ];
    public static function hasOfficialRecord(string $name): bool { return isset(self::OFFICIAL_RECORD_SET[$name]); }
    public static function hasRoute(string $endpoint): bool { return isset(self::ROUTE_SET[$endpoint]); }
    public static function routeRole(string $endpoint): ?string { return self::ROUTE_ROLES[$endpoint] ?? null; }
    public static function agpPageCount(int $totalLen, int $pageCap): int { return ($totalLen <= 0 || $pageCap <= 0) ? 0 : intdiv($totalLen - 1, $pageCap) + 1; }
    public static function rtOpName(int $typeId): ?string { return self::RT_OPERATIONS[$typeId] ?? null; }
    private static function isByteList(array $arr, int $min): bool {
        $n = count($arr);
        if ($n < $min) return false;
        for ($i = 0; $i < $n; ++$i) { if (!array_key_exists($i, $arr) || !is_int($arr[$i]) || $arr[$i] < 0 || $arr[$i] > 255) return false; }
        return true;
    }
    public static function encodeAgpPage(int $flags, int $totalLen, int $pageOffset, array $payload): ?array {
        if ($flags < 0 || $flags > 0xffffffff || $totalLen < 0 || $pageOffset < 0 || $pageOffset > 0xffffffff) return null;
        if (!self::isByteList($payload, 0)) return null;
        $plen = count($payload);
        if ($plen > 0xffffffff || $plen > $totalLen - $pageOffset) return null;
        $out = [0x41, 0x47, 0x50, 0x01];
        $f = $flags; for ($i = 0; $i < 4; ++$i) { $out[] = $f & 0xff; $f >>= 8; }
        $lo = $totalLen % 4294967296; $hi = intdiv($totalLen, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        $o = $pageOffset; for ($i = 0; $i < 4; ++$i) { $out[] = $o & 0xff; $o >>= 8; }
        $pl = $plen; for ($i = 0; $i < 4; ++$i) { $out[] = $pl & 0xff; $pl >>= 8; }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }
    public static function decodeAgpPage(array $frame): ?array {
        if (!self::isByteList($frame, 24) || $frame[0] !== 0x41 || $frame[1] !== 0x47 || $frame[2] !== 0x50 || $frame[3] !== 0x01) return null;
        $fl = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $lo = $frame[8] + $frame[9] * 256 + $frame[10] * 65536 + $frame[11] * 16777216;
        $hi = $frame[12] + $frame[13] * 256 + $frame[14] * 65536 + $frame[15] * 16777216;
        $tl = $lo + $hi * 4294967296;
        $off = $frame[16] + $frame[17] * 256 + $frame[18] * 65536 + $frame[19] * 16777216;
        $pl = $frame[20] + $frame[21] * 256 + $frame[22] * 65536 + $frame[23] * 16777216;
        if (24 + $pl !== count($frame) || $off + $pl > $tl) return null;
        return ["flags" => $fl, "totalLen" => $tl, "pageOffset" => $off, "pageLen" => $pl, "payload" => array_slice($frame, 24)];
    }
    public const SAMPLE_FRAME = [0, 1, 0, 0, 6, 1];
    private const RECORD_FIELDS = [
        ["name" => "pin", "num" => 0, "idx" => 0, "off" => 4, "w" => 1, "big" => false, "sample" => [6]],
        ["name" => "state", "num" => 1, "idx" => 0, "off" => 5, "w" => 1, "big" => false, "sample" => [1]],
    ];

    public static function sampleObservation(): array {
        $rec = [];
        foreach (self::RECORD_FIELDS as $f) $rec[$f["name"]] = $f["sample"];
        return $rec;
    }

    public static function decodeObservation(array $data): ?array {
        $n = count($data);
        $rec = ["_wire" => $data];
        foreach (self::RECORD_FIELDS as $f) {
            $b = Observation::projectBytes($data, $n, 1, $f["num"], $f["idx"], $loc);
            if ($b === null) return null;
            $rec[$f["name"]] = $b;
            $rec["_positions"][$f["name"]] = $loc;
        }
        return $rec;
    }

    public static function encodeObservation(array $rec): ?array {
        $out = $rec["_wire"] ?? self::SAMPLE_FRAME;
        foreach (self::RECORD_FIELDS as $f) {
            $n = $f["name"];
            if (!isset($rec[$n]) || !is_array($rec[$n]) || count($rec[$n]) !== $f["w"]) return null;
            [$off, $big] = $rec["_positions"][$n] ?? [$f["off"], $f["big"]];
            for ($k = 0; $k < $f["w"]; ++$k) {
                $si = $big ? ($f["w"] - 1 - $k) : $k;
                $out[$off + $k] = ((int)$rec[$n][$si]) & 0xff;
            }
        }
        return $out;
    }

    public static function encodeCommandEnvelope(int $seq, array $payload): ?array {
        if ($seq < 0 || !self::isByteList($payload, 0)) return null;
        $out = [];
        $lo = $seq % 4294967296;
        $hi = intdiv($seq, 4294967296);
        for ($i = 0; $i < 4; ++$i) { $out[] = $lo & 0xff; $lo = intdiv($lo, 256); }
        for ($i = 0; $i < 4; ++$i) { $out[] = $hi & 0xff; $hi = intdiv($hi, 256); }
        foreach ($payload as $b) $out[] = $b;
        return $out;
    }

    public static function decodeFeedbackEnvelope(array $frame): ?array {
        if (!self::isByteList($frame, 8)) return null;
        $lo = $frame[0] + $frame[1] * 256 + $frame[2] * 65536 + $frame[3] * 16777216;
        $hi = $frame[4] + $frame[5] * 256 + $frame[6] * 65536 + $frame[7] * 16777216;
        $seq = $lo + $hi * 4294967296;
        return ["sequence" => $seq, "payload" => array_slice($frame, 8)];
    }

    public int $memoryIndex;
    public int $capability;
    private $transport;

    public function __construct(int $memoryIndex = 0, int $capability = 0, $transport = null) {
        $this->memoryIndex = $memoryIndex;
        $this->capability = $capability;
        $this->transport = $transport;
    }
    public function version(): int { return $this->transport ? ($this->transport)("flexiv.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("flexiv.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("flexiv.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("flexiv.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("flexiv.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("flexiv.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("flexiv.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("flexiv.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 7;
    public const DOMAIN_CONTROL_HZ = 1000;
    public const FLEXIV_MODE_IDLE = 0;
    public const FLEXIV_MODE_RT_JOINT_POSITION = 1;
    public const FLEXIV_MODE_RT_JOINT_TORQUE = 2;
    public const FLEXIV_MODE_NRT_CARTESIAN = 4;
    public const FLEXIV_MODE_NRT_PLAN_EXEC = 5;
    public const FLEXIV_GRIPPER_MOVE = 1;
    public const FLEXIV_GRIPPER_GRASP = 2;
    public const FLEXIV_FAULT_NONE = 0;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 7;
    public const MUJOCO_NV = 7;
    public const MUJOCO_NU = 7;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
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
    ];
    private const NATIVE_GROUP_SET = [
        "flexiv_rdk" => true,
    ];
    public static function hasNativeMethod(string $name): bool {
        return isset(self::NATIVE_METHOD_SET[$name]);
    }
    public static function hasNativeGroup(string $name): bool {
        return isset(self::NATIVE_GROUP_SET[$name]);
    }
    private static function mujocoSubmitTemplate288(): array {
        return [
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            8, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
            1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
            1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
            1, 0, 0, 0, 0, 0, 0, 0, 19, 0, 0, 0, 0, 0, 0, 0,
            115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 112, 111, 115, 105, 116,
            105, 111, 110, 32, 0, 0, 0, 0, 0, 0, 0, 36, 174, 149, 136, 66,
            81, 32, 232, 249, 128, 106, 124, 177, 103, 119, 153, 177, 76, 231, 217, 21,
            232, 47, 195, 59, 126, 246, 177, 105, 126, 188, 196, 25, 0, 0, 0, 0,
            0, 0, 0, 115, 105, 109, 117, 108, 97, 116, 105, 111, 110, 46, 114, 97,
            100, 105, 97, 110, 46, 108, 111, 103, 105, 99, 97, 108, 32, 0, 0, 0,
            0, 0, 0, 0, 221, 100, 142, 193, 224, 11, 176, 172, 99, 68, 14, 33,
            34, 201, 227, 220, 155, 233, 230, 53, 255, 59, 178, 247, 124, 138, 69, 58,
            32, 4, 170, 36, 16, 0, 0, 0, 0, 0, 0, 0, 115, 105, 109, 117,
            108, 97, 116, 105, 111, 110, 46, 106, 111, 105, 110, 116, 4, 0, 0, 0,
            0, 0, 0, 0, 108, 101, 54, 52, 8, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
        ];
    }
    private static function writeU64Le(array &$out, int $off, $v): void {
        if (PHP_INT_SIZE >= 8 && is_int($v) && $v >= 0) {
            $cur = $v;
            for ($i = 0; $i < 8; $i++) { $out[$off + $i] = $cur & 0xff; $cur >>= 8; }
            return;
        }
        $s = (string)$v; $l = [0, 0, 0, 0]; $pos = 0; $len = strlen($s);
        while ($pos < $len) {
            $chunk = ($pos === 0 && ($len % 9) !== 0) ? ($len % 9) : 9;
            $mul = 10 ** $chunk; $carry = (int)substr($s, $pos, $chunk); $pos += $chunk;
            for ($i = 0; $i < 4; $i++) { $acc = (float)$l[$i] * (float)$mul + (float)$carry; $q = floor($acc / 65536.0); $l[$i] = (int)($acc - $q * 65536.0); $carry = (int)$q; }
        }
        for ($i = 0; $i < 4; $i++) { $out[$off + $i * 2] = $l[$i] & 0xff; $out[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; }
    }
    private static function readU64Le(array $b, int $off) {
        $r = 0; $p = 1;
        for ($i = 0; $i < 8; $i++) { $r += ($b[$off + $i] & 0xff) * $p; $p *= 256; }
        return $r;
    }
    private static function mradF64LeBytes(int $angleMrad): array {
        if ($angleMrad === 0) return [0, 0, 0, 0, 0, 0, 0, 0];
        $sign = ($angleMrad < 0) ? 1 : 0;
        $n = ($angleMrad < 0) ? -$angleMrad : $angleMrad;
        $d = 1000; $e = 0;
        while ($n >= $d * 2) { $d *= 2; $e++; }
        while ($n < $d) { $n *= 2; $e--; }
        $n -= $d;
        $hi20 = 0; $mid16 = 0; $lo16 = 0;
        for ($i = 0; $i < 20; $i++) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
        for ($i = 0; $i < 16; $i++) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
        if ($n * 2 > $d || ($n * 2 === $d && ($lo16 % 2) === 1)) {
            $lo16++;
            if ($lo16 === 65536) { $lo16 = 0; $mid16++; if ($mid16 === 65536) { $mid16 = 0; $hi20++; if ($hi20 === 1048576) { $hi20 = 0; $e++; } } }
        }
        $hi20Hi4 = intdiv($hi20, 65536);
        $b45 = $hi20 % 65536;
        $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20Hi4;
        return [$lo16 % 256, intdiv($lo16, 256) % 256, $mid16 % 256, intdiv($mid16, 256) % 256, $b45 % 256, intdiv($b45, 256) % 256, $b67 % 256, intdiv($b67, 256) % 256];
    }
    public static function isByteSlice(array $b, int $need): bool {
        if (count($b) < $need) return false;
        for ($i = 0; $i < $need; $i++) { if (!array_key_exists($i, $b) || !is_int($b[$i]) || $b[$i] < 0 || $b[$i] > 255) return false; }
        return true;
    }
    private static function isU64Arg($v): bool {
        if (is_int($v)) return $v >= 0;
        if (is_string($v) && preg_match('/^(?:0|[1-9][0-9]*)$/', $v) === 1) {
            $l = strlen($v); return $l < 20 || ($l === 20 && strcmp($v, '18446744073709551615') <= 0);
        }
        return false;
    }
    public static function mujocoAdmitTargetMrad($angleMrad): bool { return is_int($angleMrad) && $angleMrad >= -1000 && $angleMrad <= 1000; }
    public static function mujocoComputePdMilli($targetMrad, $qposMrad, $qvelMradS): ?int {
        if (!is_int($targetMrad) || !is_int($qposMrad) || !is_int($qvelMradS)) return null;
        $num = 2000.0 * ((float)$targetMrad - (float)$qposMrad) - 100.0 * (float)$qvelMradS;
        $mag = (int)floor(($num < 0.0 ? -$num : $num) / 1000.0);
        $q = ($num < 0.0) ? -$mag : $mag;
        if ($q > 1000) return 1000;
        if ($q < -1000) return -1000;
        return $q;
    }
    public static function mujocoEncodeDriverSubmit($seq, $deadlineNs, $angleMrad): ?array {
        if (!self::isU64Arg($seq) || !self::isU64Arg($deadlineNs) || !self::mujocoAdmitTargetMrad($angleMrad)) return null;
        $out = self::mujocoSubmitTemplate288();
        self::writeU64Le($out, 0, $seq);
        self::writeU64Le($out, 8, $deadlineNs);
        self::writeU64Le($out, 32, $seq);
        $fb = self::mradF64LeBytes($angleMrad);
        for ($i = 0; $i < 8; $i++) $out[256 + $i] = $fb[$i];
        self::writeU64Le($out, 280, $deadlineNs);
        return $out;
    }
    public static function mujocoDecodeDriverResult(array $frame): ?array {
        if (!self::isByteSlice($frame, 24)) return null;
        return ['remote_status' => self::readU64Le($frame, 0), 'body_len' => self::readU64Le($frame, 8), 'echoed_seq' => self::readU64Le($frame, 16)];
    }
}

final class FlexivOperationalModeCmd {
    public const MAGIC = 1464994817;
    public int $rdkModeCode;
    public int $enableDriveBit;
    public int $clearFaultBit;
    public int $planIndexId;
    public int $watchdogMs;
    public function __construct(int $rdkModeCode = 2, int $enableDriveBit = 1, int $clearFaultBit = 1, int $planIndexId = 0, int $watchdogMs = 100) {
        $this->rdkModeCode = $rdkModeCode; $this->enableDriveBit = $enableDriveBit; $this->clearFaultBit = $clearFaultBit; $this->planIndexId = $planIndexId; $this->watchdogMs = $watchdogMs;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->rdkModeCode >= 0 && $this->rdkModeCode <= 7 && $this->enableDriveBit >= 0 && $this->enableDriveBit <= 1 && $this->clearFaultBit >= 0 && $this->clearFaultBit <= 1 && $this->planIndexId >= 0 && $this->planIndexId <= 255 && $this->watchdogMs >= 1 && $this->watchdogMs <= 2000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->rdkModeCode), Robot::writeI32Le($this->enableDriveBit), Robot::writeI32Le($this->clearFaultBit), Robot::writeI32Le($this->planIndexId), Robot::writeI32Le($this->watchdogMs));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FlexivRtJointTorqueCmd {
    public const MAGIC = 1464994818;
    public int $controlModeCode;
    public int $axisIndex;
    public int $posQMrad;
    public int $torqueMnm;
    public int $maxVelMradS;
    public function __construct(int $controlModeCode = 2, int $axisIndex = 3, int $posQMrad = 400, int $torqueMnm = 6500, int $maxVelMradS = 1500) {
        $this->controlModeCode = $controlModeCode; $this->axisIndex = $axisIndex; $this->posQMrad = $posQMrad; $this->torqueMnm = $torqueMnm; $this->maxVelMradS = $maxVelMradS;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->controlModeCode >= 1 && $this->controlModeCode <= 3 && $this->axisIndex >= 0 && $this->axisIndex <= 6 && $this->posQMrad >= -3142 && $this->posQMrad <= 3142 && $this->torqueMnm >= -120000 && $this->torqueMnm <= 120000 && $this->maxVelMradS >= 50 && $this->maxVelMradS <= 4000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->controlModeCode), Robot::writeI32Le($this->axisIndex), Robot::writeI32Le($this->posQMrad), Robot::writeI32Le($this->torqueMnm), Robot::writeI32Le($this->maxVelMradS));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FlexivCartesianImpedanceCmd {
    public const MAGIC = 1464994819;
    public int $gripperOpCode;
    public int $widthUm;
    public int $forceLimitMn;
    public int $transStiffNM;
    public int $doPortMask;
    public function __construct(int $gripperOpCode = 2, int $widthUm = 42000, int $forceLimitMn = 25000, int $transStiffNM = 2500, int $doPortMask = 1) {
        $this->gripperOpCode = $gripperOpCode; $this->widthUm = $widthUm; $this->forceLimitMn = $forceLimitMn; $this->transStiffNM = $transStiffNM; $this->doPortMask = $doPortMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gripperOpCode >= 0 && $this->gripperOpCode <= 3 && $this->widthUm >= 0 && $this->widthUm <= 100000 && $this->forceLimitMn >= 1000 && $this->forceLimitMn <= 60000 && $this->transStiffNM >= 100 && $this->transStiffNM <= 10000 && $this->doPortMask >= 0 && $this->doPortMask <= 65535;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gripperOpCode), Robot::writeI32Le($this->widthUm), Robot::writeI32Le($this->forceLimitMn), Robot::writeI32Le($this->transStiffNM), Robot::writeI32Le($this->doPortMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FlexivRobotStatesTelemetry {
    public const MAGIC = 1464994820;
    public int $rdkModeCode;
    public int $faultStateBit;
    public int $jointQMrad;
    public int $extForceMn;
    public int $digitalInMask;
    public function __construct(int $rdkModeCode = 2, int $faultStateBit = 0, int $jointQMrad = 398, int $extForceMn = 1250, int $digitalInMask = 5) {
        $this->rdkModeCode = $rdkModeCode; $this->faultStateBit = $faultStateBit; $this->jointQMrad = $jointQMrad; $this->extForceMn = $extForceMn; $this->digitalInMask = $digitalInMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->rdkModeCode >= 0 && $this->rdkModeCode <= 7 && $this->faultStateBit >= 0 && $this->faultStateBit <= 1 && $this->jointQMrad >= -3142 && $this->jointQMrad <= 3142 && $this->extForceMn >= -200000 && $this->extForceMn <= 200000 && $this->digitalInMask >= 0 && $this->digitalInMask <= 65535;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->rdkModeCode), Robot::writeI32Le($this->faultStateBit), Robot::writeI32Le($this->jointQMrad), Robot::writeI32Le($this->extForceMn), Robot::writeI32Le($this->digitalInMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class FlexivModeLifecycleClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function enableAndSetRdkMode(FlexivOperationalModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FlexivRtTorqueMotionClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function streamJointTorqueCommand(FlexivRtJointTorqueCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FlexivCartesianGripperClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setCartesianStiffnessAndGripper(FlexivCartesianImpedanceCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class FlexivRobotStatesClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeRobotStatesAndDigitalIo(FlexivRobotStatesTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
