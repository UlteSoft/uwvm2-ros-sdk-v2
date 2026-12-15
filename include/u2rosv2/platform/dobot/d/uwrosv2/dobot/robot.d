module uwrosv2.dobot.robot;
public import uwrosv2.dobot.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.dobot.v1";
enum uint DEFAULT_VERSION = 263685u;
enum uint DEFAULT_PROFILE_ID = 1184024337u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 294;
enum size_t PROFILE_COUNT = 14;
enum size_t OFFICIAL_RECORD_COUNT = 294;
enum size_t OFFICIAL_CONSTANT_COUNT = 40;
enum size_t ROUTE_COUNT = 1206;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 72;
enum size_t COMMAND_ROUTE_COUNT = 1134;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 16;
enum uint PROFILE_ATOM_SDK_0_0_0 = 1904563625u;
enum uint PROFILE_ATOM_0_0_0 = 2995682040u;
enum uint PROFILE_M1PRO_1_0_0 = 2937013493u;
enum uint PROFILE_MAGICIAN_0_0_0 = 3043431004u;
enum uint PROFILE_MG400_1_0_0 = 1144540664u;
enum uint PROFILE_ROS1_V3_1_0_0 = 1268151081u;
enum uint PROFILE_ROS1_V4_1_0_0 = 2738483588u;
enum uint PROFILE_ROS2_V3_0_0_0 = 570730689u;
enum uint PROFILE_ROS2_V4_SDK_4_6_5 = 200654840u;
enum uint PROFILE_ROS2_V4_4_6_5 = 1184024337u;
enum uint PROFILE_TCP4_1_0_0 = 29948543u;
enum uint PROFILE_TCP6_V3_1_0_0 = 928681657u;
enum uint PROFILE_TCP6_V4_4_6_5 = 203463102u;
enum uint PROFILE_VISION_0_0_0 = 1097253777u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST = 9043073u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = 28441470u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST = 32177694u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST = 48299780u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE = 55283760u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE = 61836880u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST = 63733464u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST = 69891711u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST = 78753926u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST = 80366653u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST = 81295057u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST = 144369512u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST = 172943906u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST = 192690684u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST = 195063432u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE = 217152823u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE = 272336390u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE = 291894339u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST = 306691645u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE = 307830680u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE = 335992133u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE = 355208381u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE = 378281934u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST = 387314565u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST = 388774708u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE = 407189145u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST = 431419619u;
enum uint WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = 457600839u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST = 477373489u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE = 522320911u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE = 531008595u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST = 539761604u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE = 553559182u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE = 565522125u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE = 570664824u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE = 576706944u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST = 595472316u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE = 596949737u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE = 610203524u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST = 617552712u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST = 621259579u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE = 622616391u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE = 631505717u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST = 633691301u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST = 654381005u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE = 660950545u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE = 669448377u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST = 673189959u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST = 717149479u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST = 724304046u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE = 748835491u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST = 749372105u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST = 788419742u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST = 791894204u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE = 824773546u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE = 863656534u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE = 881352601u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST = 887424747u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST = 897404920u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE = 898549084u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE = 970398271u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE = 1001678167u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE = 1044055650u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST = 1053991615u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE = 1086332206u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE = 1094423857u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST = 1100001144u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE = 1112379804u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST = 1122697913u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE = 1157711681u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST = 1186745506u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE = 1190505230u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE = 1211896151u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST = 1215205333u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE = 1241001267u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE = 1245612131u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE = 1249941950u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE = 1262288411u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST = 1274269094u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST = 1325792849u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST = 1336031518u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE = 1344260786u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = 1358257962u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST = 1378552686u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE = 1383486770u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = 1403995258u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST = 1440058985u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST = 1460091938u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST = 1465285635u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST = 1475307339u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE = 1478768800u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST = 1512921026u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST = 1520258264u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST = 1526631293u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE = 1547325666u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST = 1567373401u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = 1571244019u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE = 1574980082u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE = 1584015239u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST = 1602959164u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE = 1613852214u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE = 1656648377u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE = 1659579408u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE = 1661069995u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = 1666071670u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE = 1674196052u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST = 1689337323u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE = 1691241103u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = 1706268826u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE = 1708474781u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE = 1724298780u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST = 1726949814u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST = 1730998721u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST = 1741538374u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE = 1765842779u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST = 1766476325u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE = 1767656144u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE = 1768452774u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST = 1816824210u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST = 1820942438u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST = 1884994413u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE = 1909381618u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE = 1938841576u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST = 1952075933u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE = 1990999323u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST = 2027839431u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE = 2048151568u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE = 2056258728u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE = 2097204487u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE = 2097344339u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE = 2115233882u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST = 2149806870u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE = 2160891150u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE = 2170570010u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST = 2172559764u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE = 2197258601u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST = 2212243130u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST = 2256213573u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE = 2260270691u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST = 2268780028u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST = 2285739546u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = 2294980202u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL = 2310183869u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE = 2317326045u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE = 2321442939u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE = 2330308279u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST = 2338105386u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST = 2338118335u;
enum uint WIRE_TYPE_SHAPE_MSGS_MSG_MESH = 2377203833u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE = 2433970742u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE = 2442984773u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST = 2449005200u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST = 2450281071u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE = 2494782935u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST = 2499307893u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST = 2499772590u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE = 2552830760u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST = 2564378642u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE = 2564527705u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE = 2580312184u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST = 2586170131u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST = 2586184218u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE = 2593188527u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST = 2639549209u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE = 2645227634u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST = 2658292627u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE = 2659155601u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE = 2665834548u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST = 2667727771u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST = 2673534702u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST = 2704127891u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE = 2719163274u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST = 2743120866u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST = 2747402748u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = 2766414990u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST = 2772469970u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE = 2780700222u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE = 2806212504u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST = 2808828535u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE = 2834269640u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST = 2858169947u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE = 2861265636u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE = 2902768656u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST = 2943645851u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = 2960653970u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST = 2967690644u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE = 2980966252u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE = 3004001984u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE = 3012858305u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE = 3044920649u;
enum uint WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = 3059935537u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST = 3086772871u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST = 3086855492u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST = 3123191449u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE = 3138216395u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE = 3163264105u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE = 3180829560u;
enum uint WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = 3186201064u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST = 3201024812u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE = 3223095291u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE = 3242965471u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST = 3244087147u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE = 3245479529u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST = 3248632812u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST = 3249660112u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE = 3251624470u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE = 3265482511u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST = 3267164752u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE = 3278885493u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST = 3281140549u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST = 3299913902u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST = 3302257723u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST = 3316298345u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE = 3320695282u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS = 3359732348u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST = 3387583818u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST = 3397373359u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST = 3452729374u;
enum uint WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = 3463828636u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE = 3474546060u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE = 3488061935u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE = 3501400826u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = 3525738587u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST = 3526533940u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST = 3583421549u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE = 3591787882u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST = 3603617658u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE = 3610316730u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST = 3626445536u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE = 3640960548u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST = 3648279700u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE = 3669767010u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST = 3677599985u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST = 3723914641u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST = 3761767401u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE = 3775785935u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST = 3775997998u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE = 3779780052u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE = 3790544423u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST = 3824995553u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE = 3871941986u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE = 3879407998u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE = 3880767487u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST = 3956718404u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST = 3957377878u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST = 3975267712u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE = 4001919069u;
enum uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST = 4029205819u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE = 4062109113u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST = 4063344593u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE = 4069416757u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE = 4096859700u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST = 4100064879u;
enum uint WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = 4102875366u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST = 4138367817u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST = 4143945356u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE = 4160936769u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE = 4185395496u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST = 4193700834u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST = 4193882979u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST = 4204300267u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE = 4205074382u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST = 4212686692u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE = 4214013904u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST = 4231576732u;
enum uint WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE = 4249379589u;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
enum int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
enum int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
enum int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
enum int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
enum int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0;
enum int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2;
enum int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3;
enum int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2;
enum int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[7] chunks = [
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,",
        ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,",
        ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,",
        ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,",
        ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,",
        ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,",
        ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,"
    ];
    static immutable string[1] cmd = [
        ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_dobot_version();
    uint uwrosv2_d_plat_dobot_profile();
    uint uwrosv2_d_plat_dobot_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_dobot_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_dobot_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_dobot_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_dobot_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_dobot_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[9] wire;
    private size_t[2] positions;
    private size_t wireSize;
    bool is_enable;
    bool is_connected;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.is_enable = false;
        rec.is_connected = true;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_is_enable(data, rec.is_enable, &rec.positions[0])) return false;
        if (!read_is_connected(data, rec.is_connected, &rec.positions[1])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 4;
        outBuf[at0] = is_enable ? cast(ubyte)1 : cast(ubyte)0;
        size_t at1 = wireSize ? positions[1] : 5;
        outBuf[at1] = is_connected ? cast(ubyte)1 : cast(ubyte)0;
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_dobot_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_dobot_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_dobot_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_dobot_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_dobot_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_dobot_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_dobot_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_dobot_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[9] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 6;
enum uint DOMAIN_CONTROL_HZ = 250u;
enum int DOBOT_MODE_INIT = 1;
enum int DOBOT_MODE_BRAKE_OPEN = 2;
enum int DOBOT_MODE_POWEROFF = 3;
enum int DOBOT_MODE_DISABLED = 4;
enum int DOBOT_MODE_ENABLE = 5;
enum int DOBOT_MODE_RUNNING = 7;
enum int DOBOT_MODE_ERROR = 9;
enum int DOBOT_SERVOJ_READY = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct DobotDashboardModeCmd {
    enum int MAGIC = 1464993793;
    int dashboardOpCode;
    int speedFactorPct;
    int payloadG;
    int userFrameIdx;
    int clearAlarmBit;
    @nogc nothrow static DobotDashboardModeCmd sample() {
        DobotDashboardModeCmd r;
        r.dashboardOpCode = 5;
        r.speedFactorPct = 60;
        r.payloadG = 1500;
        r.userFrameIdx = 0;
        r.clearAlarmBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (dashboardOpCode < 1 || dashboardOpCode > 11) return false;
        if (speedFactorPct < 1 || speedFactorPct > 100) return false;
        if (payloadG < 0 || payloadG > 20000) return false;
        if (userFrameIdx < 0 || userFrameIdx > 9) return false;
        if (clearAlarmBit < 0 || clearAlarmBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, dashboardOpCode);
        wrosWriteI32Le(outBuf, 8, speedFactorPct);
        wrosWriteI32Le(outBuf, 12, payloadG);
        wrosWriteI32Le(outBuf, 16, userFrameIdx);
        wrosWriteI32Le(outBuf, 20, clearAlarmBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DobotDashboardModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.dashboardOpCode = wrosReadI32Le(data, 4);
        outRec.speedFactorPct = wrosReadI32Le(data, 8);
        outRec.payloadG = wrosReadI32Le(data, 12);
        outRec.userFrameIdx = wrosReadI32Le(data, 16);
        outRec.clearAlarmBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DobotMovJServoCmd {
    enum int MAGIC = 1464993794;
    int motionCmdCode;
    int axisIndex;
    int targetMdeg;
    int velRatioPct;
    int accRatioPct;
    @nogc nothrow static DobotMovJServoCmd sample() {
        DobotMovJServoCmd r;
        r.motionCmdCode = 1;
        r.axisIndex = 1;
        r.targetMdeg = 30000;
        r.velRatioPct = 50;
        r.accRatioPct = 45;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (motionCmdCode < 0 || motionCmdCode > 5) return false;
        if (axisIndex < 0 || axisIndex > 5) return false;
        if (targetMdeg < -360000 || targetMdeg > 360000) return false;
        if (velRatioPct < 1 || velRatioPct > 100) return false;
        if (accRatioPct < 1 || accRatioPct > 100) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, motionCmdCode);
        wrosWriteI32Le(outBuf, 8, axisIndex);
        wrosWriteI32Le(outBuf, 12, targetMdeg);
        wrosWriteI32Le(outBuf, 16, velRatioPct);
        wrosWriteI32Le(outBuf, 20, accRatioPct);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DobotMovJServoCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.motionCmdCode = wrosReadI32Le(data, 4);
        outRec.axisIndex = wrosReadI32Le(data, 8);
        outRec.targetMdeg = wrosReadI32Le(data, 12);
        outRec.velRatioPct = wrosReadI32Le(data, 16);
        outRec.accRatioPct = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DobotToolIoCmd {
    enum int MAGIC = 1464993795;
    int toolDoIdx;
    int toolDoState;
    int toolAoMv;
    int collisionLvl;
    int suctionEnableBit;
    @nogc nothrow static DobotToolIoCmd sample() {
        DobotToolIoCmd r;
        r.toolDoIdx = 1;
        r.toolDoState = 1;
        r.toolAoMv = 5000;
        r.collisionLvl = 3;
        r.suctionEnableBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (toolDoIdx < 0 || toolDoIdx > 15) return false;
        if (toolDoState < 0 || toolDoState > 1) return false;
        if (toolAoMv < 0 || toolAoMv > 10000) return false;
        if (collisionLvl < 0 || collisionLvl > 5) return false;
        if (suctionEnableBit < 0 || suctionEnableBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, toolDoIdx);
        wrosWriteI32Le(outBuf, 8, toolDoState);
        wrosWriteI32Le(outBuf, 12, toolAoMv);
        wrosWriteI32Le(outBuf, 16, collisionLvl);
        wrosWriteI32Le(outBuf, 20, suctionEnableBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DobotToolIoCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.toolDoIdx = wrosReadI32Le(data, 4);
        outRec.toolDoState = wrosReadI32Le(data, 8);
        outRec.toolAoMv = wrosReadI32Le(data, 12);
        outRec.collisionLvl = wrosReadI32Le(data, 16);
        outRec.suctionEnableBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DobotRealtimeTelemetry {
    enum int MAGIC = 1464993796;
    int robotModeCode;
    int errorStatusFlag;
    int speedScalingPct;
    int actualQMdeg;
    int toolDiMask;
    @nogc nothrow static DobotRealtimeTelemetry sample() {
        DobotRealtimeTelemetry r;
        r.robotModeCode = 5;
        r.errorStatusFlag = 0;
        r.speedScalingPct = 60;
        r.actualQMdeg = 29980;
        r.toolDiMask = 3;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (robotModeCode < 1 || robotModeCode > 11) return false;
        if (errorStatusFlag < 0 || errorStatusFlag > 1) return false;
        if (speedScalingPct < 0 || speedScalingPct > 100) return false;
        if (actualQMdeg < -360000 || actualQMdeg > 360000) return false;
        if (toolDiMask < 0 || toolDiMask > 255) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, robotModeCode);
        wrosWriteI32Le(outBuf, 8, errorStatusFlag);
        wrosWriteI32Le(outBuf, 12, speedScalingPct);
        wrosWriteI32Le(outBuf, 16, actualQMdeg);
        wrosWriteI32Le(outBuf, 20, toolDiMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out DobotRealtimeTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.robotModeCode = wrosReadI32Le(data, 4);
        outRec.errorStatusFlag = wrosReadI32Le(data, 8);
        outRec.speedScalingPct = wrosReadI32Le(data, 12);
        outRec.actualQMdeg = wrosReadI32Le(data, 16);
        outRec.toolDiMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct DobotDashboardClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint enableAndClearError(ref const DobotDashboardModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DobotMotionMoveClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendMovJOrServoJ(ref const DobotMovJServoCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DobotToolIoGripperClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint setToolDigitalOutput(ref const DobotToolIoCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct DobotRealtimeTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint readRobotStatusPacket(ref const DobotRealtimeTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "urdf/cr16_robot.urdf";
enum string MUJOCO_JOINT = "joint1";
enum string MUJOCO_ACTUATOR = "";
enum string MUJOCO_ACTUATION = "urdf-joint-effort";
enum size_t MUJOCO_NQ = 6;
enum size_t MUJOCO_NV = 6;
enum size_t MUJOCO_NU = 0;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    ];
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
