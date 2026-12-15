<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.elephant.v1";
    public const DEFAULT_VERSION = 0;
    public const DEFAULT_PROFILE_ID = 4148910398;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 43;
    public const WIRE_TYPE_COUNT = 196;
    public const OFFICIAL_RECORD_COUNT = 196;
    public const OFFICIAL_CONSTANT_COUNT = 130;
    public const ROUTE_COUNT = 12161;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 2489;
    public const COMMAND_ROUTE_COUNT = 9672;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 5187;
    public const OPERATIONS = [
        "elephant.version", "elephant.profile", "elephant.wire.decode", "elephant.wire.encode",
        "elephant.feedback.submit", "elephant.feedback.take", "elephant.command.submit", "elephant.command.result"
    ];
    public const PROFILES = [
        "PROFILE_AGV_PRO_ROS2_HUMBLE_DEV_1_0_8" => 782925785, "PROFILE_AGV_PRO_ROS2_HUMBLE_1_0_8" => 3563145123, "PROFILE_FOXY_0_0_0" => 3304424573, "PROFILE_GALACTIC_0_0_0" => 1225428449,
        "PROFILE_HUMBLE_0_0_0" => 4148910398, "PROFILE_KINETIC_0_1_0" => 1374060347, "PROFILE_MC_EMBODIED_KIT_ROS_MAIN_0_1_0" => 2753158050, "PROFILE_MC_EMBODIED_KIT_ROS_RANGER_MINI3_0_0_1_0" => 2809703971,
        "PROFILE_MELODIC_0_1_0" => 1459073557, "PROFILE_MERCURY_L1_ROS2_HUMBLE_DEV_0_0_0" => 148827975, "PROFILE_MERCURY_L1_ROS2_HUMBLE_0_0_0" => 3305684269, "PROFILE_MERCURY_ROS_B1_CLOSE_LOOP_0_1_0" => 2289636462,
        "PROFILE_MERCURY_ROS_B3_URDF_0_1_0" => 875340020, "PROFILE_MERCURY_ROS_NOETIC_0_1_0" => 4077659809, "PROFILE_MERCURY_ROS2_GALACTIC_0_4_0" => 4051266936, "PROFILE_MERCURY_ROS2_HUMBLE_0_4_0" => 3464990267,
        "PROFILE_MERCURY_ROS2_MERCURY_E1_0_4_0" => 602633830, "PROFILE_MERCURY_ROS2_MERCURY_L1_0_4_0" => 1480564859, "PROFILE_MERCURY_X1_ROS_DEVEL_0_0_0" => 299372540, "PROFILE_MERCURY_X1_ROS_MAIN_0_0_0" => 2622385943,
        "PROFILE_MERCURY_X1_ROS_NOETIC_EDU_BASE_V1_0_0_0_0" => 1583069327, "PROFILE_MERCURY_X1_ROS_NOETIC_EDU_0_0_0" => 443897365, "PROFILE_MERCURY_X1_ROS2_MAIN_0_0_0" => 3393296063, "PROFILE_MYAGV_PLUS_ROS2_HUMBLE_DEV_0_0_0" => 260174315,
        "PROFILE_MYAGV_PLUS_ROS2_HUMBLE_0_0_0" => 2807653249, "PROFILE_MYAGV_PLUS_ROS2_JAZZY_0_0_0" => 3482657466, "PROFILE_MYAGV_ROS_MELODIC_DEVEL_0_0_0" => 2967575275, "PROFILE_MYAGV_ROS_MYAGV_ROS_2023JN_0_0_0" => 399070286,
        "PROFILE_MYAGV_ROS_MYAGV_ROS_2023PI_0_0_0" => 935576441, "PROFILE_MYAGV_ROS2_GALACTIC_JN_DEVEL_0_2_0" => 546306549, "PROFILE_MYAGV_ROS2_GALACTIC_JN_0_2_0" => 3918935422, "PROFILE_MYCOBOT_ROS_MAIN_0_1_0" => 3617122478,
        "PROFILE_MYCOBOT_ROS_MYARM_C650_0_1_0" => 1888427280, "PROFILE_MYCOBOT_ROS_MYCONTROLLER_S570_0_1_0" => 879517379, "PROFILE_MYCOBOT_ROS_PANDA_P3_0_1_0" => 1417966139, "PROFILE_MYCOBOT_ROS2_260_X3PI_0_0_0" => 1926881405,
        "PROFILE_MYCOBOT_ROS2_270_X3PI_0_0_0" => 3790711514, "PROFILE_MYCOBOTCPP_0_1_0" => 1639922216, "PROFILE_MYCOBOTCPPLIB_0_1_0" => 2147288709, "PROFILE_NOETIC_0_1_0" => 2368934880,
        "PROFILE_PRO_GRIPPER_ROS_MAIN_0_0_0" => 212718355, "PROFILE_PRO_GRIPPER_ROS_THREE_GRIPPER_TEST_0_0_0" => 229950999, "PROFILE_PYMYCOBOT_4_0_8" => 1033834955
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_RESPONSE" => 5037111, "WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE" => 28441470, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 55792468, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST" => 109156463,
        "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETCOORDS" => 145367230, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTCOORDS" => 157271548, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_RESPONSE" => 168723548,
        "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_REQUEST" => 176616262, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_REQUEST" => 214978139, "WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE" => 232456162,
        "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_RESPONSE" => 261204871, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETCOORDS" => 308118490, "WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS" => 327691582, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489,
        "WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_REQUEST" => 416174258, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_RESPONSE" => 440929000, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_RESPONSE" => 450967154, "WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE" => 457600839,
        "WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONCONSTRAINT" => 479875479, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL" => 506028302, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK" => 535818194, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETCOORDS" => 555584940,
        "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE" => 579217124, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 580424234, "WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_RESPONSE" => 580881132, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 596435974,
        "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_REQUEST" => 637163484, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTANGLES" => 700372822, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_REQUEST" => 721356334,
        "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_REQUEST" => 847181767, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALPUMPSTATUS" => 922071188, "WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_RESPONSE" => 967100605,
        "WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_RESPONSE" => 969946829, "WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAPWITHPOSE" => 1016417540, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALSETANGLES" => 1032338600, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MARKER" => 1039484123,
        "WIRE_TYPE_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT" => 1046650220, "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" => 1071209689, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533,
        "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_RESPONSE" => 1162984669, "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMPUMPSTATUS" => 1182040095, "WIRE_TYPE_STD_MSGS_MSG_STRING" => 1195749121,
        "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_RESPONSE" => 1220869993, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE" => 1226658743, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETCOORDS_REQUEST" => 1246978503, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_RESPONSE" => 1274783880,
        "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 1286097572, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_REQUEST" => 1300397763, "WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY" => 1303890382, "WIRE_TYPE_MYCOBOTPRO450_GAZEBOROS2_SRV_PRO450RPC_REQUEST" => 1307126391,
        "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_REQUEST" => 1322957997, "WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT" => 1358257962, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 1360475183, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 1409825137, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETCOORDS_REQUEST" => 1439191275, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CHAINCONNECTION" => 1455395032,
        "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMANGLES" => 1460201143, "WIRE_TYPE_MOVEIT_MSGS_MSG_JOINTCONSTRAINT" => 1462963354, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807, "WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_RESPONSE" => 1527306314,
        "WIRE_TYPE_STD_SRVS_SRV_EMPTY_REQUEST" => 1542884315, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_RESPONSE" => 1560982298, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_MOVEIT_MSGS_SRV_APPLYPLANNINGSCENE_REQUEST" => 1576972918,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" => 1666071670, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_RESPONSE" => 1689970867, "WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE" => 1706268826, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTCOORDS" => 1725199954,
        "WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE" => 1731710282, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_REQUEST" => 1874193474, "WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_RESPONSE" => 1876347320, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTPUMPSTATUS" => 1886886619,
        "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE" => 1928177903, "WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENEWORLD" => 1954036294, "WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_REQUEST" => 1954815329, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_UVCOORDINATE" => 1958916600,
        "WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_REQUEST" => 1966688278, "WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_REQUEST" => 1969367320, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETGRIPPERVALUE_REQUEST" => 1982816841, "WIRE_TYPE_MOVEIT_MSGS_MSG_OBJECTCOLOR" => 1995036703,
        "WIRE_TYPE_OCTOMAP_MSGS_MSG_OCTOMAP" => 1997750961, "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION" => 2007778622, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETGRIPPERVALUE_RESPONSE" => 2051093813, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021,
        "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193, "WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTS" => 2096198265, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" => 2139638007,
        "WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_RESPONSE" => 2153295648, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALGRIPPERSTATUS" => 2179536925, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_REQUEST" => 2207300121,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" => 2294980202, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERPOSE" => 2311254100, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALCOORDS" => 2321069758, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTSETANGLES" => 2355810268,
        "WIRE_TYPE_SHAPE_MSGS_MSG_MESH" => 2377203833, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MESHFILE" => 2382950438, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETANGLES_REQUEST" => 2383249296, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_REQUEST" => 2393101565,
        "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST" => 2434480433, "WIRE_TYPE_MOVEIT_MSGS_MSG_COSTSOURCE" => 2434527927, "WIRE_TYPE_MOVEIT_MSGS_MSG_LINKPADDING" => 2452646660, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_PUMPSTATUS_RESPONSE" => 2510118489,
        "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETANGLES" => 2516481625, "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMSETCOORDS" => 2647259087, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_MSG_CONTROLLERSTATE" => 2684665432, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210, "WIRE_TYPE_MOVEIT_MSGS_MSG_BOUNDINGVOLUME" => 2744139905, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT" => 2766414990,
        "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_GETCOORDS_RESPONSE" => 2797724334, "WIRE_TYPE_MECHARM_INTERFACES_SRV_SETCOORDS_RESPONSE" => 2809439338, "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMGRIPPERSTATUS" => 2820294552,
        "WIRE_TYPE_MOVEIT_MSGS_MSG_PLANNINGSCENE" => 2829282394, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETANGLES" => 2832608085, "WIRE_TYPE_MECHARM_INTERFACES_SRV_GETANGLES_REQUEST" => 2847822176, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED" => 2848275800,
        "WIRE_TYPE_SENSOR_MSGS_MSG_COMPRESSEDIMAGE" => 2849356969, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTANGLES" => 2858166427, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_REQUEST" => 2865629755, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETCOORDS_RESPONSE" => 2867151386,
        "WIRE_TYPE_STD_MSGS_MSG_BOOL" => 2889004680, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETANGLES_REQUEST" => 2922973129, "WIRE_TYPE_STD_SRVS_SRV_EMPTY_RESPONSE" => 2932879065, "WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY" => 2960653970,
        "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862, "WIRE_TYPE_STD_MSGS_MSG_COLORRGBA" => 3005912773, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETSTATEVALIDITY_REQUEST" => 3040239174, "WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE" => 3059935537,
        "WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT" => 3073711352, "WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE" => 3186201064, "WIRE_TYPE_MYPALLETIZER_INTERFACES_MSG_MYPALANGLES" => 3208041128, "WIRE_TYPE_MECHARM_INTERFACES_SRV_GETCOORDS_RESPONSE" => 3229189854,
        "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETANGLES_RESPONSE" => 3253657309, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 3285729848, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETANGLES_RESPONSE" => 3312670193, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTCOORDS" => 3326974057,
        "WIRE_TYPE_MECHARM_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 3327095647, "WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONMATRIX" => 3386229266, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_GETCOORDS_RESPONSE" => 3396304275, "WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY" => 3463828636,
        "WIRE_TYPE_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT" => 3480724124, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" => 3525738587, "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987,
        "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTSETCOORDS" => 3558315859, "WIRE_TYPE_MECHARM_INTERFACES_SRV_PUMPSTATUS_REQUEST" => 3563937236, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_SETANGLES_REQUEST" => 3602290253, "WIRE_TYPE_MOVEIT_MSGS_MSG_MOVEITERRORCODES" => 3604868255,
        "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_MOVEIT_MSGS_MSG_ALLOWEDCOLLISIONENTRY" => 3626744857, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015,
        "WIRE_TYPE_MOVEIT_MSGS_MSG_POSITIONIKREQUEST" => 3678509857, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_RESPONSE" => 3723650349, "WIRE_TYPE_RCL_INTERFACES_SRV_GETPARAMETERS_RESPONSE" => 3724410228,
        "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED" => 3741478445, "WIRE_TYPE_MECHARM_INTERFACES_MSG_MECHARMCOORDS" => 3746500269, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_MENUENTRY" => 3753745686,
        "WIRE_TYPE_STD_MSGS_MSG_EMPTY" => 3773208729, "WIRE_TYPE_MOVEIT_MSGS_SRV_GETPLANNINGSCENE_REQUEST" => 3781210670, "WIRE_TYPE_MYCOBOTPRO630_GAZEBOROS2_SRV_PRO630RPC_REQUEST" => 3788024103, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETCOORDS_REQUEST" => 3849109079,
        "WIRE_TYPE_MOVEIT_MSGS_MSG_CONTACTINFORMATION" => 3915608917, "WIRE_TYPE_MYCOBOT_INTERFACES_MSG_MYCOBOTGRIPPERSTATUS" => 3957317228, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_GETANGLES_REQUEST" => 3961850521, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_PUMPSTATUS_REQUEST" => 3969836324,
        "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_SRV_SETCOORDS_RESPONSE" => 3994481159, "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049, "WIRE_TYPE_MYCOBOT_PRO450_INTERFACES_MSG_MYCOBOTANGLES" => 4044597332, "WIRE_TYPE_MYCOBOT_INTERFACES_SRV_SETANGLES_RESPONSE" => 4044927344,
        "WIRE_TYPE_MOVEIT_MSGS_SRV_GETPOSITIONIK_REQUEST" => 4051798020, "WIRE_TYPE_MECHARM_INTERFACES_SRV_SETANGLES_REQUEST" => 4097660428, "WIRE_TYPE_SHAPE_MSGS_MSG_PLANE" => 4102875366, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345,
        "WIRE_TYPE_MOVEIT_MSGS_MSG_LINKSCALE" => 4113859415, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_MSG_MYCOBOTSETANGLES" => 4164861030, "WIRE_TYPE_MYPALLETIZER_INTERFACES_SRV_SETANGLES_RESPONSE" => 4191487779, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GETCOORDS_RESPONSE" => 4194697145,
        "WIRE_TYPE_MOVEIT_MSGS_MSG_CONSTRAINTEVALRESULT" => 4195229743, "WIRE_TYPE_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKER" => 4203326197, "WIRE_TYPE_ULTRAARM_P1_INTERFACES_SRV_GRIPPERSTATUS_RESPONSE" => 4207309064, "WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_LISTCONTROLLERS_RESPONSE" => 4280250994
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
        "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
        "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT" => 1, "CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT" => 2,
        "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD" => 0, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND" => 2, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE" => 3, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE" => 1,
        "CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_ATTACHED" => 2, "CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_ROBOT_LINK" => 0, "CONST_MOVEIT_MSGS_MSG_CONTACTINFORMATION_WORLD_OBJECT" => 1, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ABORT" => -30,
        "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COLLISION_CHECKING_UNAVAILABLE" => -22, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_COMMUNICATION_FAILURE" => -25, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CONTROL_FAILED" => -4, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_CRASH" => -29,
        "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FAILURE" => 99999, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_FRAME_TRANSFORM_FAILURE" => -21, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_CONSTRAINTS_VIOLATED" => -14, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_IN_COLLISION" => -12,
        "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_STATE_INVALID" => -27, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_GOAL_VIOLATES_PATH_CONSTRAINTS" => -13, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GOAL_CONSTRAINTS" => -16, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_GROUP_NAME" => -15,
        "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_LINK_NAME" => -18, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_MOTION_PLAN" => -2, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_OBJECT_NAME" => -19, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_INVALID_ROBOT_STATE" => -17,
        "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_MOTION_PLAN_INVALIDATED_BY_ENVIRONMENT_CHANGE" => -3, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_NO_IK_SOLUTION" => -31, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PLANNING_FAILED" => -1, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_PREEMPTED" => -7,
        "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_ROBOT_STATE_STALE" => -23, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SENSOR_INFO_STALE" => -24, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_INVALID" => -26, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_IN_COLLISION" => -10,
        "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_START_STATE_VIOLATES_PATH_CONSTRAINTS" => -11, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_SUCCESS" => 1, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_TIMED_OUT" => -6, "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNABLE_TO_AQUIRE_SENSOR_DATA" => -5,
        "CONST_MOVEIT_MSGS_MSG_MOVEITERRORCODES_UNRECOGNIZED_GOAL_TYPE" => -28, "CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_ROTATION_VECTOR" => 1, "CONST_MOVEIT_MSGS_MSG_ORIENTATIONCONSTRAINT_XYZ_EULER_ANGLES" => 0, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ALLOWED_COLLISION_MATRIX" => 128,
        "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_LINK_PADDING_AND_SCALING" => 256, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OBJECT_COLORS" => 512, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_OCTOMAP" => 32, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE" => 2,
        "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_ROBOT_STATE_ATTACHED_OBJECTS" => 4, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_SCENE_SETTINGS" => 1, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_TRANSFORMS" => 64, "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_GEOMETRY" => 16,
        "CONST_MOVEIT_MSGS_MSG_PLANNINGSCENECOMPONENTS_WORLD_OBJECT_NAMES" => 8, "CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_X" => 2, "CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Y" => 1, "CONST_MOVEIT_MSGS_MSG_VISIBILITYCONSTRAINT_SENSOR_Z" => 0,
        "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X" => 0, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z" => 2,
        "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE" => 4, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT" => 0, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER" => 3,
        "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT" => 0, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM" => 5, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT" => 0,
        "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE" => 2, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS" => 0, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_BUTTON" => 2, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_FIXED" => 1,
        "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_INHERIT" => 0, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MENU" => 1, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_3D" => 7, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_AXIS" => 3,
        "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_PLANE" => 4, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE" => 6, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_MOVE_ROTATE_3D" => 9, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_NONE" => 0,
        "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_3D" => 8, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_ROTATE_AXIS" => 5, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERCONTROL_VIEW_FACING" => 2, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_BUTTON_CLICK" => 3,
        "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_KEEP_ALIVE" => 0, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MENU_SELECT" => 2, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_DOWN" => 4, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_MOUSE_UP" => 5,
        "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERFEEDBACK_POSE_UPDATE" => 1, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_KEEP_ALIVE" => 0, "CONST_VISUALIZATION_MSGS_MSG_INTERACTIVEMARKERUPDATE_UPDATE" => 1, "CONST_VISUALIZATION_MSGS_MSG_MARKER_ADD" => 0,
        "CONST_VISUALIZATION_MSGS_MSG_MARKER_ARROW" => 0, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE" => 1, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CUBE_LIST" => 6, "CONST_VISUALIZATION_MSGS_MSG_MARKER_CYLINDER" => 3,
        "CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETE" => 2, "CONST_VISUALIZATION_MSGS_MSG_MARKER_DELETEALL" => 3, "CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_LIST" => 5, "CONST_VISUALIZATION_MSGS_MSG_MARKER_LINE_STRIP" => 4,
        "CONST_VISUALIZATION_MSGS_MSG_MARKER_MESH_RESOURCE" => 10, "CONST_VISUALIZATION_MSGS_MSG_MARKER_MODIFY" => 0, "CONST_VISUALIZATION_MSGS_MSG_MARKER_POINTS" => 8, "CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE" => 2,
        "CONST_VISUALIZATION_MSGS_MSG_MARKER_SPHERE_LIST" => 7, "CONST_VISUALIZATION_MSGS_MSG_MARKER_TEXT_VIEW_FACING" => 9, "CONST_VISUALIZATION_MSGS_MSG_MARKER_TRIANGLE_LIST" => 11, "CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_FEEDBACK" => 0,
        "CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSLAUNCH" => 2, "CONST_VISUALIZATION_MSGS_MSG_MENUENTRY_ROSRUN" => 1
    ];
    public const OFFICIAL_RECORDS = [
        "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
        "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
        "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/msg/JointComponentTolerance",
        "control_msgs/msg/JointTolerance", "controller_manager_msgs/msg/ChainConnection", "controller_manager_msgs/msg/ControllerState", "controller_manager_msgs/srv/ListControllers_Request",
        "controller_manager_msgs/srv/ListControllers_Response", "controller_manager_msgs/srv/SwitchController_Request", "controller_manager_msgs/srv/SwitchController_Response", "geometry_msgs/msg/Point",
        "geometry_msgs/msg/Point32", "geometry_msgs/msg/Polygon", "geometry_msgs/msg/Pose", "geometry_msgs/msg/PoseStamped",
        "geometry_msgs/msg/Quaternion", "geometry_msgs/msg/Transform", "geometry_msgs/msg/TransformStamped", "geometry_msgs/msg/Twist",
        "geometry_msgs/msg/Vector3", "geometry_msgs/msg/Wrench", "mecharm_interfaces/msg/MecharmAngles", "mecharm_interfaces/msg/MecharmCoords",
        "mecharm_interfaces/msg/MecharmGripperStatus", "mecharm_interfaces/msg/MecharmPumpStatus", "mecharm_interfaces/msg/MecharmSetAngles", "mecharm_interfaces/msg/MecharmSetCoords",
        "mecharm_interfaces/srv/GetAngles_Request", "mecharm_interfaces/srv/GetAngles_Response", "mecharm_interfaces/srv/GetCoords_Request", "mecharm_interfaces/srv/GetCoords_Response",
        "mecharm_interfaces/srv/GripperStatus_Request", "mecharm_interfaces/srv/GripperStatus_Response", "mecharm_interfaces/srv/PumpStatus_Request", "mecharm_interfaces/srv/PumpStatus_Response",
        "mecharm_interfaces/srv/SetAngles_Request", "mecharm_interfaces/srv/SetAngles_Response", "mecharm_interfaces/srv/SetCoords_Request", "mecharm_interfaces/srv/SetCoords_Response",
        "moveit_msgs/msg/AllowedCollisionEntry", "moveit_msgs/msg/AllowedCollisionMatrix", "moveit_msgs/msg/AttachedCollisionObject", "moveit_msgs/msg/BoundingVolume",
        "moveit_msgs/msg/CollisionObject", "moveit_msgs/msg/ConstraintEvalResult", "moveit_msgs/msg/Constraints", "moveit_msgs/msg/ContactInformation",
        "moveit_msgs/msg/CostSource", "moveit_msgs/msg/DisplayTrajectory", "moveit_msgs/msg/JointConstraint", "moveit_msgs/msg/LinkPadding",
        "moveit_msgs/msg/LinkScale", "moveit_msgs/msg/MoveItErrorCodes", "moveit_msgs/msg/ObjectColor", "moveit_msgs/msg/OrientationConstraint",
        "moveit_msgs/msg/PlanningScene", "moveit_msgs/msg/PlanningSceneComponents", "moveit_msgs/msg/PlanningSceneWorld", "moveit_msgs/msg/PositionConstraint",
        "moveit_msgs/msg/PositionIKRequest", "moveit_msgs/msg/RobotState", "moveit_msgs/msg/RobotTrajectory", "moveit_msgs/msg/VisibilityConstraint",
        "moveit_msgs/srv/ApplyPlanningScene_Request", "moveit_msgs/srv/ApplyPlanningScene_Response", "moveit_msgs/srv/GetPlanningScene_Request", "moveit_msgs/srv/GetPlanningScene_Response",
        "moveit_msgs/srv/GetPositionIK_Request", "moveit_msgs/srv/GetPositionIK_Response", "moveit_msgs/srv/GetStateValidity_Request", "moveit_msgs/srv/GetStateValidity_Response",
        "mycobot_interfaces/msg/MycobotAngles", "mycobot_interfaces/msg/MycobotCoords", "mycobot_interfaces/msg/MycobotGripperStatus", "mycobot_interfaces/msg/MycobotPumpStatus",
        "mycobot_interfaces/msg/MycobotSetAngles", "mycobot_interfaces/msg/MycobotSetCoords", "mycobot_interfaces/srv/GetAngles_Request", "mycobot_interfaces/srv/GetAngles_Response",
        "mycobot_interfaces/srv/GetCoords_Request", "mycobot_interfaces/srv/GetCoords_Response", "mycobot_interfaces/srv/GripperStatus_Request", "mycobot_interfaces/srv/GripperStatus_Response",
        "mycobot_interfaces/srv/PumpStatus_Request", "mycobot_interfaces/srv/PumpStatus_Response", "mycobot_interfaces/srv/SetAngles_Request", "mycobot_interfaces/srv/SetAngles_Response",
        "mycobot_interfaces/srv/SetCoords_Request", "mycobot_interfaces/srv/SetCoords_Response", "mycobot_pro450_interfaces/msg/MycobotAngles", "mycobot_pro450_interfaces/msg/MycobotCoords",
        "mycobot_pro450_interfaces/msg/MycobotGripperStatus", "mycobot_pro450_interfaces/msg/MycobotSetAngles", "mycobot_pro450_interfaces/msg/MycobotSetCoords", "mycobot_pro450_interfaces/srv/GetAngles_Request",
        "mycobot_pro450_interfaces/srv/GetAngles_Response", "mycobot_pro450_interfaces/srv/GetCoords_Request", "mycobot_pro450_interfaces/srv/GetCoords_Response", "mycobot_pro450_interfaces/srv/GetGripperValue_Request",
        "mycobot_pro450_interfaces/srv/GetGripperValue_Response", "mycobot_pro450_interfaces/srv/GripperStatus_Request", "mycobot_pro450_interfaces/srv/GripperStatus_Response", "mycobot_pro450_interfaces/srv/SetAngles_Request",
        "mycobot_pro450_interfaces/srv/SetAngles_Response", "mycobot_pro450_interfaces/srv/SetCoords_Request", "mycobot_pro450_interfaces/srv/SetCoords_Response", "mycobotpro450_gazeboros2/srv/Pro450Rpc_Request",
        "mycobotpro450_gazeboros2/srv/Pro450Rpc_Response", "mycobotpro630_gazeboros2/srv/Pro630Rpc_Request", "mycobotpro630_gazeboros2/srv/Pro630Rpc_Response", "mypalletizer_interfaces/msg/MypalAngles",
        "mypalletizer_interfaces/msg/MypalCoords", "mypalletizer_interfaces/msg/MypalGripperStatus", "mypalletizer_interfaces/msg/MypalPumpStatus", "mypalletizer_interfaces/msg/MypalSetAngles",
        "mypalletizer_interfaces/msg/MypalSetCoords", "mypalletizer_interfaces/srv/GetAngles_Request", "mypalletizer_interfaces/srv/GetAngles_Response", "mypalletizer_interfaces/srv/GetCoords_Request",
        "mypalletizer_interfaces/srv/GetCoords_Response", "mypalletizer_interfaces/srv/GripperStatus_Request", "mypalletizer_interfaces/srv/GripperStatus_Response", "mypalletizer_interfaces/srv/PumpStatus_Request",
        "mypalletizer_interfaces/srv/PumpStatus_Response", "mypalletizer_interfaces/srv/SetAngles_Request", "mypalletizer_interfaces/srv/SetAngles_Response", "mypalletizer_interfaces/srv/SetCoords_Request",
        "mypalletizer_interfaces/srv/SetCoords_Response", "object_recognition_msgs/msg/ObjectType", "octomap_msgs/msg/Octomap", "octomap_msgs/msg/OctomapWithPose",
        "rcl_interfaces/msg/ParameterValue", "rcl_interfaces/srv/GetParameters_Request", "rcl_interfaces/srv/GetParameters_Response", "sensor_msgs/msg/CompressedImage",
        "sensor_msgs/msg/Image", "sensor_msgs/msg/JointState", "sensor_msgs/msg/MultiDOFJointState", "shape_msgs/msg/Mesh",
        "shape_msgs/msg/MeshTriangle", "shape_msgs/msg/Plane", "shape_msgs/msg/SolidPrimitive", "std_msgs/msg/Bool",
        "std_msgs/msg/ColorRGBA", "std_msgs/msg/Empty", "std_msgs/msg/Float64MultiArray", "std_msgs/msg/Header",
        "std_msgs/msg/MultiArrayDimension", "std_msgs/msg/MultiArrayLayout", "std_msgs/msg/String", "std_srvs/srv/Empty_Request",
        "std_srvs/srv/Empty_Response", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint", "trajectory_msgs/msg/MultiDOFJointTrajectory",
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "ultraarm_p1_interfaces/msg/MycobotAngles", "ultraarm_p1_interfaces/msg/MycobotCoords", "ultraarm_p1_interfaces/msg/MycobotGripperStatus",
        "ultraarm_p1_interfaces/msg/MycobotSetAngles", "ultraarm_p1_interfaces/msg/MycobotSetCoords", "ultraarm_p1_interfaces/srv/GetAngles_Request", "ultraarm_p1_interfaces/srv/GetAngles_Response",
        "ultraarm_p1_interfaces/srv/GetCoords_Request", "ultraarm_p1_interfaces/srv/GetCoords_Response", "ultraarm_p1_interfaces/srv/GetGripperValue_Request", "ultraarm_p1_interfaces/srv/GetGripperValue_Response",
        "ultraarm_p1_interfaces/srv/GripperStatus_Request", "ultraarm_p1_interfaces/srv/GripperStatus_Response", "ultraarm_p1_interfaces/srv/SetAngles_Request", "ultraarm_p1_interfaces/srv/SetAngles_Response",
        "ultraarm_p1_interfaces/srv/SetCoords_Request", "ultraarm_p1_interfaces/srv/SetCoords_Response", "unique_identifier_msgs/msg/UUID", "visualization_msgs/msg/InteractiveMarker",
        "visualization_msgs/msg/InteractiveMarkerControl", "visualization_msgs/msg/InteractiveMarkerFeedback", "visualization_msgs/msg/InteractiveMarkerPose", "visualization_msgs/msg/InteractiveMarkerUpdate",
        "visualization_msgs/msg/Marker", "visualization_msgs/msg/MenuEntry", "visualization_msgs/msg/MeshFile", "visualization_msgs/msg/UVCoordinate"
    ];
    public const ROUTES = [
        "/battery_status", "/binding/agv_pro_msgs_msg_AGVProStatus", "/binding/agv_pro_msgs_msg_FollowerPoint", "/binding/cartographer_ros_msgs_msg_BagfileProgress",
        "/binding/cartographer_ros_msgs_msg_HistogramBucket", "/binding/cartographer_ros_msgs_msg_LandmarkEntry", "/get_digital_input", "/navigate_to_pose/_action/get_result",
        "/robot1/navigate_through_poses/_action/get_result", "/get_digital_input", "/get_angles", "/binding/agv_pro_msgs_srv_GetDigitalInput",
        "/binding/agv_pro_msgs_srv_SetDigitalOutput", "/binding/agv_pro_msgs_srv_SetLedColor", "/binding/agv_pro_msgs_srv_SetLedMode", "/binding/cartographer_ros_msgs_srv_FinishTrajectory"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/battery_status" => 'feedback',
        "/binding/agv_pro_msgs_msg_AGVProStatus" => 'feedback',
        "/binding/agv_pro_msgs_msg_FollowerPoint" => 'feedback',
        "/binding/cartographer_ros_msgs_msg_BagfileProgress" => 'feedback',
        "/binding/cartographer_ros_msgs_msg_HistogramBucket" => 'feedback',
        "/binding/cartographer_ros_msgs_msg_LandmarkEntry" => 'feedback',
        "/get_digital_input" => 'command',
        "/navigate_to_pose/_action/get_result" => 'command',
        "/robot1/navigate_through_poses/_action/get_result" => 'command',
        "/get_angles" => 'command',
        "/binding/agv_pro_msgs_srv_GetDigitalInput" => 'command',
        "/binding/agv_pro_msgs_srv_SetDigitalOutput" => 'command',
        "/binding/agv_pro_msgs_srv_SetLedColor" => 'command',
        "/binding/agv_pro_msgs_srv_SetLedMode" => 'command',
        "/binding/cartographer_ros_msgs_srv_FinishTrajectory" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true, "action_msgs/msg/GoalStatusArray" => true, "action_msgs/srv/CancelGoal_Request" => true,
        "action_msgs/srv/CancelGoal_Response" => true, "builtin_interfaces/msg/Duration" => true, "builtin_interfaces/msg/Time" => true, "control_msgs/action/FollowJointTrajectory_Feedback" => true,
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Request" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Response" => true, "control_msgs/action/FollowJointTrajectory_Goal" => true,
        "control_msgs/action/FollowJointTrajectory_Result" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Request" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Response" => true, "control_msgs/msg/JointComponentTolerance" => true,
        "control_msgs/msg/JointTolerance" => true, "controller_manager_msgs/msg/ChainConnection" => true, "controller_manager_msgs/msg/ControllerState" => true, "controller_manager_msgs/srv/ListControllers_Request" => true,
        "controller_manager_msgs/srv/ListControllers_Response" => true, "controller_manager_msgs/srv/SwitchController_Request" => true, "controller_manager_msgs/srv/SwitchController_Response" => true, "geometry_msgs/msg/Point" => true,
        "geometry_msgs/msg/Point32" => true, "geometry_msgs/msg/Polygon" => true, "geometry_msgs/msg/Pose" => true, "geometry_msgs/msg/PoseStamped" => true,
        "geometry_msgs/msg/Quaternion" => true, "geometry_msgs/msg/Transform" => true, "geometry_msgs/msg/TransformStamped" => true, "geometry_msgs/msg/Twist" => true,
        "geometry_msgs/msg/Vector3" => true, "geometry_msgs/msg/Wrench" => true, "mecharm_interfaces/msg/MecharmAngles" => true, "mecharm_interfaces/msg/MecharmCoords" => true,
        "mecharm_interfaces/msg/MecharmGripperStatus" => true, "mecharm_interfaces/msg/MecharmPumpStatus" => true, "mecharm_interfaces/msg/MecharmSetAngles" => true, "mecharm_interfaces/msg/MecharmSetCoords" => true,
        "mecharm_interfaces/srv/GetAngles_Request" => true, "mecharm_interfaces/srv/GetAngles_Response" => true, "mecharm_interfaces/srv/GetCoords_Request" => true, "mecharm_interfaces/srv/GetCoords_Response" => true,
        "mecharm_interfaces/srv/GripperStatus_Request" => true, "mecharm_interfaces/srv/GripperStatus_Response" => true, "mecharm_interfaces/srv/PumpStatus_Request" => true, "mecharm_interfaces/srv/PumpStatus_Response" => true,
        "mecharm_interfaces/srv/SetAngles_Request" => true, "mecharm_interfaces/srv/SetAngles_Response" => true, "mecharm_interfaces/srv/SetCoords_Request" => true, "mecharm_interfaces/srv/SetCoords_Response" => true,
        "moveit_msgs/msg/AllowedCollisionEntry" => true, "moveit_msgs/msg/AllowedCollisionMatrix" => true, "moveit_msgs/msg/AttachedCollisionObject" => true, "moveit_msgs/msg/BoundingVolume" => true,
        "moveit_msgs/msg/CollisionObject" => true, "moveit_msgs/msg/ConstraintEvalResult" => true, "moveit_msgs/msg/Constraints" => true, "moveit_msgs/msg/ContactInformation" => true,
        "moveit_msgs/msg/CostSource" => true, "moveit_msgs/msg/DisplayTrajectory" => true, "moveit_msgs/msg/JointConstraint" => true, "moveit_msgs/msg/LinkPadding" => true,
        "moveit_msgs/msg/LinkScale" => true, "moveit_msgs/msg/MoveItErrorCodes" => true, "moveit_msgs/msg/ObjectColor" => true, "moveit_msgs/msg/OrientationConstraint" => true,
        "moveit_msgs/msg/PlanningScene" => true, "moveit_msgs/msg/PlanningSceneComponents" => true, "moveit_msgs/msg/PlanningSceneWorld" => true, "moveit_msgs/msg/PositionConstraint" => true,
        "moveit_msgs/msg/PositionIKRequest" => true, "moveit_msgs/msg/RobotState" => true, "moveit_msgs/msg/RobotTrajectory" => true, "moveit_msgs/msg/VisibilityConstraint" => true,
        "moveit_msgs/srv/ApplyPlanningScene_Request" => true, "moveit_msgs/srv/ApplyPlanningScene_Response" => true, "moveit_msgs/srv/GetPlanningScene_Request" => true, "moveit_msgs/srv/GetPlanningScene_Response" => true,
        "moveit_msgs/srv/GetPositionIK_Request" => true, "moveit_msgs/srv/GetPositionIK_Response" => true, "moveit_msgs/srv/GetStateValidity_Request" => true, "moveit_msgs/srv/GetStateValidity_Response" => true,
        "mycobot_interfaces/msg/MycobotAngles" => true, "mycobot_interfaces/msg/MycobotCoords" => true, "mycobot_interfaces/msg/MycobotGripperStatus" => true, "mycobot_interfaces/msg/MycobotPumpStatus" => true,
        "mycobot_interfaces/msg/MycobotSetAngles" => true, "mycobot_interfaces/msg/MycobotSetCoords" => true, "mycobot_interfaces/srv/GetAngles_Request" => true, "mycobot_interfaces/srv/GetAngles_Response" => true,
        "mycobot_interfaces/srv/GetCoords_Request" => true, "mycobot_interfaces/srv/GetCoords_Response" => true, "mycobot_interfaces/srv/GripperStatus_Request" => true, "mycobot_interfaces/srv/GripperStatus_Response" => true,
        "mycobot_interfaces/srv/PumpStatus_Request" => true, "mycobot_interfaces/srv/PumpStatus_Response" => true, "mycobot_interfaces/srv/SetAngles_Request" => true, "mycobot_interfaces/srv/SetAngles_Response" => true,
        "mycobot_interfaces/srv/SetCoords_Request" => true, "mycobot_interfaces/srv/SetCoords_Response" => true, "mycobot_pro450_interfaces/msg/MycobotAngles" => true, "mycobot_pro450_interfaces/msg/MycobotCoords" => true,
        "mycobot_pro450_interfaces/msg/MycobotGripperStatus" => true, "mycobot_pro450_interfaces/msg/MycobotSetAngles" => true, "mycobot_pro450_interfaces/msg/MycobotSetCoords" => true, "mycobot_pro450_interfaces/srv/GetAngles_Request" => true,
        "mycobot_pro450_interfaces/srv/GetAngles_Response" => true, "mycobot_pro450_interfaces/srv/GetCoords_Request" => true, "mycobot_pro450_interfaces/srv/GetCoords_Response" => true, "mycobot_pro450_interfaces/srv/GetGripperValue_Request" => true,
        "mycobot_pro450_interfaces/srv/GetGripperValue_Response" => true, "mycobot_pro450_interfaces/srv/GripperStatus_Request" => true, "mycobot_pro450_interfaces/srv/GripperStatus_Response" => true, "mycobot_pro450_interfaces/srv/SetAngles_Request" => true,
        "mycobot_pro450_interfaces/srv/SetAngles_Response" => true, "mycobot_pro450_interfaces/srv/SetCoords_Request" => true, "mycobot_pro450_interfaces/srv/SetCoords_Response" => true, "mycobotpro450_gazeboros2/srv/Pro450Rpc_Request" => true,
        "mycobotpro450_gazeboros2/srv/Pro450Rpc_Response" => true, "mycobotpro630_gazeboros2/srv/Pro630Rpc_Request" => true, "mycobotpro630_gazeboros2/srv/Pro630Rpc_Response" => true, "mypalletizer_interfaces/msg/MypalAngles" => true,
        "mypalletizer_interfaces/msg/MypalCoords" => true, "mypalletizer_interfaces/msg/MypalGripperStatus" => true, "mypalletizer_interfaces/msg/MypalPumpStatus" => true, "mypalletizer_interfaces/msg/MypalSetAngles" => true,
        "mypalletizer_interfaces/msg/MypalSetCoords" => true, "mypalletizer_interfaces/srv/GetAngles_Request" => true, "mypalletizer_interfaces/srv/GetAngles_Response" => true, "mypalletizer_interfaces/srv/GetCoords_Request" => true,
        "mypalletizer_interfaces/srv/GetCoords_Response" => true, "mypalletizer_interfaces/srv/GripperStatus_Request" => true, "mypalletizer_interfaces/srv/GripperStatus_Response" => true, "mypalletizer_interfaces/srv/PumpStatus_Request" => true,
        "mypalletizer_interfaces/srv/PumpStatus_Response" => true, "mypalletizer_interfaces/srv/SetAngles_Request" => true, "mypalletizer_interfaces/srv/SetAngles_Response" => true, "mypalletizer_interfaces/srv/SetCoords_Request" => true,
        "mypalletizer_interfaces/srv/SetCoords_Response" => true, "object_recognition_msgs/msg/ObjectType" => true, "octomap_msgs/msg/Octomap" => true, "octomap_msgs/msg/OctomapWithPose" => true,
        "rcl_interfaces/msg/ParameterValue" => true, "rcl_interfaces/srv/GetParameters_Request" => true, "rcl_interfaces/srv/GetParameters_Response" => true, "sensor_msgs/msg/CompressedImage" => true,
        "sensor_msgs/msg/Image" => true, "sensor_msgs/msg/JointState" => true, "sensor_msgs/msg/MultiDOFJointState" => true, "shape_msgs/msg/Mesh" => true,
        "shape_msgs/msg/MeshTriangle" => true, "shape_msgs/msg/Plane" => true, "shape_msgs/msg/SolidPrimitive" => true, "std_msgs/msg/Bool" => true,
        "std_msgs/msg/ColorRGBA" => true, "std_msgs/msg/Empty" => true, "std_msgs/msg/Float64MultiArray" => true, "std_msgs/msg/Header" => true,
        "std_msgs/msg/MultiArrayDimension" => true, "std_msgs/msg/MultiArrayLayout" => true, "std_msgs/msg/String" => true, "std_srvs/srv/Empty_Request" => true,
        "std_srvs/srv/Empty_Response" => true, "trajectory_msgs/msg/JointTrajectory" => true, "trajectory_msgs/msg/JointTrajectoryPoint" => true, "trajectory_msgs/msg/MultiDOFJointTrajectory" => true,
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" => true, "ultraarm_p1_interfaces/msg/MycobotAngles" => true, "ultraarm_p1_interfaces/msg/MycobotCoords" => true, "ultraarm_p1_interfaces/msg/MycobotGripperStatus" => true,
        "ultraarm_p1_interfaces/msg/MycobotSetAngles" => true, "ultraarm_p1_interfaces/msg/MycobotSetCoords" => true, "ultraarm_p1_interfaces/srv/GetAngles_Request" => true, "ultraarm_p1_interfaces/srv/GetAngles_Response" => true,
        "ultraarm_p1_interfaces/srv/GetCoords_Request" => true, "ultraarm_p1_interfaces/srv/GetCoords_Response" => true, "ultraarm_p1_interfaces/srv/GetGripperValue_Request" => true, "ultraarm_p1_interfaces/srv/GetGripperValue_Response" => true,
        "ultraarm_p1_interfaces/srv/GripperStatus_Request" => true, "ultraarm_p1_interfaces/srv/GripperStatus_Response" => true, "ultraarm_p1_interfaces/srv/SetAngles_Request" => true, "ultraarm_p1_interfaces/srv/SetAngles_Response" => true,
        "ultraarm_p1_interfaces/srv/SetCoords_Request" => true, "ultraarm_p1_interfaces/srv/SetCoords_Response" => true, "unique_identifier_msgs/msg/UUID" => true, "visualization_msgs/msg/InteractiveMarker" => true,
        "visualization_msgs/msg/InteractiveMarkerControl" => true, "visualization_msgs/msg/InteractiveMarkerFeedback" => true, "visualization_msgs/msg/InteractiveMarkerPose" => true, "visualization_msgs/msg/InteractiveMarkerUpdate" => true,
        "visualization_msgs/msg/Marker" => true, "visualization_msgs/msg/MenuEntry" => true, "visualization_msgs/msg/MeshFile" => true, "visualization_msgs/msg/UVCoordinate" => true
    ];
    private const ROUTE_SET = [
        "/battery_status" => true, "/binding/agv_pro_msgs_msg_AGVProStatus" => true, "/binding/agv_pro_msgs_msg_FollowerPoint" => true, "/binding/cartographer_ros_msgs_msg_BagfileProgress" => true,
        "/binding/cartographer_ros_msgs_msg_HistogramBucket" => true, "/binding/cartographer_ros_msgs_msg_LandmarkEntry" => true, "/get_digital_input" => true, "/navigate_to_pose/_action/get_result" => true,
        "/robot1/navigate_through_poses/_action/get_result" => true, "/get_digital_input" => true, "/get_angles" => true, "/binding/agv_pro_msgs_srv_GetDigitalInput" => true,
        "/binding/agv_pro_msgs_srv_SetDigitalOutput" => true, "/binding/agv_pro_msgs_srv_SetLedColor" => true, "/binding/agv_pro_msgs_srv_SetLedMode" => true, "/binding/cartographer_ros_msgs_srv_FinishTrajectory" => true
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
    public const SAMPLE_FRAME = [1, 255, 2];
    private const RECORD_FIELDS = [
        ["name" => "status", "num" => 0, "idx" => 0, "off" => 0, "w" => 1, "big" => false, "sample" => [1]],
        ["name" => "pin1", "num" => 1, "idx" => 0, "off" => 1, "w" => 1, "big" => false, "sample" => [255]],
        ["name" => "pin2", "num" => 2, "idx" => 0, "off" => 2, "w" => 1, "big" => false, "sample" => [2]],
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
    public function version(): int { return $this->transport ? ($this->transport)("elephant.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("elephant.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("elephant.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("elephant.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("elephant.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("elephant.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("elephant.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("elephant.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 100;
    public const MYCOBOT_POWER_OFF = 0;
    public const MYCOBOT_POWER_ON = 1;
    public const MYCOBOT_SERVO_FOCUS_ALL = 7;
    public const MYCOBOT_GRIPPER_OPEN = 0;
    public const MYCOBOT_GRIPPER_CLOSE = 1;
    public const MYARM_PUMP_OFF = 0;
    public const MYARM_PUMP_ON = 1;
    public const MYCOBOT_FRESH_MODE_RT = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 12;
    public const MUJOCO_NV = 12;
    public const MUJOCO_NU = 0;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "ChassisControl/close" => true,
        "ChassisControl/get_base_version" => true,
        "ChassisControl/get_power_voltage" => true,
        "ChassisControl/get_ultrasonic_value" => true,
        "ChassisControl/go_back" => true,
        "ChassisControl/go_straight" => true,
        "ChassisControl/open" => true,
        "ChassisControl/set_color" => true,
        "ChassisControl/stop" => true,
        "ChassisControl/turn_left" => true,
        "ChassisControl/turn_right" => true,
        "CommandGenerator/check_python_version" => true,
        "CommandGenerator/crc_check" => true,
        "CommandGenerator/focus_all_servos" => true,
        "CommandGenerator/focus_servo" => true,
        "CommandGenerator/get_angles" => true,
        "CommandGenerator/get_basic_input" => true,
        "CommandGenerator/get_basic_version" => true,
        "CommandGenerator/get_coords" => true,
        "CommandGenerator/get_digital_input" => true,
        "CommandGenerator/get_encoder" => true,
        "CommandGenerator/get_encoders" => true,
        "CommandGenerator/get_error_information" => true,
        "CommandGenerator/get_joint_max_angle" => true,
        "CommandGenerator/get_joint_min_angle" => true,
        "CommandGenerator/get_servo_data" => true,
        "CommandGenerator/get_ssid_pwd" => true,
        "CommandGenerator/get_system_version" => true,
        "CommandGenerator/get_tof_distance" => true,
        "CommandGenerator/is_all_servo_enable" => true,
        "CommandGenerator/is_in_position" => true,
        "CommandGenerator/is_moving" => true,
        "CommandGenerator/is_paused" => true,
        "CommandGenerator/is_power_on" => true,
        "CommandGenerator/is_servo_enable" => true,
        "CommandGenerator/jog_angle" => true,
        "CommandGenerator/jog_coord" => true,
        "CommandGenerator/jog_increment" => true,
        "CommandGenerator/joint_brake" => true,
        "CommandGenerator/pause" => true,
        "CommandGenerator/power_off" => true,
        "CommandGenerator/power_on" => true,
        "CommandGenerator/release_all_servos" => true,
        "CommandGenerator/release_servo" => true,
        "CommandGenerator/resume" => true,
        "CommandGenerator/send_angle" => true,
        "CommandGenerator/send_angles" => true,
        "CommandGenerator/send_coord" => true,
        "CommandGenerator/send_coords" => true,
        "CommandGenerator/set_basic_output" => true,
        "CommandGenerator/set_color" => true,
        "CommandGenerator/set_digital_output" => true,
        "CommandGenerator/set_encoder" => true,
        "CommandGenerator/set_encoders" => true,
        "CommandGenerator/set_encoders_drag" => true,
        "CommandGenerator/set_gripper_calibration" => true,
        "CommandGenerator/set_gripper_state" => true,
        "CommandGenerator/set_gripper_value" => true,
        "CommandGenerator/set_server_port" => true,
        "CommandGenerator/set_servo_calibration" => true,
        "CommandGenerator/set_servo_data" => true,
        "CommandGenerator/set_ssid_pwd" => true,
        "CommandGenerator/stop" => true,
        "ConveyorAPI/close" => true,
    ];
    private const NATIVE_GROUP_SET = [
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

final class MyCobotPowerModeCmd {
    public const MAGIC = 1464994305;
    public int $powerOnBit;
    public int $freshModeCode;
    public int $servoFocusBit;
    public int $baudPresetCode;
    public int $rgbLedCode;
    public function __construct(int $powerOnBit = 1, int $freshModeCode = 1, int $servoFocusBit = 1, int $baudPresetCode = 2, int $rgbLedCode = 2) {
        $this->powerOnBit = $powerOnBit; $this->freshModeCode = $freshModeCode; $this->servoFocusBit = $servoFocusBit; $this->baudPresetCode = $baudPresetCode; $this->rgbLedCode = $rgbLedCode;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->powerOnBit >= 0 && $this->powerOnBit <= 1 && $this->freshModeCode >= 0 && $this->freshModeCode <= 1 && $this->servoFocusBit >= 0 && $this->servoFocusBit <= 1 && $this->baudPresetCode >= 0 && $this->baudPresetCode <= 4 && $this->rgbLedCode >= 0 && $this->rgbLedCode <= 7;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->powerOnBit), Robot::writeI32Le($this->freshModeCode), Robot::writeI32Le($this->servoFocusBit), Robot::writeI32Le($this->baudPresetCode), Robot::writeI32Le($this->rgbLedCode));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class MyCobotAnglesSpeedCmd {
    public const MAGIC = 1464994306;
    public int $servoId;
    public int $coordMode;
    public int $angleMdeg;
    public int $speedPct;
    public int $interpMode;
    public function __construct(int $servoId = 1, int $coordMode = 0, int $angleMdeg = 30000, int $speedPct = 50, int $interpMode = 0) {
        $this->servoId = $servoId; $this->coordMode = $coordMode; $this->angleMdeg = $angleMdeg; $this->speedPct = $speedPct; $this->interpMode = $interpMode;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->servoId >= 1 && $this->servoId <= 7 && $this->coordMode >= 0 && $this->coordMode <= 2 && $this->angleMdeg >= -175000 && $this->angleMdeg <= 175000 && $this->speedPct >= 1 && $this->speedPct <= 100 && $this->interpMode >= 0 && $this->interpMode <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->servoId), Robot::writeI32Le($this->coordMode), Robot::writeI32Le($this->angleMdeg), Robot::writeI32Le($this->speedPct), Robot::writeI32Le($this->interpMode));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class MyCobotGripperIoCmd {
    public const MAGIC = 1464994307;
    public int $gripperStateCode;
    public int $gripperValueU8;
    public int $gripperSpeedPct;
    public int $pumpEnableBit;
    public int $pinIoMask;
    public function __construct(int $gripperStateCode = 1, int $gripperValueU8 = 45, int $gripperSpeedPct = 60, int $pumpEnableBit = 1, int $pinIoMask = 3) {
        $this->gripperStateCode = $gripperStateCode; $this->gripperValueU8 = $gripperValueU8; $this->gripperSpeedPct = $gripperSpeedPct; $this->pumpEnableBit = $pumpEnableBit; $this->pinIoMask = $pinIoMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->gripperStateCode >= 0 && $this->gripperStateCode <= 1 && $this->gripperValueU8 >= 0 && $this->gripperValueU8 <= 100 && $this->gripperSpeedPct >= 1 && $this->gripperSpeedPct <= 100 && $this->pumpEnableBit >= 0 && $this->pumpEnableBit <= 1 && $this->pinIoMask >= 0 && $this->pinIoMask <= 15;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->gripperStateCode), Robot::writeI32Le($this->gripperValueU8), Robot::writeI32Le($this->gripperSpeedPct), Robot::writeI32Le($this->pumpEnableBit), Robot::writeI32Le($this->pinIoMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class MyCobotStatusTelemetry {
    public const MAGIC = 1464994308;
    public int $powerStatusBit;
    public int $pumpActiveBit;
    public int $measAngleMdeg;
    public int $servoTempMc;
    public int $errorFlagWord;
    public function __construct(int $powerStatusBit = 1, int $pumpActiveBit = 1, int $measAngleMdeg = 29950, int $servoTempMc = 36500, int $errorFlagWord = 0) {
        $this->powerStatusBit = $powerStatusBit; $this->pumpActiveBit = $pumpActiveBit; $this->measAngleMdeg = $measAngleMdeg; $this->servoTempMc = $servoTempMc; $this->errorFlagWord = $errorFlagWord;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->powerStatusBit >= 0 && $this->powerStatusBit <= 1 && $this->pumpActiveBit >= 0 && $this->pumpActiveBit <= 1 && $this->measAngleMdeg >= -175000 && $this->measAngleMdeg <= 175000 && $this->servoTempMc >= 0 && $this->servoTempMc <= 85000 && $this->errorFlagWord >= 0 && $this->errorFlagWord <= 255;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->powerStatusBit), Robot::writeI32Le($this->pumpActiveBit), Robot::writeI32Le($this->measAngleMdeg), Robot::writeI32Le($this->servoTempMc), Robot::writeI32Le($this->errorFlagWord));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class MyCobotPowerServoClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function powerOnAndEnableFreshMode(MyCobotPowerModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class MyCobotJointAnglesClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendJointAngles(MyCobotAnglesSpeedCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class MyCobotGripperPumpClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function controlGripperAndPump(MyCobotGripperIoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class MyCobotStatusTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function decodePumpAndServoState(MyCobotStatusTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
