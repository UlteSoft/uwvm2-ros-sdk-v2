/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for dobot. */
import * as obs from "./observation.mjs";

export const EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.dobot.v1";
export const DEFAULT_VERSION = 263685;
export const DEFAULT_PROFILE_ID = 1184024337;
export const HAS_PROFILE = true;
export const HAS_RT = false;
export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;
export const RMW_BUFFER_FLAG = 1n << 33n;
export const PROFILE_COUNT = 14;
export const WIRE_TYPE_COUNT = 294;
export const OFFICIAL_RECORD_COUNT = 294;
export const OFFICIAL_CONSTANT_COUNT = 40;
export const ROUTE_COUNT = 1206;
export const ROUTE_SAMPLE_COUNT = 16;
export const FEEDBACK_ROUTE_COUNT = 72;
export const COMMAND_ROUTE_COUNT = 1134;
export const RT_OP_COUNT = 0;
export const NATIVE_METHOD_COUNT = 16;

export const Profiles = Object.freeze({
    PROFILE_ATOM_SDK_0_0_0: 1904563625,
    PROFILE_ATOM_0_0_0: 2995682040,
    PROFILE_M1PRO_1_0_0: 2937013493,
    PROFILE_MAGICIAN_0_0_0: 3043431004,
    PROFILE_MG400_1_0_0: 1144540664,
    PROFILE_ROS1_V3_1_0_0: 1268151081,
    PROFILE_ROS1_V4_1_0_0: 2738483588,
    PROFILE_ROS2_V3_0_0_0: 570730689,
    PROFILE_ROS2_V4_SDK_4_6_5: 200654840,
    PROFILE_ROS2_V4_4_6_5: 1184024337,
    PROFILE_TCP4_1_0_0: 29948543,
    PROFILE_TCP6_V3_1_0_0: 928681657,
    PROFILE_TCP6_V4_4_6_5: 203463102,
    PROFILE_VISION_0_0_0: 1097253777,
});

export const WireTypes = Object.freeze({
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST: 9043073,
    WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE: 28441470,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST: 32177694,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST: 48299780,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE: 55283760,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE: 61836880,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST: 63733464,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST: 69891711,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST: 78753926,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST: 80366653,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST: 81295057,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS: 120001644,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST: 144369512,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST: 172943906,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT: 190631043,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST: 192690684,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST: 195063432,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE: 217152823,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE: 272336390,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE: 291894339,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST: 306691645,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE: 307830680,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3: 330273489,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE: 335992133,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE: 355208381,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE: 378281934,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST: 387314565,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST: 388774708,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE: 407189145,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST: 431419619,
    WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE: 457600839,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST: 477373489,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE: 522320911,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE: 531008595,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST: 539761604,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE: 553559182,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE: 565522125,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE: 570664824,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE: 576706944,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST: 595472316,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE: 596949737,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE: 610203524,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST: 617552712,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST: 621259579,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE: 622616391,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE: 631505717,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST: 633691301,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST: 654381005,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE: 660950545,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE: 669448377,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST: 673189959,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE: 674125851,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST: 717149479,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST: 724304046,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE: 748835491,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST: 749372105,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST: 788419742,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST: 791894204,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE: 824773546,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE: 856739846,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE: 863656534,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE: 881352601,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST: 887424747,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST: 897404920,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE: 898549084,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE: 970398271,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE: 1001678167,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE: 1044055650,
    WIRE_TYPE_STD_MSGS_MSG_HEADER: 1051438685,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST: 1053991615,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST: 1082430533,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE: 1086332206,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE: 1094423857,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST: 1100001144,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE: 1112379804,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST: 1122697913,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE: 1127843338,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE: 1157711681,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST: 1186745506,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE: 1190505230,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE: 1211896151,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST: 1215205333,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE: 1241001267,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE: 1245612131,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE: 1249941950,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE: 1262288411,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST: 1274269094,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST: 1325792849,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST: 1336031518,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE: 1344260786,
    WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT: 1358257962,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST: 1378552686,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE: 1383486770,
    WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE: 1385888647,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE: 1403995258,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST: 1440058985,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST: 1460091938,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST: 1465285635,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY: 1468727807,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST: 1475307339,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE: 1478768800,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST: 1512921026,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST: 1520258264,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST: 1526631293,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE: 1547325666,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST: 1567373401,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT: 1571244019,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE: 1574980082,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE: 1584015239,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST: 1602959164,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE: 1613852214,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE: 1656648377,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE: 1659579408,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE: 1661069995,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32: 1666071670,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE: 1674196052,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST: 1689337323,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE: 1691241103,
    WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE: 1706268826,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE: 1708474781,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE: 1724298780,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST: 1726949814,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST: 1730998721,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST: 1741538374,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE: 1765842779,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST: 1766476325,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE: 1767656144,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE: 1768452774,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST: 1816824210,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST: 1820942438,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST: 1884994413,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE: 1909381618,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE: 1938841576,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST: 1952075933,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE: 1990999323,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST: 2027839431,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE: 2048151568,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE: 2056258728,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT: 2062206021,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION: 2076999440,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST: 2078656193,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE: 2097204487,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE: 2097344339,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE: 2115233882,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST: 2149806870,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE: 2160891150,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE: 2170570010,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY: 2170580265,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST: 2172559764,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE: 2197258601,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST: 2212243130,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST: 2256213573,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE: 2260270691,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST: 2268780028,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST: 2285739546,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH: 2294980202,
    WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL: 2310183869,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE: 2317326045,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE: 2321442939,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE: 2330308279,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST: 2338105386,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST: 2338118335,
    WIRE_TYPE_SHAPE_MSGS_MSG_MESH: 2377203833,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE: 2433970742,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE: 2442984773,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST: 2449005200,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST: 2450281071,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE: 2494782935,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST: 2499307893,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST: 2499772590,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE: 2552830760,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST: 2564378642,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE: 2564527705,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE: 2580312184,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST: 2586170131,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST: 2586184218,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE: 2593188527,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST: 2639549209,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE: 2645227634,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST: 2658292627,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE: 2659155601,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE: 2665834548,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST: 2667727771,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST: 2673534702,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST: 2704127891,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL: 2709551861,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE: 2719163274,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST: 2728878210,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST: 2743120866,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST: 2747402748,
    WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME: 2749373673,
    WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT: 2766414990,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST: 2772469970,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE: 2780700222,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE: 2806212504,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST: 2808828535,
    WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE: 2818941008,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE: 2834269640,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST: 2858169947,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE: 2861265636,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE: 2902768656,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST: 2943645851,
    WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY: 2960653970,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST: 2967690644,
    WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST: 2975255862,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE: 2980966252,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE: 3004001984,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE: 3012858305,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE: 3044920649,
    WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE: 3059935537,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST: 3086772871,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST: 3086855492,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST: 3123191449,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE: 3138216395,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE: 3163264105,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE: 3180829560,
    WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE: 3186201064,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST: 3201024812,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE: 3223095291,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE: 3242965471,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST: 3244087147,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE: 3245479529,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST: 3248632812,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST: 3249660112,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE: 3251624470,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE: 3265482511,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST: 3267164752,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE: 3278885493,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST: 3281140549,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST: 3299913902,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST: 3302257723,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST: 3316298345,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE: 3320695282,
    WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS: 3359732348,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST: 3387583818,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST: 3397373359,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST: 3452729374,
    WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY: 3463828636,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE: 3474546060,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE: 3488061935,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE: 3490289368,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE: 3501400826,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON: 3525738587,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST: 3526533940,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION: 3542516987,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST: 3583421549,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE: 3591787882,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST: 3603617658,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO: 3610239674,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE: 3610316730,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST: 3626445536,
    WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM: 3634546013,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE: 3637406015,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE: 3640960548,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST: 3648279700,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE: 3669767010,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST: 3677599985,
    WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY: 3690838273,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST: 3723914641,
    WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT: 3732943991,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST: 3761767401,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE: 3775785935,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST: 3775997998,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE: 3779780052,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE: 3790544423,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST: 3824995553,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE: 3871941986,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE: 3879407998,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE: 3880767487,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST: 3956718404,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST: 3957377878,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST: 3975267712,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE: 4001919069,
    WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID: 4013926049,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST: 4029205819,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE: 4062109113,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST: 4063344593,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE: 4069416757,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE: 4096859700,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST: 4100064879,
    WIRE_TYPE_SHAPE_MSGS_MSG_PLANE: 4102875366,
    WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK: 4103457345,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST: 4138367817,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST: 4143945356,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE: 4160936769,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE: 4185395496,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST: 4193700834,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST: 4193882979,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST: 4204300267,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE: 4205074382,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST: 4212686692,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE: 4214013904,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST: 4231576732,
    WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE: 4249379589,
});

export const OfficialConstants = Object.freeze({
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED: 6,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED: 1,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED: 5,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING: 3,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING: 2,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED: 4,
    CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED: 3,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE: 0,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED: 1,
    CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID: 2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED: -5,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL: -1,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS: -2,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP: -3,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED: -4,
    CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL: 0,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION: 5,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION: 4,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS: 1,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS: 2,
    CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS: 3,
    CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD: 0,
    CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND: 2,
    CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE: 3,
    CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE: 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX: 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X: 0,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y: 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z: 2,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE: 4,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT: 0,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS: 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER: 3,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT: 0,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS: 1,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM: 5,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT: 0,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE: 2,
    CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS: 0,
});

export const OFFICIAL_RECORDS = Object.freeze([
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
]);
export const ROUTES = Object.freeze([
    "/amr/state", "/emergency/state", "/hands/state", "/lower/state",
    "/main/nodes/state", "/posctl/state", "/algs/GetFsmId", "/algs/ReloadArmSkillsData",
    "/algs/SendActionMapping", "/algs/SetControlMode", "/algs/SetFsmId", "/algs/SetVel",
    "/algs/executeAction", "/gcontrol/AMRNavigateToTag", "/amr/cmd", "/clear/errors"
]);
export const FEEDBACK_ROUTES = Object.freeze([
    "/amr/state", "/emergency/state", "/hands/state", "/lower/state",
    "/main/nodes/state", "/posctl/state"
]);
export const COMMAND_ROUTES = Object.freeze([
    "/algs/GetFsmId", "/algs/ReloadArmSkillsData", "/algs/SendActionMapping", "/algs/SetControlMode",
    "/algs/SetFsmId", "/algs/SetVel", "/algs/executeAction", "/gcontrol/AMRNavigateToTag",
    "/amr/cmd", "/clear/errors"
]);
export const RT_OPERATIONS = Object.freeze({
});
const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);
const ROUTE_SET = new Set(ROUTES);
const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);
const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);
export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }
export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }
export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? "feedback" : (COMMAND_ROUTE_SET.has(endpoint) ? "command" : null); }
function _asU64(v) { return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }
export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }
export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }

const _dummyBuf1 = new ArrayBuffer(1);
const _wBuf8 = new ArrayBuffer(8);
const _wU8 = new Uint8Array(_wBuf8);
const _wView8 = new DataView(_wBuf8);

export class AgpPage {
    static encode(flags, totalLen, pageOffset, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;
        const pay = payload instanceof Uint8Array ? payload : null;
        const plen = pay ? pay.length : 0;
        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;
        const tl = _asU64(totalLen);
        if (tl === null) return -1;
        const off = pageOffset >>> 0;
        if (BigInt(off) + BigInt(plen) > tl) return -1;
        const need = 24 + plen;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;
        const fl = flags >>> 0;
        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;
        _wView8.setBigUint64(0, tl, true);
        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];
        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];
        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;
        const pl = plen >>> 0;
        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;
        if (pay && plen > 0) out.set(pay, 24);
        return need;
    }
    static decode(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;
        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;
        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;
        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);
        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;
        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;
        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;
        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };
    }
}

export const SAMPLE_FRAME = new Uint8Array([0x00, 0x01, 0x00, 0x00, 0x00, 0x01]);
const _OBS_REQS = [[0, 0], [1, 0]];

const _originals = new WeakMap();
export class ObservationRecord {
    constructor(init = {}) {
        this.is_enable = init.is_enable !== undefined ? init.is_enable : false;
        this.is_connected = init.is_connected !== undefined ? init.is_connected : true;
    }

    static sample() {
        return new ObservationRecord();
    }

    static decode(data) {
        if (!(data instanceof Uint8Array)) return null;
        data = Uint8Array.from(data);
        const positions = [];
        const res = obs.projectBatchObs(data, _OBS_REQS, positions);
        if (!res) return null;
        const rec = Object.create(ObservationRecord.prototype);
        _originals.set(rec, {data, positions});
        rec.is_enable = res[0];
        rec.is_connected = res[1];
        return rec;
    }

    encode(out) {
        const saved = _originals.get(this);
        const wire = saved ? saved.data : SAMPLE_FRAME;
        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;
        out.set(wire);
        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);
        const [pos0, le0] = saved ? saved.positions[0] : [4, true];
        view.setUint8(pos0, this.is_enable ? 1 : 0, le0);
        const [pos1, le1] = saved ? saved.positions[1] : [5, true];
        view.setUint8(pos1, this.is_connected ? 1 : 0, le1);
        return wire.length;
    }
}

export class DriverEnvelope {
    static encodeCommand(sequence, payload, out) {
        if (payload != null && !(payload instanceof Uint8Array)) return -1;
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const need = 8 + p.length;
        if (!(out instanceof Uint8Array) || out.length < need) return -1;
        const seq = _asU64(sequence);
        if (seq === null) return -1;
        _wView8.setBigUint64(0, seq, true);
        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];
        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];
        out.set(p, 8);
        return need;
    }

    static decodeFeedback(frame) {
        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;
        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;
        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;
        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };
    }
}

const indexedOps = new Set(["dobot.wire.encode", "dobot.wire.decode", "dobot.feedback.submit", "dobot.feedback.take", "dobot.command.submit", "dobot.command.result"]);
export function callRawAt(opName, key, memory, input, size, output, capacity, written) {
    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;
    for (const x of [key, input, size, output, capacity, written])
        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;
    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;
    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);
}

function callRawIo(opName, arg0, memoryIndex, src, dst) {
    if (memoryIndex !== 0) return { status: 22, written: 0 };
    const sLen = src instanceof Uint8Array ? src.byteLength : 0;
    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;
    let sBuf = _dummyBuf1;
    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }
    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;
    _wView8.setBigUint64(0, 0n, true);
    const fn = globalThis.wros.raw[opName];
    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));
    const got = Number(_wView8.getBigUint64(0, true));
    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);
    return { status: st, written: got };
}

export class RobotClient {
    constructor(memoryIndex = 0, capability = 0n) {
        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');
        this.memoryIndex = memoryIndex;
        this.capability = BigInt(capability);
    }

    version() { return globalThis.wros.raw["dobot.version"](); }
    profile() { return globalThis.wros.raw["dobot.profile"](); }

    encodeWire(typeId, bigEndian, src, dst) {
        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);
        return callRawIo("dobot.wire.encode", sel, this.memoryIndex, src, dst);
    }

    decodeWire(typeId, rmwBuffer, src, dst) {
        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);
        return callRawIo("dobot.wire.decode", sel, this.memoryIndex, src, dst);
    }
    feedbackSubmit(req, dst) { return callRawIo("dobot.feedback.submit", this.capability, this.memoryIndex, req, dst); }
    feedbackTake(req, dst) { return callRawIo("dobot.feedback.take", this.capability, this.memoryIndex, req, dst); }
    commandSubmit(req, dst) { return callRawIo("dobot.command.submit", this.capability, this.memoryIndex, req, dst); }
    commandResult(req, dst) { return callRawIo("dobot.command.result", this.capability, this.memoryIndex, req, dst); }
    decodeObservation(data) { return ObservationRecord.decode(data); }
    encodeObservation(rec, out) { return rec.encode(out); }
    submitCommandSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.commandSubmit(env, dst);
    }
    submitFeedbackSeq(seq, payload, dst) {
        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };
        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);
        const env = new Uint8Array(8 + p.length);
        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };
        return this.feedbackSubmit(env, dst);
    }
    encodeObservationWire(rec, typeId, bigEndian, dst) {
        if (!rec) return { status: 22, written: 0 };
        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);
        const n = rec.encode(raw);
        if (n <= 0) return { status: 22, written: 0 };
        return this.encodeWire(typeId, bigEndian, raw, dst);
    }
}

export const DOMAIN_DOF = 6;
export const DOMAIN_CONTROL_HZ = 250;
export const DomainEnums = Object.freeze({
    DOBOT_MODE_INIT: 1,
    DOBOT_MODE_BRAKE_OPEN: 2,
    DOBOT_MODE_POWEROFF: 3,
    DOBOT_MODE_DISABLED: 4,
    DOBOT_MODE_ENABLE: 5,
    DOBOT_MODE_RUNNING: 7,
    DOBOT_MODE_ERROR: 9,
    DOBOT_SERVOJ_READY: 1,
});

export class DobotDashboardModeCmd {
    constructor(init = {}) {
        this.dashboardOpCode = init.dashboardOpCode !== undefined ? init.dashboardOpCode : 5;
        this.speedFactorPct = init.speedFactorPct !== undefined ? init.speedFactorPct : 60;
        this.payloadG = init.payloadG !== undefined ? init.payloadG : 1500;
        this.userFrameIdx = init.userFrameIdx !== undefined ? init.userFrameIdx : 0;
        this.clearAlarmBit = init.clearAlarmBit !== undefined ? init.clearAlarmBit : 1;
    }
    static sample() { return new DobotDashboardModeCmd(); }
    validate() {
        if (!Number.isInteger(this.dashboardOpCode) || this.dashboardOpCode < 1 || this.dashboardOpCode > 11) return false;
        if (!Number.isInteger(this.speedFactorPct) || this.speedFactorPct < 1 || this.speedFactorPct > 100) return false;
        if (!Number.isInteger(this.payloadG) || this.payloadG < 0 || this.payloadG > 20000) return false;
        if (!Number.isInteger(this.userFrameIdx) || this.userFrameIdx < 0 || this.userFrameIdx > 9) return false;
        if (!Number.isInteger(this.clearAlarmBit) || this.clearAlarmBit < 0 || this.clearAlarmBit > 1) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 1; out[1] = 8; out[2] = 82; out[3] = 87;
        const v0 = this.dashboardOpCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.speedFactorPct | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.payloadG | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.userFrameIdx | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.clearAlarmBit | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464993793) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 11) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 1 || v1 > 100) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 20000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 9) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1) return null;
        const r = Object.create(DobotDashboardModeCmd.prototype);
        r.dashboardOpCode = v0;
        r.speedFactorPct = v1;
        r.payloadG = v2;
        r.userFrameIdx = v3;
        r.clearAlarmBit = v4;
        return r;
    }
}

export class DobotMovJServoCmd {
    constructor(init = {}) {
        this.motionCmdCode = init.motionCmdCode !== undefined ? init.motionCmdCode : 1;
        this.axisIndex = init.axisIndex !== undefined ? init.axisIndex : 1;
        this.targetMdeg = init.targetMdeg !== undefined ? init.targetMdeg : 30000;
        this.velRatioPct = init.velRatioPct !== undefined ? init.velRatioPct : 50;
        this.accRatioPct = init.accRatioPct !== undefined ? init.accRatioPct : 45;
    }
    static sample() { return new DobotMovJServoCmd(); }
    validate() {
        if (!Number.isInteger(this.motionCmdCode) || this.motionCmdCode < 0 || this.motionCmdCode > 5) return false;
        if (!Number.isInteger(this.axisIndex) || this.axisIndex < 0 || this.axisIndex > 5) return false;
        if (!Number.isInteger(this.targetMdeg) || this.targetMdeg < -360000 || this.targetMdeg > 360000) return false;
        if (!Number.isInteger(this.velRatioPct) || this.velRatioPct < 1 || this.velRatioPct > 100) return false;
        if (!Number.isInteger(this.accRatioPct) || this.accRatioPct < 1 || this.accRatioPct > 100) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 2; out[1] = 8; out[2] = 82; out[3] = 87;
        const v0 = this.motionCmdCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.axisIndex | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.targetMdeg | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.velRatioPct | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.accRatioPct | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464993794) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 5) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 5) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < -360000 || v2 > 360000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 1 || v3 > 100) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 1 || v4 > 100) return null;
        const r = Object.create(DobotMovJServoCmd.prototype);
        r.motionCmdCode = v0;
        r.axisIndex = v1;
        r.targetMdeg = v2;
        r.velRatioPct = v3;
        r.accRatioPct = v4;
        return r;
    }
}

export class DobotToolIoCmd {
    constructor(init = {}) {
        this.toolDoIdx = init.toolDoIdx !== undefined ? init.toolDoIdx : 1;
        this.toolDoState = init.toolDoState !== undefined ? init.toolDoState : 1;
        this.toolAoMv = init.toolAoMv !== undefined ? init.toolAoMv : 5000;
        this.collisionLvl = init.collisionLvl !== undefined ? init.collisionLvl : 3;
        this.suctionEnableBit = init.suctionEnableBit !== undefined ? init.suctionEnableBit : 1;
    }
    static sample() { return new DobotToolIoCmd(); }
    validate() {
        if (!Number.isInteger(this.toolDoIdx) || this.toolDoIdx < 0 || this.toolDoIdx > 15) return false;
        if (!Number.isInteger(this.toolDoState) || this.toolDoState < 0 || this.toolDoState > 1) return false;
        if (!Number.isInteger(this.toolAoMv) || this.toolAoMv < 0 || this.toolAoMv > 10000) return false;
        if (!Number.isInteger(this.collisionLvl) || this.collisionLvl < 0 || this.collisionLvl > 5) return false;
        if (!Number.isInteger(this.suctionEnableBit) || this.suctionEnableBit < 0 || this.suctionEnableBit > 1) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 3; out[1] = 8; out[2] = 82; out[3] = 87;
        const v0 = this.toolDoIdx | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.toolDoState | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.toolAoMv | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.collisionLvl | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.suctionEnableBit | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464993795) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 0 || v0 > 15) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 10000) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < 0 || v3 > 5) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 1) return null;
        const r = Object.create(DobotToolIoCmd.prototype);
        r.toolDoIdx = v0;
        r.toolDoState = v1;
        r.toolAoMv = v2;
        r.collisionLvl = v3;
        r.suctionEnableBit = v4;
        return r;
    }
}

export class DobotRealtimeTelemetry {
    constructor(init = {}) {
        this.robotModeCode = init.robotModeCode !== undefined ? init.robotModeCode : 5;
        this.errorStatusFlag = init.errorStatusFlag !== undefined ? init.errorStatusFlag : 0;
        this.speedScalingPct = init.speedScalingPct !== undefined ? init.speedScalingPct : 60;
        this.actualQMdeg = init.actualQMdeg !== undefined ? init.actualQMdeg : 29980;
        this.toolDiMask = init.toolDiMask !== undefined ? init.toolDiMask : 3;
    }
    static sample() { return new DobotRealtimeTelemetry(); }
    validate() {
        if (!Number.isInteger(this.robotModeCode) || this.robotModeCode < 1 || this.robotModeCode > 11) return false;
        if (!Number.isInteger(this.errorStatusFlag) || this.errorStatusFlag < 0 || this.errorStatusFlag > 1) return false;
        if (!Number.isInteger(this.speedScalingPct) || this.speedScalingPct < 0 || this.speedScalingPct > 100) return false;
        if (!Number.isInteger(this.actualQMdeg) || this.actualQMdeg < -360000 || this.actualQMdeg > 360000) return false;
        if (!Number.isInteger(this.toolDiMask) || this.toolDiMask < 0 || this.toolDiMask > 255) return false;
        return true;
    }
    encode(out) {
        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;
        out[0] = 4; out[1] = 8; out[2] = 82; out[3] = 87;
        const v0 = this.robotModeCode | 0; out[4] = v0 & 0xff; out[5] = (v0 >>> 8) & 0xff; out[6] = (v0 >>> 16) & 0xff; out[7] = (v0 >>> 24) & 0xff;
        const v1 = this.errorStatusFlag | 0; out[8] = v1 & 0xff; out[9] = (v1 >>> 8) & 0xff; out[10] = (v1 >>> 16) & 0xff; out[11] = (v1 >>> 24) & 0xff;
        const v2 = this.speedScalingPct | 0; out[12] = v2 & 0xff; out[13] = (v2 >>> 8) & 0xff; out[14] = (v2 >>> 16) & 0xff; out[15] = (v2 >>> 24) & 0xff;
        const v3 = this.actualQMdeg | 0; out[16] = v3 & 0xff; out[17] = (v3 >>> 8) & 0xff; out[18] = (v3 >>> 16) & 0xff; out[19] = (v3 >>> 24) & 0xff;
        const v4 = this.toolDiMask | 0; out[20] = v4 & 0xff; out[21] = (v4 >>> 8) & 0xff; out[22] = (v4 >>> 16) & 0xff; out[23] = (v4 >>> 24) & 0xff;
        return 24;
    }
    static decode(data) {
        if (!(data instanceof Uint8Array) || data.length !== 24) return null;
        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== 1464993796) return null;
        const v0 = data[4] | (data[5] << 8) | (data[6] << 16) | (data[7] << 24); if (v0 < 1 || v0 > 11) return null;
        const v1 = data[8] | (data[9] << 8) | (data[10] << 16) | (data[11] << 24); if (v1 < 0 || v1 > 1) return null;
        const v2 = data[12] | (data[13] << 8) | (data[14] << 16) | (data[15] << 24); if (v2 < 0 || v2 > 100) return null;
        const v3 = data[16] | (data[17] << 8) | (data[18] << 16) | (data[19] << 24); if (v3 < -360000 || v3 > 360000) return null;
        const v4 = data[20] | (data[21] << 8) | (data[22] << 16) | (data[23] << 24); if (v4 < 0 || v4 > 255) return null;
        const r = Object.create(DobotRealtimeTelemetry.prototype);
        r.robotModeCode = v0;
        r.errorStatusFlag = v1;
        r.speedScalingPct = v2;
        r.actualQMdeg = v3;
        r.toolDiMask = v4;
        return r;
    }
}

export class DobotDashboardClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    enableAndClearError(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DobotMotionMoveClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    sendMovJOrServoJ(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DobotToolIoGripperClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    setToolDigitalOutput(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitCommandSeq(seq, wire, dst);
    }
}

export class DobotRealtimeTelemetryClient {
    constructor(client) { this.client = client; this.nextSeq = 1n; }
    getNextSeq() { return this.nextSeq; }
    readRobotStatusPacket(cmd, dst) {
        const wire = new Uint8Array(24);
        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };
        const seq = this.nextSeq; this.nextSeq += 1n;
        return this.client.submitFeedbackSeq(seq, wire, dst);
    }
}

export const MUJOCO_SUBMIT_BYTES = 288;
export const MUJOCO_RESULT_BYTES = 40;
export const MUJOCO_STATUS_OUT_OF_RANGE = 13n;
export const MUJOCO_NQ = 6;
export const MUJOCO_NV = 6;
export const MUJOCO_NU = 0;
export const MUJOCO_DIRECT_STEPS = 128;
const NATIVE_METHOD_CHUNKS = [
    ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,",
];
const NATIVE_GROUP_CHUNKS = [
    ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,",
];
export function hasNativeMethod(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_METHOD_CHUNKS.length; i++) if (NATIVE_METHOD_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
export function hasNativeGroup(name) {
    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;
    const needle = "," + name + ",";
    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;
    return false;
}
const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([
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
]);
function writeU64Le(b, off, v) {
    const big = BigInt(v);
    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);
}
function readU64Le(b, off) {
    let r = 0n;
    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);
    return r;
}
function _isU64(v) {
    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);
}
export function mujocoAdmitTargetMrad(angleMrad) {
    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;
}
export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {
    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;
    const diff = BigInt(targetMrad) - BigInt(qposMrad);
    const num = 2000n * diff - 100n * BigInt(qvelMradS);
    const q = num / 1000n;
    if (q > 1000n) return 1000;
    if (q < -1000n) return -1000;
    return Number(q);
}
export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {
    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;
    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);
    writeU64Le(out, 0, seq);
    writeU64Le(out, 8, deadlineNs);
    writeU64Le(out, 32, seq);
    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);
    dv.setFloat64(256, angleMrad / 1000.0, true);
    writeU64Le(out, 280, deadlineNs);
    return 288;
}
export function mujocoDecodeDriverResult(frame) {
    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;
    return {
        remoteStatus: readU64Le(frame, 0),
        bodyLen: readU64Le(frame, 8),
        echoedSeq: readU64Le(frame, 16),
    };
}
