-- Complete Lua 5.4 robot interface, ObservationRecord, DriverEnvelope, and RobotClient for dobot.
local obs = require("uwrosv2/platform/dobot/observation")
local M = {}
M.EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.dobot.v1"
M.DEFAULT_VERSION = 263685
M.DEFAULT_PROFILE_ID = 1184024337
M.HAS_PROFILE = true
M.HAS_RT = false
M.BIG_ENDIAN_CDR_FLAG = 1 << 32
M.RMW_BUFFER_FLAG = 1 << 33
M.PROFILE_COUNT = 14
M.WIRE_TYPE_COUNT = 294
M.OFFICIAL_RECORD_COUNT = 294
M.OFFICIAL_CONSTANT_COUNT = 40
M.ROUTE_COUNT = 1206
M.ROUTE_SAMPLE_COUNT = 16
M.FEEDBACK_ROUTE_COUNT = 72
M.COMMAND_ROUTE_COUNT = 1134
M.RT_OP_COUNT = 0
M.NATIVE_METHOD_COUNT = 16
M.OPERATIONS = {
    "dobot.version", "dobot.profile", "dobot.wire.decode", "dobot.wire.encode",
    "dobot.feedback.submit", "dobot.feedback.take", "dobot.command.submit", "dobot.command.result"
}
M.PROFILES = {
    PROFILE_ATOM_SDK_0_0_0 = 1904563625,
    PROFILE_ATOM_0_0_0 = 2995682040,
    PROFILE_M1PRO_1_0_0 = 2937013493,
    PROFILE_MAGICIAN_0_0_0 = 3043431004,
    PROFILE_MG400_1_0_0 = 1144540664,
    PROFILE_ROS1_V3_1_0_0 = 1268151081,
    PROFILE_ROS1_V4_1_0_0 = 2738483588,
    PROFILE_ROS2_V3_0_0_0 = 570730689,
    PROFILE_ROS2_V4_SDK_4_6_5 = 200654840,
    PROFILE_ROS2_V4_4_6_5 = 1184024337,
    PROFILE_TCP4_1_0_0 = 29948543,
    PROFILE_TCP6_V3_1_0_0 = 928681657,
    PROFILE_TCP6_V4_4_6_5 = 203463102,
    PROFILE_VISION_0_0_0 = 1097253777,
}
M.WIRE_TYPES = {
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST = 9043073,
    WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = 28441470,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST = 32177694,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST = 48299780,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE = 55283760,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE = 61836880,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST = 63733464,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST = 69891711,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST = 78753926,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST = 80366653,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST = 81295057,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST = 144369512,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST = 172943906,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST = 192690684,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST = 195063432,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE = 217152823,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE = 272336390,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE = 291894339,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST = 306691645,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE = 307830680,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE = 335992133,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE = 355208381,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE = 378281934,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST = 387314565,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST = 388774708,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE = 407189145,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST = 431419619,
    WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = 457600839,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST = 477373489,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE = 522320911,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE = 531008595,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST = 539761604,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE = 553559182,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE = 565522125,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE = 570664824,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE = 576706944,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST = 595472316,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE = 596949737,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE = 610203524,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST = 617552712,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST = 621259579,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE = 622616391,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE = 631505717,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST = 633691301,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST = 654381005,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE = 660950545,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE = 669448377,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST = 673189959,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST = 717149479,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST = 724304046,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE = 748835491,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST = 749372105,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST = 788419742,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST = 791894204,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE = 824773546,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE = 863656534,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE = 881352601,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST = 887424747,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST = 897404920,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE = 898549084,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE = 970398271,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE = 1001678167,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE = 1044055650,
    WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST = 1053991615,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE = 1086332206,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE = 1094423857,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST = 1100001144,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE = 1112379804,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST = 1122697913,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE = 1157711681,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST = 1186745506,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE = 1190505230,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE = 1211896151,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST = 1215205333,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE = 1241001267,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE = 1245612131,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE = 1249941950,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE = 1262288411,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST = 1274269094,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST = 1325792849,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST = 1336031518,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE = 1344260786,
    WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = 1358257962,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST = 1378552686,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE = 1383486770,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST = 1440058985,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST = 1460091938,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST = 1465285635,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST = 1475307339,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE = 1478768800,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST = 1512921026,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST = 1520258264,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST = 1526631293,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE = 1547325666,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST = 1567373401,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE = 1574980082,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE = 1584015239,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST = 1602959164,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE = 1613852214,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE = 1656648377,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE = 1659579408,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE = 1661069995,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE = 1674196052,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST = 1689337323,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE = 1691241103,
    WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = 1706268826,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE = 1708474781,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE = 1724298780,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST = 1726949814,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST = 1730998721,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST = 1741538374,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE = 1765842779,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST = 1766476325,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE = 1767656144,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE = 1768452774,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST = 1816824210,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST = 1820942438,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST = 1884994413,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE = 1909381618,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE = 1938841576,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST = 1952075933,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE = 1990999323,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST = 2027839431,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE = 2048151568,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE = 2056258728,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE = 2097204487,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE = 2097344339,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE = 2115233882,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST = 2149806870,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE = 2160891150,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE = 2170570010,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST = 2172559764,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE = 2197258601,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST = 2212243130,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST = 2256213573,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE = 2260270691,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST = 2268780028,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST = 2285739546,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202,
    WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL = 2310183869,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE = 2317326045,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE = 2321442939,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE = 2330308279,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST = 2338105386,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST = 2338118335,
    WIRE_TYPE_SHAPE_MSGS_MSG_MESH = 2377203833,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE = 2433970742,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE = 2442984773,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST = 2449005200,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST = 2450281071,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE = 2494782935,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST = 2499307893,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST = 2499772590,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE = 2552830760,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST = 2564378642,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE = 2564527705,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE = 2580312184,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST = 2586170131,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST = 2586184218,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE = 2593188527,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST = 2639549209,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE = 2645227634,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST = 2658292627,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE = 2659155601,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE = 2665834548,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST = 2667727771,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST = 2673534702,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST = 2704127891,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE = 2719163274,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST = 2743120866,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST = 2747402748,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673,
    WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = 2766414990,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST = 2772469970,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE = 2780700222,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE = 2806212504,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST = 2808828535,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE = 2834269640,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST = 2858169947,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE = 2861265636,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE = 2902768656,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST = 2943645851,
    WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = 2960653970,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST = 2967690644,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE = 2980966252,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE = 3004001984,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE = 3012858305,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE = 3044920649,
    WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = 3059935537,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST = 3086772871,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST = 3086855492,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST = 3123191449,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE = 3138216395,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE = 3163264105,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE = 3180829560,
    WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = 3186201064,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST = 3201024812,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE = 3223095291,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE = 3242965471,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST = 3244087147,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE = 3245479529,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST = 3248632812,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST = 3249660112,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE = 3251624470,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE = 3265482511,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST = 3267164752,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE = 3278885493,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST = 3281140549,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST = 3299913902,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST = 3302257723,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST = 3316298345,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE = 3320695282,
    WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS = 3359732348,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST = 3387583818,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST = 3397373359,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST = 3452729374,
    WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = 3463828636,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE = 3474546060,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE = 3488061935,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE = 3501400826,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST = 3526533940,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST = 3583421549,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE = 3591787882,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST = 3603617658,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE = 3610316730,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST = 3626445536,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE = 3640960548,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST = 3648279700,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE = 3669767010,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST = 3677599985,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST = 3723914641,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST = 3761767401,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE = 3775785935,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST = 3775997998,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE = 3779780052,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE = 3790544423,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST = 3824995553,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE = 3871941986,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE = 3879407998,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE = 3880767487,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST = 3956718404,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST = 3957377878,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST = 3975267712,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE = 4001919069,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST = 4029205819,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE = 4062109113,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST = 4063344593,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE = 4069416757,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE = 4096859700,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST = 4100064879,
    WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = 4102875366,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST = 4138367817,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST = 4143945356,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE = 4160936769,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE = 4185395496,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST = 4193700834,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST = 4193882979,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST = 4204300267,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE = 4205074382,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST = 4212686692,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE = 4214013904,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST = 4231576732,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE = 4249379589,
}
M.OFFICIAL_CONSTANTS = {
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3,
    CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0,
    CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2,
    CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3,
    CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0,
}
M.OFFICIAL_RECORDS = {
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
}
M.ROUTES = {
    "/amr/state", "/emergency/state", "/hands/state", "/lower/state",
    "/main/nodes/state", "/posctl/state", "/algs/GetFsmId", "/algs/ReloadArmSkillsData",
    "/algs/SendActionMapping", "/algs/SetControlMode", "/algs/SetFsmId", "/algs/SetVel",
    "/algs/executeAction", "/gcontrol/AMRNavigateToTag", "/amr/cmd", "/clear/errors"
}
M.RT_OPERATIONS = {
}
local REC_SET = {}; for _, v in ipairs(M.OFFICIAL_RECORDS) do REC_SET[v] = true end
local RTE_SET = {}; for _, v in ipairs(M.ROUTES) do RTE_SET[v] = true end
local ROUTE_ROLES = {
    ["/amr/state"] = 'feedback',
    ["/emergency/state"] = 'feedback',
    ["/hands/state"] = 'feedback',
    ["/lower/state"] = 'feedback',
    ["/main/nodes/state"] = 'feedback',
    ["/posctl/state"] = 'feedback',
    ["/algs/GetFsmId"] = 'command',
    ["/algs/ReloadArmSkillsData"] = 'command',
    ["/algs/SendActionMapping"] = 'command',
    ["/algs/SetControlMode"] = 'command',
    ["/algs/SetFsmId"] = 'command',
    ["/algs/SetVel"] = 'command',
    ["/algs/executeAction"] = 'command',
    ["/gcontrol/AMRNavigateToTag"] = 'command',
    ["/amr/cmd"] = 'command',
    ["/clear/errors"] = 'command',
}
local function _is_fin_int(v) return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v end
local function _is_u64_val(v) return _is_fin_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991) end
local function _is_byte_tbl(t, n) if type(t) ~= 'table' or #t < n then return false end for i = 1, n do local x = t[i]; if not _is_fin_int(x) or x < 0 or x > 255 then return false end end return true end
function M.has_official_record(name) return type(name) == 'string' and REC_SET[name] == true end
function M.has_route(endpoint) return type(endpoint) == 'string' and RTE_SET[endpoint] == true end
function M.route_role(endpoint) if type(endpoint) ~= 'string' then return nil end return ROUTE_ROLES[endpoint] end
function M.rt_op_name(type_id) if not _is_fin_int(type_id) then return nil end return M.RT_OPERATIONS[type_id] end
function M.agp_page_count(total_len, page_cap)
    if not _is_u64_val(total_len) or total_len <= 0 or not _is_fin_int(page_cap) or page_cap <= 0 or page_cap > 4294967295 then return 0 end
    local tl, pc = math.tointeger and math.tointeger(total_len), math.tointeger and math.tointeger(page_cap)
    if tl and pc then return ((tl - 1) // pc) + 1 end
    return math.floor((total_len - 1) / page_cap) + 1
end
function M.agp_encode_page(flags, total_len, page_offset, payload)
    if not _is_fin_int(flags) or flags < 0 or flags > 4294967295 then return nil end
    if not _is_u64_val(total_len) or not _is_fin_int(page_offset) or page_offset < 0 or page_offset > 4294967295 then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local pay = payload or {}
    local plen = #pay
    if plen > 4294967295 or page_offset + plen > total_len then return nil end
    local out = {0x41, 0x47, 0x50, 0x01}
    local f = flags; for i = 1, 4 do local b = f % 256; out[4 + i] = b; f = math.floor((f - b) / 256) end
    local tl = total_len; for i = 1, 8 do local b = tl % 256; out[8 + i] = b; tl = math.floor((tl - b) / 256) end
    local o = page_offset; for i = 1, 4 do local b = o % 256; out[16 + i] = b; o = math.floor((o - b) / 256) end
    local pl = plen; for i = 1, 4 do local b = pl % 256; out[20 + i] = b; pl = math.floor((pl - b) / 256) end
    for i = 1, plen do out[24 + i] = pay[i] end
    return out
end
function M.agp_decode_page(frame)
    if not _is_byte_tbl(frame, 24) or not _is_byte_tbl(frame, #frame) or frame[1] ~= 0x41 or frame[2] ~= 0x47 or frame[3] ~= 0x50 or frame[4] ~= 0x01 then return nil end
    local function u32(base)
        local s, m = 0, 1
        for i = 0, 3 do s = s + frame[base + i] * m; m = m * 256 end
        return s
    end
    local fl, off, pl = u32(5), u32(17), u32(21)
    local tl, m = 0, 1
    for i = 0, 7 do tl = tl + frame[9 + i] * m; m = m * 256 end
    if (24 + pl) ~= #frame or (off + pl) > tl then return nil end
    local pay = {}
    for i = 25, #frame do pay[i - 24] = frame[i] end
    return { flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay }
end
M.SAMPLE_FRAME = { 0, 1, 0, 0, 0, 1 }

local function copy_array(arr)
    local t = {}
    for i = 1, #arr do t[i] = arr[i] end
    return t
end

local RECORD_FIELDS = {
    { name = "is_enable", num = 0, idx = 0, off = 5, w = 1, big = false, sample = { 0 } },
    { name = "is_connected", num = 1, idx = 0, off = 6, w = 1, big = false, sample = { 1 } },
}

function M.sample_observation()
    local rec = {}
    for _, f in ipairs(RECORD_FIELDS) do
        rec[f.name] = copy_array(f.sample)
    end
    return rec
end

function M.decode_observation(data)
    if type(data) ~= 'table' then return nil end
    local rec = { _wire = copy_array(data), _positions = {} }
    for _, f in ipairs(RECORD_FIELDS) do
        local loc = {}
        local b = obs.project_bytes(data, #data, 1, f.num, f.idx, loc)
        if not b then return nil end
        rec[f.name] = b
        rec._positions[f.name] = loc
    end
    return rec
end

function M.encode_observation(rec)
    if type(rec) ~= 'table' then return nil end
    local out = copy_array(rec._wire or M.SAMPLE_FRAME)
    for _, f in ipairs(RECORD_FIELDS) do
        local val = rec[f.name]
        local loc = rec._positions and rec._positions[f.name] or f
        if type(val) ~= 'table' or #val ~= f.w then return nil end
        for k = 1, f.w do
            local src_idx = loc.big and (f.w - k + 1) or k
            out[loc.off + k - 1] = val[src_idx] & 0xff
        end
    end
    return out
end

function M.encode_command_envelope(seq, payload)
    if not _is_u64_val(seq) then return nil end
    if payload ~= nil and not _is_byte_tbl(payload, #payload) then return nil end
    local out = {}
    local s = seq
    for i = 1, 8 do
        local b = s % 256
        out[i] = b
        s = math.floor((s - b) / 256)
    end
    if payload then
        for i = 1, #payload do out[8 + i] = payload[i] end
    end
    return out
end

function M.decode_feedback_envelope(frame)
    if not _is_byte_tbl(frame, 8) or not _is_byte_tbl(frame, #frame) then return nil, nil end
    local seq, p = 0, 1
    for i = 1, 8 do
        seq = seq + frame[i] * p
        p = p * 256
    end
    local payload = {}
    for i = 9, #frame do payload[i - 8] = frame[i] end
    return seq, payload
end

function M.new_client(memory_index, capability, transport)
    local self = {
        memory_index = memory_index or 0,
        capability = capability or 0,
        transport = transport,
    }
    function self:version()
        if self.transport then return self.transport("dobot.version") end
        return M.DEFAULT_VERSION
    end
    function self:profile()
        if not M.HAS_PROFILE then return 0 end
        if self.transport then return self.transport("dobot.profile") end
        return M.DEFAULT_PROFILE_ID
    end
    function self:encode_wire(type_id, payload, big_endian)
        if self.transport then
            local sel = type_id | (big_endian and M.BIG_ENDIAN_CDR_FLAG or 0)
            return self.transport("dobot.wire.encode", sel, self.memory_index, payload)
        end
        return 0, copy_array(payload)
    end
    function self:decode_wire(type_id, wire, rmw_buffer)
        if self.transport then
            local sel = type_id | (rmw_buffer and M.RMW_BUFFER_FLAG or 0)
            return self.transport("dobot.wire.decode", sel, self.memory_index, wire)
        end
        return 0, copy_array(wire)
    end
    function self:feedback_submit(req)
        if self.transport then return self.transport("dobot.feedback.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:feedback_take(req)
        if self.transport then return self.transport("dobot.feedback.take", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:command_submit(req)
        if self.transport then return self.transport("dobot.command.submit", self.capability, self.memory_index, req) end
        return 0, copy_array(req)
    end
    function self:command_result(req)
        if self.transport then return self.transport("dobot.command.result", self.capability, self.memory_index, req) end
        return 0, {}
    end
    function self:submit_command_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:command_submit(env)
    end
    function self:submit_feedback_seq(seq, payload)
        local env = M.encode_command_envelope(seq, payload)
        if not env then return 22, {} end
        return self:feedback_submit(env)
    end
    function self:encode_observation_wire(rec, type_id, big_endian)
        local raw = M.encode_observation(rec)
        if not raw then return 22, {} end
        return self:encode_wire(type_id or 0, raw, big_endian)
    end
    function self:decode_observation(data) return M.decode_observation(data) end
    function self:encode_observation(rec) return M.encode_observation(rec) end
    return self
end

M.DOMAIN_DOF = 6
M.DOMAIN_CONTROL_HZ = 250
M.DOMAIN_ENUMS = {
    DOBOT_MODE_INIT = 1,
    DOBOT_MODE_BRAKE_OPEN = 2,
    DOBOT_MODE_POWEROFF = 3,
    DOBOT_MODE_DISABLED = 4,
    DOBOT_MODE_ENABLE = 5,
    DOBOT_MODE_RUNNING = 7,
    DOBOT_MODE_ERROR = 9,
    DOBOT_SERVOJ_READY = 1,
}
local function read_i32_le(b, off)
    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)
    if u >= 2147483648 then return u - 4294967296 end
    return u
end
local function push_i32_le(out, v)
    local u = v < 0 and (v + 4294967296) or v
    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end
end
local function is_finite_int(v)
    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v
end
local function is_int_in(v, lo, hi)
    return is_finite_int(v) and v >= lo and v <= hi
end
local function is_u64_num(v)
    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)
end
local function is_bytes_min(b, n)
    if type(b) ~= 'table' or #b < n then return false end
    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end
    return true
end
local function is_bytes24(b)
    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)
end
function M.dobot_dashboard_mode_cmd_sample()
    return { dashboard_op_code = 5, speed_factor_pct = 60, payload_g = 1500, user_frame_idx = 0, clear_alarm_bit = 1 }
end
function M.dobot_dashboard_mode_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.dashboard_op_code, 1, 11) then return false end
    if not is_int_in(r.speed_factor_pct, 1, 100) then return false end
    if not is_int_in(r.payload_g, 0, 20000) then return false end
    if not is_int_in(r.user_frame_idx, 0, 9) then return false end
    if not is_int_in(r.clear_alarm_bit, 0, 1) then return false end
    return true
end
function M.dobot_dashboard_mode_cmd_encode(r)
    if not M.dobot_dashboard_mode_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464993793)
    push_i32_le(out, r.dashboard_op_code)
    push_i32_le(out, r.speed_factor_pct)
    push_i32_le(out, r.payload_g)
    push_i32_le(out, r.user_frame_idx)
    push_i32_le(out, r.clear_alarm_bit)
    return out
end
function M.dobot_dashboard_mode_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464993793 then return nil end
    local r = { dashboard_op_code = read_i32_le(b, 5), speed_factor_pct = read_i32_le(b, 9), payload_g = read_i32_le(b, 13), user_frame_idx = read_i32_le(b, 17), clear_alarm_bit = read_i32_le(b, 21) }
    if M.dobot_dashboard_mode_cmd_validate(r) then return r end
    return nil
end
M.DobotDashboardModeCmd = { sample = M.dobot_dashboard_mode_cmd_sample, validate = M.dobot_dashboard_mode_cmd_validate, encode = M.dobot_dashboard_mode_cmd_encode, decode = M.dobot_dashboard_mode_cmd_decode }
function M.dobot_mov_j_servo_cmd_sample()
    return { motion_cmd_code = 1, axis_index = 1, target_mdeg = 30000, vel_ratio_pct = 50, acc_ratio_pct = 45 }
end
function M.dobot_mov_j_servo_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.motion_cmd_code, 0, 5) then return false end
    if not is_int_in(r.axis_index, 0, 5) then return false end
    if not is_int_in(r.target_mdeg, -360000, 360000) then return false end
    if not is_int_in(r.vel_ratio_pct, 1, 100) then return false end
    if not is_int_in(r.acc_ratio_pct, 1, 100) then return false end
    return true
end
function M.dobot_mov_j_servo_cmd_encode(r)
    if not M.dobot_mov_j_servo_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464993794)
    push_i32_le(out, r.motion_cmd_code)
    push_i32_le(out, r.axis_index)
    push_i32_le(out, r.target_mdeg)
    push_i32_le(out, r.vel_ratio_pct)
    push_i32_le(out, r.acc_ratio_pct)
    return out
end
function M.dobot_mov_j_servo_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464993794 then return nil end
    local r = { motion_cmd_code = read_i32_le(b, 5), axis_index = read_i32_le(b, 9), target_mdeg = read_i32_le(b, 13), vel_ratio_pct = read_i32_le(b, 17), acc_ratio_pct = read_i32_le(b, 21) }
    if M.dobot_mov_j_servo_cmd_validate(r) then return r end
    return nil
end
M.DobotMovJServoCmd = { sample = M.dobot_mov_j_servo_cmd_sample, validate = M.dobot_mov_j_servo_cmd_validate, encode = M.dobot_mov_j_servo_cmd_encode, decode = M.dobot_mov_j_servo_cmd_decode }
function M.dobot_tool_io_cmd_sample()
    return { tool_do_idx = 1, tool_do_state = 1, tool_ao_mv = 5000, collision_lvl = 3, suction_enable_bit = 1 }
end
function M.dobot_tool_io_cmd_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.tool_do_idx, 0, 15) then return false end
    if not is_int_in(r.tool_do_state, 0, 1) then return false end
    if not is_int_in(r.tool_ao_mv, 0, 10000) then return false end
    if not is_int_in(r.collision_lvl, 0, 5) then return false end
    if not is_int_in(r.suction_enable_bit, 0, 1) then return false end
    return true
end
function M.dobot_tool_io_cmd_encode(r)
    if not M.dobot_tool_io_cmd_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464993795)
    push_i32_le(out, r.tool_do_idx)
    push_i32_le(out, r.tool_do_state)
    push_i32_le(out, r.tool_ao_mv)
    push_i32_le(out, r.collision_lvl)
    push_i32_le(out, r.suction_enable_bit)
    return out
end
function M.dobot_tool_io_cmd_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464993795 then return nil end
    local r = { tool_do_idx = read_i32_le(b, 5), tool_do_state = read_i32_le(b, 9), tool_ao_mv = read_i32_le(b, 13), collision_lvl = read_i32_le(b, 17), suction_enable_bit = read_i32_le(b, 21) }
    if M.dobot_tool_io_cmd_validate(r) then return r end
    return nil
end
M.DobotToolIoCmd = { sample = M.dobot_tool_io_cmd_sample, validate = M.dobot_tool_io_cmd_validate, encode = M.dobot_tool_io_cmd_encode, decode = M.dobot_tool_io_cmd_decode }
function M.dobot_realtime_telemetry_sample()
    return { robot_mode_code = 5, error_status_flag = 0, speed_scaling_pct = 60, actual_q_mdeg = 29980, tool_di_mask = 3 }
end
function M.dobot_realtime_telemetry_validate(r)
    if type(r) ~= 'table' then return false end
    if not is_int_in(r.robot_mode_code, 1, 11) then return false end
    if not is_int_in(r.error_status_flag, 0, 1) then return false end
    if not is_int_in(r.speed_scaling_pct, 0, 100) then return false end
    if not is_int_in(r.actual_q_mdeg, -360000, 360000) then return false end
    if not is_int_in(r.tool_di_mask, 0, 255) then return false end
    return true
end
function M.dobot_realtime_telemetry_encode(r)
    if not M.dobot_realtime_telemetry_validate(r) then return nil end
    local out = {}
    push_i32_le(out, 1464993796)
    push_i32_le(out, r.robot_mode_code)
    push_i32_le(out, r.error_status_flag)
    push_i32_le(out, r.speed_scaling_pct)
    push_i32_le(out, r.actual_q_mdeg)
    push_i32_le(out, r.tool_di_mask)
    return out
end
function M.dobot_realtime_telemetry_decode(b)
    if not is_bytes24(b) or read_i32_le(b, 1) ~= 1464993796 then return nil end
    local r = { robot_mode_code = read_i32_le(b, 5), error_status_flag = read_i32_le(b, 9), speed_scaling_pct = read_i32_le(b, 13), actual_q_mdeg = read_i32_le(b, 17), tool_di_mask = read_i32_le(b, 21) }
    if M.dobot_realtime_telemetry_validate(r) then return r end
    return nil
end
M.DobotRealtimeTelemetry = { sample = M.dobot_realtime_telemetry_sample, validate = M.dobot_realtime_telemetry_validate, encode = M.dobot_realtime_telemetry_encode, decode = M.dobot_realtime_telemetry_decode }
function M.new_dobot_dashboard_client(client)
    local s = { client = client, next_seq = 1 }
    function s:enable_and_clear_error(cmd)
        local wire = M.dobot_dashboard_mode_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.DobotDashboardClient = M.new_dobot_dashboard_client
function M.new_dobot_motion_move_client(client)
    local s = { client = client, next_seq = 1 }
    function s:send_mov_j_or_servo_j(cmd)
        local wire = M.dobot_mov_j_servo_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.DobotMotionMoveClient = M.new_dobot_motion_move_client
function M.new_dobot_tool_io_gripper_client(client)
    local s = { client = client, next_seq = 1 }
    function s:set_tool_digital_output(cmd)
        local wire = M.dobot_tool_io_cmd_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_command_seq(seq, wire)
    end
    return s
end
M.DobotToolIoGripperClient = M.new_dobot_tool_io_gripper_client
function M.new_dobot_realtime_telemetry_client(client)
    local s = { client = client, next_seq = 1 }
    function s:read_robot_status_packet(cmd)
        local wire = M.dobot_realtime_telemetry_encode(cmd)
        if not wire then return 22, {} end
        local seq = self.next_seq; self.next_seq = seq + 1
        return self.client:submit_feedback_seq(seq, wire)
    end
    return s
end
M.DobotRealtimeTelemetryClient = M.new_dobot_realtime_telemetry_client
M.MUJOCO_SUBMIT_BYTES = 288
M.MUJOCO_RESULT_BYTES = 40
M.MUJOCO_STATUS_OUT_OF_RANGE = 13
M.MUJOCO_NQ = 6
M.MUJOCO_NV = 6
M.MUJOCO_NU = 0
M.MUJOCO_DIRECT_STEPS = 128
local _NATIVE_METHOD_CHUNKS = {
    ',DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,',
}
local _NATIVE_GROUP_CHUNKS = {
    ',dobot_msgs_v4,dobot_tcp4,dobot_tcp6,',
}
function M.has_native_method(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_METHOD_CHUNKS do
        if string.find(_NATIVE_METHOD_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
function M.has_native_group(name)
    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end
    local needle = ',' .. name .. ','
    for i = 1, #_NATIVE_GROUP_CHUNKS do
        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end
    end
    return false
end
local _MUJOCO_SUBMIT_TEMPLATE_288 = {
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
}
local function wros_write_u64_le_1(out, off1, v)
    local cur = v
    for i = 0, 7 do
        local b = cur % 256
        out[off1 + i] = b
        cur = math.floor((cur - b) / 256)
    end
end
local function wros_read_u64_le_1(b, off1)
    local r = 0
    local p = 1
    for i = 0, 7 do
        r = r + (b[off1 + i] or 0) * p
        p = p * 256
    end
    return r
end
local function wros_mrad_f64_le_bytes(angle_mrad)
    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end
    local sign = angle_mrad < 0 and 1 or 0
    local n = angle_mrad < 0 and -angle_mrad or angle_mrad
    local d = 1000
    local e = 0
    while n >= d * 2 do d = d * 2; e = e + 1 end
    while n < d do n = n * 2; e = e - 1 end
    n = n - d
    local hi20 = 0
    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end
    local mid16 = 0
    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end
    local lo16 = 0
    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end
    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then
        lo16 = lo16 + 1
        if lo16 == 65536 then
            lo16 = 0; mid16 = mid16 + 1
            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end
        end
    end
    local hi20_hi4 = math.floor(hi20 / 65536)
    local b45 = hi20 % 65536
    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }
end
function M.mujoco_admit_target_mrad(angle_mrad)
    return is_int_in(angle_mrad, -1000, 1000)
end
function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)
    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end
    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s
    local mag = math.floor((num < 0 and -num or num) / 1000)
    local q = num < 0 and (mag == 0 and 0 or -mag) or mag
    if q > 1000 then return 1000 end
    if q < -1000 then return -1000 end
    return q
end
function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)
    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end
    local out = {}
    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end
    wros_write_u64_le_1(out, 1, seq)
    wros_write_u64_le_1(out, 9, deadline_ns)
    wros_write_u64_le_1(out, 33, seq)
    local fb = wros_mrad_f64_le_bytes(angle_mrad)
    for i = 1, 8 do out[256 + i] = fb[i] end
    wros_write_u64_le_1(out, 281, deadline_ns)
    return out
end
function M.mujoco_decode_driver_result(frame)
    if not is_bytes_min(frame, 24) then return nil end
    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }
end

return M
