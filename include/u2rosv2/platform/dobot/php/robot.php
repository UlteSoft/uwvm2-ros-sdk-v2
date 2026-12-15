<?php
declare(strict_types=1);
namespace UwRosV2\Platform;
require_once __DIR__ . '/observation.php';

final class Robot {
    public const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.dobot.v1";
    public const DEFAULT_VERSION = 263685;
    public const DEFAULT_PROFILE_ID = 1184024337;
    public const HAS_PROFILE = true;
    public const HAS_RT = false;
    public const PROFILE_COUNT = 14;
    public const WIRE_TYPE_COUNT = 294;
    public const OFFICIAL_RECORD_COUNT = 294;
    public const OFFICIAL_CONSTANT_COUNT = 40;
    public const ROUTE_COUNT = 1206;
    public const ROUTE_SAMPLE_COUNT = 16;
    public const FEEDBACK_ROUTE_COUNT = 72;
    public const COMMAND_ROUTE_COUNT = 1134;
    public const RT_OP_COUNT = 0;
    public const NATIVE_METHOD_COUNT = 16;
    public const OPERATIONS = [
        "dobot.version", "dobot.profile", "dobot.wire.decode", "dobot.wire.encode",
        "dobot.feedback.submit", "dobot.feedback.take", "dobot.command.submit", "dobot.command.result"
    ];
    public const PROFILES = [
        "PROFILE_ATOM_SDK_0_0_0" => 1904563625, "PROFILE_ATOM_0_0_0" => 2995682040, "PROFILE_M1PRO_1_0_0" => 2937013493, "PROFILE_MAGICIAN_0_0_0" => 3043431004,
        "PROFILE_MG400_1_0_0" => 1144540664, "PROFILE_ROS1_V3_1_0_0" => 1268151081, "PROFILE_ROS1_V4_1_0_0" => 2738483588, "PROFILE_ROS2_V3_0_0_0" => 570730689,
        "PROFILE_ROS2_V4_SDK_4_6_5" => 200654840, "PROFILE_ROS2_V4_4_6_5" => 1184024337, "PROFILE_TCP4_1_0_0" => 29948543, "PROFILE_TCP6_V3_1_0_0" => 928681657,
        "PROFILE_TCP6_V4_4_6_5" => 203463102, "PROFILE_VISION_0_0_0" => 1097253777
    ];
    public const WIRE_TYPES = [
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST" => 9043073, "WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE" => 28441470, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST" => 32177694, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST" => 48299780,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE" => 55283760, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE" => 61836880, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST" => 63733464, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST" => 69891711,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST" => 78753926, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST" => 80366653, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST" => 81295057, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS" => 120001644,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST" => 144369512, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST" => 172943906, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT" => 190631043, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST" => 192690684,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST" => 195063432, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE" => 217152823, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE" => 272336390, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE" => 291894339,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST" => 306691645, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE" => 307830680, "WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3" => 330273489, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE" => 335992133,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE" => 355208381, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE" => 378281934, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST" => 387314565, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST" => 388774708,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE" => 407189145, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST" => 431419619, "WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE" => 457600839, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST" => 477373489,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE" => 522320911, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE" => 531008595, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST" => 539761604, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE" => 553559182,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE" => 565522125, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE" => 570664824, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE" => 576706944, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST" => 595472316,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE" => 596949737, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE" => 610203524, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST" => 617552712, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST" => 621259579,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE" => 622616391, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE" => 631505717, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST" => 633691301, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST" => 654381005,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE" => 660950545, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE" => 669448377, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST" => 673189959, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE" => 674125851,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST" => 717149479, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST" => 724304046, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE" => 748835491, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST" => 749372105,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST" => 788419742, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST" => 791894204, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE" => 824773546, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE" => 856739846,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE" => 863656534, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE" => 881352601, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST" => 887424747, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST" => 897404920,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE" => 898549084, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE" => 970398271, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE" => 1001678167, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE" => 1044055650,
        "WIRE_TYPE_STD_MSGS_MSG_HEADER" => 1051438685, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST" => 1053991615, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST" => 1082430533, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE" => 1086332206,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE" => 1094423857, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST" => 1100001144, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE" => 1112379804, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST" => 1122697913,
        "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE" => 1127843338, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE" => 1157711681, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST" => 1186745506, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE" => 1190505230,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE" => 1211896151, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST" => 1215205333, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE" => 1241001267, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE" => 1245612131,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE" => 1249941950, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE" => 1262288411, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST" => 1274269094, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST" => 1325792849,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST" => 1336031518, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE" => 1344260786, "WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT" => 1358257962, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST" => 1378552686,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE" => 1383486770, "WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE" => 1385888647, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE" => 1403995258, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST" => 1440058985,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST" => 1460091938, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST" => 1465285635, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY" => 1468727807, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST" => 1475307339,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE" => 1478768800, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST" => 1512921026, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST" => 1520258264, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST" => 1526631293,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE" => 1547325666, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST" => 1567373401, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT" => 1571244019, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE" => 1574980082,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE" => 1584015239, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST" => 1602959164, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE" => 1613852214, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE" => 1656648377,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE" => 1659579408, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE" => 1661069995, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32" => 1666071670, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE" => 1674196052,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST" => 1689337323, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE" => 1691241103, "WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE" => 1706268826, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE" => 1708474781,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE" => 1724298780, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST" => 1726949814, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST" => 1730998721, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST" => 1741538374,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE" => 1765842779, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST" => 1766476325, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE" => 1767656144, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE" => 1768452774,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST" => 1816824210, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST" => 1820942438, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST" => 1884994413, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE" => 1909381618,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE" => 1938841576, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST" => 1952075933, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE" => 1990999323, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST" => 2027839431,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE" => 2048151568, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE" => 2056258728, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT" => 2062206021, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION" => 2076999440,
        "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST" => 2078656193, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE" => 2097204487, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE" => 2097344339, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE" => 2115233882,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST" => 2149806870, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE" => 2160891150, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE" => 2170570010, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY" => 2170580265,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST" => 2172559764, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE" => 2197258601, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST" => 2212243130, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST" => 2256213573,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE" => 2260270691, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST" => 2268780028, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST" => 2285739546, "WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH" => 2294980202,
        "WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL" => 2310183869, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE" => 2317326045, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE" => 2321442939, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE" => 2330308279,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST" => 2338105386, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST" => 2338118335, "WIRE_TYPE_SHAPE_MSGS_MSG_MESH" => 2377203833, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE" => 2433970742,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE" => 2442984773, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST" => 2449005200, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST" => 2450281071, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE" => 2494782935,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST" => 2499307893, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST" => 2499772590, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE" => 2552830760, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST" => 2564378642,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE" => 2564527705, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE" => 2580312184, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST" => 2586170131, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST" => 2586184218,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE" => 2593188527, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST" => 2639549209, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE" => 2645227634, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST" => 2658292627,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE" => 2659155601, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE" => 2665834548, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST" => 2667727771, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST" => 2673534702,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST" => 2704127891, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL" => 2709551861, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE" => 2719163274, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST" => 2728878210,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST" => 2743120866, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST" => 2747402748, "WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME" => 2749373673, "WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT" => 2766414990,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST" => 2772469970, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE" => 2780700222, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE" => 2806212504, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST" => 2808828535,
        "WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE" => 2818941008, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE" => 2834269640, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST" => 2858169947, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE" => 2861265636,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE" => 2902768656, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST" => 2943645851, "WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY" => 2960653970, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST" => 2967690644,
        "WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST" => 2975255862, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE" => 2980966252, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE" => 3004001984, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE" => 3012858305,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE" => 3044920649, "WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE" => 3059935537, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST" => 3086772871, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST" => 3086855492,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST" => 3123191449, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE" => 3138216395, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE" => 3163264105, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE" => 3180829560,
        "WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE" => 3186201064, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST" => 3201024812, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE" => 3223095291, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE" => 3242965471,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST" => 3244087147, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE" => 3245479529, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST" => 3248632812, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST" => 3249660112,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE" => 3251624470, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE" => 3265482511, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST" => 3267164752, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE" => 3278885493,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST" => 3281140549, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST" => 3299913902, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST" => 3302257723, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST" => 3316298345,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE" => 3320695282, "WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS" => 3359732348, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST" => 3387583818, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST" => 3397373359,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST" => 3452729374, "WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY" => 3463828636, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE" => 3474546060, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE" => 3488061935,
        "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE" => 3490289368, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE" => 3501400826, "WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON" => 3525738587, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST" => 3526533940,
        "WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION" => 3542516987, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST" => 3583421549, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE" => 3591787882, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST" => 3603617658,
        "WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO" => 3610239674, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE" => 3610316730, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST" => 3626445536, "WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM" => 3634546013,
        "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE" => 3637406015, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE" => 3640960548, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST" => 3648279700, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE" => 3669767010,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST" => 3677599985, "WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY" => 3690838273, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST" => 3723914641, "WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT" => 3732943991,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST" => 3761767401, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE" => 3775785935, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST" => 3775997998, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE" => 3779780052,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE" => 3790544423, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST" => 3824995553, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE" => 3871941986, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE" => 3879407998,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE" => 3880767487, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST" => 3956718404, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST" => 3957377878, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST" => 3975267712,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE" => 4001919069, "WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID" => 4013926049, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST" => 4029205819, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE" => 4062109113,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST" => 4063344593, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE" => 4069416757, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE" => 4096859700, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST" => 4100064879,
        "WIRE_TYPE_SHAPE_MSGS_MSG_PLANE" => 4102875366, "WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK" => 4103457345, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST" => 4138367817, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST" => 4143945356,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE" => 4160936769, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE" => 4185395496, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST" => 4193700834, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST" => 4193882979,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST" => 4204300267, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE" => 4205074382, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST" => 4212686692, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE" => 4214013904,
        "WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST" => 4231576732, "WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE" => 4249379589
    ];
    public const OFFICIAL_CONSTANTS = [
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED" => 6, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED" => 1, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED" => 5, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING" => 3,
        "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING" => 2, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED" => 4, "CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED" => 3,
        "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE" => 0, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED" => 1, "CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID" => 2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED" => -5,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL" => -1, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS" => -2, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP" => -3, "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED" => -4,
        "CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL" => 0, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION" => 5, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION" => 4, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS" => 1,
        "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS" => 2, "CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS" => 3, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD" => 0, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND" => 2,
        "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE" => 3, "CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X" => 0,
        "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z" => 2, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE" => 4, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT" => 0,
        "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS" => 1, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER" => 3, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT" => 0, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS" => 1,
        "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM" => 5, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT" => 0, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE" => 2, "CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS" => 0
    ];
    public const OFFICIAL_RECORDS = [
        "action_msgs/msg/GoalInfo", "action_msgs/msg/GoalStatus", "action_msgs/msg/GoalStatusArray", "action_msgs/srv/CancelGoal_Request",
        "action_msgs/srv/CancelGoal_Response", "builtin_interfaces/msg/Duration", "builtin_interfaces/msg/Time", "control_msgs/action/FollowJointTrajectory_Feedback",
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage", "control_msgs/action/FollowJointTrajectory_GetResult_Request", "control_msgs/action/FollowJointTrajectory_GetResult_Response", "control_msgs/action/FollowJointTrajectory_Goal",
        "control_msgs/action/FollowJointTrajectory_Result", "control_msgs/action/FollowJointTrajectory_SendGoal_Request", "control_msgs/action/FollowJointTrajectory_SendGoal_Response", "control_msgs/msg/JointComponentTolerance",
        "control_msgs/msg/JointTolerance", "dobot_msgs_v4/msg/RobotStatus", "dobot_msgs_v4/msg/ToolVectorActual", "dobot_msgs_v4/srv/AI_Request",
        "dobot_msgs_v4/srv/AI_Response", "dobot_msgs_v4/srv/AOInstant_Request", "dobot_msgs_v4/srv/AOInstant_Response", "dobot_msgs_v4/srv/AO_Request",
        "dobot_msgs_v4/srv/AO_Response", "dobot_msgs_v4/srv/AccJ_Request", "dobot_msgs_v4/srv/AccJ_Response", "dobot_msgs_v4/srv/AccL_Request",
        "dobot_msgs_v4/srv/AccL_Response", "dobot_msgs_v4/srv/Arc_Request", "dobot_msgs_v4/srv/Arc_Response", "dobot_msgs_v4/srv/BrakeControl_Request",
        "dobot_msgs_v4/srv/BrakeControl_Response", "dobot_msgs_v4/srv/CP_Request", "dobot_msgs_v4/srv/CP_Response", "dobot_msgs_v4/srv/CalcTool_Request",
        "dobot_msgs_v4/srv/CalcTool_Response", "dobot_msgs_v4/srv/CalcUser_Request", "dobot_msgs_v4/srv/CalcUser_Response", "dobot_msgs_v4/srv/CheckOddMovC_Request",
        "dobot_msgs_v4/srv/CheckOddMovC_Response", "dobot_msgs_v4/srv/CheckOddMovJ_Request", "dobot_msgs_v4/srv/CheckOddMovJ_Response", "dobot_msgs_v4/srv/CheckOddMovL_Request",
        "dobot_msgs_v4/srv/CheckOddMovL_Response", "dobot_msgs_v4/srv/Circle_Request", "dobot_msgs_v4/srv/Circle_Response", "dobot_msgs_v4/srv/ClearError_Request",
        "dobot_msgs_v4/srv/ClearError_Response", "dobot_msgs_v4/srv/Continue_Request", "dobot_msgs_v4/srv/Continue_Response", "dobot_msgs_v4/srv/DIGroupDEC_Request",
        "dobot_msgs_v4/srv/DIGroupDEC_Response", "dobot_msgs_v4/srv/DIGroup_Request", "dobot_msgs_v4/srv/DIGroup_Response", "dobot_msgs_v4/srv/DI_Request",
        "dobot_msgs_v4/srv/DI_Response", "dobot_msgs_v4/srv/DOGroupDEC_Request", "dobot_msgs_v4/srv/DOGroupDEC_Response", "dobot_msgs_v4/srv/DOGroup_Request",
        "dobot_msgs_v4/srv/DOGroup_Response", "dobot_msgs_v4/srv/DOInstant_Request", "dobot_msgs_v4/srv/DOInstant_Response", "dobot_msgs_v4/srv/DO_Request",
        "dobot_msgs_v4/srv/DO_Response", "dobot_msgs_v4/srv/DisableRobot_Request", "dobot_msgs_v4/srv/DisableRobot_Response", "dobot_msgs_v4/srv/DragSensivity_Request",
        "dobot_msgs_v4/srv/DragSensivity_Response", "dobot_msgs_v4/srv/EmergencyStop_Request", "dobot_msgs_v4/srv/EmergencyStop_Response", "dobot_msgs_v4/srv/EnableFTSensor_Request",
        "dobot_msgs_v4/srv/EnableFTSensor_Response", "dobot_msgs_v4/srv/EnableRobot_Request", "dobot_msgs_v4/srv/EnableRobot_Response", "dobot_msgs_v4/srv/EnableSafeSkin_Request",
        "dobot_msgs_v4/srv/EnableSafeSkin_Response", "dobot_msgs_v4/srv/EndRTOffset_Request", "dobot_msgs_v4/srv/EndRTOffset_Response", "dobot_msgs_v4/srv/FCCollisionSwitch_Request",
        "dobot_msgs_v4/srv/FCCollisionSwitch_Response", "dobot_msgs_v4/srv/FCForceMode_Request", "dobot_msgs_v4/srv/FCForceMode_Response", "dobot_msgs_v4/srv/FCOff_Request",
        "dobot_msgs_v4/srv/FCOff_Response", "dobot_msgs_v4/srv/FCSetDamping_Request", "dobot_msgs_v4/srv/FCSetDamping_Response", "dobot_msgs_v4/srv/FCSetDeviation_Request",
        "dobot_msgs_v4/srv/FCSetDeviation_Response", "dobot_msgs_v4/srv/FCSetForceLimit_Request", "dobot_msgs_v4/srv/FCSetForceLimit_Response", "dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request",
        "dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response", "dobot_msgs_v4/srv/FCSetForce_Request", "dobot_msgs_v4/srv/FCSetForce_Response", "dobot_msgs_v4/srv/FCSetMass_Request",
        "dobot_msgs_v4/srv/FCSetMass_Response", "dobot_msgs_v4/srv/FCSetStiffness_Request", "dobot_msgs_v4/srv/FCSetStiffness_Response", "dobot_msgs_v4/srv/ForceDriveMode_Request",
        "dobot_msgs_v4/srv/ForceDriveMode_Response", "dobot_msgs_v4/srv/ForceDriveSpeed_Request", "dobot_msgs_v4/srv/ForceDriveSpeed_Response", "dobot_msgs_v4/srv/GetAO_Request",
        "dobot_msgs_v4/srv/GetAO_Response", "dobot_msgs_v4/srv/GetAngle_Request", "dobot_msgs_v4/srv/GetAngle_Response", "dobot_msgs_v4/srv/GetCoils_Request",
        "dobot_msgs_v4/srv/GetCoils_Response", "dobot_msgs_v4/srv/GetCurrentCommandId_Request", "dobot_msgs_v4/srv/GetCurrentCommandId_Response", "dobot_msgs_v4/srv/GetDOGroupDEC_Request",
        "dobot_msgs_v4/srv/GetDOGroupDEC_Response", "dobot_msgs_v4/srv/GetDOGroup_Request", "dobot_msgs_v4/srv/GetDOGroup_Response", "dobot_msgs_v4/srv/GetDO_Request",
        "dobot_msgs_v4/srv/GetDO_Response", "dobot_msgs_v4/srv/GetErrorID_Request", "dobot_msgs_v4/srv/GetErrorID_Response", "dobot_msgs_v4/srv/GetError_Request",
        "dobot_msgs_v4/srv/GetError_Response", "dobot_msgs_v4/srv/GetForce_Request", "dobot_msgs_v4/srv/GetForce_Response", "dobot_msgs_v4/srv/GetHoldRegs_Request",
        "dobot_msgs_v4/srv/GetHoldRegs_Response", "dobot_msgs_v4/srv/GetInBits_Request", "dobot_msgs_v4/srv/GetInBits_Response", "dobot_msgs_v4/srv/GetInRegs_Request",
        "dobot_msgs_v4/srv/GetInRegs_Response", "dobot_msgs_v4/srv/GetInputBool_Request", "dobot_msgs_v4/srv/GetInputBool_Response", "dobot_msgs_v4/srv/GetInputFloat_Request",
        "dobot_msgs_v4/srv/GetInputFloat_Response", "dobot_msgs_v4/srv/GetInputInt_Request", "dobot_msgs_v4/srv/GetInputInt_Response", "dobot_msgs_v4/srv/GetOutputBool_Request",
        "dobot_msgs_v4/srv/GetOutputBool_Response", "dobot_msgs_v4/srv/GetOutputFloat_Request", "dobot_msgs_v4/srv/GetOutputFloat_Response", "dobot_msgs_v4/srv/GetOutputInt_Request",
        "dobot_msgs_v4/srv/GetOutputInt_Response", "dobot_msgs_v4/srv/GetPose_Request", "dobot_msgs_v4/srv/GetPose_Response", "dobot_msgs_v4/srv/GetStartPose_Request",
        "dobot_msgs_v4/srv/GetStartPose_Response", "dobot_msgs_v4/srv/GetToolDO_Request", "dobot_msgs_v4/srv/GetToolDO_Response", "dobot_msgs_v4/srv/InverseKin_Request",
        "dobot_msgs_v4/srv/InverseKin_Response", "dobot_msgs_v4/srv/InverseSolution_Request", "dobot_msgs_v4/srv/InverseSolution_Response", "dobot_msgs_v4/srv/ModbusClose_Request",
        "dobot_msgs_v4/srv/ModbusClose_Response", "dobot_msgs_v4/srv/ModbusCreate_Request", "dobot_msgs_v4/srv/ModbusCreate_Response", "dobot_msgs_v4/srv/ModbusRTUCreate_Request",
        "dobot_msgs_v4/srv/ModbusRTUCreate_Response", "dobot_msgs_v4/srv/MovJIO_Request", "dobot_msgs_v4/srv/MovJIO_Response", "dobot_msgs_v4/srv/MovJ_Request",
        "dobot_msgs_v4/srv/MovJ_Response", "dobot_msgs_v4/srv/MovLIO_Request", "dobot_msgs_v4/srv/MovLIO_Response", "dobot_msgs_v4/srv/MovL_Request",
        "dobot_msgs_v4/srv/MovL_Response", "dobot_msgs_v4/srv/MoveJog_Request", "dobot_msgs_v4/srv/MoveJog_Response", "dobot_msgs_v4/srv/Pause_Request",
        "dobot_msgs_v4/srv/Pause_Response", "dobot_msgs_v4/srv/PositiveKin_Request", "dobot_msgs_v4/srv/PositiveKin_Response", "dobot_msgs_v4/srv/PowerOn_Request",
        "dobot_msgs_v4/srv/PowerOn_Response", "dobot_msgs_v4/srv/RelJointMovJ_Request", "dobot_msgs_v4/srv/RelJointMovJ_Response", "dobot_msgs_v4/srv/RelMovJTool_Request",
        "dobot_msgs_v4/srv/RelMovJTool_Response", "dobot_msgs_v4/srv/RelMovJUser_Request", "dobot_msgs_v4/srv/RelMovJUser_Response", "dobot_msgs_v4/srv/RelMovLTool_Request",
        "dobot_msgs_v4/srv/RelMovLTool_Response", "dobot_msgs_v4/srv/RelMovLUser_Request", "dobot_msgs_v4/srv/RelMovLUser_Response", "dobot_msgs_v4/srv/RequestControl_Request",
        "dobot_msgs_v4/srv/RequestControl_Response", "dobot_msgs_v4/srv/ResetRobot_Request", "dobot_msgs_v4/srv/ResetRobot_Response", "dobot_msgs_v4/srv/RobotMode_Request",
        "dobot_msgs_v4/srv/RobotMode_Response", "dobot_msgs_v4/srv/RunScript_Request", "dobot_msgs_v4/srv/RunScript_Response", "dobot_msgs_v4/srv/RunTo_Request",
        "dobot_msgs_v4/srv/RunTo_Response", "dobot_msgs_v4/srv/ServoJ_Request", "dobot_msgs_v4/srv/ServoJ_Response", "dobot_msgs_v4/srv/ServoP_Request",
        "dobot_msgs_v4/srv/ServoP_Response", "dobot_msgs_v4/srv/SetBackDistance_Request", "dobot_msgs_v4/srv/SetBackDistance_Response", "dobot_msgs_v4/srv/SetCoils_Request",
        "dobot_msgs_v4/srv/SetCoils_Response", "dobot_msgs_v4/srv/SetCollisionLevel_Request", "dobot_msgs_v4/srv/SetCollisionLevel_Response", "dobot_msgs_v4/srv/SetFCCollision_Request",
        "dobot_msgs_v4/srv/SetFCCollision_Response", "dobot_msgs_v4/srv/SetHoldRegs_Request", "dobot_msgs_v4/srv/SetHoldRegs_Response", "dobot_msgs_v4/srv/SetOutputBool_Request",
        "dobot_msgs_v4/srv/SetOutputBool_Response", "dobot_msgs_v4/srv/SetOutputFloat_Request", "dobot_msgs_v4/srv/SetOutputFloat_Response", "dobot_msgs_v4/srv/SetOutputInt_Request",
        "dobot_msgs_v4/srv/SetOutputInt_Response", "dobot_msgs_v4/srv/SetPayload_Request", "dobot_msgs_v4/srv/SetPayload_Response", "dobot_msgs_v4/srv/SetPostCollisionMode_Request",
        "dobot_msgs_v4/srv/SetPostCollisionMode_Response", "dobot_msgs_v4/srv/SetSafeSkin_Request", "dobot_msgs_v4/srv/SetSafeSkin_Response", "dobot_msgs_v4/srv/SetSafeWallEnable_Request",
        "dobot_msgs_v4/srv/SetSafeWallEnable_Response", "dobot_msgs_v4/srv/SetTool485_Request", "dobot_msgs_v4/srv/SetTool485_Response", "dobot_msgs_v4/srv/SetToolMode_Request",
        "dobot_msgs_v4/srv/SetToolMode_Response", "dobot_msgs_v4/srv/SetToolPower_Request", "dobot_msgs_v4/srv/SetToolPower_Response", "dobot_msgs_v4/srv/SetTool_Request",
        "dobot_msgs_v4/srv/SetTool_Response", "dobot_msgs_v4/srv/SetUser_Request", "dobot_msgs_v4/srv/SetUser_Response", "dobot_msgs_v4/srv/SetWorkZoneEnable_Request",
        "dobot_msgs_v4/srv/SetWorkZoneEnable_Response", "dobot_msgs_v4/srv/SixForceHome_Request", "dobot_msgs_v4/srv/SixForceHome_Response", "dobot_msgs_v4/srv/SpeedFactor_Request",
        "dobot_msgs_v4/srv/SpeedFactor_Response", "dobot_msgs_v4/srv/StartDrag_Request", "dobot_msgs_v4/srv/StartDrag_Response", "dobot_msgs_v4/srv/StartPath_Request",
        "dobot_msgs_v4/srv/StartPath_Response", "dobot_msgs_v4/srv/StartRTOffset_Request", "dobot_msgs_v4/srv/StartRTOffset_Response", "dobot_msgs_v4/srv/StopDrag_Request",
        "dobot_msgs_v4/srv/StopDrag_Response", "dobot_msgs_v4/srv/StopMoveJog_Request", "dobot_msgs_v4/srv/StopMoveJog_Response", "dobot_msgs_v4/srv/Stop_Request",
        "dobot_msgs_v4/srv/Stop_Response", "dobot_msgs_v4/srv/TcpDashboard_Request", "dobot_msgs_v4/srv/TcpDashboard_Response", "dobot_msgs_v4/srv/ToolAI_Request",
        "dobot_msgs_v4/srv/ToolAI_Response", "dobot_msgs_v4/srv/ToolDI_Request", "dobot_msgs_v4/srv/ToolDI_Response", "dobot_msgs_v4/srv/ToolDOInstant_Request",
        "dobot_msgs_v4/srv/ToolDOInstant_Response", "dobot_msgs_v4/srv/ToolDO_Request", "dobot_msgs_v4/srv/ToolDO_Response", "dobot_msgs_v4/srv/Tool_Request",
        "dobot_msgs_v4/srv/Tool_Response", "dobot_msgs_v4/srv/User_Request", "dobot_msgs_v4/srv/User_Response", "dobot_msgs_v4/srv/VelJ_Request",
        "dobot_msgs_v4/srv/VelJ_Response", "dobot_msgs_v4/srv/VelL_Request", "dobot_msgs_v4/srv/VelL_Response", "geometry_msgs/msg/Point",
        "geometry_msgs/msg/Point32", "geometry_msgs/msg/Polygon", "geometry_msgs/msg/Pose", "geometry_msgs/msg/Quaternion",
        "geometry_msgs/msg/Transform", "geometry_msgs/msg/Twist", "geometry_msgs/msg/Vector3", "geometry_msgs/msg/Wrench",
        "moveit_msgs/msg/AttachedCollisionObject", "moveit_msgs/msg/CollisionObject", "moveit_msgs/msg/DisplayTrajectory", "moveit_msgs/msg/RobotState",
        "moveit_msgs/msg/RobotTrajectory", "object_recognition_msgs/msg/ObjectType", "sensor_msgs/msg/JointState", "sensor_msgs/msg/MultiDOFJointState",
        "shape_msgs/msg/Mesh", "shape_msgs/msg/MeshTriangle", "shape_msgs/msg/Plane", "shape_msgs/msg/SolidPrimitive",
        "std_msgs/msg/Header", "trajectory_msgs/msg/JointTrajectory", "trajectory_msgs/msg/JointTrajectoryPoint", "trajectory_msgs/msg/MultiDOFJointTrajectory",
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint", "unique_identifier_msgs/msg/UUID"
    ];
    public const ROUTES = [
        "/amr/state", "/emergency/state", "/hands/state", "/lower/state",
        "/main/nodes/state", "/posctl/state", "/algs/GetFsmId", "/algs/ReloadArmSkillsData",
        "/algs/SendActionMapping", "/algs/SetControlMode", "/algs/SetFsmId", "/algs/SetVel",
        "/algs/executeAction", "/gcontrol/AMRNavigateToTag", "/amr/cmd", "/clear/errors"
    ];
    public const RT_OPERATIONS = [
    ];
    public const ROUTE_ROLES = [
        "/amr/state" => 'feedback',
        "/emergency/state" => 'feedback',
        "/hands/state" => 'feedback',
        "/lower/state" => 'feedback',
        "/main/nodes/state" => 'feedback',
        "/posctl/state" => 'feedback',
        "/algs/GetFsmId" => 'command',
        "/algs/ReloadArmSkillsData" => 'command',
        "/algs/SendActionMapping" => 'command',
        "/algs/SetControlMode" => 'command',
        "/algs/SetFsmId" => 'command',
        "/algs/SetVel" => 'command',
        "/algs/executeAction" => 'command',
        "/gcontrol/AMRNavigateToTag" => 'command',
        "/amr/cmd" => 'command',
        "/clear/errors" => 'command',
    ];
    private const OFFICIAL_RECORD_SET = [
        "action_msgs/msg/GoalInfo" => true, "action_msgs/msg/GoalStatus" => true, "action_msgs/msg/GoalStatusArray" => true, "action_msgs/srv/CancelGoal_Request" => true,
        "action_msgs/srv/CancelGoal_Response" => true, "builtin_interfaces/msg/Duration" => true, "builtin_interfaces/msg/Time" => true, "control_msgs/action/FollowJointTrajectory_Feedback" => true,
        "control_msgs/action/FollowJointTrajectory_FeedbackMessage" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Request" => true, "control_msgs/action/FollowJointTrajectory_GetResult_Response" => true, "control_msgs/action/FollowJointTrajectory_Goal" => true,
        "control_msgs/action/FollowJointTrajectory_Result" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Request" => true, "control_msgs/action/FollowJointTrajectory_SendGoal_Response" => true, "control_msgs/msg/JointComponentTolerance" => true,
        "control_msgs/msg/JointTolerance" => true, "dobot_msgs_v4/msg/RobotStatus" => true, "dobot_msgs_v4/msg/ToolVectorActual" => true, "dobot_msgs_v4/srv/AI_Request" => true,
        "dobot_msgs_v4/srv/AI_Response" => true, "dobot_msgs_v4/srv/AOInstant_Request" => true, "dobot_msgs_v4/srv/AOInstant_Response" => true, "dobot_msgs_v4/srv/AO_Request" => true,
        "dobot_msgs_v4/srv/AO_Response" => true, "dobot_msgs_v4/srv/AccJ_Request" => true, "dobot_msgs_v4/srv/AccJ_Response" => true, "dobot_msgs_v4/srv/AccL_Request" => true,
        "dobot_msgs_v4/srv/AccL_Response" => true, "dobot_msgs_v4/srv/Arc_Request" => true, "dobot_msgs_v4/srv/Arc_Response" => true, "dobot_msgs_v4/srv/BrakeControl_Request" => true,
        "dobot_msgs_v4/srv/BrakeControl_Response" => true, "dobot_msgs_v4/srv/CP_Request" => true, "dobot_msgs_v4/srv/CP_Response" => true, "dobot_msgs_v4/srv/CalcTool_Request" => true,
        "dobot_msgs_v4/srv/CalcTool_Response" => true, "dobot_msgs_v4/srv/CalcUser_Request" => true, "dobot_msgs_v4/srv/CalcUser_Response" => true, "dobot_msgs_v4/srv/CheckOddMovC_Request" => true,
        "dobot_msgs_v4/srv/CheckOddMovC_Response" => true, "dobot_msgs_v4/srv/CheckOddMovJ_Request" => true, "dobot_msgs_v4/srv/CheckOddMovJ_Response" => true, "dobot_msgs_v4/srv/CheckOddMovL_Request" => true,
        "dobot_msgs_v4/srv/CheckOddMovL_Response" => true, "dobot_msgs_v4/srv/Circle_Request" => true, "dobot_msgs_v4/srv/Circle_Response" => true, "dobot_msgs_v4/srv/ClearError_Request" => true,
        "dobot_msgs_v4/srv/ClearError_Response" => true, "dobot_msgs_v4/srv/Continue_Request" => true, "dobot_msgs_v4/srv/Continue_Response" => true, "dobot_msgs_v4/srv/DIGroupDEC_Request" => true,
        "dobot_msgs_v4/srv/DIGroupDEC_Response" => true, "dobot_msgs_v4/srv/DIGroup_Request" => true, "dobot_msgs_v4/srv/DIGroup_Response" => true, "dobot_msgs_v4/srv/DI_Request" => true,
        "dobot_msgs_v4/srv/DI_Response" => true, "dobot_msgs_v4/srv/DOGroupDEC_Request" => true, "dobot_msgs_v4/srv/DOGroupDEC_Response" => true, "dobot_msgs_v4/srv/DOGroup_Request" => true,
        "dobot_msgs_v4/srv/DOGroup_Response" => true, "dobot_msgs_v4/srv/DOInstant_Request" => true, "dobot_msgs_v4/srv/DOInstant_Response" => true, "dobot_msgs_v4/srv/DO_Request" => true,
        "dobot_msgs_v4/srv/DO_Response" => true, "dobot_msgs_v4/srv/DisableRobot_Request" => true, "dobot_msgs_v4/srv/DisableRobot_Response" => true, "dobot_msgs_v4/srv/DragSensivity_Request" => true,
        "dobot_msgs_v4/srv/DragSensivity_Response" => true, "dobot_msgs_v4/srv/EmergencyStop_Request" => true, "dobot_msgs_v4/srv/EmergencyStop_Response" => true, "dobot_msgs_v4/srv/EnableFTSensor_Request" => true,
        "dobot_msgs_v4/srv/EnableFTSensor_Response" => true, "dobot_msgs_v4/srv/EnableRobot_Request" => true, "dobot_msgs_v4/srv/EnableRobot_Response" => true, "dobot_msgs_v4/srv/EnableSafeSkin_Request" => true,
        "dobot_msgs_v4/srv/EnableSafeSkin_Response" => true, "dobot_msgs_v4/srv/EndRTOffset_Request" => true, "dobot_msgs_v4/srv/EndRTOffset_Response" => true, "dobot_msgs_v4/srv/FCCollisionSwitch_Request" => true,
        "dobot_msgs_v4/srv/FCCollisionSwitch_Response" => true, "dobot_msgs_v4/srv/FCForceMode_Request" => true, "dobot_msgs_v4/srv/FCForceMode_Response" => true, "dobot_msgs_v4/srv/FCOff_Request" => true,
        "dobot_msgs_v4/srv/FCOff_Response" => true, "dobot_msgs_v4/srv/FCSetDamping_Request" => true, "dobot_msgs_v4/srv/FCSetDamping_Response" => true, "dobot_msgs_v4/srv/FCSetDeviation_Request" => true,
        "dobot_msgs_v4/srv/FCSetDeviation_Response" => true, "dobot_msgs_v4/srv/FCSetForceLimit_Request" => true, "dobot_msgs_v4/srv/FCSetForceLimit_Response" => true, "dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request" => true,
        "dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response" => true, "dobot_msgs_v4/srv/FCSetForce_Request" => true, "dobot_msgs_v4/srv/FCSetForce_Response" => true, "dobot_msgs_v4/srv/FCSetMass_Request" => true,
        "dobot_msgs_v4/srv/FCSetMass_Response" => true, "dobot_msgs_v4/srv/FCSetStiffness_Request" => true, "dobot_msgs_v4/srv/FCSetStiffness_Response" => true, "dobot_msgs_v4/srv/ForceDriveMode_Request" => true,
        "dobot_msgs_v4/srv/ForceDriveMode_Response" => true, "dobot_msgs_v4/srv/ForceDriveSpeed_Request" => true, "dobot_msgs_v4/srv/ForceDriveSpeed_Response" => true, "dobot_msgs_v4/srv/GetAO_Request" => true,
        "dobot_msgs_v4/srv/GetAO_Response" => true, "dobot_msgs_v4/srv/GetAngle_Request" => true, "dobot_msgs_v4/srv/GetAngle_Response" => true, "dobot_msgs_v4/srv/GetCoils_Request" => true,
        "dobot_msgs_v4/srv/GetCoils_Response" => true, "dobot_msgs_v4/srv/GetCurrentCommandId_Request" => true, "dobot_msgs_v4/srv/GetCurrentCommandId_Response" => true, "dobot_msgs_v4/srv/GetDOGroupDEC_Request" => true,
        "dobot_msgs_v4/srv/GetDOGroupDEC_Response" => true, "dobot_msgs_v4/srv/GetDOGroup_Request" => true, "dobot_msgs_v4/srv/GetDOGroup_Response" => true, "dobot_msgs_v4/srv/GetDO_Request" => true,
        "dobot_msgs_v4/srv/GetDO_Response" => true, "dobot_msgs_v4/srv/GetErrorID_Request" => true, "dobot_msgs_v4/srv/GetErrorID_Response" => true, "dobot_msgs_v4/srv/GetError_Request" => true,
        "dobot_msgs_v4/srv/GetError_Response" => true, "dobot_msgs_v4/srv/GetForce_Request" => true, "dobot_msgs_v4/srv/GetForce_Response" => true, "dobot_msgs_v4/srv/GetHoldRegs_Request" => true,
        "dobot_msgs_v4/srv/GetHoldRegs_Response" => true, "dobot_msgs_v4/srv/GetInBits_Request" => true, "dobot_msgs_v4/srv/GetInBits_Response" => true, "dobot_msgs_v4/srv/GetInRegs_Request" => true,
        "dobot_msgs_v4/srv/GetInRegs_Response" => true, "dobot_msgs_v4/srv/GetInputBool_Request" => true, "dobot_msgs_v4/srv/GetInputBool_Response" => true, "dobot_msgs_v4/srv/GetInputFloat_Request" => true,
        "dobot_msgs_v4/srv/GetInputFloat_Response" => true, "dobot_msgs_v4/srv/GetInputInt_Request" => true, "dobot_msgs_v4/srv/GetInputInt_Response" => true, "dobot_msgs_v4/srv/GetOutputBool_Request" => true,
        "dobot_msgs_v4/srv/GetOutputBool_Response" => true, "dobot_msgs_v4/srv/GetOutputFloat_Request" => true, "dobot_msgs_v4/srv/GetOutputFloat_Response" => true, "dobot_msgs_v4/srv/GetOutputInt_Request" => true,
        "dobot_msgs_v4/srv/GetOutputInt_Response" => true, "dobot_msgs_v4/srv/GetPose_Request" => true, "dobot_msgs_v4/srv/GetPose_Response" => true, "dobot_msgs_v4/srv/GetStartPose_Request" => true,
        "dobot_msgs_v4/srv/GetStartPose_Response" => true, "dobot_msgs_v4/srv/GetToolDO_Request" => true, "dobot_msgs_v4/srv/GetToolDO_Response" => true, "dobot_msgs_v4/srv/InverseKin_Request" => true,
        "dobot_msgs_v4/srv/InverseKin_Response" => true, "dobot_msgs_v4/srv/InverseSolution_Request" => true, "dobot_msgs_v4/srv/InverseSolution_Response" => true, "dobot_msgs_v4/srv/ModbusClose_Request" => true,
        "dobot_msgs_v4/srv/ModbusClose_Response" => true, "dobot_msgs_v4/srv/ModbusCreate_Request" => true, "dobot_msgs_v4/srv/ModbusCreate_Response" => true, "dobot_msgs_v4/srv/ModbusRTUCreate_Request" => true,
        "dobot_msgs_v4/srv/ModbusRTUCreate_Response" => true, "dobot_msgs_v4/srv/MovJIO_Request" => true, "dobot_msgs_v4/srv/MovJIO_Response" => true, "dobot_msgs_v4/srv/MovJ_Request" => true,
        "dobot_msgs_v4/srv/MovJ_Response" => true, "dobot_msgs_v4/srv/MovLIO_Request" => true, "dobot_msgs_v4/srv/MovLIO_Response" => true, "dobot_msgs_v4/srv/MovL_Request" => true,
        "dobot_msgs_v4/srv/MovL_Response" => true, "dobot_msgs_v4/srv/MoveJog_Request" => true, "dobot_msgs_v4/srv/MoveJog_Response" => true, "dobot_msgs_v4/srv/Pause_Request" => true,
        "dobot_msgs_v4/srv/Pause_Response" => true, "dobot_msgs_v4/srv/PositiveKin_Request" => true, "dobot_msgs_v4/srv/PositiveKin_Response" => true, "dobot_msgs_v4/srv/PowerOn_Request" => true,
        "dobot_msgs_v4/srv/PowerOn_Response" => true, "dobot_msgs_v4/srv/RelJointMovJ_Request" => true, "dobot_msgs_v4/srv/RelJointMovJ_Response" => true, "dobot_msgs_v4/srv/RelMovJTool_Request" => true,
        "dobot_msgs_v4/srv/RelMovJTool_Response" => true, "dobot_msgs_v4/srv/RelMovJUser_Request" => true, "dobot_msgs_v4/srv/RelMovJUser_Response" => true, "dobot_msgs_v4/srv/RelMovLTool_Request" => true,
        "dobot_msgs_v4/srv/RelMovLTool_Response" => true, "dobot_msgs_v4/srv/RelMovLUser_Request" => true, "dobot_msgs_v4/srv/RelMovLUser_Response" => true, "dobot_msgs_v4/srv/RequestControl_Request" => true,
        "dobot_msgs_v4/srv/RequestControl_Response" => true, "dobot_msgs_v4/srv/ResetRobot_Request" => true, "dobot_msgs_v4/srv/ResetRobot_Response" => true, "dobot_msgs_v4/srv/RobotMode_Request" => true,
        "dobot_msgs_v4/srv/RobotMode_Response" => true, "dobot_msgs_v4/srv/RunScript_Request" => true, "dobot_msgs_v4/srv/RunScript_Response" => true, "dobot_msgs_v4/srv/RunTo_Request" => true,
        "dobot_msgs_v4/srv/RunTo_Response" => true, "dobot_msgs_v4/srv/ServoJ_Request" => true, "dobot_msgs_v4/srv/ServoJ_Response" => true, "dobot_msgs_v4/srv/ServoP_Request" => true,
        "dobot_msgs_v4/srv/ServoP_Response" => true, "dobot_msgs_v4/srv/SetBackDistance_Request" => true, "dobot_msgs_v4/srv/SetBackDistance_Response" => true, "dobot_msgs_v4/srv/SetCoils_Request" => true,
        "dobot_msgs_v4/srv/SetCoils_Response" => true, "dobot_msgs_v4/srv/SetCollisionLevel_Request" => true, "dobot_msgs_v4/srv/SetCollisionLevel_Response" => true, "dobot_msgs_v4/srv/SetFCCollision_Request" => true,
        "dobot_msgs_v4/srv/SetFCCollision_Response" => true, "dobot_msgs_v4/srv/SetHoldRegs_Request" => true, "dobot_msgs_v4/srv/SetHoldRegs_Response" => true, "dobot_msgs_v4/srv/SetOutputBool_Request" => true,
        "dobot_msgs_v4/srv/SetOutputBool_Response" => true, "dobot_msgs_v4/srv/SetOutputFloat_Request" => true, "dobot_msgs_v4/srv/SetOutputFloat_Response" => true, "dobot_msgs_v4/srv/SetOutputInt_Request" => true,
        "dobot_msgs_v4/srv/SetOutputInt_Response" => true, "dobot_msgs_v4/srv/SetPayload_Request" => true, "dobot_msgs_v4/srv/SetPayload_Response" => true, "dobot_msgs_v4/srv/SetPostCollisionMode_Request" => true,
        "dobot_msgs_v4/srv/SetPostCollisionMode_Response" => true, "dobot_msgs_v4/srv/SetSafeSkin_Request" => true, "dobot_msgs_v4/srv/SetSafeSkin_Response" => true, "dobot_msgs_v4/srv/SetSafeWallEnable_Request" => true,
        "dobot_msgs_v4/srv/SetSafeWallEnable_Response" => true, "dobot_msgs_v4/srv/SetTool485_Request" => true, "dobot_msgs_v4/srv/SetTool485_Response" => true, "dobot_msgs_v4/srv/SetToolMode_Request" => true,
        "dobot_msgs_v4/srv/SetToolMode_Response" => true, "dobot_msgs_v4/srv/SetToolPower_Request" => true, "dobot_msgs_v4/srv/SetToolPower_Response" => true, "dobot_msgs_v4/srv/SetTool_Request" => true,
        "dobot_msgs_v4/srv/SetTool_Response" => true, "dobot_msgs_v4/srv/SetUser_Request" => true, "dobot_msgs_v4/srv/SetUser_Response" => true, "dobot_msgs_v4/srv/SetWorkZoneEnable_Request" => true,
        "dobot_msgs_v4/srv/SetWorkZoneEnable_Response" => true, "dobot_msgs_v4/srv/SixForceHome_Request" => true, "dobot_msgs_v4/srv/SixForceHome_Response" => true, "dobot_msgs_v4/srv/SpeedFactor_Request" => true,
        "dobot_msgs_v4/srv/SpeedFactor_Response" => true, "dobot_msgs_v4/srv/StartDrag_Request" => true, "dobot_msgs_v4/srv/StartDrag_Response" => true, "dobot_msgs_v4/srv/StartPath_Request" => true,
        "dobot_msgs_v4/srv/StartPath_Response" => true, "dobot_msgs_v4/srv/StartRTOffset_Request" => true, "dobot_msgs_v4/srv/StartRTOffset_Response" => true, "dobot_msgs_v4/srv/StopDrag_Request" => true,
        "dobot_msgs_v4/srv/StopDrag_Response" => true, "dobot_msgs_v4/srv/StopMoveJog_Request" => true, "dobot_msgs_v4/srv/StopMoveJog_Response" => true, "dobot_msgs_v4/srv/Stop_Request" => true,
        "dobot_msgs_v4/srv/Stop_Response" => true, "dobot_msgs_v4/srv/TcpDashboard_Request" => true, "dobot_msgs_v4/srv/TcpDashboard_Response" => true, "dobot_msgs_v4/srv/ToolAI_Request" => true,
        "dobot_msgs_v4/srv/ToolAI_Response" => true, "dobot_msgs_v4/srv/ToolDI_Request" => true, "dobot_msgs_v4/srv/ToolDI_Response" => true, "dobot_msgs_v4/srv/ToolDOInstant_Request" => true,
        "dobot_msgs_v4/srv/ToolDOInstant_Response" => true, "dobot_msgs_v4/srv/ToolDO_Request" => true, "dobot_msgs_v4/srv/ToolDO_Response" => true, "dobot_msgs_v4/srv/Tool_Request" => true,
        "dobot_msgs_v4/srv/Tool_Response" => true, "dobot_msgs_v4/srv/User_Request" => true, "dobot_msgs_v4/srv/User_Response" => true, "dobot_msgs_v4/srv/VelJ_Request" => true,
        "dobot_msgs_v4/srv/VelJ_Response" => true, "dobot_msgs_v4/srv/VelL_Request" => true, "dobot_msgs_v4/srv/VelL_Response" => true, "geometry_msgs/msg/Point" => true,
        "geometry_msgs/msg/Point32" => true, "geometry_msgs/msg/Polygon" => true, "geometry_msgs/msg/Pose" => true, "geometry_msgs/msg/Quaternion" => true,
        "geometry_msgs/msg/Transform" => true, "geometry_msgs/msg/Twist" => true, "geometry_msgs/msg/Vector3" => true, "geometry_msgs/msg/Wrench" => true,
        "moveit_msgs/msg/AttachedCollisionObject" => true, "moveit_msgs/msg/CollisionObject" => true, "moveit_msgs/msg/DisplayTrajectory" => true, "moveit_msgs/msg/RobotState" => true,
        "moveit_msgs/msg/RobotTrajectory" => true, "object_recognition_msgs/msg/ObjectType" => true, "sensor_msgs/msg/JointState" => true, "sensor_msgs/msg/MultiDOFJointState" => true,
        "shape_msgs/msg/Mesh" => true, "shape_msgs/msg/MeshTriangle" => true, "shape_msgs/msg/Plane" => true, "shape_msgs/msg/SolidPrimitive" => true,
        "std_msgs/msg/Header" => true, "trajectory_msgs/msg/JointTrajectory" => true, "trajectory_msgs/msg/JointTrajectoryPoint" => true, "trajectory_msgs/msg/MultiDOFJointTrajectory" => true,
        "trajectory_msgs/msg/MultiDOFJointTrajectoryPoint" => true, "unique_identifier_msgs/msg/UUID" => true
    ];
    private const ROUTE_SET = [
        "/amr/state" => true, "/emergency/state" => true, "/hands/state" => true, "/lower/state" => true,
        "/main/nodes/state" => true, "/posctl/state" => true, "/algs/GetFsmId" => true, "/algs/ReloadArmSkillsData" => true,
        "/algs/SendActionMapping" => true, "/algs/SetControlMode" => true, "/algs/SetFsmId" => true, "/algs/SetVel" => true,
        "/algs/executeAction" => true, "/gcontrol/AMRNavigateToTag" => true, "/amr/cmd" => true, "/clear/errors" => true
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
    public const SAMPLE_FRAME = [0, 1, 0, 0, 0, 1];
    private const RECORD_FIELDS = [
        ["name" => "is_enable", "num" => 0, "idx" => 0, "off" => 4, "w" => 1, "big" => false, "sample" => [0]],
        ["name" => "is_connected", "num" => 1, "idx" => 0, "off" => 5, "w" => 1, "big" => false, "sample" => [1]],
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
    public function version(): int { return $this->transport ? ($this->transport)("dobot.version") : self::DEFAULT_VERSION; }
    public function profile(): int { return !self::HAS_PROFILE ? 0 : ($this->transport ? ($this->transport)("dobot.profile") : self::DEFAULT_PROFILE_ID); }
    public function encodeWire(int $tid, array $payload, bool $big = false): array { return $this->transport ? ($this->transport)("dobot.wire.encode", $tid, $big, $this->memoryIndex, $payload) : [0, $payload]; }
    public function decodeWire(int $tid, array $wire, bool $rmw = false): array { return $this->transport ? ($this->transport)("dobot.wire.decode", $tid, $rmw, $this->memoryIndex, $wire) : [0, $wire]; }
    public function feedbackSubmit(array $req): array { return $this->transport ? ($this->transport)("dobot.feedback.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function feedbackTake(array $req): array { return $this->transport ? ($this->transport)("dobot.feedback.take", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function commandSubmit(array $req): array { return $this->transport ? ($this->transport)("dobot.command.submit", $this->capability, $this->memoryIndex, $req) : [0, $req]; }
    public function commandResult(array $req): array { return $this->transport ? ($this->transport)("dobot.command.result", $this->capability, $this->memoryIndex, $req) : [0, []]; }
    public function submitCommandSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->commandSubmit($env); }
    public function submitFeedbackSeq(int $seq, array $payload): array { $env = self::encodeCommandEnvelope($seq, $payload); return $env === null ? [22, []] : $this->feedbackSubmit($env); }
    public function encodeObservationWire(array $rec, int $tid = 0, bool $big = false): array { $raw = self::encodeObservation($rec); return $raw === null ? [22, []] : $this->encodeWire($tid, $raw, $big); }
    public const DOMAIN_DOF = 6;
    public const DOMAIN_CONTROL_HZ = 250;
    public const DOBOT_MODE_INIT = 1;
    public const DOBOT_MODE_BRAKE_OPEN = 2;
    public const DOBOT_MODE_POWEROFF = 3;
    public const DOBOT_MODE_DISABLED = 4;
    public const DOBOT_MODE_ENABLE = 5;
    public const DOBOT_MODE_RUNNING = 7;
    public const DOBOT_MODE_ERROR = 9;
    public const DOBOT_SERVOJ_READY = 1;
    public const MUJOCO_SUBMIT_BYTES = 288;
    public const MUJOCO_RESULT_BYTES = 40;
    public const MUJOCO_STATUS_OUT_OF_RANGE = 13;
    public const MUJOCO_NQ = 6;
    public const MUJOCO_NV = 6;
    public const MUJOCO_NU = 0;
    public const MUJOCO_DIRECT_STEPS = 128;
    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }
    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
    private const NATIVE_METHOD_SET = [
        "DobotDashboard::EnableRobot" => true,
        "DobotDashboard::DisableRobot" => true,
        "DobotDashboard::ClearError" => true,
        "DobotDashboard::ResetRobot" => true,
        "DobotDashboard::SpeedFactor" => true,
        "DobotDashboard::SetPayload" => true,
        "DobotDashboard::EmergencyStop" => true,
        "DobotDashboard::RobotMode" => true,
        "DobotMotion::MovJ" => true,
        "DobotMotion::MovL" => true,
        "DobotMotion::ServoJ" => true,
        "DobotMotion::ServoP" => true,
        "DobotMotion::Sync" => true,
        "DobotIO::ToolDO" => true,
        "DobotIO::DO" => true,
        "DobotFeed::GetFeedBackStatus" => true,
    ];
    private const NATIVE_GROUP_SET = [
        "dobot_msgs_v4" => true,
        "dobot_tcp4" => true,
        "dobot_tcp6" => true,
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

final class DobotDashboardModeCmd {
    public const MAGIC = 1464993793;
    public int $dashboardOpCode;
    public int $speedFactorPct;
    public int $payloadG;
    public int $userFrameIdx;
    public int $clearAlarmBit;
    public function __construct(int $dashboardOpCode = 5, int $speedFactorPct = 60, int $payloadG = 1500, int $userFrameIdx = 0, int $clearAlarmBit = 1) {
        $this->dashboardOpCode = $dashboardOpCode; $this->speedFactorPct = $speedFactorPct; $this->payloadG = $payloadG; $this->userFrameIdx = $userFrameIdx; $this->clearAlarmBit = $clearAlarmBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->dashboardOpCode >= 1 && $this->dashboardOpCode <= 11 && $this->speedFactorPct >= 1 && $this->speedFactorPct <= 100 && $this->payloadG >= 0 && $this->payloadG <= 20000 && $this->userFrameIdx >= 0 && $this->userFrameIdx <= 9 && $this->clearAlarmBit >= 0 && $this->clearAlarmBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->dashboardOpCode), Robot::writeI32Le($this->speedFactorPct), Robot::writeI32Le($this->payloadG), Robot::writeI32Le($this->userFrameIdx), Robot::writeI32Le($this->clearAlarmBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DobotMovJServoCmd {
    public const MAGIC = 1464993794;
    public int $motionCmdCode;
    public int $axisIndex;
    public int $targetMdeg;
    public int $velRatioPct;
    public int $accRatioPct;
    public function __construct(int $motionCmdCode = 1, int $axisIndex = 1, int $targetMdeg = 30000, int $velRatioPct = 50, int $accRatioPct = 45) {
        $this->motionCmdCode = $motionCmdCode; $this->axisIndex = $axisIndex; $this->targetMdeg = $targetMdeg; $this->velRatioPct = $velRatioPct; $this->accRatioPct = $accRatioPct;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->motionCmdCode >= 0 && $this->motionCmdCode <= 5 && $this->axisIndex >= 0 && $this->axisIndex <= 5 && $this->targetMdeg >= -360000 && $this->targetMdeg <= 360000 && $this->velRatioPct >= 1 && $this->velRatioPct <= 100 && $this->accRatioPct >= 1 && $this->accRatioPct <= 100;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->motionCmdCode), Robot::writeI32Le($this->axisIndex), Robot::writeI32Le($this->targetMdeg), Robot::writeI32Le($this->velRatioPct), Robot::writeI32Le($this->accRatioPct));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DobotToolIoCmd {
    public const MAGIC = 1464993795;
    public int $toolDoIdx;
    public int $toolDoState;
    public int $toolAoMv;
    public int $collisionLvl;
    public int $suctionEnableBit;
    public function __construct(int $toolDoIdx = 1, int $toolDoState = 1, int $toolAoMv = 5000, int $collisionLvl = 3, int $suctionEnableBit = 1) {
        $this->toolDoIdx = $toolDoIdx; $this->toolDoState = $toolDoState; $this->toolAoMv = $toolAoMv; $this->collisionLvl = $collisionLvl; $this->suctionEnableBit = $suctionEnableBit;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->toolDoIdx >= 0 && $this->toolDoIdx <= 15 && $this->toolDoState >= 0 && $this->toolDoState <= 1 && $this->toolAoMv >= 0 && $this->toolAoMv <= 10000 && $this->collisionLvl >= 0 && $this->collisionLvl <= 5 && $this->suctionEnableBit >= 0 && $this->suctionEnableBit <= 1;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->toolDoIdx), Robot::writeI32Le($this->toolDoState), Robot::writeI32Le($this->toolAoMv), Robot::writeI32Le($this->collisionLvl), Robot::writeI32Le($this->suctionEnableBit));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DobotRealtimeTelemetry {
    public const MAGIC = 1464993796;
    public int $robotModeCode;
    public int $errorStatusFlag;
    public int $speedScalingPct;
    public int $actualQMdeg;
    public int $toolDiMask;
    public function __construct(int $robotModeCode = 5, int $errorStatusFlag = 0, int $speedScalingPct = 60, int $actualQMdeg = 29980, int $toolDiMask = 3) {
        $this->robotModeCode = $robotModeCode; $this->errorStatusFlag = $errorStatusFlag; $this->speedScalingPct = $speedScalingPct; $this->actualQMdeg = $actualQMdeg; $this->toolDiMask = $toolDiMask;
    }
    public static function sample(): self { return new self(); }
    public function validate(): bool {
        return $this->robotModeCode >= 1 && $this->robotModeCode <= 11 && $this->errorStatusFlag >= 0 && $this->errorStatusFlag <= 1 && $this->speedScalingPct >= 0 && $this->speedScalingPct <= 100 && $this->actualQMdeg >= -360000 && $this->actualQMdeg <= 360000 && $this->toolDiMask >= 0 && $this->toolDiMask <= 255;
    }
    public function encode(): ?array {
        if (!$this->validate()) return null;
        return array_merge(Robot::writeI32Le(self::MAGIC), Robot::writeI32Le($this->robotModeCode), Robot::writeI32Le($this->errorStatusFlag), Robot::writeI32Le($this->speedScalingPct), Robot::writeI32Le($this->actualQMdeg), Robot::writeI32Le($this->toolDiMask));
    }
    public static function decode(array $b): ?self {
        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;
        $r = new self(Robot::readI32Le($b, 4), Robot::readI32Le($b, 8), Robot::readI32Le($b, 12), Robot::readI32Le($b, 16), Robot::readI32Le($b, 20));
        return $r->validate() ? $r : null;
    }
}

final class DobotDashboardClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function enableAndClearError(DobotDashboardModeCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DobotMotionMoveClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function sendMovJOrServoJ(DobotMovJServoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DobotToolIoGripperClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function setToolDigitalOutput(DobotToolIoCmd $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitCommandSeq($seq, $wire);
    }
}

final class DobotRealtimeTelemetryClient {
    public Robot $client;
    public int $nextSeq = 1;
    public function __construct(Robot $client) { $this->client = $client; }
    public function readRobotStatusPacket(DobotRealtimeTelemetry $cmd): array {
        $wire = $cmd->encode();
        if ($wire === null) return [22, []];
        $seq = $this->nextSeq++;
        return $this->client->submitFeedbackSeq($seq, $wire);
    }
}
