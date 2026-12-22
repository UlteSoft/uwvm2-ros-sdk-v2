<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kinova.v1";
    public const DEFAULT_VERSION = 518;
    public const DEFAULT_PROFILE_ID = 1530776326;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 55;
    public const WIRE_TYPE_COUNT = 55;
    public const OFFICIAL_RECORD_COUNT = 55;
    public const OFFICIAL_CONSTANT_COUNT = 22;
    public const ROUTE_COUNT = 11489;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 1921;
    public const COMMAND_ROUTE_COUNT = 9568;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 601;
    public const OPERATIONS = [
        "kinova.version", "kinova.profile", "kinova.wire.decode", "kinova.wire.encode",
        "kinova.feedback.submit", "kinova.feedback.take", "kinova.command.submit", "kinova.command.result"
    ];
    public const PROFILES = [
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
    ];
    public const WIRE_TYPES = [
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
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
        "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
        "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3
    ];
    public const OFFICIAL_RECORDS = [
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
    ];
    public const ROUTES = [
        "/arm_joint_angles/feedback", "/arm_joint_angles/result", "/arm_joint_angles/status", "/arm_pose/feedback",
        "/arm_pose/result", "/arm_pose/status", "/classic/comm/GetDeviceCount", "/classic/comm/GetDevices",
        "/classic/usbcommand/GetAPIVersion", "/classic/usbcommand/GetActualTrajectoryInfo", "/classic/usbcommand/GetActuatorAcceleration", "/classic/comm/CloseCommunication",
        "/classic/comm/InitCommunication", "/classic/comm/ScanForNewDevice", "/classic/comm/SendPacket", "/classic/comm/SetActiveDevice"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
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
    ];
    private const OFFICIAL_RECORD_SET = [
        "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true, "action_msgs/msg/GoalStatusArray" => true, "action_msgs/srv/CancelGoal_Request" => true,
        "action_msgs/srv/CancelGoal_Response" => true, "builtin_interfaces/msg/Duration" => true, "builtin_interfaces/msg/Time" => true, "control_msgs/action/FollowJointTrajectory_Feedback" => true,
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Request" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Response" => true, "control_msgs/action/FollowJointTrajectory_Goal" => true,
        "control_msgs/action/FollowJointTrajectory_Result" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Request" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Response" => true, "control_msgs/action/GripperCommand_Feedback" => true,
        "control_msgs/action/GripperCommand_FeedbackMessage" => true, "control_msgs/action/GripperCommand_GetResult_Request" => true, "control_msgs/action/GripperCommand_GetResult_Response" => true, "control_msgs/action/GripperCommand_Goal" => true,
        "control_msgs/action/GripperCommand_Result" => true, "control_msgs/action/GripperCommand_SendGoal_Request" => true, "control_msgs/action/GripperCommand_SendGoal_Response" => true, "control_msgs/action/ParallelGripperCommand_Feedback" => true,
        "control_msgs/action/ParallelGripperCommand_FeedbackMessage" => true, "control_msgs/action/ParallelGripperCommand_GetResult_Request" => true, "control_msgs/action/ParallelGripperCommand_GetResult_Response" => true, "control_msgs/action/ParallelGripperCommand_Goal" => true,
        "control_msgs/action/ParallelGripperCommand_Result" => true, "control_msgs/action/ParallelGripperCommand_SendGoal_Request" => true, "control_msgs/action/ParallelGripperCommand_SendGoal_Response" => true, "control_msgs/msg/GripperCommand" => true,
        "control_msgs/msg/JointComponentTolerance" => true, "control_msgs/msg/JointTolerance" => true, "control_msgs/msg/JointTrajectoryControllerState" => true, "control_msgs/srv/QueryTrajectoryState_Request" => true,
        "control_msgs/srv/QueryTrajectoryState_Response" => true, "example_interfaces/msg/Bool" => true, "example_interfaces/srv/Trigger_Request" => true, "example_interfaces/srv/Trigger_Response" => true,
        "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Transform" => true, "geometry_msgs/msg/Twist" => true, "geometry_msgs/msg/Vector3" => true,
        "sensor_msgs/msg/JointState" => true, "std_msgs/msg/Float64" => true, "std_msgs/msg/Float64MultiArray" => true, "std_msgs/msg/Header" => true,
        "std_msgs/msg/MultiArrayDimension" => true, "std_msgs/msg/MultiArrayLayout" => true, "trajectory_msgs/msg/JointTrajectory" => true, "trajectory_msgs/msg/JointTrajectoryPoint" => true,
        "trajectory_msgs/msg/MultiDOFJointTrajectory" => true, "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" => true, "unique_identifier_msgs/msg/UUID" => true
    ];
    private const ROUTE_SET = [
        "/arm_joint_angles/feedback" => true, "/arm_joint_angles/result" => true, "/arm_joint_angles/status" => true, "/arm_pose/feedback" => true,
        "/arm_pose/result" => true, "/arm_pose/status" => true, "/classic/comm/GetDeviceCount" => true, "/classic/comm/GetDevices" => true,
        "/classic/usbcommand/GetAPIVersion" => true, "/classic/usbcommand/GetActualTrajectoryInfo" => true, "/classic/usbcommand/GetActuatorAcceleration" => true, "/classic/comm/CloseCommunication" => true,
        "/classic/comm/InitCommunication" => true, "/classic/comm/ScanForNewDevice" => true, "/classic/comm/SendPacket" => true, "/classic/comm/SetActiveDevice" => true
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
    public const SAMPLE_FRAME = [210, 4, 0, 0, 0, 0, 0, 0, 150, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 62, 66, 0, 0, 41, 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
    private const RECORD_FIELDS = [
        ["name" => "feedback_id_identifier", "num" => 0, "idx" => 0, "off" => 0, "w" => 4, "big" => false, "sample" => [210, 4, 0, 0]],
        ["name" => "jitter_comm", "num" => 2, "idx" => 0, "off" => 8, "w" => 4, "big" => false, "sample" => [150, 0, 0, 0]],
        ["name" => "voltage", "num" => 7, "idx" => 0, "off" => 28, "w" => 4, "big" => false, "sample" => [0, 0, 62, 66]],
        ["name" => "temperature_motor", "num" => 8, "idx" => 0, "off" => 32, "w" => 4, "big" => false, "sample" => [0, 0, 41, 66]],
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
            $b = Observation::projectBytes($data, $n, 0, $f["num"], $f["idx"], $loc);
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
    public function version(): int { return $this->transport ? ($this->transport)("kinova.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("kinova.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("kinova.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("kinova.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("kinova.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("kinova.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("kinova.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("kinova.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 7;
    public const DOMAIN_CONTROL_HZ = 1000;
    public const KORTEX_SERVO_SINGLE_LEVEL = 2;
    public const KORTEX_SERVO_LOW_LEVEL = 3;
    public const KORTEX_ARM_READY = 3;
    public const KORTEX_FAULT_CLEAR = 1;
    public const KORTEX_CTRL_POSITION = 1;
    public const KORTEX_CTRL_TORQUE = 3;
    public const KORTEX_GRIPPER_POSITION = 3;
    public const KORTEX_TOOL_TWIST = 2;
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
    ];
    private const NATIVE_GROUP_SET = [
        "kinova_classic" => true,
        "kinova_cyclic" => true,
        "vendor_native" => true,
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

final class KortexServoingModeCmd {
    public const MAGIC = 1464995841;
    public int $servoingModeCode;
    public int $ctrlModeCode;
    public int $clearFaultsBit;
    public int $brakeEngageBit;
    public int $sessionId;
    public function __construct(int $servoingModeCode = 3, int $ctrlModeCode = 1, int $clearFaultsBit = 1, int $brakeEngageBit = 0, int $sessionId = 100) {
        $this->servoingModeCode = $servoingModeCode; $this->ctrlModeCode = $ctrlModeCode; $this->clearFaultsBit = $clearFaultsBit; $this->brakeEngageBit = $brakeEngageBit; $this->sessionId = $sessionId;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->servoingModeCode >= 0 && $this->servoingModeCode <= 4 && $this->ctrlModeCode >= 0 && $this->ctrlModeCode <= 4 && $this->clearFaultsBit >= 0 && $this->clearFaultsBit <= 1 && $this->brakeEngageBit >= 0 && $this->brakeEngageBit <= 1 && $this->sessionId >= 1 && $this->sessionId <= 99999;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->servoingModeCode), Robot::writeI32Le($this->ctrlModeCode), Robot::writeI32Le($this->clearFaultsBit), Robot::writeI32Le($this->brakeEngageBit), Robot::writeI32Le($this->sessionId));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KortexCyclicActuatorCmd {
    public const MAGIC = 1464995842;
    public int $actuatorIdx;
    public int $cmdFlags;
    public int $positionMdeg;
    public int $velocityMdegS;
    public int $torqueMnm;
    public function __construct(int $actuatorIdx = 2, int $cmdFlags = 1, int $positionMdeg = 90000, int $velocityMdegS = 12000, int $torqueMnm = 4200) {
        $this->actuatorIdx = $actuatorIdx; $this->cmdFlags = $cmdFlags; $this->positionMdeg = $positionMdeg; $this->velocityMdegS = $velocityMdegS; $this->torqueMnm = $torqueMnm;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->actuatorIdx >= 0 && $this->actuatorIdx <= 6 && $this->cmdFlags >= 0 && $this->cmdFlags <= 15 && $this->positionMdeg >= 0 && $this->positionMdeg <= 360000 && $this->velocityMdegS >= -80000 && $this->velocityMdegS <= 80000 && $this->torqueMnm >= -50000 && $this->torqueMnm <= 50000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->actuatorIdx), Robot::writeI32Le($this->cmdFlags), Robot::writeI32Le($this->positionMdeg), Robot::writeI32Le($this->velocityMdegS), Robot::writeI32Le($this->torqueMnm));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KortexGripperFingerCmd {
    public const MAGIC = 1464995843;
    public int $gripperModeCode;
    public int $fingerId;
    public int $positionPermille;
    public int $speedPermille;
    public int $forcePermille;
    public function __construct(int $gripperModeCode = 3, int $fingerId = 0, int $positionPermille = 480, int $speedPermille = 500, int $forcePermille = 350) {
        $this->gripperModeCode = $gripperModeCode; $this->fingerId = $fingerId; $this->positionPermille = $positionPermille; $this->speedPermille = $speedPermille; $this->forcePermille = $forcePermille;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gripperModeCode >= 1 && $this->gripperModeCode <= 3 && $this->fingerId >= 0 && $this->fingerId <= 1 && $this->positionPermille >= 0 && $this->positionPermille <= 1000 && $this->speedPermille >= 0 && $this->speedPermille <= 1000 && $this->forcePermille >= 0 && $this->forcePermille <= 1000;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gripperModeCode), Robot::writeI32Le($this->fingerId), Robot::writeI32Le($this->positionPermille), Robot::writeI32Le($this->speedPermille), Robot::writeI32Le($this->forcePermille));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KortexCyclicTelemetry {
    public const MAGIC = 1464995844;
    public int $armStateCode;
    public int $busVoltageMv;
    public int $actuatorPosMdeg;
    public int $motorCurrentMa;
    public int $faultBankA;
    public function __construct(int $armStateCode = 3, int $busVoltageMv = 24100, int $actuatorPosMdeg = 89980, int $motorCurrentMa = 1450, int $faultBankA = 0) {
        $this->armStateCode = $armStateCode; $this->busVoltageMv = $busVoltageMv; $this->actuatorPosMdeg = $actuatorPosMdeg; $this->motorCurrentMa = $motorCurrentMa; $this->faultBankA = $faultBankA;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->armStateCode >= 0 && $this->armStateCode <= 8 && $this->busVoltageMv >= 18000 && $this->busVoltageMv <= 29000 && $this->actuatorPosMdeg >= 0 && $this->actuatorPosMdeg <= 360000 && $this->motorCurrentMa >= -10000 && $this->motorCurrentMa <= 10000 && $this->faultBankA >= 0 && $this->faultBankA <= 65535;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->armStateCode), Robot::writeI32Le($this->busVoltageMv), Robot::writeI32Le($this->actuatorPosMdeg), Robot::writeI32Le($this->motorCurrentMa), Robot::writeI32Le($this->faultBankA));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class KortexBaseConfigClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function configureServoingAndFaults(KortexServoingModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KortexBaseCyclicClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function refreshCyclicActuatorCmd(KortexCyclicActuatorCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KortexGripperClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendGripperCommand(KortexGripperFingerCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class KortexFeedbackTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodeActuatorCyclicFeedback(KortexCyclicTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
