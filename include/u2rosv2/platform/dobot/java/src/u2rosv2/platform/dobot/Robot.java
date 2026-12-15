package u2rosv2.platform.dobot;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for dobot. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.dobot.v1";
    public static final int DEFAULT_VERSION = (int)(263685L);
    public static final int DEFAULT_PROFILE_ID = (int)(1184024337L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 14;
    public static final int WIRE_TYPE_COUNT = 294;
    public static final int OFFICIAL_RECORD_COUNT = 294;
    public static final int OFFICIAL_CONSTANT_COUNT = 40;
    public static final int ROUTE_COUNT = 1206;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 72;
    public static final int COMMAND_ROUTE_COUNT = 1134;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 16;
    public static final int PROFILE_ATOM_SDK_0_0_0 = (int)(1904563625L);
    public static final int PROFILE_ATOM_0_0_0 = (int)(2995682040L);
    public static final int PROFILE_M1PRO_1_0_0 = (int)(2937013493L);
    public static final int PROFILE_MAGICIAN_0_0_0 = (int)(3043431004L);
    public static final int PROFILE_MG400_1_0_0 = (int)(1144540664L);
    public static final int PROFILE_ROS1_V3_1_0_0 = (int)(1268151081L);
    public static final int PROFILE_ROS1_V4_1_0_0 = (int)(2738483588L);
    public static final int PROFILE_ROS2_V3_0_0_0 = (int)(570730689L);
    public static final int PROFILE_ROS2_V4_SDK_4_6_5 = (int)(200654840L);
    public static final int PROFILE_ROS2_V4_4_6_5 = (int)(1184024337L);
    public static final int PROFILE_TCP4_1_0_0 = (int)(29948543L);
    public static final int PROFILE_TCP6_V3_1_0_0 = (int)(928681657L);
    public static final int PROFILE_TCP6_V4_4_6_5 = (int)(203463102L);
    public static final int PROFILE_VISION_0_0_0 = (int)(1097253777L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_REQUEST = (int)(9043073L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_MULTIDOFJOINTSTATE = (int)(28441470L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_REQUEST = (int)(32177694L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_REQUEST = (int)(48299780L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_RESPONSE = (int)(55283760L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_RESPONSE = (int)(61836880L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_REQUEST = (int)(63733464L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_REQUEST = (int)(69891711L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_REQUEST = (int)(78753926L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_REQUEST = (int)(80366653L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_REQUEST = (int)(81295057L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = (int)(120001644L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_REQUEST = (int)(144369512L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_REQUEST = (int)(172943906L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = (int)(190631043L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_REQUEST = (int)(192690684L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_REQUEST = (int)(195063432L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_RESPONSE = (int)(217152823L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_RESPONSE = (int)(272336390L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_RESPONSE = (int)(291894339L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_REQUEST = (int)(306691645L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_RESPONSE = (int)(307830680L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_RESPONSE = (int)(335992133L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_RESPONSE = (int)(355208381L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_RESPONSE = (int)(378281934L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_REQUEST = (int)(387314565L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_REQUEST = (int)(388774708L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_RESPONSE = (int)(407189145L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_REQUEST = (int)(431419619L);
    public static final int WIRE_TYPE_OBJECT_RECOGNITION_MSGS_MSG_OBJECTTYPE = (int)(457600839L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_REQUEST = (int)(477373489L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOJ_RESPONSE = (int)(522320911L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_RESPONSE = (int)(531008595L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_REQUEST = (int)(539761604L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_RESPONSE = (int)(553559182L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_RESPONSE = (int)(565522125L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_RESPONSE = (int)(570664824L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_RESPONSE = (int)(576706944L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_REQUEST = (int)(595472316L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_RESPONSE = (int)(596949737L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCOILS_RESPONSE = (int)(610203524L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_REQUEST = (int)(617552712L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_REQUEST = (int)(621259579L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_RESPONSE = (int)(622616391L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_RESPONSE = (int)(631505717L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_REQUEST = (int)(633691301L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_REQUEST = (int)(654381005L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_RESPONSE = (int)(660950545L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_RESPONSE = (int)(669448377L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_REQUEST = (int)(673189959L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = (int)(674125851L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTPATH_REQUEST = (int)(717149479L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_REQUEST = (int)(724304046L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_RESPONSE = (int)(748835491L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVJ_REQUEST = (int)(749372105L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_REQUEST = (int)(788419742L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_REQUEST = (int)(791894204L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_RESPONSE = (int)(824773546L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = (int)(856739846L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_RESPONSE = (int)(863656534L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_RESPONSE = (int)(881352601L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_REQUEST = (int)(887424747L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_REQUEST = (int)(897404920L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_RESPONSE = (int)(898549084L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_RESPONSE = (int)(970398271L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_RESPONSE = (int)(1001678167L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_RESPONSE = (int)(1044055650L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCL_REQUEST = (int)(1053991615L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = (int)(1082430533L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_RESPONSE = (int)(1086332206L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_RESPONSE = (int)(1094423857L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_REQUEST = (int)(1100001144L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_RESPONSE = (int)(1112379804L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_REQUEST = (int)(1122697913L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = (int)(1127843338L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_RESPONSE = (int)(1157711681L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTFLOAT_REQUEST = (int)(1186745506L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_RESPONSE = (int)(1190505230L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_RESPONSE = (int)(1211896151L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_REQUEST = (int)(1215205333L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTINT_RESPONSE = (int)(1241001267L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELJOINTMOVJ_RESPONSE = (int)(1245612131L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_RESPONSE = (int)(1249941950L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_RESPONSE = (int)(1262288411L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_REQUEST = (int)(1274269094L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_REQUEST = (int)(1325792849L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCUSER_REQUEST = (int)(1336031518L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_RESPONSE = (int)(1344260786L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_COLLISIONOBJECT = (int)(1358257962L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPDRAG_REQUEST = (int)(1378552686L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_RESPONSE = (int)(1383486770L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = (int)(1385888647L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = (int)(1403995258L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TCPDASHBOARD_REQUEST = (int)(1440058985L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETHOLDREGS_REQUEST = (int)(1460091938L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINBITS_REQUEST = (int)(1465285635L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = (int)(1468727807L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_REQUEST = (int)(1475307339L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_RESPONSE = (int)(1478768800L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUPDEC_REQUEST = (int)(1512921026L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_REQUEST = (int)(1520258264L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_AOINSTANT_REQUEST = (int)(1526631293L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_PAUSE_RESPONSE = (int)(1547325666L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLMODE_REQUEST = (int)(1567373401L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = (int)(1571244019L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_RESPONSE = (int)(1574980082L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_RESPONSE = (int)(1584015239L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOILS_REQUEST = (int)(1602959164L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_RESPONSE = (int)(1613852214L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERRORID_RESPONSE = (int)(1656648377L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_RESPONSE = (int)(1659579408L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTFLOAT_RESPONSE = (int)(1661069995L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT32 = (int)(1666071670L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUPDEC_RESPONSE = (int)(1674196052L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_REQUEST = (int)(1689337323L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETFCCOLLISION_RESPONSE = (int)(1691241103L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTSTATE = (int)(1706268826L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_RESPONSE = (int)(1708474781L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_RESPONSE = (int)(1724298780L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_REQUEST = (int)(1726949814L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ACCJ_REQUEST = (int)(1730998721L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_REQUEST = (int)(1741538374L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETPOSE_RESPONSE = (int)(1765842779L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_REQUEST = (int)(1766476325L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_BRAKECONTROL_RESPONSE = (int)(1767656144L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_RESPONSE = (int)(1768452774L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_REQUEST = (int)(1816824210L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_REQUEST = (int)(1820942438L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELL_REQUEST = (int)(1884994413L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_RESPONSE = (int)(1909381618L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINREGS_RESPONSE = (int)(1938841576L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CONTINUE_REQUEST = (int)(1952075933L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_RESPONSE = (int)(1990999323L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_REQUEST = (int)(2027839431L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_RESPONSE = (int)(2048151568L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJIO_RESPONSE = (int)(2056258728L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = (int)(2062206021L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = (int)(2076999440L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = (int)(2078656193L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_RESPONSE = (int)(2097204487L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_RESPONSE = (int)(2097344339L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTINT_RESPONSE = (int)(2115233882L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_REQUEST = (int)(2149806870L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_AI_RESPONSE = (int)(2160891150L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCLOSE_RESPONSE = (int)(2170570010L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = (int)(2170580265L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_POWERON_REQUEST = (int)(2172559764L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SERVOP_RESPONSE = (int)(2197258601L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPAYLOAD_REQUEST = (int)(2212243130L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDI_REQUEST = (int)(2256213573L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_EMERGENCYSTOP_RESPONSE = (int)(2260270691L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENDRTOFFSET_REQUEST = (int)(2268780028L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DIGROUP_REQUEST = (int)(2285739546L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = (int)(2294980202L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_MSG_TOOLVECTORACTUAL = (int)(2310183869L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVL_RESPONSE = (int)(2317326045L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETSTARTPOSE_RESPONSE = (int)(2321442939L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_RESPONSE = (int)(2330308279L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTINT_REQUEST = (int)(2338105386L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_REQUEST = (int)(2338118335L);
    public static final int WIRE_TYPE_SHAPE_MSGS_MSG_MESH = (int)(2377203833L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_RESPONSE = (int)(2433970742L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSESOLUTION_RESPONSE = (int)(2442984773L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDOINSTANT_REQUEST = (int)(2449005200L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETTOOLDO_REQUEST = (int)(2450281071L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_RESPONSE = (int)(2494782935L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_REQUEST = (int)(2499307893L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DRAGSENSIVITY_REQUEST = (int)(2499772590L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_RESPONSE = (int)(2552830760L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_INVERSEKIN_REQUEST = (int)(2564378642L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_RESPONSE = (int)(2564527705L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_RESPONSE = (int)(2580312184L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_REQUEST = (int)(2586170131L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETERROR_REQUEST = (int)(2586184218L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_RESPONSE = (int)(2593188527L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTRTOFFSET_REQUEST = (int)(2639549209L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_RESPONSE = (int)(2645227634L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_REQUEST = (int)(2658292627L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLTOOL_RESPONSE = (int)(2659155601L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDOGROUP_RESPONSE = (int)(2665834548L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOLPOWER_REQUEST = (int)(2667727771L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVEMODE_REQUEST = (int)(2673534702L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEFTSENSOR_REQUEST = (int)(2704127891L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = (int)(2709551861L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL_RESPONSE = (int)(2719163274L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_REQUEST = (int)(2743120866L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUPDEC_REQUEST = (int)(2747402748L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ATTACHEDCOLLISIONOBJECT = (int)(2766414990L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_REQUEST = (int)(2772469970L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETSTIFFNESS_RESPONSE = (int)(2780700222L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETBACKDISTANCE_RESPONSE = (int)(2806212504L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CP_REQUEST = (int)(2808828535L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = (int)(2818941008L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_RESPONSE = (int)(2834269640L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETFORCE_REQUEST = (int)(2858169947L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SIXFORCEHOME_RESPONSE = (int)(2861265636L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ARC_RESPONSE = (int)(2902768656L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETUSER_REQUEST = (int)(2943645851L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_DISPLAYTRAJECTORY = (int)(2960653970L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_REQUEST = (int)(2967690644L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = (int)(2975255862L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_RESPONSE = (int)(2980966252L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_RESPONSE = (int)(3004001984L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_VELJ_RESPONSE = (int)(3012858305L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVEJOG_RESPONSE = (int)(3044920649L);
    public static final int WIRE_TYPE_SHAPE_MSGS_MSG_MESHTRIANGLE = (int)(3059935537L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_POSITIVEKIN_REQUEST = (int)(3086772871L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_REQUEST = (int)(3086855492L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCFORCEMODE_REQUEST = (int)(3123191449L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CLEARERROR_RESPONSE = (int)(3138216395L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_RESPONSE = (int)(3163264105L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DISABLEROBOT_RESPONSE = (int)(3180829560L);
    public static final int WIRE_TYPE_SHAPE_MSGS_MSG_SOLIDPRIMITIVE = (int)(3186201064L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FORCEDRIVESPEED_REQUEST = (int)(3201024812L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETOUTPUTBOOL_RESPONSE = (int)(3223095291L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_RESPONSE = (int)(3242965471L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETANGLE_REQUEST = (int)(3244087147L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLDO_RESPONSE = (int)(3245479529L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETAO_REQUEST = (int)(3248632812L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCOFF_REQUEST = (int)(3249660112L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_RESPONSE = (int)(3251624470L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_RESPONSE = (int)(3265482511L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJUSER_REQUEST = (int)(3267164752L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_RESPONSE = (int)(3278885493L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETDO_REQUEST = (int)(3281140549L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CHECKODDMOVC_REQUEST = (int)(3299913902L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_REQUEST = (int)(3302257723L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETTOOL485_REQUEST = (int)(3316298345L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFEWALLENABLE_RESPONSE = (int)(3320695282L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_MSG_ROBOTSTATUS = (int)(3359732348L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVLIO_REQUEST = (int)(3387583818L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CALCTOOL_REQUEST = (int)(3397373359L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_REQUEST = (int)(3452729374L);
    public static final int WIRE_TYPE_MOVEIT_MSGS_MSG_ROBOTTRAJECTORY = (int)(3463828636L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_RESPONSE = (int)(3474546060L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETMASS_RESPONSE = (int)(3488061935L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = (int)(3490289368L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSCREATE_RESPONSE = (int)(3501400826L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POLYGON = (int)(3525738587L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVJ_REQUEST = (int)(3526533940L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLEROBOT_REQUEST = (int)(3583421549L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETHOLDREGS_RESPONSE = (int)(3591787882L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCESPEEDLIMIT_REQUEST = (int)(3603617658L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = (int)(3610239674L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOINSTANT_RESPONSE = (int)(3610316730L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDEVIATION_REQUEST = (int)(3626445536L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = (int)(3637406015L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOP_RESPONSE = (int)(3640960548L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETINPUTBOOL_REQUEST = (int)(3648279700L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MOVL_RESPONSE = (int)(3669767010L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTFLOAT_REQUEST = (int)(3677599985L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = (int)(3690838273L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_REQUEST = (int)(3723914641L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = (int)(3732943991L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RESETROBOT_REQUEST = (int)(3761767401L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCCOLLISIONSWITCH_RESPONSE = (int)(3775785935L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STARTDRAG_REQUEST = (int)(3775997998L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOLAI_RESPONSE = (int)(3779780052L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETDAMPING_RESPONSE = (int)(3790544423L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETOUTPUTBOOL_REQUEST = (int)(3824995553L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNSCRIPT_RESPONSE = (int)(3871941986L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETCOLLISIONLEVEL_RESPONSE = (int)(3879407998L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DO_RESPONSE = (int)(3880767487L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETWORKZONEENABLE_REQUEST = (int)(3956718404L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_TOOL_REQUEST = (int)(3957377878L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_AO_REQUEST = (int)(3975267712L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_GETCURRENTCOMMANDID_RESPONSE = (int)(4001919069L);
    public static final int WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = (int)(4013926049L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_USER_REQUEST = (int)(4029205819L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ENABLESAFESKIN_RESPONSE = (int)(4062109113L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVJTOOL_REQUEST = (int)(4063344593L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_RESPONSE = (int)(4069416757L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_CIRCLE_RESPONSE = (int)(4096859700L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_MODBUSRTUCREATE_REQUEST = (int)(4100064879L);
    public static final int WIRE_TYPE_SHAPE_MSGS_MSG_PLANE = (int)(4102875366L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = (int)(4103457345L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETPOSTCOLLISIONMODE_REQUEST = (int)(4138367817L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SPEEDFACTOR_REQUEST = (int)(4143945356L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_STOPMOVEJOG_RESPONSE = (int)(4160936769L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RUNTO_RESPONSE = (int)(4185395496L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_RELMOVLUSER_REQUEST = (int)(4193700834L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_ROBOTMODE_REQUEST = (int)(4193882979L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCELIMIT_REQUEST = (int)(4204300267L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_REQUESTCONTROL_RESPONSE = (int)(4205074382L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DOGROUP_REQUEST = (int)(4212686692L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_SETSAFESKIN_RESPONSE = (int)(4214013904L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_FCSETFORCE_REQUEST = (int)(4231576732L);
    public static final int WIRE_TYPE_DOBOT_MSGS_V4_SRV_DI_RESPONSE = (int)(4249379589L);
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED = -5;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL = -1;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS = -2;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP = -3;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED = -4;
    public static final int CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL = 0;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION = 5;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION = 4;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS = 1;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS = 2;
    public static final int CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS = 3;
    public static final int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_ADD = 0;
    public static final int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_APPEND = 2;
    public static final int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_MOVE = 3;
    public static final int CONST_MOVEIT_MSGS_MSG_COLLISIONOBJECT_REMOVE = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_X = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Y = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_BOX_Z = 2;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE = 4;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_HEIGHT = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CONE_RADIUS = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER = 3;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_HEIGHT = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_CYLINDER_RADIUS = 1;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM = 5;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_PRISM_HEIGHT = 0;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE = 2;
    public static final int CONST_SHAPE_MSGS_MSG_SOLIDPRIMITIVE_SPHERE_RADIUS = 0;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,dobot_msgs_v4/msg/RobotStatus,dobot_msgs_v4/msg/ToolVectorActual,dobot_msgs_v4/srv/AI_Request,dobot_msgs_v4/srv/AI_Response,dobot_msgs_v4/srv/AOInstant_Request,dobot_msgs_v4/srv/AOInstant_Response,dobot_msgs_v4/srv/AO_Request,dobot_msgs_v4/srv/AO_Response,dobot_msgs_v4/srv/AccJ_Request,dobot_msgs_v4/srv/AccJ_Response,dobot_msgs_v4/srv/AccL_Request,dobot_msgs_v4/srv/AccL_Response,dobot_msgs_v4/srv/Arc_Request,dobot_msgs_v4/srv/Arc_Response,dobot_msgs_v4/srv/BrakeControl_Request,dobot_msgs_v4/srv/BrakeControl_Response,dobot_msgs_v4/srv/CP_Request,dobot_msgs_v4/srv/CP_Response,dobot_msgs_v4/srv/CalcTool_Request,dobot_msgs_v4/srv/CalcTool_Response,dobot_msgs_v4/srv/CalcUser_Request,dobot_msgs_v4/srv/CalcUser_Response,dobot_msgs_v4/srv/CheckOddMovC_Request,dobot_msgs_v4/srv/CheckOddMovC_Response,dobot_msgs_v4/srv/CheckOddMovJ_Request,dobot_msgs_v4/srv/CheckOddMovJ_Response,dobot_msgs_v4/srv/CheckOddMovL_Request,dobot_msgs_v4/srv/CheckOddMovL_Response,dobot_msgs_v4/srv/Circle_Request,dobot_msgs_v4/srv/Circle_Response,dobot_msgs_v4/srv/ClearError_Request,";
            case 1: return ",dobot_msgs_v4/srv/ClearError_Response,dobot_msgs_v4/srv/Continue_Request,dobot_msgs_v4/srv/Continue_Response,dobot_msgs_v4/srv/DIGroupDEC_Request,dobot_msgs_v4/srv/DIGroupDEC_Response,dobot_msgs_v4/srv/DIGroup_Request,dobot_msgs_v4/srv/DIGroup_Response,dobot_msgs_v4/srv/DI_Request,dobot_msgs_v4/srv/DI_Response,dobot_msgs_v4/srv/DOGroupDEC_Request,dobot_msgs_v4/srv/DOGroupDEC_Response,dobot_msgs_v4/srv/DOGroup_Request,dobot_msgs_v4/srv/DOGroup_Response,dobot_msgs_v4/srv/DOInstant_Request,dobot_msgs_v4/srv/DOInstant_Response,dobot_msgs_v4/srv/DO_Request,dobot_msgs_v4/srv/DO_Response,dobot_msgs_v4/srv/DisableRobot_Request,dobot_msgs_v4/srv/DisableRobot_Response,dobot_msgs_v4/srv/DragSensivity_Request,dobot_msgs_v4/srv/DragSensivity_Response,dobot_msgs_v4/srv/EmergencyStop_Request,dobot_msgs_v4/srv/EmergencyStop_Response,dobot_msgs_v4/srv/EnableFTSensor_Request,dobot_msgs_v4/srv/EnableFTSensor_Response,dobot_msgs_v4/srv/EnableRobot_Request,dobot_msgs_v4/srv/EnableRobot_Response,dobot_msgs_v4/srv/EnableSafeSkin_Request,dobot_msgs_v4/srv/EnableSafeSkin_Response,dobot_msgs_v4/srv/EndRTOffset_Request,dobot_msgs_v4/srv/EndRTOffset_Response,dobot_msgs_v4/srv/FCCollisionSwitch_Request,dobot_msgs_v4/srv/FCCollisionSwitch_Response,dobot_msgs_v4/srv/FCForceMode_Request,dobot_msgs_v4/srv/FCForceMode_Response,dobot_msgs_v4/srv/FCOff_Request,dobot_msgs_v4/srv/FCOff_Response,dobot_msgs_v4/srv/FCSetDamping_Request,dobot_msgs_v4/srv/FCSetDamping_Response,dobot_msgs_v4/srv/FCSetDeviation_Request,dobot_msgs_v4/srv/FCSetDeviation_Response,dobot_msgs_v4/srv/FCSetForceLimit_Request,dobot_msgs_v4/srv/FCSetForceLimit_Response,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Request,dobot_msgs_v4/srv/FCSetForceSpeedLimit_Response,dobot_msgs_v4/srv/FCSetForce_Request,dobot_msgs_v4/srv/FCSetForce_Response,";
            case 2: return ",dobot_msgs_v4/srv/FCSetMass_Request,dobot_msgs_v4/srv/FCSetMass_Response,dobot_msgs_v4/srv/FCSetStiffness_Request,dobot_msgs_v4/srv/FCSetStiffness_Response,dobot_msgs_v4/srv/ForceDriveMode_Request,dobot_msgs_v4/srv/ForceDriveMode_Response,dobot_msgs_v4/srv/ForceDriveSpeed_Request,dobot_msgs_v4/srv/ForceDriveSpeed_Response,dobot_msgs_v4/srv/GetAO_Request,dobot_msgs_v4/srv/GetAO_Response,dobot_msgs_v4/srv/GetAngle_Request,dobot_msgs_v4/srv/GetAngle_Response,dobot_msgs_v4/srv/GetCoils_Request,dobot_msgs_v4/srv/GetCoils_Response,dobot_msgs_v4/srv/GetCurrentCommandId_Request,dobot_msgs_v4/srv/GetCurrentCommandId_Response,dobot_msgs_v4/srv/GetDOGroupDEC_Request,dobot_msgs_v4/srv/GetDOGroupDEC_Response,dobot_msgs_v4/srv/GetDOGroup_Request,dobot_msgs_v4/srv/GetDOGroup_Response,dobot_msgs_v4/srv/GetDO_Request,dobot_msgs_v4/srv/GetDO_Response,dobot_msgs_v4/srv/GetErrorID_Request,dobot_msgs_v4/srv/GetErrorID_Response,dobot_msgs_v4/srv/GetError_Request,dobot_msgs_v4/srv/GetError_Response,dobot_msgs_v4/srv/GetForce_Request,dobot_msgs_v4/srv/GetForce_Response,dobot_msgs_v4/srv/GetHoldRegs_Request,dobot_msgs_v4/srv/GetHoldRegs_Response,dobot_msgs_v4/srv/GetInBits_Request,dobot_msgs_v4/srv/GetInBits_Response,dobot_msgs_v4/srv/GetInRegs_Request,dobot_msgs_v4/srv/GetInRegs_Response,dobot_msgs_v4/srv/GetInputBool_Request,dobot_msgs_v4/srv/GetInputBool_Response,dobot_msgs_v4/srv/GetInputFloat_Request,dobot_msgs_v4/srv/GetInputFloat_Response,dobot_msgs_v4/srv/GetInputInt_Request,dobot_msgs_v4/srv/GetInputInt_Response,dobot_msgs_v4/srv/GetOutputBool_Request,dobot_msgs_v4/srv/GetOutputBool_Response,dobot_msgs_v4/srv/GetOutputFloat_Request,dobot_msgs_v4/srv/GetOutputFloat_Response,dobot_msgs_v4/srv/GetOutputInt_Request,dobot_msgs_v4/srv/GetOutputInt_Response,dobot_msgs_v4/srv/GetPose_Request,";
            case 3: return ",dobot_msgs_v4/srv/GetPose_Response,dobot_msgs_v4/srv/GetStartPose_Request,dobot_msgs_v4/srv/GetStartPose_Response,dobot_msgs_v4/srv/GetToolDO_Request,dobot_msgs_v4/srv/GetToolDO_Response,dobot_msgs_v4/srv/InverseKin_Request,dobot_msgs_v4/srv/InverseKin_Response,dobot_msgs_v4/srv/InverseSolution_Request,dobot_msgs_v4/srv/InverseSolution_Response,dobot_msgs_v4/srv/ModbusClose_Request,dobot_msgs_v4/srv/ModbusClose_Response,dobot_msgs_v4/srv/ModbusCreate_Request,dobot_msgs_v4/srv/ModbusCreate_Response,dobot_msgs_v4/srv/ModbusRTUCreate_Request,dobot_msgs_v4/srv/ModbusRTUCreate_Response,dobot_msgs_v4/srv/MovJIO_Request,dobot_msgs_v4/srv/MovJIO_Response,dobot_msgs_v4/srv/MovJ_Request,dobot_msgs_v4/srv/MovJ_Response,dobot_msgs_v4/srv/MovLIO_Request,dobot_msgs_v4/srv/MovLIO_Response,dobot_msgs_v4/srv/MovL_Request,dobot_msgs_v4/srv/MovL_Response,dobot_msgs_v4/srv/MoveJog_Request,dobot_msgs_v4/srv/MoveJog_Response,dobot_msgs_v4/srv/Pause_Request,dobot_msgs_v4/srv/Pause_Response,dobot_msgs_v4/srv/PositiveKin_Request,dobot_msgs_v4/srv/PositiveKin_Response,dobot_msgs_v4/srv/PowerOn_Request,dobot_msgs_v4/srv/PowerOn_Response,dobot_msgs_v4/srv/RelJointMovJ_Request,dobot_msgs_v4/srv/RelJointMovJ_Response,dobot_msgs_v4/srv/RelMovJTool_Request,dobot_msgs_v4/srv/RelMovJTool_Response,dobot_msgs_v4/srv/RelMovJUser_Request,dobot_msgs_v4/srv/RelMovJUser_Response,dobot_msgs_v4/srv/RelMovLTool_Request,dobot_msgs_v4/srv/RelMovLTool_Response,dobot_msgs_v4/srv/RelMovLUser_Request,dobot_msgs_v4/srv/RelMovLUser_Response,dobot_msgs_v4/srv/RequestControl_Request,dobot_msgs_v4/srv/RequestControl_Response,dobot_msgs_v4/srv/ResetRobot_Request,dobot_msgs_v4/srv/ResetRobot_Response,dobot_msgs_v4/srv/RobotMode_Request,dobot_msgs_v4/srv/RobotMode_Response,dobot_msgs_v4/srv/RunScript_Request,";
            case 4: return ",dobot_msgs_v4/srv/RunScript_Response,dobot_msgs_v4/srv/RunTo_Request,dobot_msgs_v4/srv/RunTo_Response,dobot_msgs_v4/srv/ServoJ_Request,dobot_msgs_v4/srv/ServoJ_Response,dobot_msgs_v4/srv/ServoP_Request,dobot_msgs_v4/srv/ServoP_Response,dobot_msgs_v4/srv/SetBackDistance_Request,dobot_msgs_v4/srv/SetBackDistance_Response,dobot_msgs_v4/srv/SetCoils_Request,dobot_msgs_v4/srv/SetCoils_Response,dobot_msgs_v4/srv/SetCollisionLevel_Request,dobot_msgs_v4/srv/SetCollisionLevel_Response,dobot_msgs_v4/srv/SetFCCollision_Request,dobot_msgs_v4/srv/SetFCCollision_Response,dobot_msgs_v4/srv/SetHoldRegs_Request,dobot_msgs_v4/srv/SetHoldRegs_Response,dobot_msgs_v4/srv/SetOutputBool_Request,dobot_msgs_v4/srv/SetOutputBool_Response,dobot_msgs_v4/srv/SetOutputFloat_Request,dobot_msgs_v4/srv/SetOutputFloat_Response,dobot_msgs_v4/srv/SetOutputInt_Request,dobot_msgs_v4/srv/SetOutputInt_Response,dobot_msgs_v4/srv/SetPayload_Request,dobot_msgs_v4/srv/SetPayload_Response,dobot_msgs_v4/srv/SetPostCollisionMode_Request,dobot_msgs_v4/srv/SetPostCollisionMode_Response,dobot_msgs_v4/srv/SetSafeSkin_Request,dobot_msgs_v4/srv/SetSafeSkin_Response,dobot_msgs_v4/srv/SetSafeWallEnable_Request,dobot_msgs_v4/srv/SetSafeWallEnable_Response,dobot_msgs_v4/srv/SetTool485_Request,dobot_msgs_v4/srv/SetTool485_Response,dobot_msgs_v4/srv/SetToolMode_Request,dobot_msgs_v4/srv/SetToolMode_Response,dobot_msgs_v4/srv/SetToolPower_Request,dobot_msgs_v4/srv/SetToolPower_Response,dobot_msgs_v4/srv/SetTool_Request,dobot_msgs_v4/srv/SetTool_Response,dobot_msgs_v4/srv/SetUser_Request,dobot_msgs_v4/srv/SetUser_Response,dobot_msgs_v4/srv/SetWorkZoneEnable_Request,dobot_msgs_v4/srv/SetWorkZoneEnable_Response,dobot_msgs_v4/srv/SixForceHome_Request,dobot_msgs_v4/srv/SixForceHome_Response,dobot_msgs_v4/srv/SpeedFactor_Request,";
            case 5: return ",dobot_msgs_v4/srv/SpeedFactor_Response,dobot_msgs_v4/srv/StartDrag_Request,dobot_msgs_v4/srv/StartDrag_Response,dobot_msgs_v4/srv/StartPath_Request,dobot_msgs_v4/srv/StartPath_Response,dobot_msgs_v4/srv/StartRTOffset_Request,dobot_msgs_v4/srv/StartRTOffset_Response,dobot_msgs_v4/srv/StopDrag_Request,dobot_msgs_v4/srv/StopDrag_Response,dobot_msgs_v4/srv/StopMoveJog_Request,dobot_msgs_v4/srv/StopMoveJog_Response,dobot_msgs_v4/srv/Stop_Request,dobot_msgs_v4/srv/Stop_Response,dobot_msgs_v4/srv/TcpDashboard_Request,dobot_msgs_v4/srv/TcpDashboard_Response,dobot_msgs_v4/srv/ToolAI_Request,dobot_msgs_v4/srv/ToolAI_Response,dobot_msgs_v4/srv/ToolDI_Request,dobot_msgs_v4/srv/ToolDI_Response,dobot_msgs_v4/srv/ToolDOInstant_Request,dobot_msgs_v4/srv/ToolDOInstant_Response,dobot_msgs_v4/srv/ToolDO_Request,dobot_msgs_v4/srv/ToolDO_Response,dobot_msgs_v4/srv/Tool_Request,dobot_msgs_v4/srv/Tool_Response,dobot_msgs_v4/srv/User_Request,dobot_msgs_v4/srv/User_Response,dobot_msgs_v4/srv/VelJ_Request,dobot_msgs_v4/srv/VelJ_Response,dobot_msgs_v4/srv/VelL_Request,dobot_msgs_v4/srv/VelL_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Point32,geometry_msgs/msg/Polygon,geometry_msgs/msg/Pose,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,moveit_msgs/msg/AttachedCollisionObject,moveit_msgs/msg/CollisionObject,moveit_msgs/msg/DisplayTrajectory,moveit_msgs/msg/RobotState,moveit_msgs/msg/RobotTrajectory,object_recognition_msgs/msg/ObjectType,sensor_msgs/msg/JointState,sensor_msgs/msg/MultiDOFJointState,shape_msgs/msg/Mesh,shape_msgs/msg/MeshTriangle,shape_msgs/msg/Plane,shape_msgs/msg/SolidPrimitive,std_msgs/msg/Header,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,";
            case 6: return ",trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/amr/state,/emergency/state,/hands/state,/lower/state,/main/nodes/state,/posctl/state,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/algs/GetFsmId,/algs/ReloadArmSkillsData,/algs/SendActionMapping,/algs/SetControlMode,/algs/SetFsmId,/algs/SetVel,/algs/executeAction,/gcontrol/AMRNavigateToTag,/amr/cmd,/clear/errors,";
            default: return "";
        }
    }
    private static void fillChunkSet(java.util.HashSet<String> set, String ch) {
        int s = 0, n = ch.length();
        while (s < n) {
            int c = ch.indexOf(',', s);
            if (c < 0) c = n;
            if (c > s) set.add(ch.substring(s, c));
            s = c + 1;
        }
    }
    private static final java.util.HashSet<String> OFFICIAL_RECORD_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> FEEDBACK_ROUTE_SET = new java.util.HashSet<>();
    private static final java.util.HashSet<String> COMMAND_ROUTE_SET = new java.util.HashSet<>();
    static {
        for (int i = 0; i < 7; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(ROUTE_SET, routeChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(FEEDBACK_ROUTE_SET, feedbackRouteChunk(i));
        for (int i = 0; i < 1; ++i) fillChunkSet(COMMAND_ROUTE_SET, commandRouteChunk(i));
    }
    public static boolean hasOfficialRecord(String name) {
        return name != null && !name.isEmpty() && OFFICIAL_RECORD_SET.contains(name);
    }
    public static boolean hasRoute(String endpoint) {
        return endpoint != null && !endpoint.isEmpty() && ROUTE_SET.contains(endpoint);
    }
    public static String routeRole(String endpoint) {
        if (endpoint == null || endpoint.isEmpty()) return null;
        if (FEEDBACK_ROUTE_SET.contains(endpoint)) return "feedback";
        if (COMMAND_ROUTE_SET.contains(endpoint)) return "command";
        return null;
    }
    public static long agpPageCount(long totalLen, int pageCap) {
        if (totalLen == 0L || pageCap == 0) return 0L;
        long c = pageCap & 0xFFFFFFFFL;
        return Long.divideUnsigned(totalLen - 1L, c) + 1L;
    }
    public static String rtOpName(int typeId) {
        return null;
    }

    public static final class AgpPage {
        public final int flags;
        public final long totalLen;
        public final int pageOffset;
        public final int pageLen;
        public final byte[] payload;
        public AgpPage(int flags, long totalLen, int pageOffset, int pageLen, byte[] payload) {
            this.flags = flags; this.totalLen = totalLen; this.pageOffset = pageOffset;
            this.pageLen = pageLen; this.payload = payload;
        }
        public static int encode(int flags, long totalLen, int pageOffset, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            long offU = ((long)pageOffset) & 0xffffffffL;
            if (Long.compareUnsigned(offU + (long)plen, totalLen) > 0 || out == null || (long)out.length < 24L + (long)plen) return -1;
            out[0] = (byte)0x41; out[1] = (byte)0x47; out[2] = (byte)0x50; out[3] = (byte)0x01;
            out[4] = (byte)flags; out[5] = (byte)(flags >>> 8); out[6] = (byte)(flags >>> 16); out[7] = (byte)(flags >>> 24);
            out[8] = (byte)totalLen; out[9] = (byte)(totalLen >>> 8); out[10] = (byte)(totalLen >>> 16); out[11] = (byte)(totalLen >>> 24);
            out[12] = (byte)(totalLen >>> 32); out[13] = (byte)(totalLen >>> 40); out[14] = (byte)(totalLen >>> 48); out[15] = (byte)(totalLen >>> 56);
            out[16] = (byte)pageOffset; out[17] = (byte)(pageOffset >>> 8); out[18] = (byte)(pageOffset >>> 16); out[19] = (byte)(pageOffset >>> 24);
            out[20] = (byte)plen; out[21] = (byte)(plen >>> 8); out[22] = (byte)(plen >>> 16); out[23] = (byte)(plen >>> 24);
            if (plen > 0) System.arraycopy(payload, 0, out, 24, plen);
            return 24 + plen;
        }
        public static AgpPage decode(byte[] frame) {
            if (frame == null || frame.length < 24 || frame[0] != (byte)0x41 || frame[1] != (byte)0x47 || frame[2] != (byte)0x50 || frame[3] != (byte)0x01) return null;
            int flags = (frame[4] & 0xff) | ((frame[5] & 0xff) << 8) | ((frame[6] & 0xff) << 16) | ((frame[7] & 0xff) << 24);
            long tlen = (frame[8] & 0xffL) | ((long)(frame[9] & 0xff) << 8) | ((long)(frame[10] & 0xff) << 16) | ((long)(frame[11] & 0xff) << 24) |
                ((long)(frame[12] & 0xff) << 32) | ((long)(frame[13] & 0xff) << 40) | ((long)(frame[14] & 0xff) << 48) | ((long)(frame[15] & 0xff) << 56);
            int off = (frame[16] & 0xff) | ((frame[17] & 0xff) << 8) | ((frame[18] & 0xff) << 16) | ((frame[19] & 0xff) << 24);
            int plen = (frame[20] & 0xff) | ((frame[21] & 0xff) << 8) | ((frame[22] & 0xff) << 16) | ((frame[23] & 0xff) << 24);
            long plenU = ((long)plen) & 0xffffffffL;
            long offU = ((long)off) & 0xffffffffL;
            if (24L + plenU != (long)frame.length || Long.compareUnsigned(offU + plenU, tlen) > 0) return null;
            byte[] pay = new byte[frame.length - 24];
            if (pay.length > 0) System.arraycopy(frame, 24, pay, 0, pay.length);
            return new AgpPage(flags, tlen, off, plen, pay);
        }
    }

    @Import(name = "wros_java_addr")
    private static native long addrOf(Address p);

    @Import(name = "wros_java_plat_dobot_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_dobot_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_dobot_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_dobot_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_dobot_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_dobot_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_dobot_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_dobot_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public boolean is_enable;
        public boolean is_connected;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.is_enable = false;
            rec.is_connected = true;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 0, 1, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[2];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.is_enable = (bits[0] != 0L);
            rec.is_connected = (bits[1] != 0L);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 4 : positions[0];
            out[at0] = (byte)(this.is_enable ? 1 : 0);
            int at1 = wire == null ? 5 : positions[1];
            out[at1] = (byte)(this.is_connected ? 1 : 0);
            return frame.length;
        }
    }

    public static final class DriverEnvelope {
        private DriverEnvelope() {}

        public static int encodeCommand(long sequence, byte[] payload, byte[] out) {
            int plen = payload == null ? 0 : payload.length;
            if (out == null || (long)out.length < 8L + (long)plen) return -1;
            out[0] = (byte)sequence; out[1] = (byte)(sequence >>> 8); out[2] = (byte)(sequence >>> 16); out[3] = (byte)(sequence >>> 24);
            out[4] = (byte)(sequence >>> 32); out[5] = (byte)(sequence >>> 40); out[6] = (byte)(sequence >>> 48); out[7] = (byte)(sequence >>> 56);
            if (plen > 0) System.arraycopy(payload, 0, out, 8, plen);
            return 8 + plen;
        }

        public static long decodeFeedbackSeq(byte[] frame) {
            if (frame == null || frame.length < 8) return -1L;
            return (frame[0] & 0xffL) | ((long)(frame[1] & 0xff) << 8) | ((long)(frame[2] & 0xff) << 16) | ((long)(frame[3] & 0xff) << 24) |
                ((long)(frame[4] & 0xff) << 32) | ((long)(frame[5] & 0xff) << 40) | ((long)(frame[6] & 0xff) << 48) | ((long)(frame[7] & 0xff) << 56);
        }

        public static byte[] decodeFeedbackPayload(byte[] frame) {
            if (frame == null || frame.length < 8) return null;
            byte[] out = new byte[frame.length - 8];
            System.arraycopy(frame, 8, out, 0, out.length);
            return out;
        }
    }

    public static final class IoResult {
        public final int status;
        public final int written;
        public IoResult(int status, int written) { this.status = status; this.written = written; }
    }

    public static final class RobotClient {
        public final int memoryIndex;
        public final long capability;
        public int lastStatus;
        public int lastWritten;

        public RobotClient(int memoryIndex, long capability) {
            this.memoryIndex = memoryIndex;
            this.capability = capability;
        }

        public int version() { return rawVersion(); }
        public int profile() { return rawProfile(); }

        public int encodeWire(int typeId, boolean bigEndian, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawEncode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public int decodeWire(int typeId, boolean rmwBuffer, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            long sel = (((long)typeId) & 0xffffffffL) | (rmwBuffer ? RMW_BUFFER_FLAG : 0L);
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawDecode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public IoResult feedbackSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackSubmit(byte[] req, byte[] dst) {
            IoResult r = feedbackSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult feedbackTakeIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawFeedbackTake(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int feedbackTake(byte[] req, byte[] dst) {
            IoResult r = feedbackTakeIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandSubmitIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandSubmit(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandSubmit(byte[] req, byte[] dst) {
            IoResult r = commandSubmitIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public IoResult commandResultIo(byte[] req, byte[] dst) {
            byte[] s = (req != null && req.length > 0) ? req : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = req == null ? 0L : (long)req.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }
            int st = rawCommandResult(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return new IoResult(st, this.lastWritten);
        }

        public int commandResult(byte[] req, byte[] dst) {
            IoResult r = commandResultIo(req, dst);
            return r.status == 0 ? r.written : -r.status;
        }

        public ObservationRecord decodeObservation(byte[] data) { return ObservationRecord.decode(data); }
        public int encodeObservation(ObservationRecord rec, byte[] out) { return rec.encode(out); }
        public IoResult submitCommandSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return commandSubmitIo(env, dst);
        }
        public IoResult submitFeedbackSeqIo(long seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.encodeCommand(seq, payload, env);
            return feedbackSubmitIo(env, dst);
        }
        public int submitCommandSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitCommandSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int submitFeedbackSeq(long seq, byte[] payload, byte[] dst) {
            IoResult r = submitFeedbackSeqIo(seq, payload, dst);
            return r.status == 0 ? r.written : -r.status;
        }
        public int encodeObservationWire(ObservationRecord rec, int typeId, boolean bigEndian, byte[] dst) {
            if (rec == null) { this.lastStatus = 22; return -22; }
            byte[] raw = new byte[rec.encodedSize()];
            int n = rec.encode(raw);
            if (n <= 0) { this.lastStatus = 22; return -22; }
            return encodeWire(typeId, bigEndian, raw, dst);
        }
    }
    public static final int DOMAIN_DOF = 6;
    public static final int DOMAIN_CONTROL_HZ = 250;
    public static final int DOBOT_MODE_INIT = 1;
    public static final int DOBOT_MODE_BRAKE_OPEN = 2;
    public static final int DOBOT_MODE_POWEROFF = 3;
    public static final int DOBOT_MODE_DISABLED = 4;
    public static final int DOBOT_MODE_ENABLE = 5;
    public static final int DOBOT_MODE_RUNNING = 7;
    public static final int DOBOT_MODE_ERROR = 9;
    public static final int DOBOT_SERVOJ_READY = 1;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class DobotDashboardModeCmd {
        public static final int MAGIC = 1464993793;
        public int dashboardOpCode;
        public int speedFactorPct;
        public int payloadG;
        public int userFrameIdx;
        public int clearAlarmBit;
        public DobotDashboardModeCmd() {
            this.dashboardOpCode = 5;
            this.speedFactorPct = 60;
            this.payloadG = 1500;
            this.userFrameIdx = 0;
            this.clearAlarmBit = 1;
        }
        public static DobotDashboardModeCmd sample() { return new DobotDashboardModeCmd(); }
        public boolean validate() {
            if (this.dashboardOpCode < 1 || this.dashboardOpCode > 11) return false;
            if (this.speedFactorPct < 1 || this.speedFactorPct > 100) return false;
            if (this.payloadG < 0 || this.payloadG > 20000) return false;
            if (this.userFrameIdx < 0 || this.userFrameIdx > 9) return false;
            if (this.clearAlarmBit < 0 || this.clearAlarmBit > 1) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.dashboardOpCode);
            writeI32Le(out, 8, this.speedFactorPct);
            writeI32Le(out, 12, this.payloadG);
            writeI32Le(out, 16, this.userFrameIdx);
            writeI32Le(out, 20, this.clearAlarmBit);
            return 24;
        }
        public static DobotDashboardModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            DobotDashboardModeCmd r = new DobotDashboardModeCmd();
            r.dashboardOpCode = readI32Le(data, 4);
            r.speedFactorPct = readI32Le(data, 8);
            r.payloadG = readI32Le(data, 12);
            r.userFrameIdx = readI32Le(data, 16);
            r.clearAlarmBit = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class DobotMovJServoCmd {
        public static final int MAGIC = 1464993794;
        public int motionCmdCode;
        public int axisIndex;
        public int targetMdeg;
        public int velRatioPct;
        public int accRatioPct;
        public DobotMovJServoCmd() {
            this.motionCmdCode = 1;
            this.axisIndex = 1;
            this.targetMdeg = 30000;
            this.velRatioPct = 50;
            this.accRatioPct = 45;
        }
        public static DobotMovJServoCmd sample() { return new DobotMovJServoCmd(); }
        public boolean validate() {
            if (this.motionCmdCode < 0 || this.motionCmdCode > 5) return false;
            if (this.axisIndex < 0 || this.axisIndex > 5) return false;
            if (this.targetMdeg < -360000 || this.targetMdeg > 360000) return false;
            if (this.velRatioPct < 1 || this.velRatioPct > 100) return false;
            if (this.accRatioPct < 1 || this.accRatioPct > 100) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.motionCmdCode);
            writeI32Le(out, 8, this.axisIndex);
            writeI32Le(out, 12, this.targetMdeg);
            writeI32Le(out, 16, this.velRatioPct);
            writeI32Le(out, 20, this.accRatioPct);
            return 24;
        }
        public static DobotMovJServoCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            DobotMovJServoCmd r = new DobotMovJServoCmd();
            r.motionCmdCode = readI32Le(data, 4);
            r.axisIndex = readI32Le(data, 8);
            r.targetMdeg = readI32Le(data, 12);
            r.velRatioPct = readI32Le(data, 16);
            r.accRatioPct = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class DobotToolIoCmd {
        public static final int MAGIC = 1464993795;
        public int toolDoIdx;
        public int toolDoState;
        public int toolAoMv;
        public int collisionLvl;
        public int suctionEnableBit;
        public DobotToolIoCmd() {
            this.toolDoIdx = 1;
            this.toolDoState = 1;
            this.toolAoMv = 5000;
            this.collisionLvl = 3;
            this.suctionEnableBit = 1;
        }
        public static DobotToolIoCmd sample() { return new DobotToolIoCmd(); }
        public boolean validate() {
            if (this.toolDoIdx < 0 || this.toolDoIdx > 15) return false;
            if (this.toolDoState < 0 || this.toolDoState > 1) return false;
            if (this.toolAoMv < 0 || this.toolAoMv > 10000) return false;
            if (this.collisionLvl < 0 || this.collisionLvl > 5) return false;
            if (this.suctionEnableBit < 0 || this.suctionEnableBit > 1) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.toolDoIdx);
            writeI32Le(out, 8, this.toolDoState);
            writeI32Le(out, 12, this.toolAoMv);
            writeI32Le(out, 16, this.collisionLvl);
            writeI32Le(out, 20, this.suctionEnableBit);
            return 24;
        }
        public static DobotToolIoCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            DobotToolIoCmd r = new DobotToolIoCmd();
            r.toolDoIdx = readI32Le(data, 4);
            r.toolDoState = readI32Le(data, 8);
            r.toolAoMv = readI32Le(data, 12);
            r.collisionLvl = readI32Le(data, 16);
            r.suctionEnableBit = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class DobotRealtimeTelemetry {
        public static final int MAGIC = 1464993796;
        public int robotModeCode;
        public int errorStatusFlag;
        public int speedScalingPct;
        public int actualQMdeg;
        public int toolDiMask;
        public DobotRealtimeTelemetry() {
            this.robotModeCode = 5;
            this.errorStatusFlag = 0;
            this.speedScalingPct = 60;
            this.actualQMdeg = 29980;
            this.toolDiMask = 3;
        }
        public static DobotRealtimeTelemetry sample() { return new DobotRealtimeTelemetry(); }
        public boolean validate() {
            if (this.robotModeCode < 1 || this.robotModeCode > 11) return false;
            if (this.errorStatusFlag < 0 || this.errorStatusFlag > 1) return false;
            if (this.speedScalingPct < 0 || this.speedScalingPct > 100) return false;
            if (this.actualQMdeg < -360000 || this.actualQMdeg > 360000) return false;
            if (this.toolDiMask < 0 || this.toolDiMask > 255) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.robotModeCode);
            writeI32Le(out, 8, this.errorStatusFlag);
            writeI32Le(out, 12, this.speedScalingPct);
            writeI32Le(out, 16, this.actualQMdeg);
            writeI32Le(out, 20, this.toolDiMask);
            return 24;
        }
        public static DobotRealtimeTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            DobotRealtimeTelemetry r = new DobotRealtimeTelemetry();
            r.robotModeCode = readI32Le(data, 4);
            r.errorStatusFlag = readI32Le(data, 8);
            r.speedScalingPct = readI32Le(data, 12);
            r.actualQMdeg = readI32Le(data, 16);
            r.toolDiMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class DobotDashboardClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public DobotDashboardClient(RobotClient client) { this.client = client; }
        public IoResult enableAndClearErrorIo(DobotDashboardModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int enableAndClearError(DobotDashboardModeCmd cmd, byte[] dst) {
            IoResult r = enableAndClearErrorIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class DobotMotionMoveClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public DobotMotionMoveClient(RobotClient client) { this.client = client; }
        public IoResult sendMovJOrServoJIo(DobotMovJServoCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendMovJOrServoJ(DobotMovJServoCmd cmd, byte[] dst) {
            IoResult r = sendMovJOrServoJIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class DobotToolIoGripperClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public DobotToolIoGripperClient(RobotClient client) { this.client = client; }
        public IoResult setToolDigitalOutputIo(DobotToolIoCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int setToolDigitalOutput(DobotToolIoCmd cmd, byte[] dst) {
            IoResult r = setToolDigitalOutputIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class DobotRealtimeTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public DobotRealtimeTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult readRobotStatusPacketIo(DobotRealtimeTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int readRobotStatusPacket(DobotRealtimeTelemetry cmd, byte[] dst) {
            IoResult r = readRobotStatusPacketIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 6;
    public static final int MUJOCO_NV = 6;
    public static final int MUJOCO_NU = 0;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",DobotDashboard::EnableRobot,DobotDashboard::DisableRobot,DobotDashboard::ClearError,DobotDashboard::ResetRobot,DobotDashboard::SpeedFactor,DobotDashboard::SetPayload,DobotDashboard::EmergencyStop,DobotDashboard::RobotMode,DobotMotion::MovJ,DobotMotion::MovL,DobotMotion::ServoJ,DobotMotion::ServoP,DobotMotion::Sync,DobotIO::ToolDO,DobotIO::DO,DobotFeed::GetFeedBackStatus,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",dobot_msgs_v4,dobot_tcp4,dobot_tcp6,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
        return false;
    }
    public static boolean hasNativeGroup(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 1; ++i) if (nativeGroupChunk(i).contains(needle)) return true;
        return false;
    }
    private static final byte[] MUJOCO_SUBMIT_TEMPLATE_288 = new byte[]{
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x08, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x13, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75,
        (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x70, (byte)0x6f, (byte)0x73, (byte)0x69, (byte)0x74,
        (byte)0x69, (byte)0x6f, (byte)0x6e, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x24,
        (byte)0xae, (byte)0x95, (byte)0x88, (byte)0x42, (byte)0x51, (byte)0x20, (byte)0xe8, (byte)0xf9, (byte)0x80, (byte)0x6a, (byte)0x7c, (byte)0xb1,
        (byte)0x67, (byte)0x77, (byte)0x99, (byte)0xb1, (byte)0x4c, (byte)0xe7, (byte)0xd9, (byte)0x15, (byte)0xe8, (byte)0x2f, (byte)0xc3, (byte)0x3b,
        (byte)0x7e, (byte)0xf6, (byte)0xb1, (byte)0x69, (byte)0x7e, (byte)0xbc, (byte)0xc4, (byte)0x19, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69, (byte)0x6f,
        (byte)0x6e, (byte)0x2e, (byte)0x72, (byte)0x61, (byte)0x64, (byte)0x69, (byte)0x61, (byte)0x6e, (byte)0x2e, (byte)0x6c, (byte)0x6f, (byte)0x67,
        (byte)0x69, (byte)0x63, (byte)0x61, (byte)0x6c, (byte)0x20, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0xdd, (byte)0x64, (byte)0x8e, (byte)0xc1, (byte)0xe0, (byte)0x0b, (byte)0xb0, (byte)0xac, (byte)0x63, (byte)0x44, (byte)0x0e, (byte)0x21,
        (byte)0x22, (byte)0xc9, (byte)0xe3, (byte)0xdc, (byte)0x9b, (byte)0xe9, (byte)0xe6, (byte)0x35, (byte)0xff, (byte)0x3b, (byte)0xb2, (byte)0xf7,
        (byte)0x7c, (byte)0x8a, (byte)0x45, (byte)0x3a, (byte)0x20, (byte)0x04, (byte)0xaa, (byte)0x24, (byte)0x10, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x73, (byte)0x69, (byte)0x6d, (byte)0x75, (byte)0x6c, (byte)0x61, (byte)0x74, (byte)0x69,
        (byte)0x6f, (byte)0x6e, (byte)0x2e, (byte)0x6a, (byte)0x6f, (byte)0x69, (byte)0x6e, (byte)0x74, (byte)0x04, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x6c, (byte)0x65, (byte)0x36, (byte)0x34, (byte)0x08, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00,
        (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00
    };
    private static void writeU64Le(byte[] b, int off, long v) {
        for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >>> (i * 8)) & 0xffL);
    }
    private static long readU64Le(byte[] b, int off) {
        long r = 0L;
        for (int i = 0; i < 8; ++i) r |= ((b[off + i] & 0xffL) << (i * 8));
        return r;
    }
    public static boolean mujocoAdmitTargetMrad(int angleMrad) {
        return angleMrad >= -1000 && angleMrad <= 1000;
    }
    public static int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
        long diff = (long)targetMrad - (long)qposMrad;
        long num = 2000L * diff - 100L * (long)qvelMradS;
        long q = num / 1000L;
        if (q > 1000L) return 1000;
        if (q < -1000L) return -1000;
        return (int)q;
    }
    public static int mujocoEncodeDriverSubmit(long seq, long deadlineNs, int angleMrad, byte[] out) {
        if (out == null || out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;
        System.arraycopy(MUJOCO_SUBMIT_TEMPLATE_288, 0, out, 0, 288);
        writeU64Le(out, 0, seq);
        writeU64Le(out, 8, deadlineNs);
        writeU64Le(out, 32, seq);
        long abits = Double.doubleToRawLongBits(((double)angleMrad) / 1000.0);
        writeU64Le(out, 256, abits);
        writeU64Le(out, 280, deadlineNs);
        return 288;
    }
    public static final class MujocoDriverResult {
        public final long remoteStatus;
        public final long bodyLen;
        public final long echoedSeq;
        public MujocoDriverResult(long remoteStatus, long bodyLen, long echoedSeq) {
            this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;
        }
    }
    public static MujocoDriverResult mujocoDecodeDriverResult(byte[] frame) {
        if (frame == null || frame.length < 24) return null;
        return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));
    }
}
