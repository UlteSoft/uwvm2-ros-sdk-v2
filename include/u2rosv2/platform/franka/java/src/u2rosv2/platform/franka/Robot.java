package u2rosv2.platform.franka;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for franka. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.franka.v1";
    public static final int DEFAULT_VERSION = (int)(198145L);
    public static final int DEFAULT_PROFILE_ID = (int)(2696821091L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = true;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 121;
    public static final int WIRE_TYPE_COUNT = 172;
    public static final int OFFICIAL_RECORD_COUNT = 200;
    public static final int OFFICIAL_CONSTANT_COUNT = 89;
    public static final int ROUTE_COUNT = 13431;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 2039;
    public static final int COMMAND_ROUTE_COUNT = 11392;
    public static final int RT_OP_COUNT = 14;
    public static final int NATIVE_METHOD_COUNT = 122;
    public static final int PROFILE_LIBFRANKA_0_1_0 = (int)(3150428748L);
    public static final int PROFILE_LIBFRANKA_0_10_0 = (int)(2160523800L);
    public static final int PROFILE_LIBFRANKA_0_11_0 = (int)(1738811519L);
    public static final int PROFILE_LIBFRANKA_0_12_0 = (int)(2860076366L);
    public static final int PROFILE_LIBFRANKA_0_12_1 = (int)(2876853985L);
    public static final int PROFILE_LIBFRANKA_0_13_0 = (int)(290828853L);
    public static final int PROFILE_LIBFRANKA_0_13_1 = (int)(274051234L);
    public static final int PROFILE_LIBFRANKA_0_13_2 = (int)(257273615L);
    public static final int PROFILE_LIBFRANKA_0_13_3 = (int)(240495996L);
    public static final int PROFILE_LIBFRANKA_0_13_4 = (int)(223718377L);
    public static final int PROFILE_LIBFRANKA_0_13_5 = (int)(206940758L);
    public static final int PROFILE_LIBFRANKA_0_13_6 = (int)(190163139L);
    public static final int PROFILE_LIBFRANKA_0_14_0 = (int)(2893388428L);
    public static final int PROFILE_LIBFRANKA_0_14_1 = (int)(2910166047L);
    public static final int PROFILE_LIBFRANKA_0_14_2 = (int)(2926943666L);
    public static final int PROFILE_LIBFRANKA_0_15_0 = (int)(313798323L);
    public static final int PROFILE_LIBFRANKA_0_15_1 = (int)(297020704L);
    public static final int PROFILE_LIBFRANKA_0_15_2 = (int)(347353561L);
    public static final int PROFILE_LIBFRANKA_0_15_3 = (int)(330575942L);
    public static final int PROFILE_LIBFRANKA_0_16_0 = (int)(3587718114L);
    public static final int PROFILE_LIBFRANKA_0_16_1 = (int)(3604495733L);
    public static final int PROFILE_LIBFRANKA_0_17_0 = (int)(3166005833L);
    public static final int PROFILE_LIBFRANKA_0_18_0 = (int)(1473598112L);
    public static final int PROFILE_LIBFRANKA_0_18_1 = (int)(1490375731L);
    public static final int PROFILE_LIBFRANKA_0_18_2 = (int)(1507153350L);
    public static final int PROFILE_LIBFRANKA_0_19_0 = (int)(1583546759L);
    public static final int PROFILE_LIBFRANKA_0_2_0 = (int)(3423046153L);
    public static final int PROFILE_LIBFRANKA_0_20_0 = (int)(248562299L);
    public static final int PROFILE_LIBFRANKA_0_20_1 = (int)(231784680L);
    public static final int PROFILE_LIBFRANKA_0_20_2 = (int)(282117537L);
    public static final int PROFILE_LIBFRANKA_0_20_3 = (int)(265339918L);
    public static final int PROFILE_LIBFRANKA_0_20_4 = (int)(315672775L);
    public static final int PROFILE_LIBFRANKA_0_20_5 = (int)(298895156L);
    public static final int PROFILE_LIBFRANKA_0_21_0 = (int)(670274580L);
    public static final int PROFILE_LIBFRANKA_0_21_1 = (int)(687052199L);
    public static final int PROFILE_LIBFRANKA_0_21_2 = (int)(703829818L);
    public static final int PROFILE_LIBFRANKA_0_21_3 = (int)(720607437L);
    public static final int PROFILE_LIBFRANKA_0_3_0 = (int)(3844758434L);
    public static final int PROFILE_LIBFRANKA_0_4_0 = (int)(1995851839L);
    public static final int PROFILE_LIBFRANKA_0_5_0 = (int)(2417564120L);
    public static final int PROFILE_LIBFRANKA_0_6_0 = (int)(547869173L);
    public static final int PROFILE_LIBFRANKA_0_7_0 = (int)(3117116686L);
    public static final int PROFILE_LIBFRANKA_0_7_1 = (int)(3133894305L);
    public static final int PROFILE_LIBFRANKA_0_8_0 = (int)(2568228827L);
    public static final int PROFILE_LIBFRANKA_0_9_0 = (int)(842509044L);
    public static final int PROFILE_LIBFRANKA_0_9_1 = (int)(859286663L);
    public static final int PROFILE_LIBFRANKA_0_9_2 = (int)(876064282L);
    public static final int PROFILE_PYLIBFRANKA_0_20_2 = (int)(338020798L);
    public static final int PROFILE_PYLIBFRANKA_0_20_3 = (int)(354798417L);
    public static final int PROFILE_PYLIBFRANKA_0_20_4 = (int)(371576036L);
    public static final int PROFILE_PYLIBFRANKA_0_20_5 = (int)(388353655L);
    public static final int PROFILE_PYLIBFRANKA_0_21_1 = (int)(4160942956L);
    public static final int PROFILE_PYLIBFRANKA_0_21_2 = (int)(4211275813L);
    public static final int PROFILE_PYLIBFRANKA_0_21_3 = (int)(4194498194L);
    public static final int PROFILE_ROS1_0_1_0 = (int)(207590073L);
    public static final int PROFILE_ROS1_0_1_1 = (int)(190812454L);
    public static final int PROFILE_ROS1_0_1_2 = (int)(174034835L);
    public static final int PROFILE_ROS1_0_10_0 = (int)(1183551211L);
    public static final int PROFILE_ROS1_0_10_1 = (int)(1166773592L);
    public static final int PROFILE_ROS1_0_10_2 = (int)(1217106449L);
    public static final int PROFILE_ROS1_0_2_0 = (int)(2061719548L);
    public static final int PROFILE_ROS1_0_2_1 = (int)(2078497167L);
    public static final int PROFILE_ROS1_0_2_2 = (int)(2095274786L);
    public static final int PROFILE_ROS1_0_3_0 = (int)(1640007267L);
    public static final int PROFILE_ROS1_0_4_0 = (int)(2038750078L);
    public static final int PROFILE_ROS1_0_4_1 = (int)(2055527697L);
    public static final int PROFILE_ROS1_0_5_0 = (int)(3774915621L);
    public static final int PROFILE_ROS1_0_6_0 = (int)(3486732744L);
    public static final int PROFILE_ROS1_0_7_0 = (int)(907142639L);
    public static final int PROFILE_ROS1_0_7_1 = (int)(890365020L);
    public static final int PROFILE_ROS1_0_8_0 = (int)(484483354L);
    public static final int PROFILE_ROS1_0_8_1 = (int)(501260973L);
    public static final int PROFILE_ROS1_0_8_2 = (int)(450928116L);
    public static final int PROFILE_ROS1_0_9_0 = (int)(52325313L);
    public static final int PROFILE_ROS1_0_9_1 = (int)(35547694L);
    public static final int PROFILE_ROS2_0_1_0 = (int)(1271179488L);
    public static final int PROFILE_ROS2_0_1_10 = (int)(479725433L);
    public static final int PROFILE_ROS2_0_1_11 = (int)(462947814L);
    public static final int PROFILE_ROS2_0_1_12 = (int)(446170195L);
    public static final int PROFILE_ROS2_0_1_13 = (int)(429392576L);
    public static final int PROFILE_ROS2_0_1_15 = (int)(530058290L);
    public static final int PROFILE_ROS2_0_1_3 = (int)(1321512345L);
    public static final int PROFILE_ROS2_0_1_4 = (int)(1338289964L);
    public static final int PROFILE_ROS2_0_1_5 = (int)(1355067583L);
    public static final int PROFILE_ROS2_0_1_6 = (int)(1371845202L);
    public static final int PROFILE_ROS2_0_1_7 = (int)(1388622821L);
    public static final int PROFILE_ROS2_0_1_8 = (int)(1405400440L);
    public static final int PROFILE_ROS2_0_1_9 = (int)(1422178059L);
    public static final int PROFILE_ROS2_1_0_0 = (int)(3676036820L);
    public static final int PROFILE_ROS2_1_0_1 = (int)(3692814439L);
    public static final int PROFILE_ROS2_1_0_2 = (int)(3709592058L);
    public static final int PROFILE_ROS2_1_1_0 = (int)(3254324539L);
    public static final int PROFILE_ROS2_2_0_0 = (int)(222466029L);
    public static final int PROFILE_ROS2_2_0_1 = (int)(205688410L);
    public static final int PROFILE_ROS2_2_0_2 = (int)(188910791L);
    public static final int PROFILE_ROS2_2_0_3 = (int)(172133172L);
    public static final int PROFILE_ROS2_2_0_4 = (int)(155355553L);
    public static final int PROFILE_ROS2_2_1_0 = (int)(107294502L);
    public static final int PROFILE_ROS2_2_2_0 = (int)(1665225815L);
    public static final int PROFILE_ROS2_2_3_0 = (int)(1555277168L);
    public static final int PROFILE_ROS2_2_4_0 = (int)(3113208481L);
    public static final int PROFILE_ROS2_2_5_0 = (int)(1377042938L);
    public static final int PROFILE_ROS2_2_5_1 = (int)(1393820557L);
    public static final int PROFILE_ROS2_2_6_0 = (int)(2392867563L);
    public static final int PROFILE_ROS2_2_7_0 = (int)(2825025604L);
    public static final int PROFILE_ROS2_2_7_1 = (int)(2841803223L);
    public static final int PROFILE_ROS2_3_0_0 = (int)(2522597594L);
    public static final int PROFILE_ROS2_3_1_0 = (int)(2090439553L);
    public static final int PROFILE_ROS2_3_1_1 = (int)(2073661934L);
    public static final int PROFILE_ROS2_3_2_0 = (int)(1802256676L);
    public static final int PROFILE_ROS2_3_2_1 = (int)(1819034295L);
    public static final int PROFILE_ROS2_3_2_2 = (int)(1835811914L);
    public static final int PROFILE_ROS2_3_3_0 = (int)(3538422219L);
    public static final int PROFILE_ROS2_3_4_0 = (int)(1252849158L);
    public static final int PROFILE_ROS2_3_4_1 = (int)(1269626777L);
    public static final int PROFILE_ROS2_3_5_0 = (int)(3515452749L);
    public static final int PROFILE_ROS2_3_5_1 = (int)(3498675130L);
    public static final int PROFILE_ROS2_3_5_2 = (int)(3481897511L);
    public static final int PROFILE_ROS2_3_5_3 = (int)(3465119892L);
    public static final int PROFILE_ROS2_3_6_0 = (int)(2680043472L);
    public static final int PROFILE_ROS2_3_6_1 = (int)(2696821091L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_REQUEST = (int)(26861737L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_REQUEST = (int)(28580658L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_BATTERYSTATE = (int)(92045115L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = (int)(120001644L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_RESULT = (int)(169612047L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_RESPONSE = (int)(174931075L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_REQUEST = (int)(179576370L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = (int)(190631043L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_RESPONSE = (int)(202607566L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETTCPFRAME_RESPONSE = (int)(222037854L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINESTATE = (int)(229149636L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE = (int)(233314272L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_REQUEST = (int)(235347292L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_RESULT = (int)(277953604L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_RESPONSE = (int)(280592501L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_RESPONSE = (int)(380105111L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND = (int)(386927652L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED = (int)(400168000L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_REQUEST = (int)(404153913L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL = (int)(406361709L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_REQUEST = (int)(448457499L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE = (int)(481395734L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE = (int)(504552599L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_REQUEST = (int)(542806126L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_REQUEST = (int)(614564063L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACK = (int)(627255842L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = (int)(674125851L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_RESPONSE = (int)(703391163L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_IS_CHARGING_738335E09B6D_RESPONSE = (int)(757954533L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_REQUEST = (int)(765262326L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_RESPONSE = (int)(771025729L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHON_REQUEST = (int)(810821551L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_RESPONSE = (int)(844970356L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = (int)(856739846L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_REQUEST = (int)(1025597306L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GOAL = (int)(1039016086L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = (int)(1082430533L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_REQUEST = (int)(1103391130L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = (int)(1127843338L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_RESULT = (int)(1139690655L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_INFO_1DE64150D95E_REQUEST = (int)(1169489373L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_RESPONSE = (int)(1170734897L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACKMESSAGE = (int)(1225660329L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_RESULT = (int)(1226830404L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACKMESSAGE = (int)(1246216812L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_REQUEST = (int)(1315100854L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_REQUEST = (int)(1320202076L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_REQUEST = (int)(1327966933L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_REQUEST = (int)(1334204997L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_RESPONSE = (int)(1352355064L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_REQUEST = (int)(1370595381L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = (int)(1385888647L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE = (int)(1403995258L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_STATE_BAD36672C921_REQUEST = (int)(1413612435L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCEL = (int)(1445393477L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_RESPONSE = (int)(1461439035L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GETRESULT_REQUEST = (int)(1468558181L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = (int)(1468727807L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_SENDGOAL_REQUEST = (int)(1497749012L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_REQUEST = (int)(1553841429L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT = (int)(1571244019L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIA = (int)(1593484027L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_RESULT = (int)(1621096399L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPARAMETERS = (int)(1625496971L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_FEEDBACKMESSAGE = (int)(1628919209L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_REQUEST = (int)(1706587520L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_SENDGOAL_REQUEST = (int)(1721025914L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_OFF_F66705E962B5_REQUEST = (int)(1727757592L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_HALT_REQUEST = (int)(1759063465L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_REQUEST = (int)(1782591349L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETSPINESTATE_REQUEST = (int)(1805987810L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_REQUEST = (int)(1862482225L);
    public static final int WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE = (int)(1872740098L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GOAL = (int)(1888508601L);
    public static final int WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY = (int)(1939916691L);
    public static final int WIRE_TYPE_FRANKA_MSGS_MSG_ELBOW = (int)(1941384227L);
    public static final int WIRE_TYPE_FRANKA_MSGS_MSG_ERRORS = (int)(1968888547L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_REQUEST = (int)(1970925239L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETFULLCOLLISIONBEHAVIOR_RESPONSE = (int)(2016114201L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_RESPONSE = (int)(2055112269L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = (int)(2062206021L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_FAULT_RESET_6A1356635B6D_RESPONSE = (int)(2064257995L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = (int)(2076999440L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = (int)(2078656193L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT = (int)(2159287147L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST = (int)(2164356777L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = (int)(2170580265L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACK = (int)(2217820413L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_RESPONSE = (int)(2232704643L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GETRESULT_RESPONSE = (int)(2284089328L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_RESPONSE = (int)(2287607014L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH = (int)(2294980202L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_REQUEST = (int)(2355596921L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_SENDGOAL_RESPONSE = (int)(2382477975L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_REQUEST = (int)(2407245185L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE = (int)(2430634955L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK = (int)(2443909577L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST = (int)(2481692989L);
    public static final int WIRE_TYPE_FRANKA_MSGS_MSG_TARGETSTATUS = (int)(2499705607L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_FEEDBACK = (int)(2508624141L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_INERTIASTAMPED = (int)(2560675523L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACK = (int)(2564137944L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_ACCELSTAMPED = (int)(2583135253L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE = (int)(2612483939L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = (int)(2709551861L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPOSITION_REQUEST = (int)(2783876061L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_RESPONSE = (int)(2792830924L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = (int)(2818941008L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3STAMPED = (int)(2824307337L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED = (int)(2848275800L);
    public static final int WIRE_TYPE_FRANKA_MSGS_MSG_COLLISIONINDICATORS = (int)(2867622930L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED = (int)(2868157576L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_BOOL = (int)(2889004680L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_PARAMETERS_E7423205C996_RESPONSE = (int)(2967587723L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_GETPARAMETERS_RESPONSE = (int)(2972935882L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = (int)(2975255862L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_GOAL = (int)(2979292822L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_RESULT = (int)(3038253594L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETFORCETORQUECOLLISIONBEHAVIOR_REQUEST = (int)(3062975735L);
    public static final int WIRE_TYPE_FRANKA_MSGS_MSG_FRANKAROBOTSTATE = (int)(3092262346L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_HALT_MOTION_FB10785DD57B_REQUEST = (int)(3102730890L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GOAL = (int)(3110734428L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GETRESULT_RESPONSE = (int)(3171409643L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_GETRESULT_RESPONSE = (int)(3174275568L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_RESPONSE = (int)(3196941331L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_USERLIMITS = (int)(3214075491L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_MOVE_FEEDBACK = (int)(3332886562L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_FAULTRESET_RESPONSE = (int)(3341134063L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_GET_POSITION_31BECD8DDFFC_REQUEST = (int)(3351620800L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_START_MOTION_7B3126579025_RESPONSE = (int)(3354987035L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETCARTESIANSTIFFNESS_REQUEST = (int)(3363372077L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_GOAL = (int)(3366687993L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_STOP_WIRELESS_CHARGING_0D3AD4E1A831_RESPONSE = (int)(3459683853L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = (int)(3490289368L);
    public static final int WIRE_TYPE_FRANKA_MSGS_MSG_GRASPEPSILON = (int)(3494655707L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE = (int)(3505427558L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_FEEDBACKMESSAGE = (int)(3536423228L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = (int)(3610239674L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE = (int)(3617021779L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = (int)(3637406015L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACKMESSAGE = (int)(3679247612L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = (int)(3690838273L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE = (int)(3691508246L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = (int)(3732943991L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED = (int)(3741478445L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_FEEDBACKMESSAGE = (int)(3748546959L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_REQUEST = (int)(3750995219L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_SYSTEM_STATES_9DD3F8A317F8_RESPONSE = (int)(3795275358L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_HOMING_GOAL = (int)(3835670089L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_ERRORRECOVERY_GETRESULT_RESPONSE = (int)(3840813490L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_SPINEAPICLIENT_SWITCH_ON_63FC65457FC0_REQUEST = (int)(3852387557L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_FEEDBACK = (int)(3910217405L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_GET_MOBILE_CHARGING_SYSTEM_STATUS_1E3031166947_RESPONSE = (int)(3988577023L);
    public static final int WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = (int)(4013926049L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETLOAD_RESPONSE = (int)(4016294070L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETSTIFFNESSFRAME_RESPONSE = (int)(4024462732L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_HTTPREPLY = (int)(4048259678L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = (int)(4103457345L);
    public static final int WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST = (int)(4123542794L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_SENDGOAL_RESPONSE = (int)(4127604903L);
    public static final int WIRE_TYPE_FRANKA_MSGS_ACTION_PTPMOTION_GETRESULT_RESPONSE = (int)(4154321835L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_MSG_SPINEPOSITION = (int)(4232383136L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_SRV_SWITCHOFF_REQUEST = (int)(4236421635L);
    public static final int WIRE_TYPE_FRANKA_FCI_MSG_INVOKE_BATTERYAPICLIENT_TRY_START_WIRELESS_CHARGING_D8926E99DEFC_RESPONSE = (int)(4247756938L);
    public static final int WIRE_TYPE_FRANKA_SPINE_MSGS_ACTION_MOVEABSOLUTE_SENDGOAL_RESPONSE = (int)(4248762343L);
    public static final int WIRE_TYPE_FRANKA_MSGS_SRV_SETJOINTSTIFFNESS_RESPONSE = (int)(4285933505L);
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN = 0;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED = 1;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING = 2;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING = 3;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED = 4;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED = 5;
    public static final int CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED = 6;
    public static final int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_SENT = 0;
    public static final int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_REQUEST_RECEIVED = 1;
    public static final int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_SENT = 2;
    public static final int CONST_SERVICE_MSGS_MSG_SERVICEEVENTINFO_RESPONSE_RECEIVED = 3;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE = 0;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED = 1;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID = 2;
    public static final int CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED = 3;
    public static final int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_IDLE = 0;
    public static final int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_EXECUTING = 1;
    public static final int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_TARGET_REACHED = 2;
    public static final int CONST_FRANKA_MSGS_MSG_TARGETSTATUS_ABORTED = 3;
    public static final int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_OTHER = 0;
    public static final int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_IDLE = 1;
    public static final int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_MOVE = 2;
    public static final int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_GUIDING = 3;
    public static final int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_REFLEX = 4;
    public static final int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_USER_STOPPED = 5;
    public static final int CONST_FRANKA_MSGS_MSG_FRANKAROBOTSTATE_ROBOT_MODE_AUTOMATIC_ERROR_RECOVERY = 6;
    public static final int CONST_FRANKA_CONTROLLERMODE_KCARTESIANIMPEDANCE = 1;
    public static final int CONST_FRANKA_CONTROLLERMODE_KJOINTIMPEDANCE = 0;
    public static final int CONST_FRANKA_FRAME_KENDEFFECTOR = 8;
    public static final int CONST_FRANKA_FRAME_KFLANGE = 7;
    public static final int CONST_FRANKA_FRAME_KJOINT1 = 0;
    public static final int CONST_FRANKA_FRAME_KJOINT2 = 1;
    public static final int CONST_FRANKA_FRAME_KJOINT3 = 2;
    public static final int CONST_FRANKA_FRAME_KJOINT4 = 3;
    public static final int CONST_FRANKA_FRAME_KJOINT5 = 4;
    public static final int CONST_FRANKA_FRAME_KJOINT6 = 5;
    public static final int CONST_FRANKA_FRAME_KJOINT7 = 6;
    public static final int CONST_FRANKA_FRAME_KSTIFFNESS = 9;
    public static final int CONST_FRANKA_REALTIMECONFIG_KENFORCE = 0;
    public static final int CONST_FRANKA_REALTIMECONFIG_KIGNORE = 1;
    public static final int CONST_FRANKA_ROBOTMODE_KAUTOMATICERRORRECOVERY = 6;
    public static final int CONST_FRANKA_ROBOTMODE_KGUIDING = 3;
    public static final int CONST_FRANKA_ROBOTMODE_KIDLE = 1;
    public static final int CONST_FRANKA_ROBOTMODE_KMOVE = 2;
    public static final int CONST_FRANKA_ROBOTMODE_KOTHER = 0;
    public static final int CONST_FRANKA_ROBOTMODE_KREFLEX = 4;
    public static final int CONST_FRANKA_ROBOTMODE_KUSERSTOPPED = 5;
    public static final int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP0 = 0;
    public static final int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP1 = 1;
    public static final int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP2 = 2;
    public static final int CONST_FRANKA_VACUUMGRIPPER_PRODUCTIONSETUPPROFILE_KP3 = 3;
    public static final int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KGREEN = 0;
    public static final int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KORANGE = 2;
    public static final int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KRED = 3;
    public static final int CONST_FRANKA_VACUUMGRIPPERDEVICESTATUS_KYELLOW = 1;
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
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_COLD = 6;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_DEAD = 3;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_GOOD = 1;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERHEAT = 2;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_OVERVOLTAGE = 4;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE = 8;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNKNOWN = 0;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_UNSPEC_FAILURE = 5;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_HEALTH_WATCHDOG_TIMER_EXPIRE = 7;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING = 1;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING = 2;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL = 4;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_NOT_CHARGING = 3;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_UNKNOWN = 0;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIFE = 4;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIMN = 6;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LION = 2;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_LIPO = 3;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NICD = 5;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_NIMH = 1;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_TERNARY = 7;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_UNKNOWN = 0;
    public static final int CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_TECHNOLOGY_VRLA = 8;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",unique_identifier_msgs/msg/UUID,builtin_interfaces/msg/Time,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,service_msgs/msg/ServiceEventInfo,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,action_msgs/srv/CancelGoal_Event,franka_msgs/action/ErrorRecovery_Feedback,franka_msgs/action/ErrorRecovery_FeedbackMessage,franka_msgs/action/ErrorRecovery_GetResult_Request,franka_msgs/action/ErrorRecovery_Result,franka_msgs/action/ErrorRecovery_GetResult_Response,franka_msgs/action/ErrorRecovery_GetResult_Event,franka_msgs/action/ErrorRecovery_Goal,franka_msgs/action/ErrorRecovery_SendGoal_Request,franka_msgs/action/ErrorRecovery_SendGoal_Response,franka_msgs/action/ErrorRecovery_SendGoal_Event,franka_msgs/action/Grasp_Feedback,franka_msgs/action/Grasp_FeedbackMessage,franka_msgs/action/Grasp_GetResult_Request,franka_msgs/action/Grasp_Result,franka_msgs/action/Grasp_GetResult_Response,franka_msgs/action/Grasp_GetResult_Event,franka_msgs/msg/GraspEpsilon,franka_msgs/action/Grasp_Goal,franka_msgs/action/Grasp_SendGoal_Request,franka_msgs/action/Grasp_SendGoal_Response,franka_msgs/action/Grasp_SendGoal_Event,franka_msgs/action/Homing_Feedback,franka_msgs/action/Homing_FeedbackMessage,franka_msgs/action/Homing_GetResult_Request,franka_msgs/action/Homing_Result,franka_msgs/action/Homing_GetResult_Response,franka_msgs/action/Homing_GetResult_Event,franka_msgs/action/Homing_Goal,franka_msgs/action/Homing_SendGoal_Request,franka_msgs/action/Homing_SendGoal_Response,franka_msgs/action/Homing_SendGoal_Event,franka_msgs/action/Move_Feedback,franka_msgs/action/Move_FeedbackMessage,franka_msgs/action/Move_GetResult_Request,franka_msgs/action/Move_Result,franka_msgs/action/Move_GetResult_Response,";
            case 1: return ",franka_msgs/action/Move_GetResult_Event,franka_msgs/action/Move_Goal,franka_msgs/action/Move_SendGoal_Request,franka_msgs/action/Move_SendGoal_Response,franka_msgs/action/Move_SendGoal_Event,franka_msgs/msg/TargetStatus,franka_msgs/action/PTPMotion_Feedback,franka_msgs/action/PTPMotion_FeedbackMessage,franka_msgs/action/PTPMotion_GetResult_Request,franka_msgs/action/PTPMotion_Result,franka_msgs/action/PTPMotion_GetResult_Response,franka_msgs/action/PTPMotion_GetResult_Event,franka_msgs/action/PTPMotion_Goal,franka_msgs/action/PTPMotion_SendGoal_Request,franka_msgs/action/PTPMotion_SendGoal_Response,franka_msgs/action/PTPMotion_SendGoal_Event,geometry_msgs/msg/Vector3,franka_msgs/msg/CollisionIndicators,franka_msgs/msg/Elbow,franka_msgs/msg/Errors,std_msgs/msg/Header,sensor_msgs/msg/JointState,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,geometry_msgs/msg/Inertia,geometry_msgs/msg/InertiaStamped,geometry_msgs/msg/Point,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Accel,geometry_msgs/msg/AccelStamped,geometry_msgs/msg/Vector3Stamped,franka_msgs/msg/FrankaRobotState,franka_msgs/srv/SetCartesianStiffness_Request,franka_msgs/srv/SetCartesianStiffness_Response,franka_msgs/srv/SetCartesianStiffness_Event,franka_msgs/srv/SetForceTorqueCollisionBehavior_Request,franka_msgs/srv/SetForceTorqueCollisionBehavior_Response,franka_msgs/srv/SetForceTorqueCollisionBehavior_Event,franka_msgs/srv/SetFullCollisionBehavior_Request,franka_msgs/srv/SetFullCollisionBehavior_Response,franka_msgs/srv/SetFullCollisionBehavior_Event,franka_msgs/srv/SetJointStiffness_Request,franka_msgs/srv/SetJointStiffness_Response,franka_msgs/srv/SetJointStiffness_Event,";
            case 2: return ",franka_msgs/srv/SetLoad_Request,franka_msgs/srv/SetLoad_Response,franka_msgs/srv/SetLoad_Event,franka_msgs/srv/SetStiffnessFrame_Request,franka_msgs/srv/SetStiffnessFrame_Response,franka_msgs/srv/SetStiffnessFrame_Event,franka_msgs/srv/SetTCPFrame_Request,franka_msgs/srv/SetTCPFrame_Response,franka_msgs/srv/SetTCPFrame_Event,franka_spine_msgs/action/MoveAbsolute_Feedback,franka_spine_msgs/action/MoveAbsolute_FeedbackMessage,franka_spine_msgs/action/MoveAbsolute_GetResult_Request,franka_spine_msgs/action/MoveAbsolute_Result,franka_spine_msgs/action/MoveAbsolute_GetResult_Response,franka_spine_msgs/action/MoveAbsolute_GetResult_Event,franka_spine_msgs/action/MoveAbsolute_Goal,franka_spine_msgs/action/MoveAbsolute_SendGoal_Request,franka_spine_msgs/action/MoveAbsolute_SendGoal_Response,franka_spine_msgs/action/MoveAbsolute_SendGoal_Event,franka_spine_msgs/msg/UserLimits,franka_spine_msgs/msg/SpineParameters,franka_spine_msgs/msg/SpinePosition,franka_spine_msgs/msg/SpineState,franka_spine_msgs/srv/FaultReset_Request,franka_spine_msgs/srv/FaultReset_Response,franka_spine_msgs/srv/FaultReset_Event,franka_spine_msgs/srv/GetParameters_Request,franka_spine_msgs/srv/GetParameters_Response,franka_spine_msgs/srv/GetParameters_Event,franka_spine_msgs/srv/GetPosition_Request,franka_spine_msgs/srv/GetPosition_Response,franka_spine_msgs/srv/GetPosition_Event,franka_spine_msgs/srv/GetSpineState_Request,franka_spine_msgs/srv/GetSpineState_Response,franka_spine_msgs/srv/GetSpineState_Event,franka_spine_msgs/srv/Halt_Request,franka_spine_msgs/srv/Halt_Response,franka_spine_msgs/srv/Halt_Event,franka_spine_msgs/srv/SwitchOff_Request,franka_spine_msgs/srv/SwitchOff_Response,franka_spine_msgs/srv/SwitchOff_Event,franka_spine_msgs/srv/SwitchOn_Request,franka_spine_msgs/srv/SwitchOn_Response,";
            case 3: return ",franka_spine_msgs/srv/SwitchOn_Event,builtin_interfaces/msg/Duration,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,franka_fci/msg/HttpReply,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Request,franka_fci/msg/Invoke_BatteryApiClient_get_is_charging_738335e09b6d_Response,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Request,franka_fci/msg/Invoke_BatteryApiClient_get_mobile_charging_system_status_1e3031166947_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_info_1de64150d95e_Response,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Request,franka_fci/msg/Invoke_BatteryApiClient_get_system_states_9dd3f8a317f8_Response,franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Request,";
            case 4: return ",franka_fci/msg/Invoke_BatteryApiClient_stop_wireless_charging_0d3ad4e1a831_Response,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Request,franka_fci/msg/Invoke_BatteryApiClient_try_start_wireless_charging_d8926e99defc_Response,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Request,franka_fci/msg/Invoke_SpineApiClient_fault_reset_6a1356635b6d_Response,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Request,franka_fci/msg/Invoke_SpineApiClient_get_parameters_e7423205c996_Response,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Request,franka_fci/msg/Invoke_SpineApiClient_get_position_31becd8ddffc_Response,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Request,franka_fci/msg/Invoke_SpineApiClient_get_state_bad36672c921_Response,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Request,franka_fci/msg/Invoke_SpineApiClient_halt_motion_fb10785dd57b_Response,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Request,franka_fci/msg/Invoke_SpineApiClient_start_motion_7b3126579025_Response,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Request,franka_fci/msg/Invoke_SpineApiClient_switch_off_f66705e962b5_Response,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Request,franka_fci/msg/Invoke_SpineApiClient_switch_on_63fc65457fc0_Response,geometry_msgs/msg/PoseWithCovariance,geometry_msgs/msg/Transform,geometry_msgs/msg/TransformStamped,geometry_msgs/msg/TwistWithCovariance,nav_msgs/msg/Odometry,sensor_msgs/msg/BatteryState,std_msgs/msg/Bool,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,tf2_msgs/msg/TFMessage,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,";
            case 5: return ",trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/libfranka/Gripper/readOnce_2f7ea1253d54,/libfranka/Robot/readOnce_5f240c9df64c,/libfranka/VacuumGripper/readOnce_9b95285c9264,/libfranka/ActiveControl/readOnce_3abe296b3955,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/libfranka/CartesianPose/CartesianPose_12b492039855,/libfranka/CartesianPose/CartesianPose_b6edc0d63b79,/libfranka/CartesianVelocities/CartesianVelocities_450ef02d4cde,/libfranka/CartesianVelocities/CartesianVelocities_8c0c115a49cb,/libfranka/Duration/Duration_277182aaddc0,/libfranka/Gripper/Gripper_eaf72f5aedab,/libfranka/Gripper/grasp_bce9bca8ab5d,/libfranka/Gripper/homing_1a9dc4f35a5b,/libfranka/Gripper/move_18b6a892ca85,/libfranka/Gripper/stop_c19b42c1db00,";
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
        for (int i = 0; i < 6; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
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
        switch (typeId) {
            case 1232880649: return "gripper_motion_latch";
            case 2109818221: return "gripper_motion_latch";
            case -1285213019: return "gripper_motion_latch";
            case -34782807: return "gripper_motion_latch";
            case -1576866325: return "gripper_motion_latch";
            case 1522955617: return "gripper_motion_latch";
            case -1222397670: return "gripper_motion_latch";
            case -1077050297: return "gripper_motion_latch";
            case 888183795: return "gripper_motion_latch";
            case 1540695730: return "gripper_motion_latch";
            case 1348431311: return "homogeneous_pose_validate";
            case -1139204027: return "elbow_sign_validate";
            case -1653461195: return "rate_limit_7dof";
            case 1874912192: return "lowpass_filter";
            default: return null;
        }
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

    @Import(name = "wros_java_plat_franka_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_franka_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_franka_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_franka_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_franka_rt_compute")
    public static native int rawRtCompute(long selector, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_franka_rt_validate")
    public static native int rawRtValidate(long selector, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_franka_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_franka_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_franka_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_franka_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xf2, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xf0, (byte)0xbf, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xe8, (byte)0xbf, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xf0, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xd0, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xf0, (byte)0xbf, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xa0, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xb0, (byte)0xbf, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xc0, (byte)0x3f, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0xd0, (byte)0xbf};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public double position;
        public double desired_position;
        public double commanded_position;
        public double commanded_velocity;
        public double commanded_acceleration;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.position = -1.0;
            rec.desired_position = 1.0;
            rec.commanded_position = -1.0;
            rec.commanded_velocity = -0.0625;
            rec.commanded_acceleration = -0.25;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{0, 1, 1, 1, 2, 1, 3, 1, 4, 1};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[5];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.position = Double.longBitsToDouble(bits[0]);
            rec.desired_position = Double.longBitsToDouble(bits[1]);
            rec.commanded_position = Double.longBitsToDouble(bits[2]);
            rec.commanded_velocity = Double.longBitsToDouble(bits[3]);
            rec.commanded_acceleration = Double.longBitsToDouble(bits[4]);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 12 : positions[0];
            { long bw = Double.doubleToRawLongBits(this.position);
              out[at0 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at0 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at0 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at0 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at0 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at0 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at0 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at0 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at0, b = at0 + 7; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at1 = wire == null ? 28 : positions[1];
            { long bw = Double.doubleToRawLongBits(this.desired_position);
              out[at1 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at1 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at1 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at1 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at1 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at1 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at1 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at1 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at1, b = at1 + 7; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at2 = wire == null ? 44 : positions[2];
            { long bw = Double.doubleToRawLongBits(this.commanded_position);
              out[at2 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at2 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at2 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at2 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at2 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at2 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at2 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at2 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at2, b = at2 + 7; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at3 = wire == null ? 60 : positions[3];
            { long bw = Double.doubleToRawLongBits(this.commanded_velocity);
              out[at3 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at3 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at3 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at3 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at3 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at3 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at3 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at3 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at3, b = at3 + 7; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
            int at4 = wire == null ? 76 : positions[4];
            { long bw = Double.doubleToRawLongBits(this.commanded_acceleration);
              out[at4 + 0] = (byte)((bw >>> 0) & 0xffL);
              out[at4 + 1] = (byte)((bw >>> 8) & 0xffL);
              out[at4 + 2] = (byte)((bw >>> 16) & 0xffL);
              out[at4 + 3] = (byte)((bw >>> 24) & 0xffL);
              out[at4 + 4] = (byte)((bw >>> 32) & 0xffL);
              out[at4 + 5] = (byte)((bw >>> 40) & 0xffL);
              out[at4 + 6] = (byte)((bw >>> 48) & 0xffL);
              out[at4 + 7] = (byte)((bw >>> 56) & 0xffL);
            }
            if (frame[1] == 0) {
                for (int a = at4, b = at4 + 7; a < b; ++a, --b) {
                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;
                }
            }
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

        public int rtCompute(long selector, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawRtCompute(selector, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
            this.lastStatus = st;
            this.lastWritten = (int)written[0];
            return st == 0 ? this.lastWritten : -st;
        }

        public int rtValidate(long selector, byte[] src, byte[] dst) {
            byte[] s = (src != null && src.length > 0) ? src : new byte[1];
            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];
            long sLen = src == null ? 0L : (long)src.length;
            long dLen = dst == null ? 0L : (long)dst.length;
            long[] written = new long[1];
            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }
            int st = rawRtValidate(selector, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));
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
    public static final int DOMAIN_DOF = 7;
    public static final int DOMAIN_CONTROL_HZ = 1000;
    public static final int FRANKA_MODE_OTHER = 0;
    public static final int FRANKA_MODE_IDLE = 1;
    public static final int FRANKA_MODE_MOVE = 2;
    public static final int FRANKA_MODE_GUIDING = 3;
    public static final int FRANKA_MODE_REFLEX = 4;
    public static final int FRANKA_MODE_RECOVERY = 6;
    public static final int FRANKA_CTRL_JOINT_IMPEDANCE = 0;
    public static final int FRANKA_CTRL_CARTESIAN_IMPEDANCE = 1;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class FrankaModeCmd {
        public static final int MAGIC = 1464995329;
        public int robotModeReq;
        public int controllerMode;
        public int errorRecoveryFlag;
        public int rtEnforceFlag;
        public int collisionTorqueMnm;
        public FrankaModeCmd() {
            this.robotModeReq = 2;
            this.controllerMode = 0;
            this.errorRecoveryFlag = 1;
            this.rtEnforceFlag = 1;
            this.collisionTorqueMnm = 20000;
        }
        public static FrankaModeCmd sample() { return new FrankaModeCmd(); }
        public boolean validate() {
            if (this.robotModeReq < 0 || this.robotModeReq > 6) return false;
            if (this.controllerMode < 0 || this.controllerMode > 3) return false;
            if (this.errorRecoveryFlag < 0 || this.errorRecoveryFlag > 1) return false;
            if (this.rtEnforceFlag < 0 || this.rtEnforceFlag > 1) return false;
            if (this.collisionTorqueMnm < 1000 || this.collisionTorqueMnm > 100000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.robotModeReq);
            writeI32Le(out, 8, this.controllerMode);
            writeI32Le(out, 12, this.errorRecoveryFlag);
            writeI32Le(out, 16, this.rtEnforceFlag);
            writeI32Le(out, 20, this.collisionTorqueMnm);
            return 24;
        }
        public static FrankaModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FrankaModeCmd r = new FrankaModeCmd();
            r.robotModeReq = readI32Le(data, 4);
            r.controllerMode = readI32Le(data, 8);
            r.errorRecoveryFlag = readI32Le(data, 12);
            r.rtEnforceFlag = readI32Le(data, 16);
            r.collisionTorqueMnm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FrankaJointMotionCmd {
        public static final int MAGIC = 1464995330;
        public int motionTypeCode;
        public int jointIndex;
        public int posQMrad;
        public int velDqMradS;
        public int torqueTauMnm;
        public FrankaJointMotionCmd() {
            this.motionTypeCode = 1;
            this.jointIndex = 2;
            this.posQMrad = 450;
            this.velDqMradS = 600;
            this.torqueTauMnm = 12000;
        }
        public static FrankaJointMotionCmd sample() { return new FrankaJointMotionCmd(); }
        public boolean validate() {
            if (this.motionTypeCode < 0 || this.motionTypeCode > 3) return false;
            if (this.jointIndex < 0 || this.jointIndex > 6) return false;
            if (this.posQMrad < -2897 || this.posQMrad > 2897) return false;
            if (this.velDqMradS < -2175 || this.velDqMradS > 2175) return false;
            if (this.torqueTauMnm < -87000 || this.torqueTauMnm > 87000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.motionTypeCode);
            writeI32Le(out, 8, this.jointIndex);
            writeI32Le(out, 12, this.posQMrad);
            writeI32Le(out, 16, this.velDqMradS);
            writeI32Le(out, 20, this.torqueTauMnm);
            return 24;
        }
        public static FrankaJointMotionCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FrankaJointMotionCmd r = new FrankaJointMotionCmd();
            r.motionTypeCode = readI32Le(data, 4);
            r.jointIndex = readI32Le(data, 8);
            r.posQMrad = readI32Le(data, 12);
            r.velDqMradS = readI32Le(data, 16);
            r.torqueTauMnm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FrankaGripperGraspCmd {
        public static final int MAGIC = 1464995331;
        public int gripperOpCode;
        public int targetWidthUm;
        public int speedUmS;
        public int graspForceMn;
        public int epsOuterUm;
        public FrankaGripperGraspCmd() {
            this.gripperOpCode = 2;
            this.targetWidthUm = 40000;
            this.speedUmS = 35000;
            this.graspForceMn = 25000;
            this.epsOuterUm = 2000;
        }
        public static FrankaGripperGraspCmd sample() { return new FrankaGripperGraspCmd(); }
        public boolean validate() {
            if (this.gripperOpCode < 0 || this.gripperOpCode > 3) return false;
            if (this.targetWidthUm < 0 || this.targetWidthUm > 80000) return false;
            if (this.speedUmS < 1000 || this.speedUmS > 100000) return false;
            if (this.graspForceMn < 1000 || this.graspForceMn > 140000) return false;
            if (this.epsOuterUm < 0 || this.epsOuterUm > 10000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.gripperOpCode);
            writeI32Le(out, 8, this.targetWidthUm);
            writeI32Le(out, 12, this.speedUmS);
            writeI32Le(out, 16, this.graspForceMn);
            writeI32Le(out, 20, this.epsOuterUm);
            return 24;
        }
        public static FrankaGripperGraspCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FrankaGripperGraspCmd r = new FrankaGripperGraspCmd();
            r.gripperOpCode = readI32Le(data, 4);
            r.targetWidthUm = readI32Le(data, 8);
            r.speedUmS = readI32Le(data, 12);
            r.graspForceMn = readI32Le(data, 16);
            r.epsOuterUm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FrankaModelTelemetry {
        public static final int MAGIC = 1464995332;
        public int robotModeState;
        public int controlRatePct;
        public int measQMrad;
        public int extTauMnm;
        public int contactFlagMask;
        public FrankaModelTelemetry() {
            this.robotModeState = 2;
            this.controlRatePct = 99;
            this.measQMrad = 448;
            this.extTauMnm = 850;
            this.contactFlagMask = 0;
        }
        public static FrankaModelTelemetry sample() { return new FrankaModelTelemetry(); }
        public boolean validate() {
            if (this.robotModeState < 0 || this.robotModeState > 6) return false;
            if (this.controlRatePct < 0 || this.controlRatePct > 100) return false;
            if (this.measQMrad < -2897 || this.measQMrad > 2897) return false;
            if (this.extTauMnm < -87000 || this.extTauMnm > 87000) return false;
            if (this.contactFlagMask < 0 || this.contactFlagMask > 127) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.robotModeState);
            writeI32Le(out, 8, this.controlRatePct);
            writeI32Le(out, 12, this.measQMrad);
            writeI32Le(out, 16, this.extTauMnm);
            writeI32Le(out, 20, this.contactFlagMask);
            return 24;
        }
        public static FrankaModelTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            FrankaModelTelemetry r = new FrankaModelTelemetry();
            r.robotModeState = readI32Le(data, 4);
            r.controlRatePct = readI32Le(data, 8);
            r.measQMrad = readI32Le(data, 12);
            r.extTauMnm = readI32Le(data, 16);
            r.contactFlagMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class FrankaModeRecoveryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FrankaModeRecoveryClient(RobotClient client) { this.client = client; }
        public IoResult recoverAndSetCollisionIo(FrankaModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int recoverAndSetCollision(FrankaModeCmd cmd, byte[] dst) {
            IoResult r = recoverAndSetCollisionIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FrankaArmMotionClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FrankaArmMotionClient(RobotClient client) { this.client = client; }
        public IoResult sendRtJointCommandIo(FrankaJointMotionCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendRtJointCommand(FrankaJointMotionCmd cmd, byte[] dst) {
            IoResult r = sendRtJointCommandIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FrankaGripperClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FrankaGripperClient(RobotClient client) { this.client = client; }
        public IoResult executeGraspActionIo(FrankaGripperGraspCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int executeGraspAction(FrankaGripperGraspCmd cmd, byte[] dst) {
            IoResult r = executeGraspActionIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class FrankaModelTelemetryClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public FrankaModelTelemetryClient(RobotClient client) { this.client = client; }
        public IoResult decodeRobotStateAndElbowIo(FrankaModelTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int decodeRobotStateAndElbow(FrankaModelTelemetry cmd, byte[] dst) {
            IoResult r = decodeRobotStateAndElbowIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 9;
    public static final int MUJOCO_NV = 9;
    public static final int MUJOCO_NU = 8;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",franka::Torques::Torques,franka::JointPositions::JointPositions,franka::JointVelocities::JointVelocities,franka::CartesianPose::CartesianPose,franka::CartesianVelocities::CartesianVelocities,franka::MotionFinished,franka::Duration::Duration,franka::Duration::toSec,franka::Duration::toMSec,franka::Errors::Errors,franka::Gripper::Gripper,franka::Gripper::homing,franka::Gripper::grasp,franka::Gripper::move,franka::Gripper::stop,franka::Gripper::readOnce,franka::Gripper::serverVersion,franka::Robot::Robot,franka::Robot::control,franka::Robot::read,franka::Robot::readOnce,franka::Robot::getVirtualWall,franka::Robot::setCollisionBehavior,franka::Robot::setJointImpedance,franka::Robot::setCartesianImpedance,franka::Robot::setGuidingMode,franka::Robot::setK,franka::Robot::setEE,franka::Robot::setLoad,franka::Robot::automaticErrorRecovery,franka::Robot::stop,franka::Robot::loadModel,franka::Robot::serverVersion,franka::Model::Model,franka::Model::pose,franka::Model::bodyJacobian,franka::Model::zeroJacobian,franka::Model::mass,franka::Model::coriolis,franka::Model::gravity,franka::isValidElbow,franka::isHomogeneousTransformation,franka::hasRealtimeKernel,franka::setCurrentThreadToHighestSchedulerPriority,franka::CartesianPose::hasElbow,franka::CartesianVelocities::hasElbow,franka::logToCSV,franka::IncompatibleVersionException::IncompatibleVersionException,franka::ControlException::ControlException,franka::lowpassFilter,franka::cartesianLowpassFilter,franka::limitRate,franka::VacuumGripper::VacuumGripper,franka::VacuumGripper::vacuum,franka::VacuumGripper::dropOff,franka::VacuumGripper::stop,franka::VacuumGripper::readOnce,franka::VacuumGripper::serverVersion,franka::Robot::startTorqueControl,franka::ActiveControl::writeOnce,franka::ActiveControl::readOnce,";
            case 1: return ",franka::computeUpperLimitsJointVelocity,franka::computeLowerLimitsJointVelocity,franka::Robot::startJointPositionControl,franka::Robot::startJointVelocityControl,franka::Robot::startCartesianPositionControl,franka::Robot::startCartesianVelocityControl,franka::ActiveTorqueControl::writeOnce,franka::checkMatrix,franka::checkElbow,franka::ActiveControlBase::readOnce,franka::ActiveControlBase::writeOnce,franka::Robot::startCartesianPoseControl,franka::Robot::getRobotModel,franka::RobotModel::RobotModel,franka::RobotModel::coriolis,franka::RobotModel::gravity,franka::RobotModel::mass,franka::LoggingSinkInterface::getName,franka::LoggingSinkInterface::logInfo,franka::LoggingSinkInterface::logWarn,franka::LoggingSinkInterface::logError,franka::CoutLoggingSink::getName,franka::CoutLoggingSink::logInfo,franka::CoutLoggingSink::logWarn,franka::CoutLoggingSink::logError,franka::logging::addLogger,franka::logging::removeLogger,franka::logging::removeAllLoggers,franka::logging::logInfo,franka::logging::logWarn,franka::logging::logError,franka::Robot::getUpperJointVelocityLimits,franka::Robot::getLowerJointVelocityLimits,franka::Robot::startAsyncJointPositionControl,franka::PositionBasedJointVelocityLimitConstants::PositionBasedJointVelocityLimitConstants,franka::JointVelocityLimitsConfig::JointVelocityLimitsConfig,franka::JointVelocityLimitsConfig::getJointParams,franka::JointVelocityLimitsConfig::getUpperJointVelocityLimits,franka::JointVelocityLimitsConfig::getLowerJointVelocityLimits,franka::RobotModel::pose,franka::RobotModel::poseEe,franka::RobotModel::poseFlange,franka::RobotModel::poseStiffness,franka::RobotModel::bodyJacobian,franka::RobotModel::bodyJacobianFlange,franka::RobotModel::bodyJacobianEe,franka::RobotModel::bodyJacobianStiffness,franka::RobotModel::zeroJacobian,";
            case 2: return ",franka::RobotModel::zeroJacobianFlange,franka::RobotModel::zeroJacobianEe,franka::RobotModel::zeroJacobianStiffness,franka::AsyncPositionControlHandler::configure,franka::AsyncPositionControlHandler::setJointPositionTarget,franka::AsyncPositionControlHandler::getTargetFeedback,franka::AsyncPositionControlHandler::stopControl,franka::CartesianPose::hasValidElbow,franka::CartesianVelocities::hasValidElbow,franka::Robot::setFilters,franka::Robot::isMobileRobot,franka::MobileModel::MobileModel,franka::MobileModel::pose,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",franka::ControllerMode,franka::Frame,franka::RealtimeConfig,franka::RobotMode,franka::VacuumGripper::ProductionSetupProfile,franka::VacuumGripperDeviceStatus,libfranka::Robot,libfranka::Gripper,libfranka::VacuumGripper,";
            default: return "";
        }
    }
    public static boolean hasNativeMethod(String name) {
        if (name == null || name.isEmpty() || name.indexOf(',') >= 0) return false;
        String needle = "," + name + ",";
        for (int i = 0; i < 3; ++i) if (nativeMethodChunk(i).contains(needle)) return true;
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
