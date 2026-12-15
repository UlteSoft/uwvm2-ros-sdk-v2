package u2rosv2.platform.kuka;

import org.teavm.interop.Address;
import org.teavm.interop.Import;

/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for kuka. */
public final class Robot {
    private Robot() {}

    public static final String EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kuka.v1";
    public static final int DEFAULT_VERSION = (int)(131072L);
    public static final int DEFAULT_PROFILE_ID = (int)(1645821729L);
    public static final boolean HAS_PROFILE = true;
    public static final boolean HAS_RT = false;
    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;
    public static final long RMW_BUFFER_FLAG = 1L << 33;
    public static final int PROFILE_COUNT = 104;
    public static final int WIRE_TYPE_COUNT = 67;
    public static final int OFFICIAL_RECORD_COUNT = 67;
    public static final int OFFICIAL_CONSTANT_COUNT = 76;
    public static final int ROUTE_COUNT = 3575;
    public static final int ROUTE_SAMPLE_COUNT = 16;
    public static final int FEEDBACK_ROUTE_COUNT = 1850;
    public static final int COMMAND_ROUTE_COUNT = 1725;
    public static final int RT_OP_COUNT = 0;
    public static final int NATIVE_METHOD_COUNT = 24;
    public static final int PROFILE_EAC_HEAD_2_0_0 = (int)(1769215551L);
    public static final int PROFILE_EAC_1_3_0 = (int)(2434008114L);
    public static final int PROFILE_EAC_1_3_1 = (int)(2450785733L);
    public static final int PROFILE_EAC_1_4_0 = (int)(2722190991L);
    public static final int PROFILE_EAC_1_4_1 = (int)(2705413372L);
    public static final int PROFILE_EAC_2_0_0 = (int)(4204571414L);
    public static final int PROFILE_FRI_1_11_0 = (int)(2677494039L);
    public static final int PROFILE_FRI_1_13_0 = (int)(1234734253L);
    public static final int PROFILE_FRI_1_14_0 = (int)(3837293828L);
    public static final int PROFILE_FRI_1_15_0 = (int)(3405135787L);
    public static final int PROFILE_FRI_1_16_0 = (int)(2389311162L);
    public static final int PROFILE_FRI_1_17_0 = (int)(4125476705L);
    public static final int PROFILE_FRI_2_5_0 = (int)(513508745L);
    public static final int PROFILE_FRI_2_6_0 = (int)(240891340L);
    public static final int PROFILE_FRI_2_7_0 = (int)(1956268531L);
    public static final int PROFILE_IIQKA_OS2_HUMBLE_1_1_0 = (int)(2919605201L);
    public static final int PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 = (int)(1798136452L);
    public static final int PROFILE_IIQKA_OS2_2_0_0 = (int)(1645821729L);
    public static final int PROFILE_IIWA_MOVEIT_1_4_0 = (int)(260836321L);
    public static final int PROFILE_IIWA_1_1_0 = (int)(2635446719L);
    public static final int PROFILE_IIWA_1_2_0 = (int)(3756711566L);
    public static final int PROFILE_IIWA_1_2_5 = (int)(3840599661L);
    public static final int PROFILE_IIWA_1_3_0 = (int)(1187464053L);
    public static final int PROFILE_IIWA_2_3_1 = (int)(51942631L);
    public static final int PROFILE_KROSHU_2_0_0_2_0_0 = (int)(2628871860L);
    public static final int PROFILE_KROSHU_HUMBLE_1_1_0 = (int)(1551120567L);
    public static final int PROFILE_KROSHU_ROLLING_0_9_0 = (int)(2296793338L);
    public static final int PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 = (int)(943347448L);
    public static final int PROFILE_KROSHU_0_0_1 = (int)(2108413734L);
    public static final int PROFILE_KROSHU_0_0_2 = (int)(2091636115L);
    public static final int PROFILE_KROSHU_0_0_3 = (int)(2074858496L);
    public static final int PROFILE_KROSHU_0_0_4 = (int)(2192301829L);
    public static final int PROFILE_KROSHU_0_0_5 = (int)(2175524210L);
    public static final int PROFILE_KROSHU_0_0_6 = (int)(2158746591L);
    public static final int PROFILE_KROSHU_0_0_7 = (int)(2141968972L);
    public static final int PROFILE_KROSHU_0_9_0 = (int)(2402084634L);
    public static final int PROFILE_KROSHU_0_9_1 = (int)(2418862253L);
    public static final int PROFILE_KROSHU_0_9_2 = (int)(2368529396L);
    public static final int PROFILE_KROSHU_1_0_0 = (int)(1859239526L);
    public static final int PROFILE_KROSHU_1_1_0 = (int)(1974411053L);
    public static final int PROFILE_KROSHU_2_0_0 = (int)(3283853459L);
    public static final int PROFILE_KSS_EKI_2_0_0 = (int)(3967730588L);
    public static final int PROFILE_KSS_MXA_2_0_0 = (int)(573768899L);
    public static final int PROFILE_KSS_RSI_2_0_0 = (int)(589044077L);
    public static final int PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 = (int)(3816900930L);
    public static final int PROFILE_LBR_FOXY_1_1_3 = (int)(2059532327L);
    public static final int PROFILE_LBR_FOXY_1_1_5 = (int)(2025977089L);
    public static final int PROFILE_LBR_GALACTIC_1_0_0 = (int)(1249361429L);
    public static final int PROFILE_LBR_HUMBLE_FRI_1_2_0_0 = (int)(2174109963L);
    public static final int PROFILE_LBR_HUMBLE_FRI_1_2_1_0 = (int)(437944420L);
    public static final int PROFILE_LBR_HUMBLE_FRI_1_2_1_1 = (int)(454722039L);
    public static final int PROFILE_LBR_HUMBLE_FRI_1_2_1_2 = (int)(471499658L);
    public static final int PROFILE_LBR_HUMBLE_FRI_1_2_2_0 = (int)(726127297L);
    public static final int PROFILE_LBR_HUMBLE_FRI_1_2_2_1 = (int)(709349678L);
    public static final int PROFILE_LBR_HUMBLE_FRI_1_2_2_2 = (int)(692572059L);
    public static final int PROFILE_LBR_HUMBLE_FRI_1_2_2_3 = (int)(675794440L);
    public static final int PROFILE_LBR_HUMBLE_FRI_2_2_0_0 = (int)(3790340246L);
    public static final int PROFILE_LBR_HUMBLE_FRI_2_2_1_0 = (int)(3915854365L);
    public static final int PROFILE_LBR_HUMBLE_FRI_2_2_1_1 = (int)(3899076746L);
    public static final int PROFILE_LBR_HUMBLE_FRI_2_2_1_2 = (int)(3882299127L);
    public static final int PROFILE_LBR_HUMBLE_FRI_2_2_2_0 = (int)(943355616L);
    public static final int PROFILE_LBR_HUMBLE_FRI_2_2_2_1 = (int)(960133235L);
    public static final int PROFILE_LBR_HUMBLE_FRI_2_2_2_2 = (int)(976910854L);
    public static final int PROFILE_LBR_HUMBLE_FRI_2_2_2_3 = (int)(993688473L);
    public static final int PROFILE_LBR_HUMBLE_1_2_0 = (int)(2269821660L);
    public static final int PROFILE_LBR_HUMBLE_1_2_1 = (int)(2286599279L);
    public static final int PROFILE_LBR_HUMBLE_1_2_2 = (int)(2303376898L);
    public static final int PROFILE_LBR_HUMBLE_1_2_3 = (int)(2320154517L);
    public static final int PROFILE_LBR_HUMBLE_1_2_4 = (int)(2202711184L);
    public static final int PROFILE_LBR_HUMBLE_1_2_5 = (int)(2219488803L);
    public static final int PROFILE_LBR_HUMBLE_1_3_0 = (int)(3995541443L);
    public static final int PROFILE_LBR_HUMBLE_1_3_1 = (int)(3978763824L);
    public static final int PROFILE_LBR_HUMBLE_1_4_0 = (int)(2246852190L);
    public static final int PROFILE_LBR_HUMBLE_1_4_1 = (int)(2263629809L);
    public static final int PROFILE_LBR_HUMBLE_1_4_2 = (int)(2213296952L);
    public static final int PROFILE_LBR_HUMBLE_1_4_3 = (int)(2230074571L);
    public static final int PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 = (int)(1870294616L);
    public static final int PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 = (int)(105816459L);
    public static final int PROFILE_LBR_JAZZY_FRI_1_2_3_0 = (int)(763813541L);
    public static final int PROFILE_LBR_JAZZY_FRI_1_2_4_0 = (int)(3345584764L);
    public static final int PROFILE_LBR_JAZZY_FRI_1_2_4_1 = (int)(3362362383L);
    public static final int PROFILE_LBR_JAZZY_FRI_1_2_4_2 = (int)(3379140002L);
    public static final int PROFILE_LBR_JAZZY_FRI_1_2_4_3 = (int)(3395917621L);
    public static final int PROFILE_LBR_JAZZY_FRI_1_2_5_0 = (int)(2923872483L);
    public static final int PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 = (int)(3920909543L);
    public static final int PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 = (int)(2569487334L);
    public static final int PROFILE_LBR_JAZZY_FRI_2_2_3_0 = (int)(2320831212L);
    public static final int PROFILE_LBR_JAZZY_FRI_2_2_4_0 = (int)(4034027285L);
    public static final int PROFILE_LBR_JAZZY_FRI_2_2_4_1 = (int)(4017249666L);
    public static final int PROFILE_LBR_JAZZY_FRI_2_2_4_2 = (int)(4000472047L);
    public static final int PROFILE_LBR_JAZZY_FRI_2_2_4_3 = (int)(3983694428L);
    public static final int PROFILE_LBR_JAZZY_FRI_2_2_5_0 = (int)(160772270L);
    public static final int PROFILE_LBR_MELODIC_0_0_0 = (int)(3308160899L);
    public static final int PROFILE_LBR_NOETIC_0_0_0 = (int)(2698457472L);
    public static final int PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 = (int)(2703669497L);
    public static final int PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 = (int)(3422665589L);
    public static final int PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 = (int)(878580702L);
    public static final int PROFILE_YOUBOT_HYDRO_1_1_0 = (int)(1783703798L);
    public static final int PROFILE_YOUBOT_INDIGO_1_1_2 = (int)(1277631664L);
    public static final int PROFILE_YOUBOT_1_0_0 = (int)(3468441526L);
    public static final int PROFILE_YOUBOT_1_1_0 = (int)(3573167293L);
    public static final int PROFILE_YOUBOT_1_1_1 = (int)(3556389674L);
    public static final int PROFILE_YOUBOT_1_1_2 = (int)(3539612055L);
    public static final int PROFILE_YOUBOT_1_1_3 = (int)(3522834436L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST = (int)(10692987L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = (int)(120001644L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = (int)(190631043L);
    public static final int WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS = (int)(291740885L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION = (int)(329757886L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = (int)(330273489L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = (int)(429464344L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = (int)(444847766L);
    public static final int WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY = (int)(470553110L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE = (int)(640635596L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = (int)(674125851L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = (int)(856739846L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_HEADER = (int)(1051438685L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = (int)(1082430533L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = (int)(1127843338L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_STRING = (int)(1195749121L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = (int)(1303890382L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = (int)(1385888647L);
    public static final int WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = (int)(1460987083L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_UINT8 = (int)(1462880640L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = (int)(1468727807L);
    public static final int WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT = (int)(1481005428L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE = (int)(1522127028L);
    public static final int WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION = (int)(1634692807L);
    public static final int WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = (int)(1731710282L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = (int)(1928177903L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST = (int)(2003436992L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_UINT32 = (int)(2004587353L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = (int)(2007778622L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = (int)(2062206021L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = (int)(2076999440L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = (int)(2078656193L);
    public static final int WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE = (int)(2115202616L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE = (int)(2124629306L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = (int)(2170580265L);
    public static final int WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = (int)(2224074000L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = (int)(2434480433L);
    public static final int WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = (int)(2478991880L);
    public static final int WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = (int)(2503681276L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = (int)(2709551861L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = (int)(2728878210L);
    public static final int WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = (int)(2749373673L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE = (int)(2777044750L);
    public static final int WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = (int)(2793640100L);
    public static final int WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = (int)(2818941008L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_BOOL = (int)(2889004680L);
    public static final int WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY = (int)(2970347861L);
    public static final int WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = (int)(2975255862L);
    public static final int WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = (int)(3050940005L);
    public static final int WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = (int)(3073711352L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE = (int)(3079258384L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST = (int)(3404056546L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST = (int)(3411689724L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = (int)(3490289368L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = (int)(3542516987L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION = (int)(3590859424L);
    public static final int WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE = (int)(3591148025L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST = (int)(3595526178L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = (int)(3610239674L);
    public static final int WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = (int)(3634546013L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = (int)(3637406015L);
    public static final int WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = (int)(3690838273L);
    public static final int WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = (int)(3732943991L);
    public static final int WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES = (int)(3962115201L);
    public static final int WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = (int)(4013926049L);
    public static final int WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = (int)(4103457345L);
    public static final int WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE = (int)(4274181070L);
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
    public static final int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO = 3;
    public static final int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1;
    public static final int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO = 4;
    public static final int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT = 3;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL = 5;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT = 4;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL = 1;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS = 2;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS = 1;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 = 1;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 = 2;
    public static final int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED = 0;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN = 0;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING = 13;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP = 11;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING = 10;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING = 14;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING = 15;
    public static final int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN = 12;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN = 7;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR = 99;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE = 98;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS = 97;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE = 0;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY = 8;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN = 6;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR = 32;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE = 31;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS = 30;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR = 22;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE = 21;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS = 20;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR = 12;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE = 11;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS = 10;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR = 42;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE = 41;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS = 40;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR = 62;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE = 61;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS = 60;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR = 52;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE = 51;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS = 50;
    public static final int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5;

    private static String officialRecordChunk(int idx) {
        switch (idx) {
            case 0: return ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,";
            case 1: return ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,";
            default: return "";
        }
    }
    private static String routeChunk(int idx) {
        switch (idx) {
            case 0: return ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,";
            default: return "";
        }
    }
    private static String feedbackRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/eac/MotionStateExternal,";
            default: return "";
        }
    }
    private static String commandRouteChunk(int idx) {
        switch (idx) {
            case 0: return ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,";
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
        for (int i = 0; i < 2; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));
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

    @Import(name = "wros_java_plat_kuka_version")
    public static native int rawVersion();
    @Import(name = "wros_java_plat_kuka_profile")
    public static native int rawProfile();
    @Import(name = "wros_java_plat_kuka_wire_decode")
    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_kuka_wire_encode")
    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);
    @Import(name = "wros_java_plat_kuka_feedback_submit")
    public static native int rawFeedbackSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_kuka_feedback_take")
    public static native int rawFeedbackTake(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_kuka_command_submit")
    public static native int rawCommandSubmit(long cap, int memory, long req, long size, long out, long capOut, long written);
    @Import(name = "wros_java_plat_kuka_command_result")
    public static native int rawCommandResult(long cap, int memory, long req, long size, long out, long capOut, long written);

    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{(byte)0x00, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x02, (byte)0x01, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x00, (byte)0x03, (byte)0x00};
    public static byte[] sampleFrame() {
        return SAMPLE_FRAME_BYTES.clone();
    }

    public static final class ObservationRecord {
        private byte[] wire;
        private int[] positions;
        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }
        public int cycle_time;
        public boolean drives_powered;
        public boolean guard_stop;
        public int operation_mode;

        public static ObservationRecord sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.cycle_time = 2;
            rec.drives_powered = true;
            rec.guard_stop = false;
            rec.operation_mode = 3;
            return rec;
        }

        private static final int[] OBS_REQS_FLAT = new int[]{1, 0, 2, 0, 4, 0, 7, 0};

        public static ObservationRecord decode(byte[] data) {
            if (data == null) return null;
            long[] bits = new long[4];
            data = data.clone();
            int[] positions = new int[bits.length];
            if (!Observation.projectBatch(data, data.length, 1, OBS_REQS_FLAT, bits, positions)) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data; rec.positions = positions;
            rec.cycle_time = (int)(bits[0] & 0xffL);
            rec.drives_powered = (bits[1] != 0L);
            rec.guard_stop = (bits[2] != 0L);
            rec.operation_mode = (int)(bits[3] & 0xffL);
            return rec;
        }

        public int encode(byte[] out) {
            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;
            if (out == null || out.length < frame.length) return -1;
            System.arraycopy(frame, 0, out, 0, frame.length);
            int at0 = wire == null ? 5 : positions[0];
            out[at0] = (byte)(this.cycle_time & 0xff);
            int at1 = wire == null ? 6 : positions[1];
            out[at1] = (byte)(this.drives_powered ? 1 : 0);
            int at2 = wire == null ? 8 : positions[2];
            out[at2] = (byte)(this.guard_stop ? 1 : 0);
            int at3 = wire == null ? 11 : positions[3];
            out[at3] = (byte)(this.operation_mode & 0xff);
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
    public static final int DOMAIN_DOF = 7;
    public static final int DOMAIN_CONTROL_HZ = 1000;
    public static final int KUKA_FRI_SESSION_IDLE = 1;
    public static final int KUKA_FRI_MONITORING_READY = 2;
    public static final int KUKA_FRI_COMMANDING_WAIT = 3;
    public static final int KUKA_FRI_COMMANDING_ACTIVE = 4;
    public static final int KUKA_CTRL_POSITION = 10;
    public static final int KUKA_CTRL_JOINT_IMPEDANCE = 20;
    public static final int KUKA_SAFETY_NORMAL = 0;
    public static final int KUKA_DRIVES_ENABLE = 1;
    private static int readI32Le(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);
    }
    private static void writeI32Le(byte[] b, int off, int v) {
        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);
        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);
    }

    public static final class KukaFriSessionModeCmd {
        public static final int MAGIC = 1464996097;
        public int sessionStateReq;
        public int ctrlModeCode;
        public int drivesEnableBit;
        public int safetyAckBit;
        public int sampleRateMs;
        public KukaFriSessionModeCmd() {
            this.sessionStateReq = 4;
            this.ctrlModeCode = 20;
            this.drivesEnableBit = 1;
            this.safetyAckBit = 1;
            this.sampleRateMs = 1;
        }
        public static KukaFriSessionModeCmd sample() { return new KukaFriSessionModeCmd(); }
        public boolean validate() {
            if (this.sessionStateReq < 1 || this.sessionStateReq > 5) return false;
            if (this.ctrlModeCode < 10 || this.ctrlModeCode > 30) return false;
            if (this.drivesEnableBit < 0 || this.drivesEnableBit > 1) return false;
            if (this.safetyAckBit < 0 || this.safetyAckBit > 1) return false;
            if (this.sampleRateMs < 1 || this.sampleRateMs > 20) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.sessionStateReq);
            writeI32Le(out, 8, this.ctrlModeCode);
            writeI32Le(out, 12, this.drivesEnableBit);
            writeI32Le(out, 16, this.safetyAckBit);
            writeI32Le(out, 20, this.sampleRateMs);
            return 24;
        }
        public static KukaFriSessionModeCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            KukaFriSessionModeCmd r = new KukaFriSessionModeCmd();
            r.sessionStateReq = readI32Le(data, 4);
            r.ctrlModeCode = readI32Le(data, 8);
            r.drivesEnableBit = readI32Le(data, 12);
            r.safetyAckBit = readI32Le(data, 16);
            r.sampleRateMs = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class KukaFriJointTorqueCmd {
        public static final int MAGIC = 1464996098;
        public int axisIndex;
        public int posQMrad;
        public int stiffnessNmRad;
        public int dampingPermille;
        public int torqueOverlayMnm;
        public KukaFriJointTorqueCmd() {
            this.axisIndex = 3;
            this.posQMrad = 500;
            this.stiffnessNmRad = 450;
            this.dampingPermille = 700;
            this.torqueOverlayMnm = 8000;
        }
        public static KukaFriJointTorqueCmd sample() { return new KukaFriJointTorqueCmd(); }
        public boolean validate() {
            if (this.axisIndex < 0 || this.axisIndex > 6) return false;
            if (this.posQMrad < -2967 || this.posQMrad > 2967) return false;
            if (this.stiffnessNmRad < 0 || this.stiffnessNmRad > 3000) return false;
            if (this.dampingPermille < 0 || this.dampingPermille > 1000) return false;
            if (this.torqueOverlayMnm < -176000 || this.torqueOverlayMnm > 176000) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.axisIndex);
            writeI32Le(out, 8, this.posQMrad);
            writeI32Le(out, 12, this.stiffnessNmRad);
            writeI32Le(out, 16, this.dampingPermille);
            writeI32Le(out, 20, this.torqueOverlayMnm);
            return 24;
        }
        public static KukaFriJointTorqueCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            KukaFriJointTorqueCmd r = new KukaFriJointTorqueCmd();
            r.axisIndex = readI32Le(data, 4);
            r.posQMrad = readI32Le(data, 8);
            r.stiffnessNmRad = readI32Le(data, 12);
            r.dampingPermille = readI32Le(data, 16);
            r.torqueOverlayMnm = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class KukaRsiCartesianCmd {
        public static final int MAGIC = 1464996099;
        public int rsiFrameId;
        public int dxUm;
        public int dyUm;
        public int dzUm;
        public int krcDoutMask;
        public KukaRsiCartesianCmd() {
            this.rsiFrameId = 42;
            this.dxUm = 1200;
            this.dyUm = -500;
            this.dzUm = 800;
            this.krcDoutMask = 1;
        }
        public static KukaRsiCartesianCmd sample() { return new KukaRsiCartesianCmd(); }
        public boolean validate() {
            if (this.rsiFrameId < 1 || this.rsiFrameId > 99999) return false;
            if (this.dxUm < -50000 || this.dxUm > 50000) return false;
            if (this.dyUm < -50000 || this.dyUm > 50000) return false;
            if (this.dzUm < -50000 || this.dzUm > 50000) return false;
            if (this.krcDoutMask < 0 || this.krcDoutMask > 255) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.rsiFrameId);
            writeI32Le(out, 8, this.dxUm);
            writeI32Le(out, 12, this.dyUm);
            writeI32Le(out, 16, this.dzUm);
            writeI32Le(out, 20, this.krcDoutMask);
            return 24;
        }
        public static KukaRsiCartesianCmd decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            KukaRsiCartesianCmd r = new KukaRsiCartesianCmd();
            r.rsiFrameId = readI32Le(data, 4);
            r.dxUm = readI32Le(data, 8);
            r.dyUm = readI32Le(data, 12);
            r.dzUm = readI32Le(data, 16);
            r.krcDoutMask = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class KukaFriMonitorTelemetry {
        public static final int MAGIC = 1464996100;
        public int sessionStateCode;
        public int trackingPerfPct;
        public int measQMrad;
        public int extTauMnm;
        public int kssDrivesOnBit;
        public KukaFriMonitorTelemetry() {
            this.sessionStateCode = 4;
            this.trackingPerfPct = 98;
            this.measQMrad = 499;
            this.extTauMnm = 650;
            this.kssDrivesOnBit = 1;
        }
        public static KukaFriMonitorTelemetry sample() { return new KukaFriMonitorTelemetry(); }
        public boolean validate() {
            if (this.sessionStateCode < 1 || this.sessionStateCode > 5) return false;
            if (this.trackingPerfPct < 0 || this.trackingPerfPct > 100) return false;
            if (this.measQMrad < -2967 || this.measQMrad > 2967) return false;
            if (this.extTauMnm < -176000 || this.extTauMnm > 176000) return false;
            if (this.kssDrivesOnBit < 0 || this.kssDrivesOnBit > 1) return false;
            return true;
        }
        public int encode(byte[] out) {
            if (out == null || out.length < 24 || !validate()) return -1;
            writeI32Le(out, 0, MAGIC);
            writeI32Le(out, 4, this.sessionStateCode);
            writeI32Le(out, 8, this.trackingPerfPct);
            writeI32Le(out, 12, this.measQMrad);
            writeI32Le(out, 16, this.extTauMnm);
            writeI32Le(out, 20, this.kssDrivesOnBit);
            return 24;
        }
        public static KukaFriMonitorTelemetry decode(byte[] data) {
            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;
            KukaFriMonitorTelemetry r = new KukaFriMonitorTelemetry();
            r.sessionStateCode = readI32Le(data, 4);
            r.trackingPerfPct = readI32Le(data, 8);
            r.measQMrad = readI32Le(data, 12);
            r.extTauMnm = readI32Le(data, 16);
            r.kssDrivesOnBit = readI32Le(data, 20);
            return r.validate() ? r : null;
        }
    }

    public static final class KukaFriSessionClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public KukaFriSessionClient(RobotClient client) { this.client = client; }
        public IoResult configureFriSessionModeIo(KukaFriSessionModeCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int configureFriSessionMode(KukaFriSessionModeCmd cmd, byte[] dst) {
            IoResult r = configureFriSessionModeIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class KukaFriJointOverlayClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public KukaFriJointOverlayClient(RobotClient client) { this.client = client; }
        public IoResult sendFriJointImpedanceCmdIo(KukaFriJointTorqueCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendFriJointImpedanceCmd(KukaFriJointTorqueCmd cmd, byte[] dst) {
            IoResult r = sendFriJointImpedanceCmdIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class KukaRsiCartesianIoClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public KukaRsiCartesianIoClient(RobotClient client) { this.client = client; }
        public IoResult sendRsiCartesianCorrIo(KukaRsiCartesianCmd cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitCommandSeqIo(seq, wire, dst);
        }
        public int sendRsiCartesianCorr(KukaRsiCartesianCmd cmd, byte[] dst) {
            IoResult r = sendRsiCartesianCorrIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final class KukaFriMonitorClient {
        public final RobotClient client;
        public long nextSeq = 1L;
        public KukaFriMonitorClient(RobotClient client) { this.client = client; }
        public IoResult readKssAndFriTelemetryIo(KukaFriMonitorTelemetry cmd, byte[] dst) {
            if (this.client == null || cmd == null) return new IoResult(22, 0);
            byte[] wire = new byte[24];
            if (cmd.encode(wire) != 24) return new IoResult(22, 0);
            long seq = this.nextSeq++;
            return this.client.submitFeedbackSeqIo(seq, wire, dst);
        }
        public int readKssAndFriTelemetry(KukaFriMonitorTelemetry cmd, byte[] dst) {
            IoResult r = readKssAndFriTelemetryIo(cmd, dst);
            return r.status == 0 ? r.written : -r.status;
        }
    }

    public static final int MUJOCO_SUBMIT_BYTES = 288;
    public static final int MUJOCO_RESULT_BYTES = 40;
    public static final long MUJOCO_STATUS_OUT_OF_RANGE = 13L;
    public static final int MUJOCO_NQ = 7;
    public static final int MUJOCO_NV = 7;
    public static final int MUJOCO_NU = 7;
    public static final int MUJOCO_DIRECT_STEPS = 128;
    private static String nativeMethodChunk(int idx) {
        switch (idx) {
            case 0: return ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,";
            default: return "";
        }
    }
    private static String nativeGroupChunk(int idx) {
        switch (idx) {
            case 0: return ",vendor_native,";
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
