package UwRosV2::PlatformRobot;
use strict; use warnings;
eval { require "uwrosv2/platform/dobot/Observation.pm"; 1; } unless defined(&UwRosV2::PlatformObs::project_bytes);
our $EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.dobot.v1";
our $DEFAULT_VERSION = 263685;
our $DEFAULT_PROFILE_ID = 1184024337;
our $HAS_PROFILE = 1;
our $HAS_RT = 0;
our $PROFILE_COUNT = 14;
our $WIRE_TYPE_COUNT = 294;
our $OFFICIAL_RECORD_COUNT = 294;
our $OFFICIAL_CONSTANT_COUNT = 40;
our $ROUTE_COUNT = 1206;
our $ROUTE_SAMPLE_COUNT = 16;
our $FEEDBACK_ROUTE_COUNT = 72;
our $COMMAND_ROUTE_COUNT = 1134;
our $RT_OP_COUNT = 0;
our $NATIVE_METHOD_COUNT = 16;
our @OPERATIONS = (
    "dobot.version", "dobot.profile", "dobot.wire.decode", "dobot.wire.encode",
    "dobot.feedback.submit", "dobot.feedback.take", "dobot.command.submit", "dobot.command.result"
);
our %PROFILES = (
    "PROFILE_ATOM_SDK_0_0_0" => 1904563625, "PROFILE_ATOM_0_0_0" => 2995682040, "PROFILE_M1PRO_1_0_0" => 2937013493, "PROFILE_MAGICIAN_0_0_0" => 3043431004,
    "PROFILE_MG400_1_0_0" => 1144540664, "PROFILE_ROS1_V3_1_0_0" => 1268151081, "PROFILE_ROS1_V4_1_0_0" => 2738483588, "PROFILE_ROS2_V3_0_0_0" => 570730689,
    "PROFILE_ROS2_V4_SDK_4_6_5" => 200654840, "PROFILE_ROS2_V4_4_6_5" => 1184024337, "PROFILE_TCP4_1_0_0" => 29948543, "PROFILE_TCP6_V3_1_0_0" => 928681657,
    "PROFILE_TCP6_V4_4_6_5" => 203463102, "PROFILE_VISION_0_0_0" => 1097253777
);
our %WIRE_TYPES = (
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
);
our %OFFICIAL_CONSTANTS = (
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
);
our @OFFICIAL_RECORDS = (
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
);
our @ROUTES = (
    "/amr/state", "/emergency/state", "/hands/state", "/lower/state",
    "/main/nodes/state", "/posctl/state", "/algs/GetFsmId", "/algs/ReloadArmSkillsData",
    "/algs/SendActionMapping", "/algs/SetControlMode", "/algs/SetFsmId", "/algs/SetVel",
    "/algs/executeAction", "/gcontrol/AMRNavigateToTag", "/amr/cmd", "/clear/errors"
);
our %RT_OPERATIONS = (
);
my %_REC_SET = map { $_ => 1 } @OFFICIAL_RECORDS;
my %_RTE_SET = map { $_ => 1 } @ROUTES;
my %_ROUTE_ROLES = (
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
);
sub _wros_plat_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_plat_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_plat_u64_to_limbs {
    my $s = "$_[0]"; my @l = (0, 0, 0, 0); my $pos = 0; my $len = length($s);
    while ($pos < $len) {
        my $chunk = ($pos == 0 && ($len % 9) != 0) ? ($len % 9) : 9;
        my $mul = 10 ** $chunk; my $carry = substr($s, $pos, $chunk) + 0; $pos += $chunk;
        for my $i (0..3) { my $acc = $l[$i] * $mul + $carry; my $q = int($acc / 65536); $l[$i] = $acc - $q * 65536; $carry = $q; }
    }
    return @l;
}
sub _wros_plat_limbs_to_u64 {
    my @l = @_;
    return (($l[2] * 65536 + $l[1]) * 65536 + $l[0]) if $l[3] == 0 && $l[2] < 32;
    my @parts;
    while ($l[0] || $l[1] || $l[2] || $l[3]) {
        my $rem = 0;
        for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $q = int($acc / 1000000000); $l[$i] = $q; $rem = $acc - $q * 1000000000; }
        push @parts, $rem;
    }
    return '0' unless @parts;
    my $out = pop(@parts) . '';
    while (@parts) { $out .= sprintf('%09d', pop(@parts)); }
    return $out;
}
sub _wros_plat_is_bytes { my ($b, $min) = @_; return 0 unless defined($b) && ref($b) eq 'ARRAY' && scalar(@$b) >= $min; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub has_official_record { my ($name) = @_; return defined($name) && !ref($name) && exists($_REC_SET{$name}) ? 1 : 0; }
sub has_route { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_RTE_SET{$ep}) ? 1 : 0; }
sub route_role { my ($ep) = @_; return defined($ep) && !ref($ep) && exists($_ROUTE_ROLES{$ep}) ? $_ROUTE_ROLES{$ep} : undef; }
sub agp_page_count {
    my ($tot, $cap) = @_;
    return 0 unless _wros_plat_is_u64($tot) && "$tot" ne '0' && _wros_plat_is_int($cap) && $cap > 0 && $cap <= 4294967295;
    my @l = _wros_plat_u64_to_limbs($tot);
    my $borrow = 1; for my $i (0..3) { my $v = $l[$i] - $borrow; if ($v < 0) { $l[$i] = $v + 65536; $borrow = 1; } else { $l[$i] = $v; $borrow = 0; last; } }
    my $rem = 0; my @q = (0, 0, 0, 0);
    for my $i (3, 2, 1, 0) { my $acc = $rem * 65536 + $l[$i]; my $d = int($acc / $cap); $q[$i] = $d; $rem = $acc - $d * $cap; }
    my $carry = 1; for my $i (0..3) { my $v = $q[$i] + $carry; if ($v >= 65536) { $q[$i] = $v - 65536; $carry = 1; } else { $q[$i] = $v; $carry = 0; last; } }
    return _wros_plat_limbs_to_u64(@q);
}
sub rt_op_name { my ($tid) = @_; return _wros_plat_is_int($tid) && exists($RT_OPERATIONS{$tid}) ? $RT_OPERATIONS{$tid} : undef; }
sub agp_encode_page {
    my ($flags, $total_len, $page_offset, $payload) = @_;
    return undef unless _wros_plat_is_int($flags) && $flags >= 0 && $flags <= 4294967295;
    return undef unless _wros_plat_is_u64($total_len) && _wros_plat_is_int($page_offset) && $page_offset >= 0 && $page_offset <= 4294967295;
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my $plen = defined($payload) ? scalar(@$payload) : 0;
    return undef if $plen > 4294967295;
    my @tl = _wros_plat_u64_to_limbs($total_len);
    return undef if $tl[3] == 0 && $tl[2] < 2 && ($page_offset + $plen) > ($tl[2] * 4294967296 + $tl[1] * 65536 + $tl[0]);
    my @out = (0x41, 0x47, 0x50, 0x01);
    my $f = $flags;
    for my $i (0..3) { push @out, ($f & 0xff); $f = int($f / 256); }
    for my $i (0..3) { push @out, ($tl[$i] & 0xff), (($tl[$i] >> 8) & 0xff); }
    my $o = $page_offset;
    for my $i (0..3) { push @out, ($o & 0xff); $o = int($o / 256); }
    my $pl = $plen;
    for my $i (0..3) { push @out, ($pl & 0xff); $pl = int($pl / 256); }
    push @out, @$payload if $plen > 0;
    return \@out;
}
sub agp_decode_page {
    my ($frame) = @_;
    return undef unless _wros_plat_is_bytes($frame, 24);
    return undef unless $frame->[0] == 0x41 && $frame->[1] == 0x47 && $frame->[2] == 0x50 && $frame->[3] == 0x01;
    my $fl = $frame->[4] + $frame->[5]*256 + $frame->[6]*65536 + $frame->[7]*16777216;
    my @tll = ($frame->[8] + $frame->[9]*256, $frame->[10] + $frame->[11]*256, $frame->[12] + $frame->[13]*256, $frame->[14] + $frame->[15]*256);
    my $off = $frame->[16] + $frame->[17]*256 + $frame->[18]*65536 + $frame->[19]*16777216;
    my $pl = $frame->[20] + $frame->[21]*256 + $frame->[22]*65536 + $frame->[23]*16777216;
    return undef unless (24 + $pl) == scalar(@$frame);
    return undef if $tll[3] == 0 && $tll[2] < 2 && ($off + $pl) > ($tll[2] * 4294967296 + $tll[1] * 65536 + $tll[0]);
    my $tl = _wros_plat_limbs_to_u64(@tll);
    my @pay = scalar(@$frame) > 24 ? @{$frame}[24 .. $#$frame] : ();
    return { flags => $fl, total_len => $tl, page_offset => $off, page_len => $pl, payload => \@pay };
}
our @SAMPLE_FRAME = (0, 1, 0, 0, 0, 1);
my @RECORD_FIELDS = (
    { name => "is_enable", num => 0, idx => 0, off => 4, w => 1, big => 0, sample => [0] },
    { name => "is_connected", num => 1, idx => 0, off => 5, w => 1, big => 0, sample => [1] },
);

sub sample_observation {
    my %rec = map { $_->{name} => [ @{$_->{sample}} ] } @RECORD_FIELDS;
    return \%rec;
}

sub decode_observation {
    my ($data) = @_;
    return undef unless defined($data) && ref($data) eq 'ARRAY';
    my $n = scalar(@$data);
    my %rec = (_wire => [@$data]);
    for my $f (@RECORD_FIELDS) {
        my $loc = [];
        my $b = UwRosV2::PlatformObs::project_bytes($data, $n, 1, $f->{num}, $f->{idx}, $loc);
        return undef unless defined($b);
        $rec{$f->{name}} = $b;
        $rec{_positions}{$f->{name}} = $loc;
    }
    return \%rec;
}

sub encode_observation {
    my ($rec) = @_;
    return undef unless defined($rec) && ref($rec) eq 'HASH';
    my @out = $rec->{_wire} ? @{$rec->{_wire}} : @SAMPLE_FRAME;
    for my $f (@RECORD_FIELDS) {
        my $v = $rec->{$f->{name}};
        return undef unless defined($v) && ref($v) eq 'ARRAY' && scalar(@$v) == $f->{w};
        my ($off, $big) = $rec->{_positions} ? @{$rec->{_positions}{$f->{name}}} : ($f->{off}, $f->{big});
        for my $k (0 .. $f->{w} - 1) {
            my $si = $big ? ($f->{w} - 1 - $k) : $k;
            $out[$off + $k] = $v->[$si] & 0xff;
        }
    }
    return \@out;
}

sub encode_command_envelope {
    my ($seq, $payload) = @_;
    return undef unless _wros_plat_is_u64($seq);
    return undef if defined($payload) && !_wros_plat_is_bytes($payload, 0);
    my @sl = _wros_plat_u64_to_limbs($seq);
    my @out;
    for my $i (0..3) { push @out, ($sl[$i] & 0xff), (($sl[$i] >> 8) & 0xff); }
    push @out, @$payload if defined($payload);
    return \@out;
}

sub decode_feedback_envelope {
    my ($frame) = @_;
    return (undef, undef) unless _wros_plat_is_bytes($frame, 8);
    my @sl = ($frame->[0] + $frame->[1]*256, $frame->[2] + $frame->[3]*256, $frame->[4] + $frame->[5]*256, $frame->[6] + $frame->[7]*256);
    my $seq = _wros_plat_limbs_to_u64(@sl);
    my @payload = scalar(@$frame) > 8 ? @{$frame}[8 .. $#$frame] : ();
    return ($seq, \@payload);
}

sub new_client {
    my ($class, $memory_index, $capability, $transport) = @_;
    return bless { memory_index => ($memory_index || 0), capability => ($capability || 0), transport => $transport }, $class;
}
sub version { my ($s) = @_; return $s->{transport} ? $s->{transport}->('dobot.version') : $DEFAULT_VERSION; }
sub profile { my ($s) = @_; return !$HAS_PROFILE ? 0 : ($s->{transport} ? $s->{transport}->('dobot.profile') : $DEFAULT_PROFILE_ID); }
sub encode_wire { my ($s, $tid, $payload, $big) = @_; return $s->{transport} ? $s->{transport}->('dobot.wire.encode', $tid, $big ? 1 : 0, $s->{memory_index}, $payload) : [0, [@$payload]]; }
sub decode_wire { my ($s, $tid, $wire, $rmw) = @_; return $s->{transport} ? $s->{transport}->('dobot.wire.decode', $tid, $rmw ? 1 : 0, $s->{memory_index}, $wire) : [0, [@$wire]]; }
sub feedback_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('dobot.feedback.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub feedback_take { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('dobot.feedback.take', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub command_submit { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('dobot.command.submit', $s->{capability}, $s->{memory_index}, $req) : [0, [@$req]]; }
sub command_result { my ($s, $req) = @_; return $s->{transport} ? $s->{transport}->('dobot.command.result', $s->{capability}, $s->{memory_index}, $req) : [0, []]; }
sub submit_command_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->command_submit($env) : [22, []]; }
sub submit_feedback_seq { my ($s, $seq, $payload) = @_; my $env = encode_command_envelope($seq, $payload); return defined($env) ? $s->feedback_submit($env) : [22, []]; }
sub encode_observation_wire { my ($s, $rec, $tid, $big) = @_; my $raw = encode_observation($rec); return defined($raw) ? $s->encode_wire($tid || 0, $raw, $big ? 1 : 0) : [22, []]; }
our $DOMAIN_DOF = 6;
our $DOMAIN_CONTROL_HZ = 250;
our $DOBOT_MODE_INIT = 1;
our $DOBOT_MODE_BRAKE_OPEN = 2;
our $DOBOT_MODE_POWEROFF = 3;
our $DOBOT_MODE_DISABLED = 4;
our $DOBOT_MODE_ENABLE = 5;
our $DOBOT_MODE_RUNNING = 7;
our $DOBOT_MODE_ERROR = 9;
our $DOBOT_SERVOJ_READY = 1;
sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }
sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }
sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ && $v >= $lo && $v <= $hi; }
sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\A(?:0|[1-9][0-9]*)\z/ && $x <= 255; } return 1; }
sub dobot_dashboard_mode_cmd_sample { return { dashboard_op_code => 5, speed_factor_pct => 60, payload_g => 1500, user_frame_idx => 0, clear_alarm_bit => 1 }; }
sub dobot_dashboard_mode_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{dashboard_op_code}, 1, 11); return 0 unless _wros_is_int_in($r->{speed_factor_pct}, 1, 100); return 0 unless _wros_is_int_in($r->{payload_g}, 0, 20000); return 0 unless _wros_is_int_in($r->{user_frame_idx}, 0, 9); return 0 unless _wros_is_int_in($r->{clear_alarm_bit}, 0, 1); return 1; }
sub dobot_dashboard_mode_cmd_encode { my ($r) = @_; return undef unless dobot_dashboard_mode_cmd_validate($r); return [_wros_i32_le_bytes(1464993793), _wros_i32_le_bytes($r->{dashboard_op_code}), _wros_i32_le_bytes($r->{speed_factor_pct}), _wros_i32_le_bytes($r->{payload_g}), _wros_i32_le_bytes($r->{user_frame_idx}), _wros_i32_le_bytes($r->{clear_alarm_bit})]; }
sub dobot_dashboard_mode_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464993793; my $r = { dashboard_op_code => _wros_read_i32_le($b, 4), speed_factor_pct => _wros_read_i32_le($b, 8), payload_g => _wros_read_i32_le($b, 12), user_frame_idx => _wros_read_i32_le($b, 16), clear_alarm_bit => _wros_read_i32_le($b, 20) }; return dobot_dashboard_mode_cmd_validate($r) ? $r : undef; }
sub DobotDashboardModeCmd { return dobot_dashboard_mode_cmd_sample(); }
sub dobot_mov_j_servo_cmd_sample { return { motion_cmd_code => 1, axis_index => 1, target_mdeg => 30000, vel_ratio_pct => 50, acc_ratio_pct => 45 }; }
sub dobot_mov_j_servo_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{motion_cmd_code}, 0, 5); return 0 unless _wros_is_int_in($r->{axis_index}, 0, 5); return 0 unless _wros_is_int_in($r->{target_mdeg}, -360000, 360000); return 0 unless _wros_is_int_in($r->{vel_ratio_pct}, 1, 100); return 0 unless _wros_is_int_in($r->{acc_ratio_pct}, 1, 100); return 1; }
sub dobot_mov_j_servo_cmd_encode { my ($r) = @_; return undef unless dobot_mov_j_servo_cmd_validate($r); return [_wros_i32_le_bytes(1464993794), _wros_i32_le_bytes($r->{motion_cmd_code}), _wros_i32_le_bytes($r->{axis_index}), _wros_i32_le_bytes($r->{target_mdeg}), _wros_i32_le_bytes($r->{vel_ratio_pct}), _wros_i32_le_bytes($r->{acc_ratio_pct})]; }
sub dobot_mov_j_servo_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464993794; my $r = { motion_cmd_code => _wros_read_i32_le($b, 4), axis_index => _wros_read_i32_le($b, 8), target_mdeg => _wros_read_i32_le($b, 12), vel_ratio_pct => _wros_read_i32_le($b, 16), acc_ratio_pct => _wros_read_i32_le($b, 20) }; return dobot_mov_j_servo_cmd_validate($r) ? $r : undef; }
sub DobotMovJServoCmd { return dobot_mov_j_servo_cmd_sample(); }
sub dobot_tool_io_cmd_sample { return { tool_do_idx => 1, tool_do_state => 1, tool_ao_mv => 5000, collision_lvl => 3, suction_enable_bit => 1 }; }
sub dobot_tool_io_cmd_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{tool_do_idx}, 0, 15); return 0 unless _wros_is_int_in($r->{tool_do_state}, 0, 1); return 0 unless _wros_is_int_in($r->{tool_ao_mv}, 0, 10000); return 0 unless _wros_is_int_in($r->{collision_lvl}, 0, 5); return 0 unless _wros_is_int_in($r->{suction_enable_bit}, 0, 1); return 1; }
sub dobot_tool_io_cmd_encode { my ($r) = @_; return undef unless dobot_tool_io_cmd_validate($r); return [_wros_i32_le_bytes(1464993795), _wros_i32_le_bytes($r->{tool_do_idx}), _wros_i32_le_bytes($r->{tool_do_state}), _wros_i32_le_bytes($r->{tool_ao_mv}), _wros_i32_le_bytes($r->{collision_lvl}), _wros_i32_le_bytes($r->{suction_enable_bit})]; }
sub dobot_tool_io_cmd_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464993795; my $r = { tool_do_idx => _wros_read_i32_le($b, 4), tool_do_state => _wros_read_i32_le($b, 8), tool_ao_mv => _wros_read_i32_le($b, 12), collision_lvl => _wros_read_i32_le($b, 16), suction_enable_bit => _wros_read_i32_le($b, 20) }; return dobot_tool_io_cmd_validate($r) ? $r : undef; }
sub DobotToolIoCmd { return dobot_tool_io_cmd_sample(); }
sub dobot_realtime_telemetry_sample { return { robot_mode_code => 5, error_status_flag => 0, speed_scaling_pct => 60, actual_q_mdeg => 29980, tool_di_mask => 3 }; }
sub dobot_realtime_telemetry_validate { my ($r) = @_; return 0 unless ref($r) eq 'HASH'; return 0 unless _wros_is_int_in($r->{robot_mode_code}, 1, 11); return 0 unless _wros_is_int_in($r->{error_status_flag}, 0, 1); return 0 unless _wros_is_int_in($r->{speed_scaling_pct}, 0, 100); return 0 unless _wros_is_int_in($r->{actual_q_mdeg}, -360000, 360000); return 0 unless _wros_is_int_in($r->{tool_di_mask}, 0, 255); return 1; }
sub dobot_realtime_telemetry_encode { my ($r) = @_; return undef unless dobot_realtime_telemetry_validate($r); return [_wros_i32_le_bytes(1464993796), _wros_i32_le_bytes($r->{robot_mode_code}), _wros_i32_le_bytes($r->{error_status_flag}), _wros_i32_le_bytes($r->{speed_scaling_pct}), _wros_i32_le_bytes($r->{actual_q_mdeg}), _wros_i32_le_bytes($r->{tool_di_mask})]; }
sub dobot_realtime_telemetry_decode { my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == 1464993796; my $r = { robot_mode_code => _wros_read_i32_le($b, 4), error_status_flag => _wros_read_i32_le($b, 8), speed_scaling_pct => _wros_read_i32_le($b, 12), actual_q_mdeg => _wros_read_i32_le($b, 16), tool_di_mask => _wros_read_i32_le($b, 20) }; return dobot_realtime_telemetry_validate($r) ? $r : undef; }
sub DobotRealtimeTelemetry { return dobot_realtime_telemetry_sample(); }
sub new_dobot_dashboard_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DobotDashboardClient'; }
package UwRosV2::PlatformRobot::DobotDashboardClient;
sub enable_and_clear_error { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::dobot_dashboard_mode_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_dobot_motion_move_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DobotMotionMoveClient'; }
package UwRosV2::PlatformRobot::DobotMotionMoveClient;
sub send_mov_j_or_servo_j { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::dobot_mov_j_servo_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_dobot_tool_io_gripper_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DobotToolIoGripperClient'; }
package UwRosV2::PlatformRobot::DobotToolIoGripperClient;
sub set_tool_digital_output { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::dobot_tool_io_cmd_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_command_seq($seq, $w); }
package UwRosV2::PlatformRobot;
sub new_dobot_realtime_telemetry_client { my ($cls, $client) = @_; return bless { client => $client, next_seq => 1 }, 'UwRosV2::PlatformRobot::DobotRealtimeTelemetryClient'; }
package UwRosV2::PlatformRobot::DobotRealtimeTelemetryClient;
sub read_robot_status_packet { my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::dobot_realtime_telemetry_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{next_seq}++; return $self->{client}->submit_feedback_seq($seq, $w); }
package UwRosV2::PlatformRobot;
our $MUJOCO_SUBMIT_BYTES = 288;
our $MUJOCO_RESULT_BYTES = 40;
our $MUJOCO_STATUS_OUT_OF_RANGE = 13;
our $MUJOCO_NQ = 6;
our $MUJOCO_NV = 6;
our $MUJOCO_NU = 0;
our $MUJOCO_DIRECT_STEPS = 128;
my @_NATIVE_METHOD_CHUNKS = (
    ',DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,',
);
my @_NATIVE_GROUP_CHUNKS = (
    ',dobot_msgs_v4,dobot_tcp4,dobot_tcp6,',
);
my %_NATIVE_METHOD_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_METHOD_CHUNKS;
my %_NATIVE_GROUP_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_GROUP_CHUNKS;
sub has_native_method { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_METHOD_SET{$name}) ? 1 : 0; }
sub has_native_group { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_GROUP_SET{$name}) ? 1 : 0; }
my @_MUJOCO_SUBMIT_TEMPLATE_288 = (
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
);
sub _wros_write_u64_le { my ($out, $off, $v) = @_; my @l = _wros_plat_u64_to_limbs($v); for my $i (0..3) { $out->[$off + $i * 2] = $l[$i] & 0xff; $out->[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; } }
sub _wros_read_u64_le { my ($b, $off) = @_; my @l = map { ($b->[$off + $_ * 2] // 0) + ($b->[$off + $_ * 2 + 1] // 0) * 256 } (0..3); return _wros_plat_limbs_to_u64(@l); }
sub _wros_mrad_f64_le_bytes {
    my ($angle_mrad) = @_;
    return (0, 0, 0, 0, 0, 0, 0, 0) if $angle_mrad == 0;
    my $sign = ($angle_mrad < 0) ? 1 : 0;
    my $n = ($angle_mrad < 0) ? -$angle_mrad : $angle_mrad;
    my ($d, $e) = (1000, 0);
    while ($n >= $d * 2) { $d *= 2; $e++; }
    while ($n < $d) { $n *= 2; $e--; }
    $n -= $d;
    my ($hi20, $mid16, $lo16) = (0, 0, 0);
    for (1..20) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }
    for (1..16) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }
    for (1..16) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }
    if ($n * 2 > $d || ($n * 2 == $d && ($lo16 % 2) == 1)) {
        $lo16++;
        if ($lo16 == 65536) { $lo16 = 0; $mid16++; if ($mid16 == 65536) { $mid16 = 0; $hi20++; if ($hi20 == 1048576) { $hi20 = 0; $e++; } } }
    }
    my $hi20_hi4 = int($hi20 / 65536);
    my $b45 = $hi20 - $hi20_hi4 * 65536;
    my $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20_hi4;
    return ($lo16 % 256, int($lo16 / 256) % 256, $mid16 % 256, int($mid16 / 256) % 256, $b45 % 256, int($b45 / 256) % 256, $b67 % 256, int($b67 / 256) % 256);
}
sub _wros_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\A-?(?:0|[1-9][0-9]*)\z/ ? 1 : 0; }
sub _wros_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\A(?:0|[1-9][0-9]*)\z/; my $s = "$v"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }
sub _wros_is_bytes_min { my ($b, $n) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) >= $n; for my $i (0..($n - 1)) { return 0 unless _wros_is_int_in($b->[$i], 0, 255); } return 1; }
sub mujoco_admit_target_mrad { my ($a) = @_; return _wros_is_int_in($a, -1000, 1000); }
sub mujoco_compute_pd_milli { my ($t, $qp, $qv) = @_; return undef unless _wros_is_int($t) && _wros_is_int($qp) && _wros_is_int($qv); my $num = 2000 * ($t - $qp) - 100 * $qv; my $mag = int((($num < 0) ? -$num : $num) / 1000); my $q = ($num < 0) ? -$mag : $mag; return ($q > 1000) ? 1000 : (($q < -1000) ? -1000 : $q); }
sub mujoco_encode_driver_submit {
    my ($seq, $deadline_ns, $angle_mrad) = @_;
    return undef unless _wros_is_u64($seq) && _wros_is_u64($deadline_ns) && mujoco_admit_target_mrad($angle_mrad);
    my @out = @_MUJOCO_SUBMIT_TEMPLATE_288;
    _wros_write_u64_le(\@out, 0, $seq);
    _wros_write_u64_le(\@out, 8, $deadline_ns);
    _wros_write_u64_le(\@out, 32, $seq);
    my @fb = _wros_mrad_f64_le_bytes($angle_mrad);
    for my $i (0..7) { $out[256 + $i] = $fb[$i]; }
    _wros_write_u64_le(\@out, 280, $deadline_ns);
    return \@out;
}
sub mujoco_decode_driver_result { my ($b) = @_; return undef unless _wros_is_bytes_min($b, 24); return { remote_status => _wros_read_u64_le($b, 0), body_len => _wros_read_u64_le($b, 8), echoed_seq => _wros_read_u64_le($b, 16) }; }
1;
