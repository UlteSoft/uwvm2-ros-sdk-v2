require_relative 'observation' unless Object.const_defined?(:UwRosV2PlatformObs)

module UwRosV2PlatformRobot
  EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.dobot.v1".freeze
  DEFAULT_VERSION = 263685
  DEFAULT_PROFILE_ID = 1184024337
  HAS_PROFILE = true
  HAS_RT = false
  PROFILE_COUNT = 14
  WIRE_TYPE_COUNT = 294
  OFFICIAL_RECORD_COUNT = 294
  OFFICIAL_CONSTANT_COUNT = 40
  ROUTE_COUNT = 1206
  ROUTE_SAMPLE_COUNT = 16
  FEEDBACK_ROUTE_COUNT = 72
  COMMAND_ROUTE_COUNT = 1134
  RT_OP_COUNT = 0
  NATIVE_METHOD_COUNT = 16
  OPERATIONS = [
    "dobot.version", "dobot.profile", "dobot.wire.decode", "dobot.wire.encode",
    "dobot.feedback.submit", "dobot.feedback.take", "dobot.command.submit", "dobot.command.result"
  ].freeze
  PROFILES = {
    "PROFILE_ATOM_SDK_0_0_0" => 1904563625, "PROFILE_ATOM_0_0_0" => 2995682040, "PROFILE_M1PRO_1_0_0" => 2937013493, "PROFILE_MAGICIAN_0_0_0" => 3043431004,
    "PROFILE_MG400_1_0_0" => 1144540664, "PROFILE_ROS1_V3_1_0_0" => 1268151081, "PROFILE_ROS1_V4_1_0_0" => 2738483588, "PROFILE_ROS2_V3_0_0_0" => 570730689,
    "PROFILE_ROS2_V4_SDK_4_6_5" => 200654840, "PROFILE_ROS2_V4_4_6_5" => 1184024337, "PROFILE_TCP4_1_0_0" => 29948543, "PROFILE_TCP6_V3_1_0_0" => 928681657,
    "PROFILE_TCP6_V4_4_6_5" => 203463102, "PROFILE_VISION_0_0_0" => 1097253777
  }.freeze
  WIRE_TYPES = {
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
  }.freeze
  OFFICIAL_CONSTANTS = {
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
  }.freeze
  OFFICIAL_RECORDS = [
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
  ].freeze
  ROUTES = [
    "/amr/state", "/emergency/state", "/hands/state", "/lower/state",
    "/main/nodes/state", "/posctl/state", "/algs/GetFsmId", "/algs/ReloadArmSkillsData",
    "/algs/SendActionMapping", "/algs/SetControlMode", "/algs/SetFsmId", "/algs/SetVel",
    "/algs/executeAction", "/gcontrol/AMRNavigateToTag", "/amr/cmd", "/clear/errors"
  ].freeze
  RT_OPERATIONS = {
  }.freeze
  ROUTE_ROLES = {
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
  SAMPLE_FRAME = [0, 1, 0, 0, 0, 1].freeze
  RECORD_FIELDS = [
    { name: :is_enable, num: 0, idx: 0, off: 4, w: 1, big: false, sample: [0] },
    { name: :is_connected, num: 1, idx: 0, off: 5, w: 1, big: false, sample: [1] },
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
    def version; @transport ? @transport.call("dobot.version") : DEFAULT_VERSION; end
    def profile; !HAS_PROFILE ? 0 : (@transport ? @transport.call("dobot.profile") : DEFAULT_PROFILE_ID); end
    def encode_wire(tid, payload, big = false); @transport ? @transport.call("dobot.wire.encode", tid, big, @memory_index, payload) : [0, payload.dup]; end
    def decode_wire(tid, wire, rmw = false); @transport ? @transport.call("dobot.wire.decode", tid, rmw, @memory_index, wire) : [0, wire.dup]; end
    def feedback_submit(req); @transport ? @transport.call("dobot.feedback.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def feedback_take(req); @transport ? @transport.call("dobot.feedback.take", @capability, @memory_index, req) : [0, []]; end
    def command_submit(req); @transport ? @transport.call("dobot.command.submit", @capability, @memory_index, req) : [0, req.dup]; end
    def command_result(req); @transport ? @transport.call("dobot.command.result", @capability, @memory_index, req) : [0, []]; end
    def submit_command_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? command_submit(env) : [22, []]; end
    def submit_feedback_seq(seq, payload); env = UwRosV2PlatformRobot.encode_command_envelope(seq, payload); env ? feedback_submit(env) : [22, []]; end
    def encode_observation_wire(rec, tid = 0, big = false); raw = UwRosV2PlatformRobot.encode_observation(rec); raw ? encode_wire(tid, raw, big) : [22, []]; end
  end
  DOMAIN_DOF = 6
  DOMAIN_CONTROL_HZ = 250
  DOBOT_MODE_INIT = 1
  DOBOT_MODE_BRAKE_OPEN = 2
  DOBOT_MODE_POWEROFF = 3
  DOBOT_MODE_DISABLED = 4
  DOBOT_MODE_ENABLE = 5
  DOBOT_MODE_RUNNING = 7
  DOBOT_MODE_ERROR = 9
  DOBOT_SERVOJ_READY = 1
  def self.write_i32_le(out, v)
    u = v < 0 ? (v + 4294967296) : v
    4.times { |i| out << ((u >> (8 * i)) & 0xff) }
  end
  def self.read_i32_le(b, o)
    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)
    u >= 2147483648 ? (u - 4294967296) : u
  end
  class DobotDashboardModeCmd
    MAGIC = 1464993793
    attr_accessor :dashboard_op_code, :speed_factor_pct, :payload_g, :user_frame_idx, :clear_alarm_bit
    def initialize(dashboard_op_code = 5, speed_factor_pct = 60, payload_g = 1500, user_frame_idx = 0, clear_alarm_bit = 1)
      @dashboard_op_code = dashboard_op_code; @speed_factor_pct = speed_factor_pct; @payload_g = payload_g; @user_frame_idx = user_frame_idx; @clear_alarm_bit = clear_alarm_bit
    end
    def self.sample; new; end
    def validate?
      @dashboard_op_code.is_a?(Integer) && @dashboard_op_code >= 1 && @dashboard_op_code <= 11 && @speed_factor_pct.is_a?(Integer) && @speed_factor_pct >= 1 && @speed_factor_pct <= 100 && @payload_g.is_a?(Integer) && @payload_g >= 0 && @payload_g <= 20000 && @user_frame_idx.is_a?(Integer) && @user_frame_idx >= 0 && @user_frame_idx <= 9 && @clear_alarm_bit.is_a?(Integer) && @clear_alarm_bit >= 0 && @clear_alarm_bit <= 1
    end
    def encode
      return nil unless validate?
      [1, 8, 82, 87, (@dashboard_op_code & 0xff), ((@dashboard_op_code >> 8) & 0xff), ((@dashboard_op_code >> 16) & 0xff), ((@dashboard_op_code >> 24) & 0xff), (@speed_factor_pct & 0xff), ((@speed_factor_pct >> 8) & 0xff), ((@speed_factor_pct >> 16) & 0xff), ((@speed_factor_pct >> 24) & 0xff), (@payload_g & 0xff), ((@payload_g >> 8) & 0xff), ((@payload_g >> 16) & 0xff), ((@payload_g >> 24) & 0xff), (@user_frame_idx & 0xff), ((@user_frame_idx >> 8) & 0xff), ((@user_frame_idx >> 16) & 0xff), ((@user_frame_idx >> 24) & 0xff), (@clear_alarm_bit & 0xff), ((@clear_alarm_bit >> 8) & 0xff), ((@clear_alarm_bit >> 16) & 0xff), ((@clear_alarm_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DobotMovJServoCmd
    MAGIC = 1464993794
    attr_accessor :motion_cmd_code, :axis_index, :target_mdeg, :vel_ratio_pct, :acc_ratio_pct
    def initialize(motion_cmd_code = 1, axis_index = 1, target_mdeg = 30000, vel_ratio_pct = 50, acc_ratio_pct = 45)
      @motion_cmd_code = motion_cmd_code; @axis_index = axis_index; @target_mdeg = target_mdeg; @vel_ratio_pct = vel_ratio_pct; @acc_ratio_pct = acc_ratio_pct
    end
    def self.sample; new; end
    def validate?
      @motion_cmd_code.is_a?(Integer) && @motion_cmd_code >= 0 && @motion_cmd_code <= 5 && @axis_index.is_a?(Integer) && @axis_index >= 0 && @axis_index <= 5 && @target_mdeg.is_a?(Integer) && @target_mdeg >= -360000 && @target_mdeg <= 360000 && @vel_ratio_pct.is_a?(Integer) && @vel_ratio_pct >= 1 && @vel_ratio_pct <= 100 && @acc_ratio_pct.is_a?(Integer) && @acc_ratio_pct >= 1 && @acc_ratio_pct <= 100
    end
    def encode
      return nil unless validate?
      [2, 8, 82, 87, (@motion_cmd_code & 0xff), ((@motion_cmd_code >> 8) & 0xff), ((@motion_cmd_code >> 16) & 0xff), ((@motion_cmd_code >> 24) & 0xff), (@axis_index & 0xff), ((@axis_index >> 8) & 0xff), ((@axis_index >> 16) & 0xff), ((@axis_index >> 24) & 0xff), (@target_mdeg & 0xff), ((@target_mdeg >> 8) & 0xff), ((@target_mdeg >> 16) & 0xff), ((@target_mdeg >> 24) & 0xff), (@vel_ratio_pct & 0xff), ((@vel_ratio_pct >> 8) & 0xff), ((@vel_ratio_pct >> 16) & 0xff), ((@vel_ratio_pct >> 24) & 0xff), (@acc_ratio_pct & 0xff), ((@acc_ratio_pct >> 8) & 0xff), ((@acc_ratio_pct >> 16) & 0xff), ((@acc_ratio_pct >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DobotToolIoCmd
    MAGIC = 1464993795
    attr_accessor :tool_do_idx, :tool_do_state, :tool_ao_mv, :collision_lvl, :suction_enable_bit
    def initialize(tool_do_idx = 1, tool_do_state = 1, tool_ao_mv = 5000, collision_lvl = 3, suction_enable_bit = 1)
      @tool_do_idx = tool_do_idx; @tool_do_state = tool_do_state; @tool_ao_mv = tool_ao_mv; @collision_lvl = collision_lvl; @suction_enable_bit = suction_enable_bit
    end
    def self.sample; new; end
    def validate?
      @tool_do_idx.is_a?(Integer) && @tool_do_idx >= 0 && @tool_do_idx <= 15 && @tool_do_state.is_a?(Integer) && @tool_do_state >= 0 && @tool_do_state <= 1 && @tool_ao_mv.is_a?(Integer) && @tool_ao_mv >= 0 && @tool_ao_mv <= 10000 && @collision_lvl.is_a?(Integer) && @collision_lvl >= 0 && @collision_lvl <= 5 && @suction_enable_bit.is_a?(Integer) && @suction_enable_bit >= 0 && @suction_enable_bit <= 1
    end
    def encode
      return nil unless validate?
      [3, 8, 82, 87, (@tool_do_idx & 0xff), ((@tool_do_idx >> 8) & 0xff), ((@tool_do_idx >> 16) & 0xff), ((@tool_do_idx >> 24) & 0xff), (@tool_do_state & 0xff), ((@tool_do_state >> 8) & 0xff), ((@tool_do_state >> 16) & 0xff), ((@tool_do_state >> 24) & 0xff), (@tool_ao_mv & 0xff), ((@tool_ao_mv >> 8) & 0xff), ((@tool_ao_mv >> 16) & 0xff), ((@tool_ao_mv >> 24) & 0xff), (@collision_lvl & 0xff), ((@collision_lvl >> 8) & 0xff), ((@collision_lvl >> 16) & 0xff), ((@collision_lvl >> 24) & 0xff), (@suction_enable_bit & 0xff), ((@suction_enable_bit >> 8) & 0xff), ((@suction_enable_bit >> 16) & 0xff), ((@suction_enable_bit >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DobotRealtimeTelemetry
    MAGIC = 1464993796
    attr_accessor :robot_mode_code, :error_status_flag, :speed_scaling_pct, :actual_q_mdeg, :tool_di_mask
    def initialize(robot_mode_code = 5, error_status_flag = 0, speed_scaling_pct = 60, actual_q_mdeg = 29980, tool_di_mask = 3)
      @robot_mode_code = robot_mode_code; @error_status_flag = error_status_flag; @speed_scaling_pct = speed_scaling_pct; @actual_q_mdeg = actual_q_mdeg; @tool_di_mask = tool_di_mask
    end
    def self.sample; new; end
    def validate?
      @robot_mode_code.is_a?(Integer) && @robot_mode_code >= 1 && @robot_mode_code <= 11 && @error_status_flag.is_a?(Integer) && @error_status_flag >= 0 && @error_status_flag <= 1 && @speed_scaling_pct.is_a?(Integer) && @speed_scaling_pct >= 0 && @speed_scaling_pct <= 100 && @actual_q_mdeg.is_a?(Integer) && @actual_q_mdeg >= -360000 && @actual_q_mdeg <= 360000 && @tool_di_mask.is_a?(Integer) && @tool_di_mask >= 0 && @tool_di_mask <= 255
    end
    def encode
      return nil unless validate?
      [4, 8, 82, 87, (@robot_mode_code & 0xff), ((@robot_mode_code >> 8) & 0xff), ((@robot_mode_code >> 16) & 0xff), ((@robot_mode_code >> 24) & 0xff), (@error_status_flag & 0xff), ((@error_status_flag >> 8) & 0xff), ((@error_status_flag >> 16) & 0xff), ((@error_status_flag >> 24) & 0xff), (@speed_scaling_pct & 0xff), ((@speed_scaling_pct >> 8) & 0xff), ((@speed_scaling_pct >> 16) & 0xff), ((@speed_scaling_pct >> 24) & 0xff), (@actual_q_mdeg & 0xff), ((@actual_q_mdeg >> 8) & 0xff), ((@actual_q_mdeg >> 16) & 0xff), ((@actual_q_mdeg >> 24) & 0xff), (@tool_di_mask & 0xff), ((@tool_di_mask >> 8) & 0xff), ((@tool_di_mask >> 16) & 0xff), ((@tool_di_mask >> 24) & 0xff)]
    end
    def self.decode(b)
      return nil unless b.is_a?(Array) && b.length == 24
      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }
      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC
      r = new(UwRosV2PlatformRobot.read_i32_le(b, 4), UwRosV2PlatformRobot.read_i32_le(b, 8), UwRosV2PlatformRobot.read_i32_le(b, 12), UwRosV2PlatformRobot.read_i32_le(b, 16), UwRosV2PlatformRobot.read_i32_le(b, 20))
      r.validate? ? r : nil
    end
  end
  class DobotDashboardClient
    def initialize(client); @client = client; @next_seq = 1; end
    def enable_and_clear_error(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DobotMotionMoveClient
    def initialize(client); @client = client; @next_seq = 1; end
    def send_mov_j_or_servo_j(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DobotToolIoGripperClient
    def initialize(client); @client = client; @next_seq = 1; end
    def set_tool_digital_output(cmd)
      wire = cmd.encode
      return [22, []] if wire.nil?
      seq = @next_seq; @next_seq += 1
      @client.submit_command_seq(seq, wire)
    end
  end
  class DobotRealtimeTelemetryClient
    def initialize(client); @client = client; @next_seq = 1; end
    def read_robot_status_packet(cmd)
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
  MUJOCO_NU = 0
  MUJOCO_DIRECT_STEPS = 128
  NATIVE_METHOD_SET = {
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
  }.freeze
  NATIVE_GROUP_SET = {
    "dobot_msgs_v4" => true,
    "dobot_tcp4" => true,
    "dobot_tcp6" => true,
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
