# Complete GNU R robot interface, ObservationRecord, DriverEnvelope, and RobotClient for dobot.
if (!exists("wros_project_bytes", inherits = TRUE)) sys.source("uwrosv2/platform/dobot/observation.R", envir = environment())
wros_extension_module <- "uwvm_ros_v2.platform_extension.dobot.v1"
wros_default_version <- 263685
wros_default_profile_id <- 1184024337
wros_has_profile <- TRUE
wros_has_rt <- FALSE
wros_profile_count <- 14L
wros_wire_type_count <- 294L
wros_official_record_count <- 294L
wros_official_constant_count <- 40L
wros_route_count <- 1206L
wros_route_sample_count <- 16L
wros_feedback_route_count <- 72L
wros_command_route_count <- 1134L
wros_rt_op_count <- 0L
wros_native_method_count <- 16L
wros_operations <- c(
  "dobot.version", "dobot.profile", "dobot.wire.decode", "dobot.wire.encode",
  "dobot.feedback.submit", "dobot.feedback.take", "dobot.command.submit", "dobot.command.result"
)
wros_profiles <- list(
  PROFILE_ATOM_SDK_0_0_0 = 1904563625, PROFILE_ATOM_0_0_0 = 2995682040, PROFILE_M1PRO_1_0_0 = 2937013493, PROFILE_MAGICIAN_0_0_0 = 3043431004,
  PROFILE_MG400_1_0_0 = 1144540664, PROFILE_ROS1_V3_1_0_0 = 1268151081, PROFILE_ROS1_V4_1_0_0 = 2738483588, PROFILE_ROS2_V3_0_0_0 = 570730689,
  PROFILE_ROS2_V4_SDK_4_6_5 = 200654840, PROFILE_ROS2_V4_4_6_5 = 1184024337, PROFILE_TCP4_1_0_0 = 29948543, PROFILE_TCP6_V3_1_0_0 = 928681657,
  PROFILE_TCP6_V4_4_6_5 = 203463102, PROFILE_VISION_0_0_0 = 1097253777
)
wros_wire_types <- list(
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST = 9043073, WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = 28441470, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST = 32177694, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST = 48299780,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE = 55283760, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE = 61836880, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST = 63733464, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST = 69891711,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST = 78753926, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST = 80366653, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST = 81295057, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST = 144369512, WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST = 172943906, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST = 192690684,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST = 195063432, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE = 217152823, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE = 272336390, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE = 291894339,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST = 306691645, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE = 307830680, WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE = 335992133,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE = 355208381, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE = 378281934, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST = 387314565, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST = 388774708,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE = 407189145, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST = 431419619, WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = 457600839, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST = 477373489,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE = 522320911, WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE = 531008595, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST = 539761604, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE = 553559182,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE = 565522125, WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE = 570664824, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE = 576706944, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST = 595472316,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE = 596949737, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE = 610203524, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST = 617552712, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST = 621259579,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE = 622616391, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE = 631505717, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST = 633691301, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST = 654381005,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE = 660950545, WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE = 669448377, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST = 673189959, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST = 717149479, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST = 724304046, WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE = 748835491, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST = 749372105,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST = 788419742, WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST = 791894204, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE = 824773546, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE = 863656534, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE = 881352601, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST = 887424747, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST = 897404920,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE = 898549084, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE = 970398271, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE = 1001678167, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE = 1044055650,
  WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST = 1053991615, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE = 1086332206,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE = 1094423857, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST = 1100001144, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE = 1112379804, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST = 1122697913,
  WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE = 1157711681, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST = 1186745506, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE = 1190505230,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE = 1211896151, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST = 1215205333, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE = 1241001267, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE = 1245612131,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE = 1249941950, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE = 1262288411, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST = 1274269094, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST = 1325792849,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST = 1336031518, WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE = 1344260786, WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = 1358257962, WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST = 1378552686,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE = 1383486770, WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647, WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST = 1440058985,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST = 1460091938, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST = 1465285635, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST = 1475307339,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE = 1478768800, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST = 1512921026, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST = 1520258264, WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST = 1526631293,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE = 1547325666, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST = 1567373401, WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE = 1574980082,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE = 1584015239, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST = 1602959164, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE = 1613852214, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE = 1656648377,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE = 1659579408, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE = 1661069995, WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE = 1674196052,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST = 1689337323, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE = 1691241103, WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = 1706268826, WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE = 1708474781,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE = 1724298780, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST = 1726949814, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST = 1730998721, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST = 1741538374,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE = 1765842779, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST = 1766476325, WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE = 1767656144, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE = 1768452774,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST = 1816824210, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST = 1820942438, WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST = 1884994413, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE = 1909381618,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE = 1938841576, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST = 1952075933, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE = 1990999323, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST = 2027839431,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE = 2048151568, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE = 2056258728, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021, WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440,
  WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193, WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE = 2097204487, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE = 2097344339, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE = 2115233882,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST = 2149806870, WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE = 2160891150, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE = 2170570010, WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST = 2172559764, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE = 2197258601, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST = 2212243130, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST = 2256213573,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE = 2260270691, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST = 2268780028, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST = 2285739546, WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202,
  WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL = 2310183869, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE = 2317326045, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE = 2321442939, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE = 2330308279,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST = 2338105386, WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST = 2338118335, WIRE_TYPE_SHAPE_MSGS_MSG_MESH = 2377203833, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE = 2433970742,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE = 2442984773, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST = 2449005200, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST = 2450281071, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE = 2494782935,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST = 2499307893, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST = 2499772590, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE = 2552830760, WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST = 2564378642,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE = 2564527705, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE = 2580312184, WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST = 2586170131, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST = 2586184218,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE = 2593188527, WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST = 2639549209, WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE = 2645227634, WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST = 2658292627,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE = 2659155601, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE = 2665834548, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST = 2667727771, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST = 2673534702,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST = 2704127891, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE = 2719163274, WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST = 2743120866, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST = 2747402748, WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673, WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = 2766414990,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST = 2772469970, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE = 2780700222, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE = 2806212504, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST = 2808828535,
  WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE = 2834269640, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST = 2858169947, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE = 2861265636,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE = 2902768656, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST = 2943645851, WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = 2960653970, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST = 2967690644,
  WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE = 2980966252, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE = 3004001984, WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE = 3012858305,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE = 3044920649, WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = 3059935537, WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST = 3086772871, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST = 3086855492,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST = 3123191449, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE = 3138216395, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE = 3163264105, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE = 3180829560,
  WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = 3186201064, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST = 3201024812, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE = 3223095291, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE = 3242965471,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST = 3244087147, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE = 3245479529, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST = 3248632812, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST = 3249660112,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE = 3251624470, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE = 3265482511, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST = 3267164752, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE = 3278885493,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST = 3281140549, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST = 3299913902, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST = 3302257723, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST = 3316298345,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE = 3320695282, WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS = 3359732348, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST = 3387583818, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST = 3397373359,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST = 3452729374, WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = 3463828636, WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE = 3474546060, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE = 3488061935,
  WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE = 3501400826, WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST = 3526533940,
  WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST = 3583421549, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE = 3591787882, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST = 3603617658,
  WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE = 3610316730, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST = 3626445536, WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013,
  WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015, WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE = 3640960548, WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST = 3648279700, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE = 3669767010,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST = 3677599985, WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST = 3723914641, WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST = 3761767401, WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE = 3775785935, WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST = 3775997998, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE = 3779780052,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE = 3790544423, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST = 3824995553, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE = 3871941986, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE = 3879407998,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE = 3880767487, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST = 3956718404, WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST = 3957377878, WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST = 3975267712,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE = 4001919069, WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049, WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST = 4029205819, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE = 4062109113,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST = 4063344593, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE = 4069416757, WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE = 4096859700, WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST = 4100064879,
  WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = 4102875366, WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST = 4138367817, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST = 4143945356,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE = 4160936769, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE = 4185395496, WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST = 4193700834, WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST = 4193882979,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST = 4204300267, WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE = 4205074382, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST = 4212686692, WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE = 4214013904,
  WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST = 4231576732, WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE = 4249379589
)
wros_official_constants <- list(
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3L,
  CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4L, CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3L,
  CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1L, CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3L, CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4L,
  CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1L,
  CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2L, CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3L, CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0L, CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2L,
  CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3L, CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0L,
  CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0L,
  CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1L,
  CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2L, CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0L
)
wros_official_records <- c(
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
)
wros_routes <- c(
  "/amr/state", "/emergency/state", "/hands/state", "/lower/state",
  "/main/nodes/state", "/posctl/state", "/algs/GetFsmId", "/algs/ReloadArmSkillsData",
  "/algs/SendActionMapping", "/algs/SetControlMode", "/algs/SetFsmId", "/algs/SetVel",
  "/algs/executeAction", "/gcontrol/AMRNavigateToTag", "/amr/cmd", "/clear/errors"
)
wros_feedback_routes <- c(
  "/amr/state", "/emergency/state", "/hands/state", "/lower/state",
  "/main/nodes/state", "/posctl/state"
)
wros_command_routes <- c(
  "/algs/GetFsmId", "/algs/ReloadArmSkillsData", "/algs/SendActionMapping", "/algs/SetControlMode",
  "/algs/SetFsmId", "/algs/SetVel", "/algs/executeAction", "/gcontrol/AMRNavigateToTag",
  "/amr/cmd", "/clear/errors"
)
wros_rt_operations <- list(
)
.wros_make_set_env <- function(keys) { e <- new.env(hash = TRUE, parent = emptyenv()); for (k in keys) assign(k, TRUE, envir = e); e }
.wros_official_records_env <- .wros_make_set_env(wros_official_records)
.wros_routes_env <- .wros_make_set_env(wros_routes)
.wros_route_roles_env <- new.env(hash = TRUE, parent = emptyenv())
for (.k in wros_feedback_routes) assign(.k, 'feedback', envir = .wros_route_roles_env)
for (.k in wros_command_routes) assign(.k, 'command', envir = .wros_route_roles_env)
.wros_rt_op_env <- new.env(hash = TRUE, parent = emptyenv())
for (.nm in names(wros_rt_operations)) assign(.nm, wros_rt_operations[[.nm]], envir = .wros_rt_op_env)
.wros_key_ok <- function(x) is.character(x) && length(x) == 1L && !is.na(x) && nzchar(x)
.wros_plat_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
.wros_plat_is_u64 <- function(v) .wros_plat_is_int(v) && v >= 0 && v <= 9007199254740991
.wros_plat_is_bytes <- function(b, min_len) { if (length(b) < min_len) return(FALSE); if (is.raw(b)) return(TRUE); is.numeric(b) && !is.logical(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255) }
wros_has_official_record <- function(name) if (.wros_key_ok(name)) exists(name, envir = .wros_official_records_env, inherits = FALSE) else FALSE
wros_has_route <- function(endpoint) if (.wros_key_ok(endpoint)) exists(endpoint, envir = .wros_routes_env, inherits = FALSE) else FALSE
wros_route_role <- function(endpoint) if (.wros_key_ok(endpoint)) get0(endpoint, envir = .wros_route_roles_env, inherits = FALSE, ifnotfound = NULL) else NULL
wros_agp_page_count <- function(total_len, page_cap) { if (!.wros_plat_is_u64(total_len) || total_len <= 0 || !.wros_plat_is_int(page_cap) || page_cap <= 0 || page_cap > 4294967295) return(0L); q <- trunc((as.numeric(total_len) - 1) / as.numeric(page_cap)) + 1; if (q <= 2147483647) as.integer(q) else q }
wros_rt_op_name <- function(type_id) { if (!.wros_plat_is_int(type_id)) return(NULL); get0(as.character(type_id), envir = .wros_rt_op_env, inherits = FALSE, ifnotfound = NULL) }
wros_agp_encode_page <- function(flags, total_len, page_offset, payload) {
  if (!.wros_plat_is_int(flags) || flags < 0 || flags > 4294967295 || !.wros_plat_is_u64(total_len) || !.wros_plat_is_int(page_offset) || page_offset < 0 || page_offset > 4294967295) return(NULL)
  if (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L)) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  if (as.numeric(page_offset) + as.numeric(plen) > as.numeric(total_len)) return(NULL)
  out <- integer(24L + plen)
  out[1] <- 65L; out[2] <- 71L; out[3] <- 80L; out[4] <- 1L
  v <- as.numeric(flags); for (i in 1:4) { out[4L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(total_len); for (i in 1:8) { out[8L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(page_offset); for (i in 1:4) { out[16L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  v <- as.numeric(plen); for (i in 1:4) { out[20L + i] <- as.integer(v %% 256); v <- floor(v / 256) }
  if (plen > 0L) out[25L:(24L + plen)] <- as.integer(payload)
  out
}
wros_agp_decode_page <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 24L) || as.integer(frame[1]) != 65L || as.integer(frame[2]) != 71L || as.integer(frame[3]) != 80L || as.integer(frame[4]) != 1L) return(NULL)
  u32 <- function(idx) {
    s <- 0; m <- 1
    for (i in 0:3) { s <- s + as.numeric(frame[idx + i]) * m; m <- m * 256 }
    s
  }
  fl <- u32(5L); off <- u32(17L); pl <- u32(21L)
  tl <- 0; m <- 1; for (i in 0:7) { tl <- tl + as.numeric(frame[9L + i]) * m; m <- m * 256 }
  if ((24 + pl) != length(frame) || (off + pl) > tl) return(NULL)
  pay <- if (length(frame) > 24L) as.integer(frame[25L:length(frame)]) else integer(0)
  list(flags = fl, total_len = tl, page_offset = off, page_len = pl, payload = pay)
}
wros_record_fields <- list(
  list(name = "is_enable", num = 0L, idx = 0L, off = 5L, w = 1L, big = FALSE, sample = c(0L)),
  list(name = "is_connected", num = 1L, idx = 0L, off = 6L, w = 1L, big = FALSE, sample = c(1L))
)

wros_sample_observation <- function() {
  rec <- list()
  for (f in wros_record_fields) rec[[f$name]] <- f$sample
  rec
}

wros_decode_observation <- function(data) {
  if (is.null(data)) return(NULL)
  n <- length(data)
  rec <- list()
  attr(rec, "wire") <- as.integer(data)
  for (f in wros_record_fields) {
    loc <- new.env(parent = emptyenv())
    v <- wros_project_bytes(data, n, 1L, f$num, f$idx, loc)
    if (is.null(v)) return(NULL)
    rec[[f$name]] <- v
    attr(rec, "positions")[[f$name]] <- as.list(loc)
  }
  rec
}

wros_encode_observation <- function(rec) {
  if (!is.list(rec)) return(NULL)
  out <- attr(rec, "wire"); if (is.null(out)) out <- as.integer(wros_sample_frame)
  for (f in wros_record_fields) {
    v <- rec[[f$name]]
    if (is.null(v) || length(v) != f$w) return(NULL)
    loc <- attr(rec, "positions")[[f$name]]; if (is.null(loc)) loc <- f
    for (k in seq_len(f$w)) {
      si <- if (loc$big) (f$w - k + 1L) else k
      out[loc$off + k - 1L] <- as.integer(v[si])
    }
  }
  out
}

wros_encode_command_envelope <- function(seq, payload) {
  if (!.wros_plat_is_u64(seq) || (!is.null(payload) && !.wros_plat_is_bytes(payload, 0L))) return(NULL)
  plen <- if (is.null(payload)) 0L else length(payload)
  out <- integer(8L + plen)
  s <- as.numeric(seq)
  for (i in 1:8) {
    out[i] <- as.integer(s %% 256)
    s <- floor(s / 256)
  }
  if (plen > 0L) out[9:(8L + plen)] <- as.integer(payload)
  out
}

wros_decode_feedback_envelope <- function(frame) {
  if (!.wros_plat_is_bytes(frame, 8L)) return(NULL)
  seq <- 0
  mul <- 1
  for (i in 1:8) {
    seq <- seq + as.numeric(frame[i]) * mul
    mul <- mul * 256
  }
  payload <- if (length(frame) > 8L) as.integer(frame[9:length(frame)]) else integer(0)
  list(sequence = seq, payload = payload)
}

wros_robot_client <- function(memory_index = 0L, capability = 0, transport = NULL) {
  list(
    memory_index = memory_index,
    capability = capability,
    version = function() {
      if (!is.null(transport)) transport("dobot.version") else wros_default_version
    },
    profile = function() {
      if (!wros_has_profile) 0L
      else if (!is.null(transport)) transport("dobot.profile") else wros_default_profile_id
    },
    encode_wire = function(tid, payload, big = FALSE) {
      if (!is.null(transport)) transport("dobot.wire.encode", tid, big, memory_index, payload) else list(status = 0L, bytes = payload)
    },
    decode_wire = function(tid, wire, rmw = FALSE) {
      if (!is.null(transport)) transport("dobot.wire.decode", tid, rmw, memory_index, wire) else list(status = 0L, bytes = wire)
    },
    feedback_submit = function(req) {
      if (!is.null(transport)) transport("dobot.feedback.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    feedback_take = function(req) {
      if (!is.null(transport)) transport("dobot.feedback.take", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    command_submit = function(req) {
      if (!is.null(transport)) transport("dobot.command.submit", capability, memory_index, req) else list(status = 0L, bytes = req)
    },
    command_result = function(req) {
      if (!is.null(transport)) transport("dobot.command.result", capability, memory_index, req) else list(status = 0L, bytes = integer(0))
    },
    submit_command_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("dobot.command.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    submit_feedback_seq = function(seq, payload) {
      env <- wros_encode_command_envelope(seq, payload)
      if (is.null(env)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("dobot.feedback.submit", capability, memory_index, env) else list(status = 0L, bytes = env)
    },
    encode_observation_wire = function(rec, tid = 0L, big = FALSE) {
      raw <- wros_encode_observation(rec)
      if (is.null(raw)) return(list(status = 22L, bytes = integer(0)))
      if (!is.null(transport)) transport("dobot.wire.encode", tid, big, memory_index, raw) else list(status = 0L, bytes = raw)
    }
  )
}

wros_domain_dof <- 6L
wros_domain_control_hz <- 250L
wros_domain_enums <- list(
  DOBOT_MODE_INIT = 1L, DOBOT_MODE_BRAKE_OPEN = 2L, DOBOT_MODE_POWEROFF = 3L, DOBOT_MODE_DISABLED = 4L, DOBOT_MODE_ENABLE = 5L, DOBOT_MODE_RUNNING = 7L, DOBOT_MODE_ERROR = 9L, DOBOT_SERVOJ_READY = 1L
)
wros_write_i32_le <- function(v) {
  u <- as.numeric(v); if (u < 0) u <- u + 4294967296
  c(as.integer(u %% 256), as.integer(floor(u / 256) %% 256), as.integer(floor(u / 65536) %% 256), as.integer(floor(u / 16777216) %% 256))
}
wros_read_i32_le <- function(b, off) {
  u <- as.numeric(b[off]) + as.numeric(b[off + 1L]) * 256 + as.numeric(b[off + 2L]) * 65536 + as.numeric(b[off + 3L]) * 16777216
  if (u >= 2147483648) u <- u - 4294967296
  as.integer(u)
}
wros_is_int_in <- function(v, lo, hi) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v) && v >= lo && v <= hi
wros_is_bytes24 <- function(b) (is.raw(b) || (is.numeric(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255))) && length(b) == 24L
wros_dobot_dashboard_mode_cmd_sample <- function() list(dashboard_op_code = 5L, speed_factor_pct = 60L, payload_g = 1500L, user_frame_idx = 0L, clear_alarm_bit = 1L)
wros_dobot_dashboard_mode_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$dashboard_op_code, 1L, 11L)) return(FALSE)
  if (!wros_is_int_in(r$speed_factor_pct, 1L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$payload_g, 0L, 20000L)) return(FALSE)
  if (!wros_is_int_in(r$user_frame_idx, 0L, 9L)) return(FALSE)
  if (!wros_is_int_in(r$clear_alarm_bit, 0L, 1L)) return(FALSE)
  TRUE
}
wros_dobot_dashboard_mode_cmd_encode <- function(r) {
  if (!wros_dobot_dashboard_mode_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464993793), wros_write_i32_le(r$dashboard_op_code), wros_write_i32_le(r$speed_factor_pct), wros_write_i32_le(r$payload_g), wros_write_i32_le(r$user_frame_idx), wros_write_i32_le(r$clear_alarm_bit))
}
wros_dobot_dashboard_mode_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464993793L) return(NULL)
  r <- list(dashboard_op_code = wros_read_i32_le(b, 5L), speed_factor_pct = wros_read_i32_le(b, 9L), payload_g = wros_read_i32_le(b, 13L), user_frame_idx = wros_read_i32_le(b, 17L), clear_alarm_bit = wros_read_i32_le(b, 21L))
  if (wros_dobot_dashboard_mode_cmd_validate(r)) r else NULL
}
DobotDashboardModeCmd <- list(sample = wros_dobot_dashboard_mode_cmd_sample, validate = wros_dobot_dashboard_mode_cmd_validate, encode = wros_dobot_dashboard_mode_cmd_encode, decode = wros_dobot_dashboard_mode_cmd_decode)
wros_dobot_mov_j_servo_cmd_sample <- function() list(motion_cmd_code = 1L, axis_index = 1L, target_mdeg = 30000L, vel_ratio_pct = 50L, acc_ratio_pct = 45L)
wros_dobot_mov_j_servo_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$motion_cmd_code, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$axis_index, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$target_mdeg, -360000L, 360000L)) return(FALSE)
  if (!wros_is_int_in(r$vel_ratio_pct, 1L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$acc_ratio_pct, 1L, 100L)) return(FALSE)
  TRUE
}
wros_dobot_mov_j_servo_cmd_encode <- function(r) {
  if (!wros_dobot_mov_j_servo_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464993794), wros_write_i32_le(r$motion_cmd_code), wros_write_i32_le(r$axis_index), wros_write_i32_le(r$target_mdeg), wros_write_i32_le(r$vel_ratio_pct), wros_write_i32_le(r$acc_ratio_pct))
}
wros_dobot_mov_j_servo_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464993794L) return(NULL)
  r <- list(motion_cmd_code = wros_read_i32_le(b, 5L), axis_index = wros_read_i32_le(b, 9L), target_mdeg = wros_read_i32_le(b, 13L), vel_ratio_pct = wros_read_i32_le(b, 17L), acc_ratio_pct = wros_read_i32_le(b, 21L))
  if (wros_dobot_mov_j_servo_cmd_validate(r)) r else NULL
}
DobotMovJServoCmd <- list(sample = wros_dobot_mov_j_servo_cmd_sample, validate = wros_dobot_mov_j_servo_cmd_validate, encode = wros_dobot_mov_j_servo_cmd_encode, decode = wros_dobot_mov_j_servo_cmd_decode)
wros_dobot_tool_io_cmd_sample <- function() list(tool_do_idx = 1L, tool_do_state = 1L, tool_ao_mv = 5000L, collision_lvl = 3L, suction_enable_bit = 1L)
wros_dobot_tool_io_cmd_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$tool_do_idx, 0L, 15L)) return(FALSE)
  if (!wros_is_int_in(r$tool_do_state, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$tool_ao_mv, 0L, 10000L)) return(FALSE)
  if (!wros_is_int_in(r$collision_lvl, 0L, 5L)) return(FALSE)
  if (!wros_is_int_in(r$suction_enable_bit, 0L, 1L)) return(FALSE)
  TRUE
}
wros_dobot_tool_io_cmd_encode <- function(r) {
  if (!wros_dobot_tool_io_cmd_validate(r)) return(NULL)
  c(wros_write_i32_le(1464993795), wros_write_i32_le(r$tool_do_idx), wros_write_i32_le(r$tool_do_state), wros_write_i32_le(r$tool_ao_mv), wros_write_i32_le(r$collision_lvl), wros_write_i32_le(r$suction_enable_bit))
}
wros_dobot_tool_io_cmd_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464993795L) return(NULL)
  r <- list(tool_do_idx = wros_read_i32_le(b, 5L), tool_do_state = wros_read_i32_le(b, 9L), tool_ao_mv = wros_read_i32_le(b, 13L), collision_lvl = wros_read_i32_le(b, 17L), suction_enable_bit = wros_read_i32_le(b, 21L))
  if (wros_dobot_tool_io_cmd_validate(r)) r else NULL
}
DobotToolIoCmd <- list(sample = wros_dobot_tool_io_cmd_sample, validate = wros_dobot_tool_io_cmd_validate, encode = wros_dobot_tool_io_cmd_encode, decode = wros_dobot_tool_io_cmd_decode)
wros_dobot_realtime_telemetry_sample <- function() list(robot_mode_code = 5L, error_status_flag = 0L, speed_scaling_pct = 60L, actual_q_mdeg = 29980L, tool_di_mask = 3L)
wros_dobot_realtime_telemetry_validate <- function(r) {
  if (!is.list(r)) return(FALSE)
  if (!wros_is_int_in(r$robot_mode_code, 1L, 11L)) return(FALSE)
  if (!wros_is_int_in(r$error_status_flag, 0L, 1L)) return(FALSE)
  if (!wros_is_int_in(r$speed_scaling_pct, 0L, 100L)) return(FALSE)
  if (!wros_is_int_in(r$actual_q_mdeg, -360000L, 360000L)) return(FALSE)
  if (!wros_is_int_in(r$tool_di_mask, 0L, 255L)) return(FALSE)
  TRUE
}
wros_dobot_realtime_telemetry_encode <- function(r) {
  if (!wros_dobot_realtime_telemetry_validate(r)) return(NULL)
  c(wros_write_i32_le(1464993796), wros_write_i32_le(r$robot_mode_code), wros_write_i32_le(r$error_status_flag), wros_write_i32_le(r$speed_scaling_pct), wros_write_i32_le(r$actual_q_mdeg), wros_write_i32_le(r$tool_di_mask))
}
wros_dobot_realtime_telemetry_decode <- function(b) {
  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != 1464993796L) return(NULL)
  r <- list(robot_mode_code = wros_read_i32_le(b, 5L), error_status_flag = wros_read_i32_le(b, 9L), speed_scaling_pct = wros_read_i32_le(b, 13L), actual_q_mdeg = wros_read_i32_le(b, 17L), tool_di_mask = wros_read_i32_le(b, 21L))
  if (wros_dobot_realtime_telemetry_validate(r)) r else NULL
}
DobotRealtimeTelemetry <- list(sample = wros_dobot_realtime_telemetry_sample, validate = wros_dobot_realtime_telemetry_validate, encode = wros_dobot_realtime_telemetry_encode, decode = wros_dobot_realtime_telemetry_decode)
wros_new_dobot_dashboard_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$enable_and_clear_error <- function(cmd) {
    w <- wros_dobot_dashboard_mode_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DobotDashboardClient <- wros_new_dobot_dashboard_client
wros_new_dobot_motion_move_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$send_mov_j_or_servo_j <- function(cmd) {
    w <- wros_dobot_mov_j_servo_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DobotMotionMoveClient <- wros_new_dobot_motion_move_client
wros_new_dobot_tool_io_gripper_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$set_tool_digital_output <- function(cmd) {
    w <- wros_dobot_tool_io_cmd_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_command_seq(cur, w)
  }
  out
}
DobotToolIoGripperClient <- wros_new_dobot_tool_io_gripper_client
wros_new_dobot_realtime_telemetry_client <- function(client) {
  env <- new.env(parent = emptyenv())
  env$seq <- 1
  out <- list()
  out$read_robot_status_packet <- function(cmd) {
    w <- wros_dobot_realtime_telemetry_encode(cmd)
    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))
    cur <- env$seq; env$seq <- cur + 1
    client$submit_feedback_seq(cur, w)
  }
  out
}
DobotRealtimeTelemetryClient <- wros_new_dobot_realtime_telemetry_client
wros_mujoco_submit_bytes <- 288L
wros_mujoco_result_bytes <- 40L
wros_mujoco_status_out_of_range <- 13L
wros_mujoco_nq <- 6L
wros_mujoco_nv <- 6L
wros_mujoco_nu <- 0L
wros_mujoco_direct_steps <- 128L
wros_native_method_chunks <- c(
  ',DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,'
)
wros_native_group_chunks <- c(
  ',dobot_msgs_v4,dobot_tcp4,dobot_tcp6,'
)
.wros_native_method_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_method_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
.wros_native_group_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_group_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })
wros_has_native_method <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_method_env, inherits = FALSE)
}
wros_has_native_group <- function(name) {
  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)
  exists(name, envir = .wros_native_group_env, inherits = FALSE)
}
wros_mujoco_submit_template_288 <- c(
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  8L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  1L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 19L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 112L, 111L, 115L, 105L, 116L,
  105L, 111L, 110L, 32L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 36L, 174L, 149L, 136L, 66L,
  81L, 32L, 232L, 249L, 128L, 106L, 124L, 177L, 103L, 119L, 153L, 177L, 76L, 231L, 217L, 21L,
  232L, 47L, 195L, 59L, 126L, 246L, 177L, 105L, 126L, 188L, 196L, 25L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 115L, 105L, 109L, 117L, 108L, 97L, 116L, 105L, 111L, 110L, 46L, 114L, 97L,
  100L, 105L, 97L, 110L, 46L, 108L, 111L, 103L, 105L, 99L, 97L, 108L, 32L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 221L, 100L, 142L, 193L, 224L, 11L, 176L, 172L, 99L, 68L, 14L, 33L,
  34L, 201L, 227L, 220L, 155L, 233L, 230L, 53L, 255L, 59L, 178L, 247L, 124L, 138L, 69L, 58L,
  32L, 4L, 170L, 36L, 16L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 115L, 105L, 109L, 117L,
  108L, 97L, 116L, 105L, 111L, 110L, 46L, 106L, 111L, 105L, 110L, 116L, 4L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 108L, 101L, 54L, 52L, 8L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L,
  0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L
)
wros_write_u64_le_into <- function(out, off1, v) {
  cur <- as.numeric(v)
  for (i in 0:7) {
    b <- cur %% 256
    out[off1 + i] <- as.integer(b)
    cur <- floor((cur - b) / 256)
  }
  out
}
wros_read_u64_le <- function(b, off1) {
  r <- 0; p <- 1
  for (i in 0:7) { r <- r + as.numeric(b[off1 + i]) * p; p <- p * 256 }
  r
}
wros_mrad_f64_le_bytes <- function(angle_mrad) {
  a <- as.numeric(angle_mrad)
  if (a == 0) return(rep(0L, 8L))
  sign <- if (a < 0) 1 else 0
  n <- abs(a); d <- 1000; e <- 0
  while (n >= d * 2) { d <- d * 2; e <- e + 1 }
  while (n < d) { n <- n * 2; e <- e - 1 }
  n <- n - d
  hi20 <- 0; mid16 <- 0; lo16 <- 0
  for (b in 1:20) { n <- n * 2; hi20 <- hi20 * 2; if (n >= d) { hi20 <- hi20 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; mid16 <- mid16 * 2; if (n >= d) { mid16 <- mid16 + 1; n <- n - d } }
  for (b in 1:16) { n <- n * 2; lo16 <- lo16 * 2; if (n >= d) { lo16 <- lo16 + 1; n <- n - d } }
  if (n * 2 > d || (n * 2 == d && (lo16 %% 2) == 1)) {
    lo16 <- lo16 + 1
    if (lo16 == 65536) { lo16 <- 0; mid16 <- mid16 + 1; if (mid16 == 65536) { mid16 <- 0; hi20 <- hi20 + 1; if (hi20 == 1048576) { hi20 <- 0; e <- e + 1 } } }
  }
  hi20_hi4 <- floor(hi20 / 65536)
  b45 <- hi20 %% 65536
  b67 <- (sign * 2048 + (e + 1023)) * 16 + hi20_hi4
  as.integer(c(lo16 %% 256, floor(lo16 / 256) %% 256, mid16 %% 256, floor(mid16 / 256) %% 256, b45 %% 256, floor(b45 / 256) %% 256, b67 %% 256, floor(b67 / 256) %% 256))
}
wros_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)
wros_is_u64 <- function(v) wros_is_int(v) && v >= 0 && v <= 9007199254740991
wros_is_bytes_min <- function(b, min_len) {
  if (length(b) < min_len) return(FALSE)
  if (is.raw(b)) return(TRUE)
  if (!is.numeric(b) || is.logical(b)) return(FALSE)
  xs <- b[seq_len(min_len)]
  all(!is.na(xs) & is.finite(xs) & xs == trunc(xs) & xs >= 0 & xs <= 255)
}
wros_mujoco_admit_target_mrad <- function(angle_mrad) wros_is_int_in(angle_mrad, -1000, 1000)
wros_mujoco_compute_pd_milli <- function(target_mrad, qpos_mrad, qvel_mrad_s) {
  if (!wros_is_int(target_mrad) || !wros_is_int(qpos_mrad) || !wros_is_int(qvel_mrad_s)) return(NULL)
  num <- 2000 * (as.numeric(target_mrad) - as.numeric(qpos_mrad)) - 100 * as.numeric(qvel_mrad_s)
  q <- trunc(num / 1000)
  if (q > 1000) return(1000L)
  if (q < -1000) return(-1000L)
  as.integer(q)
}
wros_mujoco_encode_driver_submit <- function(seq, deadline_ns, angle_mrad) {
  if (!wros_is_u64(seq) || !wros_is_u64(deadline_ns) || !wros_mujoco_admit_target_mrad(angle_mrad)) return(NULL)
  out <- wros_mujoco_submit_template_288
  out <- wros_write_u64_le_into(out, 1L, seq)
  out <- wros_write_u64_le_into(out, 9L, deadline_ns)
  out <- wros_write_u64_le_into(out, 33L, seq)
  fb <- wros_mrad_f64_le_bytes(angle_mrad)
  out[257L:264L] <- fb
  out <- wros_write_u64_le_into(out, 281L, deadline_ns)
  out
}
wros_mujoco_decode_driver_result <- function(frame) {
  if (!wros_is_bytes_min(frame, 24L)) return(NULL)
  list(remote_status = wros_read_u64_le(frame, 1L), body_len = wros_read_u64_le(frame, 9L), echoed_seq = wros_read_u64_le(frame, 17L))
}
