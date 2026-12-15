module UwRosV2.PlatformRobot
open System
open System.Runtime.InteropServices

let extensionModule = "uwvm_ros_v2.platform_extension.dobot.v1"
let defaultVersion = 263685u
let defaultProfileId = 1184024337u
let hasProfile = true
let hasRt = false
let bigEndianCdrFlag = 1UL <<< 32
let rmwBufferFlag = 1UL <<< 33
let profileCount = 14
let wireTypeCount = 294
let officialRecordCount = 294
let officialConstantCount = 40
let routeCount = 1206
let routeSampleCount = 16
let feedbackRouteCount = 72
let commandRouteCount = 1134
let rtOpCount = 0
let nativeMethodCount = 16
let PROFILE_ATOM_SDK_0_0_0 = 1904563625u
let PROFILE_ATOM_0_0_0 = 2995682040u
let PROFILE_M1PRO_1_0_0 = 2937013493u
let PROFILE_MAGICIAN_0_0_0 = 3043431004u
let PROFILE_MG400_1_0_0 = 1144540664u
let PROFILE_ROS1_V3_1_0_0 = 1268151081u
let PROFILE_ROS1_V4_1_0_0 = 2738483588u
let PROFILE_ROS2_V3_0_0_0 = 570730689u
let PROFILE_ROS2_V4_SDK_4_6_5 = 200654840u
let PROFILE_ROS2_V4_4_6_5 = 1184024337u
let PROFILE_TCP4_1_0_0 = 29948543u
let PROFILE_TCP6_V3_1_0_0 = 928681657u
let PROFILE_TCP6_V4_4_6_5 = 203463102u
let PROFILE_VISION_0_0_0 = 1097253777u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST = 9043073u
let WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = 28441470u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST = 32177694u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST = 48299780u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE = 55283760u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE = 61836880u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST = 63733464u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST = 69891711u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST = 78753926u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST = 80366653u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST = 81295057u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST = 144369512u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST = 172943906u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST = 192690684u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST = 195063432u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE = 217152823u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE = 272336390u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE = 291894339u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST = 306691645u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE = 307830680u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE = 335992133u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE = 355208381u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE = 378281934u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST = 387314565u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST = 388774708u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE = 407189145u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST = 431419619u
let WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = 457600839u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST = 477373489u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE = 522320911u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE = 531008595u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST = 539761604u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE = 553559182u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE = 565522125u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE = 570664824u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE = 576706944u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST = 595472316u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE = 596949737u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE = 610203524u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST = 617552712u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST = 621259579u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE = 622616391u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE = 631505717u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST = 633691301u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST = 654381005u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE = 660950545u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE = 669448377u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST = 673189959u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST = 717149479u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST = 724304046u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE = 748835491u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST = 749372105u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST = 788419742u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST = 791894204u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE = 824773546u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE = 863656534u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE = 881352601u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST = 887424747u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST = 897404920u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE = 898549084u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE = 970398271u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE = 1001678167u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE = 1044055650u
let WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST = 1053991615u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE = 1086332206u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE = 1094423857u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST = 1100001144u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE = 1112379804u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST = 1122697913u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE = 1157711681u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST = 1186745506u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE = 1190505230u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE = 1211896151u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST = 1215205333u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE = 1241001267u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE = 1245612131u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE = 1249941950u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE = 1262288411u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST = 1274269094u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST = 1325792849u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST = 1336031518u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE = 1344260786u
let WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = 1358257962u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST = 1378552686u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE = 1383486770u
let WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST = 1440058985u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST = 1460091938u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST = 1465285635u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST = 1475307339u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE = 1478768800u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST = 1512921026u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST = 1520258264u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST = 1526631293u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE = 1547325666u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST = 1567373401u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE = 1574980082u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE = 1584015239u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST = 1602959164u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE = 1613852214u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE = 1656648377u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE = 1659579408u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE = 1661069995u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE = 1674196052u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST = 1689337323u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE = 1691241103u
let WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = 1706268826u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE = 1708474781u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE = 1724298780u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST = 1726949814u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST = 1730998721u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST = 1741538374u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE = 1765842779u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST = 1766476325u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE = 1767656144u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE = 1768452774u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST = 1816824210u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST = 1820942438u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST = 1884994413u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE = 1909381618u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE = 1938841576u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST = 1952075933u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE = 1990999323u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST = 2027839431u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE = 2048151568u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE = 2056258728u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE = 2097204487u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE = 2097344339u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE = 2115233882u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST = 2149806870u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE = 2160891150u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE = 2170570010u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST = 2172559764u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE = 2197258601u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST = 2212243130u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST = 2256213573u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE = 2260270691u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST = 2268780028u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST = 2285739546u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u
let WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL = 2310183869u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE = 2317326045u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE = 2321442939u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE = 2330308279u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST = 2338105386u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST = 2338118335u
let WIRE_TYPE_SHAPE_MSGS_MSG_MESH = 2377203833u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE = 2433970742u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE = 2442984773u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST = 2449005200u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST = 2450281071u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE = 2494782935u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST = 2499307893u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST = 2499772590u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE = 2552830760u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST = 2564378642u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE = 2564527705u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE = 2580312184u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST = 2586170131u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST = 2586184218u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE = 2593188527u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST = 2639549209u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE = 2645227634u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST = 2658292627u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE = 2659155601u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE = 2665834548u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST = 2667727771u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST = 2673534702u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST = 2704127891u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE = 2719163274u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST = 2743120866u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST = 2747402748u
let WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u
let WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = 2766414990u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST = 2772469970u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE = 2780700222u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE = 2806212504u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST = 2808828535u
let WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE = 2834269640u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST = 2858169947u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE = 2861265636u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE = 2902768656u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST = 2943645851u
let WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = 2960653970u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST = 2967690644u
let WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE = 2980966252u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE = 3004001984u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE = 3012858305u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE = 3044920649u
let WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = 3059935537u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST = 3086772871u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST = 3086855492u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST = 3123191449u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE = 3138216395u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE = 3163264105u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE = 3180829560u
let WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = 3186201064u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST = 3201024812u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE = 3223095291u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE = 3242965471u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST = 3244087147u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE = 3245479529u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST = 3248632812u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST = 3249660112u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE = 3251624470u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE = 3265482511u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST = 3267164752u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE = 3278885493u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST = 3281140549u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST = 3299913902u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST = 3302257723u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST = 3316298345u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE = 3320695282u
let WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS = 3359732348u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST = 3387583818u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST = 3397373359u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST = 3452729374u
let WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = 3463828636u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE = 3474546060u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE = 3488061935u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE = 3501400826u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST = 3526533940u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST = 3583421549u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE = 3591787882u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST = 3603617658u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE = 3610316730u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST = 3626445536u
let WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE = 3640960548u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST = 3648279700u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE = 3669767010u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST = 3677599985u
let WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST = 3723914641u
let WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST = 3761767401u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE = 3775785935u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST = 3775997998u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE = 3779780052u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE = 3790544423u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST = 3824995553u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE = 3871941986u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE = 3879407998u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE = 3880767487u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST = 3956718404u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST = 3957377878u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST = 3975267712u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE = 4001919069u
let WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST = 4029205819u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE = 4062109113u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST = 4063344593u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE = 4069416757u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE = 4096859700u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST = 4100064879u
let WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = 4102875366u
let WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST = 4138367817u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST = 4143945356u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE = 4160936769u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE = 4185395496u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST = 4193700834u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST = 4193882979u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST = 4204300267u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE = 4205074382u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST = 4212686692u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE = 4214013904u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST = 4231576732u
let WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE = 4249379589u
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4
let CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1
let CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4
let CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2
let CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3
let CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0
let CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2
let CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3
let CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2
let CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0

let private officialRecordChunk (idx: int) : string =
    match idx with
    | 0 -> ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,"
    | 1 -> ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,"
    | 2 -> ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,"
    | 3 -> ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,"
    | 4 -> ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,"
    | 5 -> ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,"
    | 6 -> ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    | _ -> ""

let private routeChunk (idx: int) : string =
    match idx with
    | 0 -> ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,"
    | _ -> ""

let private feedbackRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,"
    | _ -> ""

let private commandRouteChunk (idx: int) : string =
    match idx with
    | 0 -> ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,"
    | _ -> ""

let hasOfficialRecord (name: string) : bool =
    if String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    let rec loop i = if i >= 7 then false elif (officialRecordChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let hasRoute (endpoint: string) : bool =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then false else
    let needle = "," + endpoint + ","
    let rec loop i = if i >= 1 then false elif (routeChunk i).Contains(needle) then true else loop (i + 1)
    loop 0

let routeRole (endpoint: string) : string option =
    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then None else
    let needle = "," + endpoint + ","
    let rec loopFb i = if i >= 1 then false elif (feedbackRouteChunk i).Contains(needle) then true else loopFb (i + 1)
    let rec loopCmd i = if i >= 1 then false elif (commandRouteChunk i).Contains(needle) then true else loopCmd (i + 1)
    if loopFb 0 then Some "feedback" elif loopCmd 0 then Some "command" else None

let agpPageCount (totalLen: uint64) (pageCap: uint32) : uint64 =
    if totalLen = 0UL || pageCap = 0u then 0UL else
    let c = uint64 pageCap
    (totalLen - 1UL) / c + 1UL

let rtOpName (typeId: uint32) : string option =
    None

type AgpPage = { Flags: uint32; TotalLen: uint64; PageOffset: uint32; PageLen: uint32; Payload: byte array }

let encodeAgpPage (flags: uint32) (totalLen: uint64) (pageOffset: uint32) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if (uint64 pageOffset) + (uint64 plen) > totalLen || isNull dst || dst.Length < 24 + plen then -1 else
    dst.[0] <- 0x41uy; dst.[1] <- 0x47uy; dst.[2] <- 0x50uy; dst.[3] <- 0x01uy
    for i = 0 to 3 do dst.[4 + i] <- byte ((flags >>> (i * 8)) &&& 0xffu)
    for i = 0 to 7 do dst.[8 + i] <- byte ((totalLen >>> (i * 8)) &&& 0xffUL)
    for i = 0 to 3 do dst.[16 + i] <- byte ((pageOffset >>> (i * 8)) &&& 0xffu)
    let plU = uint32 plen
    for i = 0 to 3 do dst.[20 + i] <- byte ((plU >>> (i * 8)) &&& 0xffu)
    if plen > 0 then Array.Copy(payload, 0, dst, 24, plen)
    24 + plen

let decodeAgpPage (frame: byte array) : AgpPage option =
    if isNull frame || frame.Length < 24 || frame.[0] <> 0x41uy || frame.[1] <> 0x47uy || frame.[2] <> 0x50uy || frame.[3] <> 0x01uy then None else
    let mutable fl = 0u
    let mutable tl = 0UL
    let mutable off = 0u
    let mutable pl = 0u
    for i = 0 to 3 do fl <- fl ||| ((uint32 frame.[4 + i]) <<< (i * 8))
    for i = 0 to 7 do tl <- tl ||| ((uint64 frame.[8 + i]) <<< (i * 8))
    for i = 0 to 3 do off <- off ||| ((uint32 frame.[16 + i]) <<< (i * 8))
    for i = 0 to 3 do pl <- pl ||| ((uint32 frame.[20 + i]) <<< (i * 8))
    if 24UL + (uint64 pl) <> (uint64 frame.Length) || (uint64 off) + (uint64 pl) > tl then None else
    let pay = Array.zeroCreate<byte> (frame.Length - 24)
    if pay.Length > 0 then Array.Copy(frame, 24, pay, 0, pay.Length)
    Some { Flags = fl; TotalLen = tl; PageOffset = off; PageLen = pl; Payload = pay }

[<DllImport("wros_platform", EntryPoint = "wros_plat_dobot_version")>]
extern uint32 rawVersion()
[<DllImport("wros_platform", EntryPoint = "wros_plat_dobot_profile")>]
extern uint32 rawProfile()
[<DllImport("wros_platform", EntryPoint = "wros_plat_dobot_wire_decode")>]
extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_dobot_wire_encode")>]
extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_dobot_feedback_submit")>]
extern uint32 rawFeedbackSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_dobot_feedback_take")>]
extern uint32 rawFeedbackTake(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_dobot_command_submit")>]
extern uint32 rawCommandSubmit(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)
[<DllImport("wros_platform", EntryPoint = "wros_plat_dobot_command_result")>]
extern uint32 rawCommandResult(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)

let domainDof = 6
let domainControlHz = 250
let DOBOT_MODE_INIT = 1
let DOBOT_MODE_BRAKE_OPEN = 2
let DOBOT_MODE_POWEROFF = 3
let DOBOT_MODE_DISABLED = 4
let DOBOT_MODE_ENABLE = 5
let DOBOT_MODE_RUNNING = 7
let DOBOT_MODE_ERROR = 9
let DOBOT_SERVOJ_READY = 1

let private readI32Le (b: byte array) (off: int) : int =
    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))
let private writeI32Le (b: byte array) (off: int) (v: int) : unit =
    let u = uint32 v
    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)
    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)

type DobotDashboardModeCmd = {
    DashboardOpCode: int
    SpeedFactorPct: int
    PayloadG: int
    UserFrameIdx: int
    ClearAlarmBit: int
} with
    member this.Validate() : bool =
        this.DashboardOpCode >= 1 && this.DashboardOpCode <= 11 && this.SpeedFactorPct >= 1 && this.SpeedFactorPct <= 100 && this.PayloadG >= 0 && this.PayloadG <= 20000 && this.UserFrameIdx >= 0 && this.UserFrameIdx <= 9 && this.ClearAlarmBit >= 0 && this.ClearAlarmBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464993793
        writeI32Le outBuf 4 this.DashboardOpCode
        writeI32Le outBuf 8 this.SpeedFactorPct
        writeI32Le outBuf 12 this.PayloadG
        writeI32Le outBuf 16 this.UserFrameIdx
        writeI32Le outBuf 20 this.ClearAlarmBit
        24
    static member Sample() : DobotDashboardModeCmd = {
        DashboardOpCode = 5
        SpeedFactorPct = 60
        PayloadG = 1500
        UserFrameIdx = 0
        ClearAlarmBit = 1
    }
    static member Decode(data: byte array) : DobotDashboardModeCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464993793 then None else
        let r = {
            DashboardOpCode = readI32Le data 4
            SpeedFactorPct = readI32Le data 8
            PayloadG = readI32Le data 12
            UserFrameIdx = readI32Le data 16
            ClearAlarmBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DobotMovJServoCmd = {
    MotionCmdCode: int
    AxisIndex: int
    TargetMdeg: int
    VelRatioPct: int
    AccRatioPct: int
} with
    member this.Validate() : bool =
        this.MotionCmdCode >= 0 && this.MotionCmdCode <= 5 && this.AxisIndex >= 0 && this.AxisIndex <= 5 && this.TargetMdeg >= -360000 && this.TargetMdeg <= 360000 && this.VelRatioPct >= 1 && this.VelRatioPct <= 100 && this.AccRatioPct >= 1 && this.AccRatioPct <= 100
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464993794
        writeI32Le outBuf 4 this.MotionCmdCode
        writeI32Le outBuf 8 this.AxisIndex
        writeI32Le outBuf 12 this.TargetMdeg
        writeI32Le outBuf 16 this.VelRatioPct
        writeI32Le outBuf 20 this.AccRatioPct
        24
    static member Sample() : DobotMovJServoCmd = {
        MotionCmdCode = 1
        AxisIndex = 1
        TargetMdeg = 30000
        VelRatioPct = 50
        AccRatioPct = 45
    }
    static member Decode(data: byte array) : DobotMovJServoCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464993794 then None else
        let r = {
            MotionCmdCode = readI32Le data 4
            AxisIndex = readI32Le data 8
            TargetMdeg = readI32Le data 12
            VelRatioPct = readI32Le data 16
            AccRatioPct = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DobotToolIoCmd = {
    ToolDoIdx: int
    ToolDoState: int
    ToolAoMv: int
    CollisionLvl: int
    SuctionEnableBit: int
} with
    member this.Validate() : bool =
        this.ToolDoIdx >= 0 && this.ToolDoIdx <= 15 && this.ToolDoState >= 0 && this.ToolDoState <= 1 && this.ToolAoMv >= 0 && this.ToolAoMv <= 10000 && this.CollisionLvl >= 0 && this.CollisionLvl <= 5 && this.SuctionEnableBit >= 0 && this.SuctionEnableBit <= 1
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464993795
        writeI32Le outBuf 4 this.ToolDoIdx
        writeI32Le outBuf 8 this.ToolDoState
        writeI32Le outBuf 12 this.ToolAoMv
        writeI32Le outBuf 16 this.CollisionLvl
        writeI32Le outBuf 20 this.SuctionEnableBit
        24
    static member Sample() : DobotToolIoCmd = {
        ToolDoIdx = 1
        ToolDoState = 1
        ToolAoMv = 5000
        CollisionLvl = 3
        SuctionEnableBit = 1
    }
    static member Decode(data: byte array) : DobotToolIoCmd option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464993795 then None else
        let r = {
            ToolDoIdx = readI32Le data 4
            ToolDoState = readI32Le data 8
            ToolAoMv = readI32Le data 12
            CollisionLvl = readI32Le data 16
            SuctionEnableBit = readI32Le data 20
        }
        if r.Validate() then Some r else None

type DobotRealtimeTelemetry = {
    RobotModeCode: int
    ErrorStatusFlag: int
    SpeedScalingPct: int
    ActualQMdeg: int
    ToolDiMask: int
} with
    member this.Validate() : bool =
        this.RobotModeCode >= 1 && this.RobotModeCode <= 11 && this.ErrorStatusFlag >= 0 && this.ErrorStatusFlag <= 1 && this.SpeedScalingPct >= 0 && this.SpeedScalingPct <= 100 && this.ActualQMdeg >= -360000 && this.ActualQMdeg <= 360000 && this.ToolDiMask >= 0 && this.ToolDiMask <= 255
    member this.Encode(outBuf: byte array) : int =
        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else
        writeI32Le outBuf 0 1464993796
        writeI32Le outBuf 4 this.RobotModeCode
        writeI32Le outBuf 8 this.ErrorStatusFlag
        writeI32Le outBuf 12 this.SpeedScalingPct
        writeI32Le outBuf 16 this.ActualQMdeg
        writeI32Le outBuf 20 this.ToolDiMask
        24
    static member Sample() : DobotRealtimeTelemetry = {
        RobotModeCode = 5
        ErrorStatusFlag = 0
        SpeedScalingPct = 60
        ActualQMdeg = 29980
        ToolDiMask = 3
    }
    static member Decode(data: byte array) : DobotRealtimeTelemetry option =
        if isNull data || data.Length <> 24 || readI32Le data 0 <> 1464993796 then None else
        let r = {
            RobotModeCode = readI32Le data 4
            ErrorStatusFlag = readI32Le data 8
            SpeedScalingPct = readI32Le data 12
            ActualQMdeg = readI32Le data 16
            ToolDiMask = readI32Le data 20
        }
        if r.Validate() then Some r else None

type ObservationRecord = {
    WireFrame: byte array
    Positions: int array
    IsEnable: bool
    IsConnected: bool
}

let sampleObservation () : ObservationRecord = {
    WireFrame = UwRosV2.PlatformObservation.sampleFrame
    Positions = [| 4; 5 |]
    IsEnable = false
    IsConnected = true
}

let decodeObservation (data: byte array) : ObservationRecord option =
    if isNull data then None else
    let data = Array.copy data
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 0 0 with
    | None -> None
    | Some (b_is_enable, at_is_enable) ->
    match UwRosV2.PlatformObservation.projectAt data data.Length 1 1 0 with
    | None -> None
    | Some (b_is_connected, at_is_connected) ->
    Some {
        WireFrame = data
        Positions = [| at_is_enable; at_is_connected |]
        IsEnable = (b_is_enable <> 0UL)
        IsConnected = (b_is_connected <> 0UL)
    }

let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =
    let baseFrame = recVal.WireFrame
    if isNull dst || dst.Length < baseFrame.Length then -1 else
    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)
    let at0 = recVal.Positions.[0]
    dst.[at0] <- (if recVal.IsEnable then 1uy else 0uy)
    let at1 = recVal.Positions.[1]
    dst.[at1] <- (if recVal.IsConnected then 1uy else 0uy)
    baseFrame.Length

let encodeCommandEnvelope (seq: uint64) (payload: byte array) (dst: byte array) : int =
    let plen = if isNull payload then 0 else payload.Length
    if isNull dst || dst.Length < 8 + plen then -1 else
    for i = 0 to 7 do dst.[i] <- byte ((seq >>> (i * 8)) &&& 0xffUL)
    if plen > 0 then Array.Copy(payload, 0, dst, 8, plen)
    8 + plen

let decodeFeedbackEnvelope (frame: byte array) : (uint64 * byte array) option =
    if isNull frame || frame.Length < 8 then None else
    let mutable seq = 0UL
    for i = 0 to 7 do seq <- seq ||| (uint64 frame.[i] <<< (i * 8))
    let p = Array.zeroCreate<byte> (frame.Length - 8)
    if p.Length > 0 then Array.Copy(frame, 8, p, 0, p.Length)
    Some (seq, p)

let private invokeIo (memIdx: uint32) (arg0: uint64) (src: byte array) (dst: byte array) (fn: uint64 * uint32 * uint64 * uint64 * uint64 * uint64 * uint64 -> uint32) : (uint32 * int) =
    let sLen = if isNull src then 0 else src.Length
    let dLen = if isNull dst then 0 else dst.Length
    let sPtr = Marshal.AllocHGlobal(max 1 sLen)
    let dPtr = Marshal.AllocHGlobal(max 1 dLen)
    let wPtr = Marshal.AllocHGlobal(8)
    try
        if sLen > 0 then Marshal.Copy(src, 0, sPtr, sLen)
        Marshal.WriteInt64(wPtr, 0L)
        let sAddr = uint64 (sPtr.ToInt64())
        let dAddr = uint64 (dPtr.ToInt64())
        let wAddr = uint64 (wPtr.ToInt64())
        let st = if memIdx <> 0u then 22u else fn(arg0, memIdx, sAddr, uint64 sLen, dAddr, uint64 dLen, wAddr)
        let got = int (Marshal.ReadInt64(wPtr))
        if got > 0 && not (isNull dst) then Marshal.Copy(dPtr, dst, 0, min got dLen)
        (st, got)
    finally
        Marshal.FreeHGlobal(wPtr)
        Marshal.FreeHGlobal(dPtr)
        Marshal.FreeHGlobal(sPtr)

type RobotClient(memoryIndex: uint32, capability: uint64) =
    new() = RobotClient(0u, 0UL)
    member _.Version() = rawVersion()
    member _.Profile() = rawProfile()
    member _.EncodeWire(typeId: uint32, bigEndian: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if bigEndian then bigEndianCdrFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawEncode(a, m, s, sl, d, dl, w))
    member _.DecodeWire(typeId: uint32, rmwBuffer: bool, src: byte array, dst: byte array) =
        let sel = (uint64 typeId) ||| (if rmwBuffer then rmwBufferFlag else 0UL)
        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawDecode(a, m, s, sl, d, dl, w))
    member _.FeedbackSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackSubmit(a, m, s, sl, d, dl, w))
    member _.FeedbackTake(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawFeedbackTake(a, m, s, sl, d, dl, w))
    member _.CommandSubmit(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandSubmit(a, m, s, sl, d, dl, w))
    member _.CommandResult(req: byte array, dst: byte array) =
        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> rawCommandResult(a, m, s, sl, d, dl, w))
    member this.SubmitCommandSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.CommandSubmit(env, dst)
    member this.SubmitFeedbackSeq(seq: uint64, payload: byte array, dst: byte array) =
        let plen = if isNull payload then 0 else payload.Length
        let env = Array.zeroCreate<byte> (8 + plen)
        let n = encodeCommandEnvelope seq payload env
        if n <= 0 then (22u, 0) else this.FeedbackSubmit(env, dst)
    member this.EncodeObservationWire(recVal: ObservationRecord, typeId: uint32, bigEndian: bool, dst: byte array) =
        let raw = Array.zeroCreate<byte> recVal.WireFrame.Length
        let n = encodeObservation recVal raw
        if n <= 0 then (22u, 0) else this.EncodeWire(typeId, bigEndian, raw, dst)

type DobotDashboardClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.EnableAndClearError(cmd: DobotDashboardModeCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DobotMotionMoveClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SendMovJOrServoJ(cmd: DobotMovJServoCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DobotToolIoGripperClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.SetToolDigitalOutput(cmd: DobotToolIoCmd, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitCommandSeq(seq, wire, dst)

type DobotRealtimeTelemetryClient(client: RobotClient) =
    let mutable nextSeq = 1UL
    member _.NextSeq = nextSeq
    member _.ReadRobotStatusPacket(cmd: DobotRealtimeTelemetry, dst: byte array) : (uint32 * int) =
        let wire = Array.zeroCreate<byte> 24
        if cmd.Encode(wire) <> 24 then (22u, 0) else
        let seq = nextSeq
        nextSeq <- seq + 1UL
        client.SubmitFeedbackSeq(seq, wire, dst)

let mujocoSubmitBytes = 288
let mujocoResultBytes = 40
let mujocoStatusOutOfRange = 13UL
let mujocoNq = 6
let mujocoNv = 6
let mujocoNu = 0
let mujocoDirectSteps = 128
let private nativeMethodChunks : string array = [|
    ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,"
|]
let private nativeGroupChunks : string array = [|
    ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,"
|]
let hasNativeMethod (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeMethodChunks
let hasNativeGroup (name: string) : bool =
    if System.String.IsNullOrEmpty(name) || name.Contains(",") then false else
    let needle = "," + name + ","
    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeGroupChunks
let private mujocoSubmitTemplate288 : byte array = [|
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x08uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x01uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x13uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x70uy; 0x6fuy; 0x73uy; 0x69uy; 0x74uy;
    0x69uy; 0x6fuy; 0x6euy; 0x20uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x24uy; 0xaeuy; 0x95uy; 0x88uy; 0x42uy;
    0x51uy; 0x20uy; 0xe8uy; 0xf9uy; 0x80uy; 0x6auy; 0x7cuy; 0xb1uy; 0x67uy; 0x77uy; 0x99uy; 0xb1uy; 0x4cuy; 0xe7uy; 0xd9uy; 0x15uy;
    0xe8uy; 0x2fuy; 0xc3uy; 0x3buy; 0x7euy; 0xf6uy; 0xb1uy; 0x69uy; 0x7euy; 0xbcuy; 0xc4uy; 0x19uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy; 0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x72uy; 0x61uy;
    0x64uy; 0x69uy; 0x61uy; 0x6euy; 0x2euy; 0x6cuy; 0x6fuy; 0x67uy; 0x69uy; 0x63uy; 0x61uy; 0x6cuy; 0x20uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0xdduy; 0x64uy; 0x8euy; 0xc1uy; 0xe0uy; 0x0buy; 0xb0uy; 0xacuy; 0x63uy; 0x44uy; 0x0euy; 0x21uy;
    0x22uy; 0xc9uy; 0xe3uy; 0xdcuy; 0x9buy; 0xe9uy; 0xe6uy; 0x35uy; 0xffuy; 0x3buy; 0xb2uy; 0xf7uy; 0x7cuy; 0x8auy; 0x45uy; 0x3auy;
    0x20uy; 0x04uy; 0xaauy; 0x24uy; 0x10uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x73uy; 0x69uy; 0x6duy; 0x75uy;
    0x6cuy; 0x61uy; 0x74uy; 0x69uy; 0x6fuy; 0x6euy; 0x2euy; 0x6auy; 0x6fuy; 0x69uy; 0x6euy; 0x74uy; 0x04uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x6cuy; 0x65uy; 0x36uy; 0x34uy; 0x08uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy;
    0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy; 0x00uy
|]
let private writeU64Le (b: byte array) (off: int) (v: uint64) : unit =
    for i = 0 to 7 do b.[off + i] <- byte ((v >>> (i * 8)) &&& 0xffUL)
let private readU64Le (b: byte array) (off: int) : uint64 =
    let mutable r = 0UL
    for i = 0 to 7 do r <- r ||| ((uint64 b.[off + i]) <<< (i * 8))
    r
type MujocoDriverResult = { RemoteStatus: uint64; BodyLen: uint64; EchoedSeq: uint64 }
let mujocoAdmitTargetMrad (angleMrad: int) : bool =
    angleMrad >= -1000 && angleMrad <= 1000
let mujocoComputePdMilli (targetMrad: int) (qposMrad: int) (qvelMradS: int) : int =
    let diff = int64 targetMrad - int64 qposMrad
    let num = 2000L * diff - 100L * int64 qvelMradS
    let q = num / 1000L
    if q > 1000L then 1000 elif q < -1000L then -1000 else int q
let mujocoEncodeDriverSubmit (seq: uint64) (deadlineNs: uint64) (angleMrad: int) (outBuf: byte array) : int =
    if isNull outBuf || outBuf.Length < 288 || not (mujocoAdmitTargetMrad angleMrad) then -1 else
    System.Array.Copy(mujocoSubmitTemplate288, 0, outBuf, 0, 288)
    writeU64Le outBuf 0 seq
    writeU64Le outBuf 8 deadlineNs
    writeU64Le outBuf 32 seq
    let fb = System.BitConverter.GetBytes((float angleMrad) / 1000.0)
    if not System.BitConverter.IsLittleEndian then System.Array.Reverse(fb)
    System.Array.Copy(fb, 0, outBuf, 256, 8)
    writeU64Le outBuf 280 deadlineNs
    288
let mujocoDecodeDriverResult (frame: byte array) : MujocoDriverResult option =
    if isNull frame || frame.Length < 24 then None else
    Some { RemoteStatus = readU64Le frame 0; BodyLen = readU64Le frame 8; EchoedSeq = readU64Le frame 16 }
