module uwrosv2.kuka.robot;
public import uwrosv2.kuka.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.kuka.v1";
enum uint DEFAULT_VERSION = 131072u;
enum uint DEFAULT_PROFILE_ID = 1645821729u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 67;
enum size_t PROFILE_COUNT = 104;
enum size_t OFFICIAL_RECORD_COUNT = 67;
enum size_t OFFICIAL_CONSTANT_COUNT = 76;
enum size_t ROUTE_COUNT = 3575;
enum size_t ROUTE_SAMPLE_COUNT = 16;
enum size_t FEEDBACK_ROUTE_COUNT = 1850;
enum size_t COMMAND_ROUTE_COUNT = 1725;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 24;
enum uint PROFILE_EAC_HEAD_2_0_0 = 1769215551u;
enum uint PROFILE_EAC_1_3_0 = 2434008114u;
enum uint PROFILE_EAC_1_3_1 = 2450785733u;
enum uint PROFILE_EAC_1_4_0 = 2722190991u;
enum uint PROFILE_EAC_1_4_1 = 2705413372u;
enum uint PROFILE_EAC_2_0_0 = 4204571414u;
enum uint PROFILE_FRI_1_11_0 = 2677494039u;
enum uint PROFILE_FRI_1_13_0 = 1234734253u;
enum uint PROFILE_FRI_1_14_0 = 3837293828u;
enum uint PROFILE_FRI_1_15_0 = 3405135787u;
enum uint PROFILE_FRI_1_16_0 = 2389311162u;
enum uint PROFILE_FRI_1_17_0 = 4125476705u;
enum uint PROFILE_FRI_2_5_0 = 513508745u;
enum uint PROFILE_FRI_2_6_0 = 240891340u;
enum uint PROFILE_FRI_2_7_0 = 1956268531u;
enum uint PROFILE_IIQKA_OS2_HUMBLE_1_1_0 = 2919605201u;
enum uint PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 = 1798136452u;
enum uint PROFILE_IIQKA_OS2_2_0_0 = 1645821729u;
enum uint PROFILE_IIWA_MOVEIT_1_4_0 = 260836321u;
enum uint PROFILE_IIWA_1_1_0 = 2635446719u;
enum uint PROFILE_IIWA_1_2_0 = 3756711566u;
enum uint PROFILE_IIWA_1_2_5 = 3840599661u;
enum uint PROFILE_IIWA_1_3_0 = 1187464053u;
enum uint PROFILE_IIWA_2_3_1 = 51942631u;
enum uint PROFILE_KROSHU_2_0_0_2_0_0 = 2628871860u;
enum uint PROFILE_KROSHU_HUMBLE_1_1_0 = 1551120567u;
enum uint PROFILE_KROSHU_ROLLING_0_9_0 = 2296793338u;
enum uint PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 = 943347448u;
enum uint PROFILE_KROSHU_0_0_1 = 2108413734u;
enum uint PROFILE_KROSHU_0_0_2 = 2091636115u;
enum uint PROFILE_KROSHU_0_0_3 = 2074858496u;
enum uint PROFILE_KROSHU_0_0_4 = 2192301829u;
enum uint PROFILE_KROSHU_0_0_5 = 2175524210u;
enum uint PROFILE_KROSHU_0_0_6 = 2158746591u;
enum uint PROFILE_KROSHU_0_0_7 = 2141968972u;
enum uint PROFILE_KROSHU_0_9_0 = 2402084634u;
enum uint PROFILE_KROSHU_0_9_1 = 2418862253u;
enum uint PROFILE_KROSHU_0_9_2 = 2368529396u;
enum uint PROFILE_KROSHU_1_0_0 = 1859239526u;
enum uint PROFILE_KROSHU_1_1_0 = 1974411053u;
enum uint PROFILE_KROSHU_2_0_0 = 3283853459u;
enum uint PROFILE_KSS_EKI_2_0_0 = 3967730588u;
enum uint PROFILE_KSS_MXA_2_0_0 = 573768899u;
enum uint PROFILE_KSS_RSI_2_0_0 = 589044077u;
enum uint PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 = 3816900930u;
enum uint PROFILE_LBR_FOXY_1_1_3 = 2059532327u;
enum uint PROFILE_LBR_FOXY_1_1_5 = 2025977089u;
enum uint PROFILE_LBR_GALACTIC_1_0_0 = 1249361429u;
enum uint PROFILE_LBR_HUMBLE_FRI_1_2_0_0 = 2174109963u;
enum uint PROFILE_LBR_HUMBLE_FRI_1_2_1_0 = 437944420u;
enum uint PROFILE_LBR_HUMBLE_FRI_1_2_1_1 = 454722039u;
enum uint PROFILE_LBR_HUMBLE_FRI_1_2_1_2 = 471499658u;
enum uint PROFILE_LBR_HUMBLE_FRI_1_2_2_0 = 726127297u;
enum uint PROFILE_LBR_HUMBLE_FRI_1_2_2_1 = 709349678u;
enum uint PROFILE_LBR_HUMBLE_FRI_1_2_2_2 = 692572059u;
enum uint PROFILE_LBR_HUMBLE_FRI_1_2_2_3 = 675794440u;
enum uint PROFILE_LBR_HUMBLE_FRI_2_2_0_0 = 3790340246u;
enum uint PROFILE_LBR_HUMBLE_FRI_2_2_1_0 = 3915854365u;
enum uint PROFILE_LBR_HUMBLE_FRI_2_2_1_1 = 3899076746u;
enum uint PROFILE_LBR_HUMBLE_FRI_2_2_1_2 = 3882299127u;
enum uint PROFILE_LBR_HUMBLE_FRI_2_2_2_0 = 943355616u;
enum uint PROFILE_LBR_HUMBLE_FRI_2_2_2_1 = 960133235u;
enum uint PROFILE_LBR_HUMBLE_FRI_2_2_2_2 = 976910854u;
enum uint PROFILE_LBR_HUMBLE_FRI_2_2_2_3 = 993688473u;
enum uint PROFILE_LBR_HUMBLE_1_2_0 = 2269821660u;
enum uint PROFILE_LBR_HUMBLE_1_2_1 = 2286599279u;
enum uint PROFILE_LBR_HUMBLE_1_2_2 = 2303376898u;
enum uint PROFILE_LBR_HUMBLE_1_2_3 = 2320154517u;
enum uint PROFILE_LBR_HUMBLE_1_2_4 = 2202711184u;
enum uint PROFILE_LBR_HUMBLE_1_2_5 = 2219488803u;
enum uint PROFILE_LBR_HUMBLE_1_3_0 = 3995541443u;
enum uint PROFILE_LBR_HUMBLE_1_3_1 = 3978763824u;
enum uint PROFILE_LBR_HUMBLE_1_4_0 = 2246852190u;
enum uint PROFILE_LBR_HUMBLE_1_4_1 = 2263629809u;
enum uint PROFILE_LBR_HUMBLE_1_4_2 = 2213296952u;
enum uint PROFILE_LBR_HUMBLE_1_4_3 = 2230074571u;
enum uint PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 = 1870294616u;
enum uint PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 = 105816459u;
enum uint PROFILE_LBR_JAZZY_FRI_1_2_3_0 = 763813541u;
enum uint PROFILE_LBR_JAZZY_FRI_1_2_4_0 = 3345584764u;
enum uint PROFILE_LBR_JAZZY_FRI_1_2_4_1 = 3362362383u;
enum uint PROFILE_LBR_JAZZY_FRI_1_2_4_2 = 3379140002u;
enum uint PROFILE_LBR_JAZZY_FRI_1_2_4_3 = 3395917621u;
enum uint PROFILE_LBR_JAZZY_FRI_1_2_5_0 = 2923872483u;
enum uint PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 = 3920909543u;
enum uint PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 = 2569487334u;
enum uint PROFILE_LBR_JAZZY_FRI_2_2_3_0 = 2320831212u;
enum uint PROFILE_LBR_JAZZY_FRI_2_2_4_0 = 4034027285u;
enum uint PROFILE_LBR_JAZZY_FRI_2_2_4_1 = 4017249666u;
enum uint PROFILE_LBR_JAZZY_FRI_2_2_4_2 = 4000472047u;
enum uint PROFILE_LBR_JAZZY_FRI_2_2_4_3 = 3983694428u;
enum uint PROFILE_LBR_JAZZY_FRI_2_2_5_0 = 160772270u;
enum uint PROFILE_LBR_MELODIC_0_0_0 = 3308160899u;
enum uint PROFILE_LBR_NOETIC_0_0_0 = 2698457472u;
enum uint PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 = 2703669497u;
enum uint PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 = 3422665589u;
enum uint PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 = 878580702u;
enum uint PROFILE_YOUBOT_HYDRO_1_1_0 = 1783703798u;
enum uint PROFILE_YOUBOT_INDIGO_1_1_2 = 1277631664u;
enum uint PROFILE_YOUBOT_1_0_0 = 3468441526u;
enum uint PROFILE_YOUBOT_1_1_0 = 3573167293u;
enum uint PROFILE_YOUBOT_1_1_1 = 3556389674u;
enum uint PROFILE_YOUBOT_1_1_2 = 3539612055u;
enum uint PROFILE_YOUBOT_1_1_3 = 3522834436u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST = 10692987u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS = 120001644u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT = 190631043u;
enum uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS = 291740885u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION = 329757886u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 = 330273489u;
enum uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64 = 429464344u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE = 444847766u;
enum uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY = 470553110u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE = 640635596u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE = 674125851u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE = 856739846u;
enum uint WIRE_TYPE_STD_MSGS_MSG_HEADER = 1051438685u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST = 1082430533u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE = 1127843338u;
enum uint WIRE_TYPE_STD_MSGS_MSG_STRING = 1195749121u;
enum uint WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY = 1303890382u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE = 1385888647u;
enum uint WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT = 1460987083u;
enum uint WIRE_TYPE_STD_MSGS_MSG_UINT8 = 1462880640u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY = 1468727807u;
enum uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT = 1481005428u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE = 1522127028u;
enum uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION = 1634692807u;
enum uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE = 1731710282u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE = 1928177903u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST = 2003436992u;
enum uint WIRE_TYPE_STD_MSGS_MSG_UINT32 = 2004587353u;
enum uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION = 2007778622u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT = 2062206021u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION = 2076999440u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST = 2078656193u;
enum uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE = 2115202616u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE = 2124629306u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY = 2170580265u;
enum uint WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE = 2224074000u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST = 2434480433u;
enum uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST = 2478991880u;
enum uint WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST = 2503681276u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL = 2709551861u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST = 2728878210u;
enum uint WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME = 2749373673u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE = 2777044750u;
enum uint WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE = 2793640100u;
enum uint WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE = 2818941008u;
enum uint WIRE_TYPE_STD_MSGS_MSG_BOOL = 2889004680u;
enum uint WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY = 2970347861u;
enum uint WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST = 2975255862u;
enum uint WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER = 3050940005u;
enum uint WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT = 3073711352u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE = 3079258384u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST = 3404056546u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST = 3411689724u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE = 3490289368u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION = 3542516987u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION = 3590859424u;
enum uint WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE = 3591148025u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST = 3595526178u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO = 3610239674u;
enum uint WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM = 3634546013u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE = 3637406015u;
enum uint WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY = 3690838273u;
enum uint WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT = 3732943991u;
enum uint WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES = 3962115201u;
enum uint WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID = 4013926049u;
enum uint WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK = 4103457345u;
enum uint WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE = 4274181070u;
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
enum int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO = 3;
enum int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT = 1;
enum int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO = 4;
enum int CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT = 2;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT = 3;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL = 5;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT = 4;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL = 1;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS = 2;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS = 1;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 = 1;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 = 2;
enum int CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED = 0;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE = 3;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED = 4;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE = 2;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED = 1;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN = 0;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING = 13;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP = 11;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING = 10;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING = 14;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING = 15;
enum int CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN = 12;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE = 3;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN = 7;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR = 99;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE = 98;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS = 97;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP = 2;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE = 1;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE = 0;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE = 4;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY = 8;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN = 6;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR = 32;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE = 31;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS = 30;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR = 22;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE = 21;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS = 20;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR = 12;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE = 11;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS = 10;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR = 42;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE = 41;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS = 40;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR = 62;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE = 61;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS = 60;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR = 52;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE = 51;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS = 50;
enum int CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN = 5;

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
    static immutable string[2] chunks = [
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,",
        ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/eac/MotionStateExternal,"
    ];
    static immutable string[1] cmd = [
        ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,"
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
    uint uwrosv2_d_plat_kuka_version();
    uint uwrosv2_d_plat_kuka_profile();
    uint uwrosv2_d_plat_kuka_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_kuka_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_kuka_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_kuka_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_kuka_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_kuka_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[16] wire;
    private size_t[4] positions;
    private size_t wireSize;
    ubyte cycle_time;
    bool drives_powered;
    bool guard_stop;
    ubyte operation_mode;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.cycle_time = 2;
        rec.drives_powered = true;
        rec.guard_stop = false;
        rec.operation_mode = 3;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_cycle_time(data, rec.cycle_time, &rec.positions[0])) return false;
        if (!read_drives_powered(data, rec.drives_powered, &rec.positions[1])) return false;
        if (!read_guard_stop(data, rec.guard_stop, &rec.positions[2])) return false;
        if (!read_operation_mode(data, rec.operation_mode, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 5;
        outBuf[at0] = cast(ubyte)cycle_time;
        size_t at1 = wireSize ? positions[1] : 6;
        outBuf[at1] = drives_powered ? cast(ubyte)1 : cast(ubyte)0;
        size_t at2 = wireSize ? positions[2] : 8;
        outBuf[at2] = guard_stop ? cast(ubyte)1 : cast(ubyte)0;
        size_t at3 = wireSize ? positions[3] : 11;
        outBuf[at3] = cast(ubyte)operation_mode;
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
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_kuka_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_kuka_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_kuka_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_kuka_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_kuka_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_kuka_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_kuka_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_kuka_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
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
        ubyte[16] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 7;
enum uint DOMAIN_CONTROL_HZ = 1000u;
enum int KUKA_FRI_SESSION_IDLE = 1;
enum int KUKA_FRI_MONITORING_READY = 2;
enum int KUKA_FRI_COMMANDING_WAIT = 3;
enum int KUKA_FRI_COMMANDING_ACTIVE = 4;
enum int KUKA_CTRL_POSITION = 10;
enum int KUKA_CTRL_JOINT_IMPEDANCE = 20;
enum int KUKA_SAFETY_NORMAL = 0;
enum int KUKA_DRIVES_ENABLE = 1;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct KukaFriSessionModeCmd {
    enum int MAGIC = 1464996097;
    int sessionStateReq;
    int ctrlModeCode;
    int drivesEnableBit;
    int safetyAckBit;
    int sampleRateMs;
    @nogc nothrow static KukaFriSessionModeCmd sample() {
        KukaFriSessionModeCmd r;
        r.sessionStateReq = 4;
        r.ctrlModeCode = 20;
        r.drivesEnableBit = 1;
        r.safetyAckBit = 1;
        r.sampleRateMs = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (sessionStateReq < 1 || sessionStateReq > 5) return false;
        if (ctrlModeCode < 10 || ctrlModeCode > 30) return false;
        if (drivesEnableBit < 0 || drivesEnableBit > 1) return false;
        if (safetyAckBit < 0 || safetyAckBit > 1) return false;
        if (sampleRateMs < 1 || sampleRateMs > 20) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, sessionStateReq);
        wrosWriteI32Le(outBuf, 8, ctrlModeCode);
        wrosWriteI32Le(outBuf, 12, drivesEnableBit);
        wrosWriteI32Le(outBuf, 16, safetyAckBit);
        wrosWriteI32Le(outBuf, 20, sampleRateMs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out KukaFriSessionModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.sessionStateReq = wrosReadI32Le(data, 4);
        outRec.ctrlModeCode = wrosReadI32Le(data, 8);
        outRec.drivesEnableBit = wrosReadI32Le(data, 12);
        outRec.safetyAckBit = wrosReadI32Le(data, 16);
        outRec.sampleRateMs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct KukaFriJointTorqueCmd {
    enum int MAGIC = 1464996098;
    int axisIndex;
    int posQMrad;
    int stiffnessNmRad;
    int dampingPermille;
    int torqueOverlayMnm;
    @nogc nothrow static KukaFriJointTorqueCmd sample() {
        KukaFriJointTorqueCmd r;
        r.axisIndex = 3;
        r.posQMrad = 500;
        r.stiffnessNmRad = 450;
        r.dampingPermille = 700;
        r.torqueOverlayMnm = 8000;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (axisIndex < 0 || axisIndex > 6) return false;
        if (posQMrad < -2967 || posQMrad > 2967) return false;
        if (stiffnessNmRad < 0 || stiffnessNmRad > 3000) return false;
        if (dampingPermille < 0 || dampingPermille > 1000) return false;
        if (torqueOverlayMnm < -176000 || torqueOverlayMnm > 176000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, axisIndex);
        wrosWriteI32Le(outBuf, 8, posQMrad);
        wrosWriteI32Le(outBuf, 12, stiffnessNmRad);
        wrosWriteI32Le(outBuf, 16, dampingPermille);
        wrosWriteI32Le(outBuf, 20, torqueOverlayMnm);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out KukaFriJointTorqueCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.axisIndex = wrosReadI32Le(data, 4);
        outRec.posQMrad = wrosReadI32Le(data, 8);
        outRec.stiffnessNmRad = wrosReadI32Le(data, 12);
        outRec.dampingPermille = wrosReadI32Le(data, 16);
        outRec.torqueOverlayMnm = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct KukaRsiCartesianCmd {
    enum int MAGIC = 1464996099;
    int rsiFrameId;
    int dxUm;
    int dyUm;
    int dzUm;
    int krcDoutMask;
    @nogc nothrow static KukaRsiCartesianCmd sample() {
        KukaRsiCartesianCmd r;
        r.rsiFrameId = 42;
        r.dxUm = 1200;
        r.dyUm = -500;
        r.dzUm = 800;
        r.krcDoutMask = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (rsiFrameId < 1 || rsiFrameId > 99999) return false;
        if (dxUm < -50000 || dxUm > 50000) return false;
        if (dyUm < -50000 || dyUm > 50000) return false;
        if (dzUm < -50000 || dzUm > 50000) return false;
        if (krcDoutMask < 0 || krcDoutMask > 255) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, rsiFrameId);
        wrosWriteI32Le(outBuf, 8, dxUm);
        wrosWriteI32Le(outBuf, 12, dyUm);
        wrosWriteI32Le(outBuf, 16, dzUm);
        wrosWriteI32Le(outBuf, 20, krcDoutMask);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out KukaRsiCartesianCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.rsiFrameId = wrosReadI32Le(data, 4);
        outRec.dxUm = wrosReadI32Le(data, 8);
        outRec.dyUm = wrosReadI32Le(data, 12);
        outRec.dzUm = wrosReadI32Le(data, 16);
        outRec.krcDoutMask = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct KukaFriMonitorTelemetry {
    enum int MAGIC = 1464996100;
    int sessionStateCode;
    int trackingPerfPct;
    int measQMrad;
    int extTauMnm;
    int kssDrivesOnBit;
    @nogc nothrow static KukaFriMonitorTelemetry sample() {
        KukaFriMonitorTelemetry r;
        r.sessionStateCode = 4;
        r.trackingPerfPct = 98;
        r.measQMrad = 499;
        r.extTauMnm = 650;
        r.kssDrivesOnBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (sessionStateCode < 1 || sessionStateCode > 5) return false;
        if (trackingPerfPct < 0 || trackingPerfPct > 100) return false;
        if (measQMrad < -2967 || measQMrad > 2967) return false;
        if (extTauMnm < -176000 || extTauMnm > 176000) return false;
        if (kssDrivesOnBit < 0 || kssDrivesOnBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, sessionStateCode);
        wrosWriteI32Le(outBuf, 8, trackingPerfPct);
        wrosWriteI32Le(outBuf, 12, measQMrad);
        wrosWriteI32Le(outBuf, 16, extTauMnm);
        wrosWriteI32Le(outBuf, 20, kssDrivesOnBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out KukaFriMonitorTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.sessionStateCode = wrosReadI32Le(data, 4);
        outRec.trackingPerfPct = wrosReadI32Le(data, 8);
        outRec.measQMrad = wrosReadI32Le(data, 12);
        outRec.extTauMnm = wrosReadI32Le(data, 16);
        outRec.kssDrivesOnBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct KukaFriSessionClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint configureFriSessionMode(ref const KukaFriSessionModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct KukaFriJointOverlayClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendFriJointImpedanceCmd(ref const KukaFriJointTorqueCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct KukaRsiCartesianIoClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sendRsiCartesianCorr(ref const KukaRsiCartesianCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct KukaFriMonitorClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint readKssAndFriTelemetry(ref const KukaFriMonitorTelemetry cmd, scope ubyte[] dst, out ulong written) {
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
enum string MUJOCO_MODEL = "scene.xml";
enum string MUJOCO_JOINT = "joint1";
enum string MUJOCO_ACTUATOR = "actuator1";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 7;
enum size_t MUJOCO_NV = 7;
enum size_t MUJOCO_NU = 7;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",kuka.fri.CartesianVector,kuka.fri.ConnectionInfo,kuka.fri.FRICommandMessage,kuka.fri.FRIMonitoringMessage,kuka.fri.FriIOValue,kuka.fri.JointValues,kuka.fri.MessageCommandData,kuka.fri.MessageHeader,kuka.fri.MessageIpoData,kuka.fri.MessageMonitorData,kuka.fri.QuaternionTransformation,kuka.fri.RedundancyInformation,kuka.fri.RobotInfo,kuka.fri.TimeStamp,kuka/fri_wire/FRICommandMessage,kuka/fri_wire/FRIMonitoringMessage,kuka::fri::ClientApplication::connect,kuka::fri::ClientApplication::step,kuka::fri::ClientApplication::disconnect,kuka::fri::LBRClient::waitForCommand,kuka::fri::LBRClient::command,kuka::fri::LBRClient::monitor,kuka::fri::LBRState::getMeasuredJointPosition,kuka::fri::LBRCommand::setJointPosition,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",vendor_native,"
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
