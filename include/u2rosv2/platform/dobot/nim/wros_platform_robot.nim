# Complete dobot Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.
import wros_platform_obs

const ExtensionModule* = "uwvm_ros_v2.platform_extension.dobot.v1"
const DefaultVersion* = 263685'u32
const DefaultProfileId* = 1184024337'u32
const HasProfile* = true
const HasRt* = false
const BigEndianCdrFlag* = 1'u64 shl 32
const RmwBufferFlag* = 1'u64 shl 33
const WireTypeCount* = 294
const ProfileCount* = 14
const OfficialRecordCount* = 294
const OfficialConstantCount* = 40
const RouteCount* = 1206
const RouteSampleCount* = 16
const FeedbackRouteCount* = 72
const CommandRouteCount* = 1134
const RtOpCount* = 0
const NativeMethodCount* = 16

const PROFILE_ATOM_SDK_0_0_0* = 1904563625'u32
const PROFILE_ATOM_0_0_0* = 2995682040'u32
const PROFILE_M1PRO_1_0_0* = 2937013493'u32
const PROFILE_MAGICIAN_0_0_0* = 3043431004'u32
const PROFILE_MG400_1_0_0* = 1144540664'u32
const PROFILE_ROS1_V3_1_0_0* = 1268151081'u32
const PROFILE_ROS1_V4_1_0_0* = 2738483588'u32
const PROFILE_ROS2_V3_0_0_0* = 570730689'u32
const PROFILE_ROS2_V4_SDK_4_6_5* = 200654840'u32
const PROFILE_ROS2_V4_4_6_5* = 1184024337'u32
const PROFILE_TCP4_1_0_0* = 29948543'u32
const PROFILE_TCP6_V3_1_0_0* = 928681657'u32
const PROFILE_TCP6_V4_4_6_5* = 203463102'u32
const PROFILE_VISION_0_0_0* = 1097253777'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST* = 9043073'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE* = 28441470'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST* = 32177694'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST* = 48299780'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE* = 55283760'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE* = 61836880'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST* = 63733464'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST* = 69891711'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST* = 78753926'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST* = 80366653'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST* = 81295057'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS* = 120001644'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST* = 144369512'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST* = 172943906'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT* = 190631043'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST* = 192690684'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST* = 195063432'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE* = 217152823'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE* = 272336390'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE* = 291894339'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST* = 306691645'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE* = 307830680'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3* = 330273489'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE* = 335992133'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE* = 355208381'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE* = 378281934'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST* = 387314565'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST* = 388774708'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE* = 407189145'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST* = 431419619'u32
const WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE* = 457600839'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST* = 477373489'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE* = 522320911'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE* = 531008595'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST* = 539761604'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE* = 553559182'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE* = 565522125'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE* = 570664824'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE* = 576706944'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST* = 595472316'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE* = 596949737'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE* = 610203524'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST* = 617552712'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST* = 621259579'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE* = 622616391'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE* = 631505717'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST* = 633691301'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST* = 654381005'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE* = 660950545'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE* = 669448377'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST* = 673189959'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE* = 674125851'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST* = 717149479'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST* = 724304046'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE* = 748835491'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST* = 749372105'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST* = 788419742'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST* = 791894204'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE* = 824773546'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE* = 856739846'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE* = 863656534'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE* = 881352601'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST* = 887424747'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST* = 897404920'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE* = 898549084'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE* = 970398271'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE* = 1001678167'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE* = 1044055650'u32
const WIRE_TYPE_STD_MSGS_MSG_HEADER* = 1051438685'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST* = 1053991615'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST* = 1082430533'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE* = 1086332206'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE* = 1094423857'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST* = 1100001144'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE* = 1112379804'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST* = 1122697913'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE* = 1127843338'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE* = 1157711681'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST* = 1186745506'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE* = 1190505230'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE* = 1211896151'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST* = 1215205333'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE* = 1241001267'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE* = 1245612131'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE* = 1249941950'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE* = 1262288411'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST* = 1274269094'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST* = 1325792849'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST* = 1336031518'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE* = 1344260786'u32
const WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT* = 1358257962'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST* = 1378552686'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE* = 1383486770'u32
const WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE* = 1385888647'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE* = 1403995258'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST* = 1440058985'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST* = 1460091938'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST* = 1465285635'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY* = 1468727807'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST* = 1475307339'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE* = 1478768800'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST* = 1512921026'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST* = 1520258264'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST* = 1526631293'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE* = 1547325666'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST* = 1567373401'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT* = 1571244019'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE* = 1574980082'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE* = 1584015239'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST* = 1602959164'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE* = 1613852214'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE* = 1656648377'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE* = 1659579408'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE* = 1661069995'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32* = 1666071670'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE* = 1674196052'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST* = 1689337323'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE* = 1691241103'u32
const WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE* = 1706268826'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE* = 1708474781'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE* = 1724298780'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST* = 1726949814'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST* = 1730998721'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST* = 1741538374'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE* = 1765842779'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST* = 1766476325'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE* = 1767656144'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE* = 1768452774'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST* = 1816824210'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST* = 1820942438'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST* = 1884994413'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE* = 1909381618'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE* = 1938841576'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST* = 1952075933'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE* = 1990999323'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST* = 2027839431'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE* = 2048151568'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE* = 2056258728'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT* = 2062206021'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION* = 2076999440'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST* = 2078656193'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE* = 2097204487'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE* = 2097344339'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE* = 2115233882'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST* = 2149806870'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE* = 2160891150'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE* = 2170570010'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY* = 2170580265'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST* = 2172559764'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE* = 2197258601'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST* = 2212243130'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST* = 2256213573'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE* = 2260270691'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST* = 2268780028'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST* = 2285739546'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH* = 2294980202'u32
const WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL* = 2310183869'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE* = 2317326045'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE* = 2321442939'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE* = 2330308279'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST* = 2338105386'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST* = 2338118335'u32
const WIRE_TYPE_SHAPE_MSGS_MSG_MESH* = 2377203833'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE* = 2433970742'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE* = 2442984773'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST* = 2449005200'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST* = 2450281071'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE* = 2494782935'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST* = 2499307893'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST* = 2499772590'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE* = 2552830760'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST* = 2564378642'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE* = 2564527705'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE* = 2580312184'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST* = 2586170131'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST* = 2586184218'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE* = 2593188527'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST* = 2639549209'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE* = 2645227634'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST* = 2658292627'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE* = 2659155601'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE* = 2665834548'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST* = 2667727771'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST* = 2673534702'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST* = 2704127891'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL* = 2709551861'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE* = 2719163274'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST* = 2728878210'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST* = 2743120866'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST* = 2747402748'u32
const WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME* = 2749373673'u32
const WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT* = 2766414990'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST* = 2772469970'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE* = 2780700222'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE* = 2806212504'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST* = 2808828535'u32
const WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE* = 2818941008'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE* = 2834269640'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST* = 2858169947'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE* = 2861265636'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE* = 2902768656'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST* = 2943645851'u32
const WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY* = 2960653970'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST* = 2967690644'u32
const WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST* = 2975255862'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE* = 2980966252'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE* = 3004001984'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE* = 3012858305'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE* = 3044920649'u32
const WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE* = 3059935537'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST* = 3086772871'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST* = 3086855492'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST* = 3123191449'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE* = 3138216395'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE* = 3163264105'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE* = 3180829560'u32
const WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE* = 3186201064'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST* = 3201024812'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE* = 3223095291'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE* = 3242965471'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST* = 3244087147'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE* = 3245479529'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST* = 3248632812'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST* = 3249660112'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE* = 3251624470'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE* = 3265482511'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST* = 3267164752'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE* = 3278885493'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST* = 3281140549'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST* = 3299913902'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST* = 3302257723'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST* = 3316298345'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE* = 3320695282'u32
const WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS* = 3359732348'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST* = 3387583818'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST* = 3397373359'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST* = 3452729374'u32
const WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY* = 3463828636'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE* = 3474546060'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE* = 3488061935'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE* = 3490289368'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE* = 3501400826'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON* = 3525738587'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST* = 3526533940'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION* = 3542516987'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST* = 3583421549'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE* = 3591787882'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST* = 3603617658'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO* = 3610239674'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE* = 3610316730'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST* = 3626445536'u32
const WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM* = 3634546013'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE* = 3637406015'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE* = 3640960548'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST* = 3648279700'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE* = 3669767010'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST* = 3677599985'u32
const WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY* = 3690838273'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST* = 3723914641'u32
const WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT* = 3732943991'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST* = 3761767401'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE* = 3775785935'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST* = 3775997998'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE* = 3779780052'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE* = 3790544423'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST* = 3824995553'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE* = 3871941986'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE* = 3879407998'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE* = 3880767487'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST* = 3956718404'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST* = 3957377878'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST* = 3975267712'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE* = 4001919069'u32
const WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID* = 4013926049'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST* = 4029205819'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE* = 4062109113'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST* = 4063344593'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE* = 4069416757'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE* = 4096859700'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST* = 4100064879'u32
const WIRE_TYPE_SHAPE_MSGS_MSG_PLANE* = 4102875366'u32
const WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK* = 4103457345'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST* = 4138367817'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST* = 4143945356'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE* = 4160936769'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE* = 4185395496'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST* = 4193700834'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST* = 4193882979'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST* = 4204300267'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE* = 4205074382'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST* = 4212686692'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE* = 4214013904'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST* = 4231576732'u32
const WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE* = 4249379589'u32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED* = 6'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED* = 1'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED* = 5'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING* = 3'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING* = 2'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED* = 4'i32
const CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED* = 3'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE* = 0'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED* = 1'i32
const CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID* = 2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED* = -5'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL* = -1'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS* = -2'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP* = -3'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED* = -4'i32
const CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL* = 0'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION* = 5'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION* = 4'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS* = 1'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS* = 2'i32
const CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS* = 3'i32
const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD* = 0'i32
const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND* = 2'i32
const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE* = 3'i32
const CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE* = 1'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX* = 1'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X* = 0'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y* = 1'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z* = 2'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE* = 4'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT* = 0'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS* = 1'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER* = 3'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT* = 0'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS* = 1'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM* = 5'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT* = 0'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE* = 2'i32
const CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS* = 0'i32

const OfficialRecordChunks = [
  ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,",
  ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,",
  ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,",
  ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,",
  ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,",
  ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,",
  ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,",
]
const RouteChunks = [
  ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,",
]
const FeedbackRouteChunks = [
  ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,",
]
const CommandRouteChunks = [
  ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,",
]

proc wrosChunkContains(chunks: openArray[string], name: string): bool =
  if name.len == 0: return false
  for k in 0 ..< name.len:
    if name[k] == ',': return false
  for ch in chunks:
    if ch.len < name.len + 2: continue
    for pos in 0 ..< ch.len - name.len - 1:
      if ch[pos] == ',' and ch[pos + 1 + name.len] == ',':
        var ok = true
        for k in 0 ..< name.len:
          if ch[pos + 1 + k] != name[k]:
            ok = false
            break
        if ok: return true
  false

proc hasOfficialRecord*(name: string): bool = wrosChunkContains(OfficialRecordChunks, name)
proc hasRoute*(endpoint: string): bool = wrosChunkContains(RouteChunks, endpoint)
proc routeRole*(endpoint: string): string =
  if wrosChunkContains(FeedbackRouteChunks, endpoint): return "feedback"
  if wrosChunkContains(CommandRouteChunks, endpoint): return "command"
  ""
proc agpPageCount*(totalLen: uint64, pageCap: uint32): uint64 =
  if totalLen == 0'u64 or pageCap == 0'u32: return 0'u64
  let c = uint64(pageCap)
  (totalLen - 1'u64) div c + 1'u64

proc rtOpName*(typeId: uint32): string =
  ""

type AgpPage* = object
  flags*: uint32
  totalLen*: uint64
  pageOffset*: uint32
  pageLen*: uint32
  payload*: seq[byte]

proc agpEncodePage*(flags: uint32, totalLen: uint64, pageOffset: uint32, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if uint64(payload.len) > 0xffffffff'u64: return 0
  if uint64(pageOffset) + uint64(payload.len) > totalLen: return 0
  if uint64(outBuf.len) < 24'u64 + uint64(payload.len): return 0
  outBuf[0] = 0x41'u8; outBuf[1] = 0x47'u8; outBuf[2] = 0x50'u8; outBuf[3] = 0x01'u8
  for i in 0 ..< 4: outBuf[4 + i] = uint8((flags shr (8 * i)) and 0xff'u32)
  for i in 0 ..< 8: outBuf[8 + i] = uint8((totalLen shr (8 * i)) and 0xff'u64)
  for i in 0 ..< 4: outBuf[16 + i] = uint8((pageOffset shr (8 * i)) and 0xff'u32)
  let plen = uint32(payload.len)
  for i in 0 ..< 4: outBuf[20 + i] = uint8((plen shr (8 * i)) and 0xff'u32)
  for i in 0 ..< payload.len: outBuf[24 + i] = payload[i]
  24 + payload.len

proc agpDecodePage*(frame: openArray[byte], pageOut: var AgpPage): bool =
  if frame.len < 24 or frame[0] != 0x41'u8 or frame[1] != 0x47'u8 or frame[2] != 0x50'u8 or frame[3] != 0x01'u8: return false
  var fl = 0'u32; var tl = 0'u64; var off = 0'u32; var pl = 0'u32
  for i in 0 ..< 4: fl = fl or (uint32(frame[4 + i]) shl (8 * i))
  for i in 0 ..< 8: tl = tl or (uint64(frame[8 + i]) shl (8 * i))
  for i in 0 ..< 4: off = off or (uint32(frame[16 + i]) shl (8 * i))
  for i in 0 ..< 4: pl = pl or (uint32(frame[20 + i]) shl (8 * i))
  if 24'u64 + uint64(pl) != uint64(frame.len): return false
  if uint64(off) + uint64(pl) > tl: return false
  var pay: seq[byte] = @[]
  for i in 24 ..< frame.len: pay.add(frame[i])
  pageOut = AgpPage(flags: fl, totalLen: tl, pageOffset: off, pageLen: pl, payload: pay)
  true

{.emit: "#include <stdint.h>".}
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.dobot.v1"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_dobot_version(void);""".}
proc rawVersionImpl(): uint32 {.importc: "uwrosv2_nim_plat_dobot_version", cdecl.}
proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.dobot.v1"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_dobot_profile(void);""".}
proc rawProfileImpl(): uint32 {.importc: "uwrosv2_nim_plat_dobot_profile", cdecl.}
proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.dobot.v1"), import_name("wire.encode"))) extern uint32_t uwrosv2_nim_plat_dobot_wire_encode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawEncodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_dobot_wire_encode", cdecl.}
proc rawEncode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawEncodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.dobot.v1"), import_name("wire.decode"))) extern uint32_t uwrosv2_nim_plat_dobot_wire_decode(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawDecodeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_dobot_wire_decode", cdecl.}
proc rawDecode*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawDecodeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.dobot.v1"), import_name("feedback.submit"))) extern uint32_t uwrosv2_nim_plat_dobot_feedback_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_dobot_feedback_submit", cdecl.}
proc rawFeedbackSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.dobot.v1"), import_name("feedback.take"))) extern uint32_t uwrosv2_nim_plat_dobot_feedback_take(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawFeedbackTakeImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_dobot_feedback_take", cdecl.}
proc rawFeedbackTake*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawFeedbackTakeImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.dobot.v1"), import_name("command.submit"))) extern uint32_t uwrosv2_nim_plat_dobot_command_submit(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandSubmitImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_dobot_command_submit", cdecl.}
proc rawCommandSubmit*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandSubmitImpl(a0, a1, a2, a3, a4, a5, a6)
{.emit: """__attribute__((import_module("uwvm_ros_v2.platform_extension.dobot.v1"), import_name("command.result"))) extern uint32_t uwrosv2_nim_plat_dobot_command_result(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}
proc rawCommandResultImpl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.importc: "uwrosv2_nim_plat_dobot_command_result", cdecl.}
proc rawCommandResult*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {.cdecl.} = rawCommandResultImpl(a0, a1, a2, a3, a4, a5, a6)

type
  ObservationRecord* = object
    wire: array[9, byte]
    positions: array[2, int]
    wireSize: int
    is_enable*: bool
    is_connected*: bool
  RobotClient* = object
    memoryIndex*: uint32
    capability*: uint64

proc sampleObservation*(): ObservationRecord =
  result.is_enable = false
  result.is_connected = true

proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =
  if data.len > recOut.wire.len: return false
  recOut.wireSize = data.len
  for i in 0 ..< data.len: recOut.wire[i] = data[i]
  var v_is_enable: bool
  if not read_is_enable(data, v_is_enable, addr recOut.positions[0]): return false
  recOut.is_enable = v_is_enable
  var v_is_connected: bool
  if not read_is_connected(data, v_is_connected, addr recOut.positions[1]): return false
  recOut.is_connected = v_is_connected
  return true

proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =
  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize
  if outBuf.len < size: return 0
  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]
  let at0 = if rec.wireSize == 0: 4 else: rec.positions[0]
  outBuf[at0] = if rec.is_enable: 1'u8 else: 0'u8
  let at1 = if rec.wireSize == 0: 5 else: rec.positions[1]
  outBuf[at1] = if rec.is_connected: 1'u8 else: 0'u8
  return size

proc driverEncodeCommand*(sequence: uint64, payload: openArray[byte], outBuf: var openArray[byte]): int =
  if outBuf.len < 8 or payload.len > outBuf.len - 8: return 0
  for i in 0 ..< 8: outBuf[i] = uint8((sequence shr (8 * i)) and 0xff'u64)
  for i in 0 ..< payload.len: outBuf[8 + i] = payload[i]
  return 8 + payload.len

proc driverDecodeFeedback*(frame: openArray[byte], seqOut: var uint64, payloadOut: var seq[byte]): bool =
  if frame.len < 8: return false
  var sq = 0'u64
  for i in 0 ..< 8: sq = sq or (uint64(frame[i]) shl (8 * i))
  seqOut = sq
  payloadOut = @[]
  for i in 8 ..< frame.len: payloadOut.add(frame[i])
  return true

proc initRobotClient*(memoryIndex: uint32 = 0'u32, capability: uint64 = 0'u64): RobotClient =
  RobotClient(memoryIndex: memoryIndex, capability: capability)

proc version*(c: RobotClient): uint32 = rawVersion()
proc profile*(c: RobotClient): uint32 = rawProfile()

proc encodeWire*(c: RobotClient, typeId: uint32, bigEndian: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if bigEndian: BigEndianCdrFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawEncode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc decodeWire*(c: RobotClient, typeId: uint32, rmwBuffer: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  let sel = uint64(typeId) or (if rmwBuffer: RmwBufferFlag else: 0'u64)
  if c.memoryIndex != 0: return 22
  rawDecode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc feedbackTake*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawFeedbackTake(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandSubmit*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandSubmit(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc commandResult*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  var dummy: array[1, byte] = [0'u8]
  writtenOut = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if c.memoryIndex != 0: return 22
  rawCommandResult(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))

proc submitCommandSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.commandSubmit(env[0 ..< n], dst, writtenOut)

proc submitFeedbackSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  if payload.len > 512: return 22'u32
  var env: array[520, byte]
  let n = driverEncodeCommand(seq, payload, env)
  if n <= 0: return 22'u32
  c.feedbackSubmit(env[0 ..< n], dst, writtenOut)

proc encodeObservationWire*(c: RobotClient, rec: ObservationRecord, typeId: uint32, bigEndian: bool, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var raw: array[9, byte]
  let n = encodeObservation(rec, raw)
  if n <= 0: return 22'u32
  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)

const DomainDof* = 6
const DomainControlHz* = 250'u32
const DOBOT_MODE_INIT* = 1'i32
const DOBOT_MODE_BRAKE_OPEN* = 2'i32
const DOBOT_MODE_POWEROFF* = 3'i32
const DOBOT_MODE_DISABLED* = 4'i32
const DOBOT_MODE_ENABLE* = 5'i32
const DOBOT_MODE_RUNNING* = 7'i32
const DOBOT_MODE_ERROR* = 9'i32
const DOBOT_SERVOJ_READY* = 1'i32

proc wrosReadI32Le(b: openArray[byte], off: int): int32 =
  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)
  cast[int32](u)

proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =
  let u = cast[uint32](v)
  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)
  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)

type
  DobotDashboardModeCmd* = object
    dashboardOpCode*: int32
    speedFactorPct*: int32
    payloadG*: int32
    userFrameIdx*: int32
    clearAlarmBit*: int32
  DobotMovJServoCmd* = object
    motionCmdCode*: int32
    axisIndex*: int32
    targetMdeg*: int32
    velRatioPct*: int32
    accRatioPct*: int32
  DobotToolIoCmd* = object
    toolDoIdx*: int32
    toolDoState*: int32
    toolAoMv*: int32
    collisionLvl*: int32
    suctionEnableBit*: int32
  DobotRealtimeTelemetry* = object
    robotModeCode*: int32
    errorStatusFlag*: int32
    speedScalingPct*: int32
    actualQMdeg*: int32
    toolDiMask*: int32
  DobotDashboardClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DobotMotionMoveClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DobotToolIoGripperClient* = object
    client*: RobotClient
    nextSeq*: uint64
  DobotRealtimeTelemetryClient* = object
    client*: RobotClient
    nextSeq*: uint64
  MujocoDriverResult* = object
    remoteStatus*: uint64
    bodyLen*: uint64
    echoedSeq*: uint64

proc sampleDobotDashboardModeCmd*(): DobotDashboardModeCmd =
  result.dashboardOpCode = 5'i32
  result.speedFactorPct = 60'i32
  result.payloadG = 1500'i32
  result.userFrameIdx = 0'i32
  result.clearAlarmBit = 1'i32

proc validate*(r: DobotDashboardModeCmd): bool =
  if r.dashboardOpCode < 1'i32 or r.dashboardOpCode > 11'i32: return false
  if r.speedFactorPct < 1'i32 or r.speedFactorPct > 100'i32: return false
  if r.payloadG < 0'i32 or r.payloadG > 20000'i32: return false
  if r.userFrameIdx < 0'i32 or r.userFrameIdx > 9'i32: return false
  if r.clearAlarmBit < 0'i32 or r.clearAlarmBit > 1'i32: return false
  true

proc encode*(r: DobotDashboardModeCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464993793'i32)
  wrosWriteI32Le(outBuf, 4, r.dashboardOpCode)
  wrosWriteI32Le(outBuf, 8, r.speedFactorPct)
  wrosWriteI32Le(outBuf, 12, r.payloadG)
  wrosWriteI32Le(outBuf, 16, r.userFrameIdx)
  wrosWriteI32Le(outBuf, 20, r.clearAlarmBit)
  24

proc decodeDobotDashboardModeCmd*(data: openArray[byte], recOut: var DobotDashboardModeCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464993793'i32: return false
  recOut.dashboardOpCode = wrosReadI32Le(data, 4)
  recOut.speedFactorPct = wrosReadI32Le(data, 8)
  recOut.payloadG = wrosReadI32Le(data, 12)
  recOut.userFrameIdx = wrosReadI32Le(data, 16)
  recOut.clearAlarmBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDobotMovJServoCmd*(): DobotMovJServoCmd =
  result.motionCmdCode = 1'i32
  result.axisIndex = 1'i32
  result.targetMdeg = 30000'i32
  result.velRatioPct = 50'i32
  result.accRatioPct = 45'i32

proc validate*(r: DobotMovJServoCmd): bool =
  if r.motionCmdCode < 0'i32 or r.motionCmdCode > 5'i32: return false
  if r.axisIndex < 0'i32 or r.axisIndex > 5'i32: return false
  if r.targetMdeg < -360000'i32 or r.targetMdeg > 360000'i32: return false
  if r.velRatioPct < 1'i32 or r.velRatioPct > 100'i32: return false
  if r.accRatioPct < 1'i32 or r.accRatioPct > 100'i32: return false
  true

proc encode*(r: DobotMovJServoCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464993794'i32)
  wrosWriteI32Le(outBuf, 4, r.motionCmdCode)
  wrosWriteI32Le(outBuf, 8, r.axisIndex)
  wrosWriteI32Le(outBuf, 12, r.targetMdeg)
  wrosWriteI32Le(outBuf, 16, r.velRatioPct)
  wrosWriteI32Le(outBuf, 20, r.accRatioPct)
  24

proc decodeDobotMovJServoCmd*(data: openArray[byte], recOut: var DobotMovJServoCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464993794'i32: return false
  recOut.motionCmdCode = wrosReadI32Le(data, 4)
  recOut.axisIndex = wrosReadI32Le(data, 8)
  recOut.targetMdeg = wrosReadI32Le(data, 12)
  recOut.velRatioPct = wrosReadI32Le(data, 16)
  recOut.accRatioPct = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDobotToolIoCmd*(): DobotToolIoCmd =
  result.toolDoIdx = 1'i32
  result.toolDoState = 1'i32
  result.toolAoMv = 5000'i32
  result.collisionLvl = 3'i32
  result.suctionEnableBit = 1'i32

proc validate*(r: DobotToolIoCmd): bool =
  if r.toolDoIdx < 0'i32 or r.toolDoIdx > 15'i32: return false
  if r.toolDoState < 0'i32 or r.toolDoState > 1'i32: return false
  if r.toolAoMv < 0'i32 or r.toolAoMv > 10000'i32: return false
  if r.collisionLvl < 0'i32 or r.collisionLvl > 5'i32: return false
  if r.suctionEnableBit < 0'i32 or r.suctionEnableBit > 1'i32: return false
  true

proc encode*(r: DobotToolIoCmd, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464993795'i32)
  wrosWriteI32Le(outBuf, 4, r.toolDoIdx)
  wrosWriteI32Le(outBuf, 8, r.toolDoState)
  wrosWriteI32Le(outBuf, 12, r.toolAoMv)
  wrosWriteI32Le(outBuf, 16, r.collisionLvl)
  wrosWriteI32Le(outBuf, 20, r.suctionEnableBit)
  24

proc decodeDobotToolIoCmd*(data: openArray[byte], recOut: var DobotToolIoCmd): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464993795'i32: return false
  recOut.toolDoIdx = wrosReadI32Le(data, 4)
  recOut.toolDoState = wrosReadI32Le(data, 8)
  recOut.toolAoMv = wrosReadI32Le(data, 12)
  recOut.collisionLvl = wrosReadI32Le(data, 16)
  recOut.suctionEnableBit = wrosReadI32Le(data, 20)
  recOut.validate()

proc sampleDobotRealtimeTelemetry*(): DobotRealtimeTelemetry =
  result.robotModeCode = 5'i32
  result.errorStatusFlag = 0'i32
  result.speedScalingPct = 60'i32
  result.actualQMdeg = 29980'i32
  result.toolDiMask = 3'i32

proc validate*(r: DobotRealtimeTelemetry): bool =
  if r.robotModeCode < 1'i32 or r.robotModeCode > 11'i32: return false
  if r.errorStatusFlag < 0'i32 or r.errorStatusFlag > 1'i32: return false
  if r.speedScalingPct < 0'i32 or r.speedScalingPct > 100'i32: return false
  if r.actualQMdeg < -360000'i32 or r.actualQMdeg > 360000'i32: return false
  if r.toolDiMask < 0'i32 or r.toolDiMask > 255'i32: return false
  true

proc encode*(r: DobotRealtimeTelemetry, outBuf: var openArray[byte]): int =
  if outBuf.len < 24 or not r.validate(): return 0
  wrosWriteI32Le(outBuf, 0, 1464993796'i32)
  wrosWriteI32Le(outBuf, 4, r.robotModeCode)
  wrosWriteI32Le(outBuf, 8, r.errorStatusFlag)
  wrosWriteI32Le(outBuf, 12, r.speedScalingPct)
  wrosWriteI32Le(outBuf, 16, r.actualQMdeg)
  wrosWriteI32Le(outBuf, 20, r.toolDiMask)
  24

proc decodeDobotRealtimeTelemetry*(data: openArray[byte], recOut: var DobotRealtimeTelemetry): bool =
  if data.len != 24 or wrosReadI32Le(data, 0) != 1464993796'i32: return false
  recOut.robotModeCode = wrosReadI32Le(data, 4)
  recOut.errorStatusFlag = wrosReadI32Le(data, 8)
  recOut.speedScalingPct = wrosReadI32Le(data, 12)
  recOut.actualQMdeg = wrosReadI32Le(data, 16)
  recOut.toolDiMask = wrosReadI32Le(data, 20)
  recOut.validate()

proc initDobotDashboardClient*(client: RobotClient): DobotDashboardClient =
  DobotDashboardClient(client: client, nextSeq: 1'u64)

proc enableAndClearError*(s: var DobotDashboardClient, cmd: DobotDashboardModeCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDobotMotionMoveClient*(client: RobotClient): DobotMotionMoveClient =
  DobotMotionMoveClient(client: client, nextSeq: 1'u64)

proc sendMovJOrServoJ*(s: var DobotMotionMoveClient, cmd: DobotMovJServoCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDobotToolIoGripperClient*(client: RobotClient): DobotToolIoGripperClient =
  DobotToolIoGripperClient(client: client, nextSeq: 1'u64)

proc setToolDigitalOutput*(s: var DobotToolIoGripperClient, cmd: DobotToolIoCmd, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitCommandSeq(seq, wire, dst, writtenOut)

proc initDobotRealtimeTelemetryClient*(client: RobotClient): DobotRealtimeTelemetryClient =
  DobotRealtimeTelemetryClient(client: client, nextSeq: 1'u64)

proc readRobotStatusPacket*(s: var DobotRealtimeTelemetryClient, cmd: DobotRealtimeTelemetry, dst: var openArray[byte], writtenOut: var uint64): uint32 =
  writtenOut = 0'u64
  var wire: array[24, byte]
  if encode(cmd, wire) != 24: return 22'u32
  let seq = s.nextSeq
  s.nextSeq += 1'u64
  s.client.submitFeedbackSeq(seq, wire, dst, writtenOut)

const NativeMethodChunks = [
  ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,",
]
const NativeGroupChunks = [
  ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,",
]
proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)
proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)
const MujocoSubmitBytes* = 288
const MujocoResultBytes* = 40
const MujocoStatusOutOfRange* = 13'u64
const MujocoNq* = 6
const MujocoNv* = 6
const MujocoNu* = 0
const MujocoDirectSteps* = 128
const MujocoSubmitTemplate288: array[288, byte] = [
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x08'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x01'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x13'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8,
  0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8, 0x6e'u8, 0x2e'u8, 0x70'u8, 0x6f'u8, 0x73'u8, 0x69'u8, 0x74'u8,
  0x69'u8, 0x6f'u8, 0x6e'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x24'u8,
  0xae'u8, 0x95'u8, 0x88'u8, 0x42'u8, 0x51'u8, 0x20'u8, 0xe8'u8, 0xf9'u8, 0x80'u8, 0x6a'u8, 0x7c'u8, 0xb1'u8,
  0x67'u8, 0x77'u8, 0x99'u8, 0xb1'u8, 0x4c'u8, 0xe7'u8, 0xd9'u8, 0x15'u8, 0xe8'u8, 0x2f'u8, 0xc3'u8, 0x3b'u8,
  0x7e'u8, 0xf6'u8, 0xb1'u8, 0x69'u8, 0x7e'u8, 0xbc'u8, 0xc4'u8, 0x19'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8, 0x6f'u8,
  0x6e'u8, 0x2e'u8, 0x72'u8, 0x61'u8, 0x64'u8, 0x69'u8, 0x61'u8, 0x6e'u8, 0x2e'u8, 0x6c'u8, 0x6f'u8, 0x67'u8,
  0x69'u8, 0x63'u8, 0x61'u8, 0x6c'u8, 0x20'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0xdd'u8, 0x64'u8, 0x8e'u8, 0xc1'u8, 0xe0'u8, 0x0b'u8, 0xb0'u8, 0xac'u8, 0x63'u8, 0x44'u8, 0x0e'u8, 0x21'u8,
  0x22'u8, 0xc9'u8, 0xe3'u8, 0xdc'u8, 0x9b'u8, 0xe9'u8, 0xe6'u8, 0x35'u8, 0xff'u8, 0x3b'u8, 0xb2'u8, 0xf7'u8,
  0x7c'u8, 0x8a'u8, 0x45'u8, 0x3a'u8, 0x20'u8, 0x04'u8, 0xaa'u8, 0x24'u8, 0x10'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x73'u8, 0x69'u8, 0x6d'u8, 0x75'u8, 0x6c'u8, 0x61'u8, 0x74'u8, 0x69'u8,
  0x6f'u8, 0x6e'u8, 0x2e'u8, 0x6a'u8, 0x6f'u8, 0x69'u8, 0x6e'u8, 0x74'u8, 0x04'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x6c'u8, 0x65'u8, 0x36'u8, 0x34'u8, 0x08'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8,
  0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8, 0x00'u8
]

proc wrosWriteU64Le(b: var openArray[byte], off: int, v: uint64) =
  for i in 0 ..< 8:
    b[off + i] = uint8((v shr (8 * i)) and 0xff'u64)

proc wrosReadU64Le(b: openArray[byte], off: int): uint64 =
  result = 0'u64
  for i in 0 ..< 8:
    result = result or (uint64(b[off + i]) shl (8 * i))

proc mujocoAdmitTargetMrad*(angleMrad: int32): bool =
  angleMrad >= -1000'i32 and angleMrad <= 1000'i32

proc mujocoComputePdMilli*(targetMrad, qposMrad, qvelMradS: int32): int32 =
  let diff = int64(targetMrad) - int64(qposMrad)
  let num = 2000'i64 * diff - 100'i64 * int64(qvelMradS)
  var q = num div 1000'i64
  if q > 1000'i64: q = 1000'i64
  if q < -1000'i64: q = -1000'i64
  int32(q)

proc mujocoEncodeDriverSubmit*(seq, deadlineNs: uint64, angleMrad: int32, outBuf: var openArray[byte]): int =
  if outBuf.len < 288 or not mujocoAdmitTargetMrad(angleMrad): return 0
  for i in 0 ..< 288: outBuf[i] = MujocoSubmitTemplate288[i]
  wrosWriteU64Le(outBuf, 0, seq)
  wrosWriteU64Le(outBuf, 8, deadlineNs)
  wrosWriteU64Le(outBuf, 32, seq)
  let ang = float64(angleMrad) / 1000.0
  let abits = cast[uint64](ang)
  wrosWriteU64Le(outBuf, 256, abits)
  wrosWriteU64Le(outBuf, 280, deadlineNs)
  288

proc mujocoDecodeDriverResult*(data: openArray[byte], resOut: var MujocoDriverResult): bool =
  if data.len < 24: return false
  resOut.remoteStatus = wrosReadU64Le(data, 0)
  resOut.bodyLen = wrosReadU64Le(data, 8)
  resOut.echoedSeq = wrosReadU64Le(data, 16)
  true
