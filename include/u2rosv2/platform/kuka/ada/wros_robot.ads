--  Complete kuka RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   use type Interfaces.Integer_32;
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.kuka.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 131072;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 1645821729;
   Profile_Count           : constant Interfaces.Unsigned_32 := 104;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 67;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 67;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 76;
   Route_Count             : constant Interfaces.Unsigned_32 := 3575;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1850;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 1725;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 24;
   PROFILE_EAC_HEAD_2_0_0 : constant Interfaces.Unsigned_32 := 1769215551;
   PROFILE_EAC_1_3_0 : constant Interfaces.Unsigned_32 := 2434008114;
   PROFILE_EAC_1_3_1 : constant Interfaces.Unsigned_32 := 2450785733;
   PROFILE_EAC_1_4_0 : constant Interfaces.Unsigned_32 := 2722190991;
   PROFILE_EAC_1_4_1 : constant Interfaces.Unsigned_32 := 2705413372;
   PROFILE_EAC_2_0_0 : constant Interfaces.Unsigned_32 := 4204571414;
   PROFILE_FRI_1_11_0 : constant Interfaces.Unsigned_32 := 2677494039;
   PROFILE_FRI_1_13_0 : constant Interfaces.Unsigned_32 := 1234734253;
   PROFILE_FRI_1_14_0 : constant Interfaces.Unsigned_32 := 3837293828;
   PROFILE_FRI_1_15_0 : constant Interfaces.Unsigned_32 := 3405135787;
   PROFILE_FRI_1_16_0 : constant Interfaces.Unsigned_32 := 2389311162;
   PROFILE_FRI_1_17_0 : constant Interfaces.Unsigned_32 := 4125476705;
   PROFILE_FRI_2_5_0 : constant Interfaces.Unsigned_32 := 513508745;
   PROFILE_FRI_2_6_0 : constant Interfaces.Unsigned_32 := 240891340;
   PROFILE_FRI_2_7_0 : constant Interfaces.Unsigned_32 := 1956268531;
   PROFILE_IIQKA_OS2_HUMBLE_1_1_0 : constant Interfaces.Unsigned_32 := 2919605201;
   PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 : constant Interfaces.Unsigned_32 := 1798136452;
   PROFILE_IIQKA_OS2_2_0_0 : constant Interfaces.Unsigned_32 := 1645821729;
   PROFILE_IIWA_MOVEIT_1_4_0 : constant Interfaces.Unsigned_32 := 260836321;
   PROFILE_IIWA_1_1_0 : constant Interfaces.Unsigned_32 := 2635446719;
   PROFILE_IIWA_1_2_0 : constant Interfaces.Unsigned_32 := 3756711566;
   PROFILE_IIWA_1_2_5 : constant Interfaces.Unsigned_32 := 3840599661;
   PROFILE_IIWA_1_3_0 : constant Interfaces.Unsigned_32 := 1187464053;
   PROFILE_IIWA_2_3_1 : constant Interfaces.Unsigned_32 := 51942631;
   PROFILE_KROSHU_2_0_0_2_0_0 : constant Interfaces.Unsigned_32 := 2628871860;
   PROFILE_KROSHU_HUMBLE_1_1_0 : constant Interfaces.Unsigned_32 := 1551120567;
   PROFILE_KROSHU_ROLLING_0_9_0 : constant Interfaces.Unsigned_32 := 2296793338;
   PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 : constant Interfaces.Unsigned_32 := 943347448;
   PROFILE_KROSHU_0_0_1 : constant Interfaces.Unsigned_32 := 2108413734;
   PROFILE_KROSHU_0_0_2 : constant Interfaces.Unsigned_32 := 2091636115;
   PROFILE_KROSHU_0_0_3 : constant Interfaces.Unsigned_32 := 2074858496;
   PROFILE_KROSHU_0_0_4 : constant Interfaces.Unsigned_32 := 2192301829;
   PROFILE_KROSHU_0_0_5 : constant Interfaces.Unsigned_32 := 2175524210;
   PROFILE_KROSHU_0_0_6 : constant Interfaces.Unsigned_32 := 2158746591;
   PROFILE_KROSHU_0_0_7 : constant Interfaces.Unsigned_32 := 2141968972;
   PROFILE_KROSHU_0_9_0 : constant Interfaces.Unsigned_32 := 2402084634;
   PROFILE_KROSHU_0_9_1 : constant Interfaces.Unsigned_32 := 2418862253;
   PROFILE_KROSHU_0_9_2 : constant Interfaces.Unsigned_32 := 2368529396;
   PROFILE_KROSHU_1_0_0 : constant Interfaces.Unsigned_32 := 1859239526;
   PROFILE_KROSHU_1_1_0 : constant Interfaces.Unsigned_32 := 1974411053;
   PROFILE_KROSHU_2_0_0 : constant Interfaces.Unsigned_32 := 3283853459;
   PROFILE_KSS_EKI_2_0_0 : constant Interfaces.Unsigned_32 := 3967730588;
   PROFILE_KSS_MXA_2_0_0 : constant Interfaces.Unsigned_32 := 573768899;
   PROFILE_KSS_RSI_2_0_0 : constant Interfaces.Unsigned_32 := 589044077;
   PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 : constant Interfaces.Unsigned_32 := 3816900930;
   PROFILE_LBR_FOXY_1_1_3 : constant Interfaces.Unsigned_32 := 2059532327;
   PROFILE_LBR_FOXY_1_1_5 : constant Interfaces.Unsigned_32 := 2025977089;
   PROFILE_LBR_GALACTIC_1_0_0 : constant Interfaces.Unsigned_32 := 1249361429;
   PROFILE_LBR_HUMBLE_FRI_1_2_0_0 : constant Interfaces.Unsigned_32 := 2174109963;
   PROFILE_LBR_HUMBLE_FRI_1_2_1_0 : constant Interfaces.Unsigned_32 := 437944420;
   PROFILE_LBR_HUMBLE_FRI_1_2_1_1 : constant Interfaces.Unsigned_32 := 454722039;
   PROFILE_LBR_HUMBLE_FRI_1_2_1_2 : constant Interfaces.Unsigned_32 := 471499658;
   PROFILE_LBR_HUMBLE_FRI_1_2_2_0 : constant Interfaces.Unsigned_32 := 726127297;
   PROFILE_LBR_HUMBLE_FRI_1_2_2_1 : constant Interfaces.Unsigned_32 := 709349678;
   PROFILE_LBR_HUMBLE_FRI_1_2_2_2 : constant Interfaces.Unsigned_32 := 692572059;
   PROFILE_LBR_HUMBLE_FRI_1_2_2_3 : constant Interfaces.Unsigned_32 := 675794440;
   PROFILE_LBR_HUMBLE_FRI_2_2_0_0 : constant Interfaces.Unsigned_32 := 3790340246;
   PROFILE_LBR_HUMBLE_FRI_2_2_1_0 : constant Interfaces.Unsigned_32 := 3915854365;
   PROFILE_LBR_HUMBLE_FRI_2_2_1_1 : constant Interfaces.Unsigned_32 := 3899076746;
   PROFILE_LBR_HUMBLE_FRI_2_2_1_2 : constant Interfaces.Unsigned_32 := 3882299127;
   PROFILE_LBR_HUMBLE_FRI_2_2_2_0 : constant Interfaces.Unsigned_32 := 943355616;
   PROFILE_LBR_HUMBLE_FRI_2_2_2_1 : constant Interfaces.Unsigned_32 := 960133235;
   PROFILE_LBR_HUMBLE_FRI_2_2_2_2 : constant Interfaces.Unsigned_32 := 976910854;
   PROFILE_LBR_HUMBLE_FRI_2_2_2_3 : constant Interfaces.Unsigned_32 := 993688473;
   PROFILE_LBR_HUMBLE_1_2_0 : constant Interfaces.Unsigned_32 := 2269821660;
   PROFILE_LBR_HUMBLE_1_2_1 : constant Interfaces.Unsigned_32 := 2286599279;
   PROFILE_LBR_HUMBLE_1_2_2 : constant Interfaces.Unsigned_32 := 2303376898;
   PROFILE_LBR_HUMBLE_1_2_3 : constant Interfaces.Unsigned_32 := 2320154517;
   PROFILE_LBR_HUMBLE_1_2_4 : constant Interfaces.Unsigned_32 := 2202711184;
   PROFILE_LBR_HUMBLE_1_2_5 : constant Interfaces.Unsigned_32 := 2219488803;
   PROFILE_LBR_HUMBLE_1_3_0 : constant Interfaces.Unsigned_32 := 3995541443;
   PROFILE_LBR_HUMBLE_1_3_1 : constant Interfaces.Unsigned_32 := 3978763824;
   PROFILE_LBR_HUMBLE_1_4_0 : constant Interfaces.Unsigned_32 := 2246852190;
   PROFILE_LBR_HUMBLE_1_4_1 : constant Interfaces.Unsigned_32 := 2263629809;
   PROFILE_LBR_HUMBLE_1_4_2 : constant Interfaces.Unsigned_32 := 2213296952;
   PROFILE_LBR_HUMBLE_1_4_3 : constant Interfaces.Unsigned_32 := 2230074571;
   PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 : constant Interfaces.Unsigned_32 := 1870294616;
   PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 : constant Interfaces.Unsigned_32 := 105816459;
   PROFILE_LBR_JAZZY_FRI_1_2_3_0 : constant Interfaces.Unsigned_32 := 763813541;
   PROFILE_LBR_JAZZY_FRI_1_2_4_0 : constant Interfaces.Unsigned_32 := 3345584764;
   PROFILE_LBR_JAZZY_FRI_1_2_4_1 : constant Interfaces.Unsigned_32 := 3362362383;
   PROFILE_LBR_JAZZY_FRI_1_2_4_2 : constant Interfaces.Unsigned_32 := 3379140002;
   PROFILE_LBR_JAZZY_FRI_1_2_4_3 : constant Interfaces.Unsigned_32 := 3395917621;
   PROFILE_LBR_JAZZY_FRI_1_2_5_0 : constant Interfaces.Unsigned_32 := 2923872483;
   PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 : constant Interfaces.Unsigned_32 := 3920909543;
   PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 : constant Interfaces.Unsigned_32 := 2569487334;
   PROFILE_LBR_JAZZY_FRI_2_2_3_0 : constant Interfaces.Unsigned_32 := 2320831212;
   PROFILE_LBR_JAZZY_FRI_2_2_4_0 : constant Interfaces.Unsigned_32 := 4034027285;
   PROFILE_LBR_JAZZY_FRI_2_2_4_1 : constant Interfaces.Unsigned_32 := 4017249666;
   PROFILE_LBR_JAZZY_FRI_2_2_4_2 : constant Interfaces.Unsigned_32 := 4000472047;
   PROFILE_LBR_JAZZY_FRI_2_2_4_3 : constant Interfaces.Unsigned_32 := 3983694428;
   PROFILE_LBR_JAZZY_FRI_2_2_5_0 : constant Interfaces.Unsigned_32 := 160772270;
   PROFILE_LBR_MELODIC_0_0_0 : constant Interfaces.Unsigned_32 := 3308160899;
   PROFILE_LBR_NOETIC_0_0_0 : constant Interfaces.Unsigned_32 := 2698457472;
   PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 : constant Interfaces.Unsigned_32 := 2703669497;
   PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 : constant Interfaces.Unsigned_32 := 3422665589;
   PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 : constant Interfaces.Unsigned_32 := 878580702;
   PROFILE_YOUBOT_HYDRO_1_1_0 : constant Interfaces.Unsigned_32 := 1783703798;
   PROFILE_YOUBOT_INDIGO_1_1_2 : constant Interfaces.Unsigned_32 := 1277631664;
   PROFILE_YOUBOT_1_0_0 : constant Interfaces.Unsigned_32 := 3468441526;
   PROFILE_YOUBOT_1_1_0 : constant Interfaces.Unsigned_32 := 3573167293;
   PROFILE_YOUBOT_1_1_1 : constant Interfaces.Unsigned_32 := 3556389674;
   PROFILE_YOUBOT_1_1_2 : constant Interfaces.Unsigned_32 := 3539612055;
   PROFILE_YOUBOT_1_1_3 : constant Interfaces.Unsigned_32 := 3522834436;
   WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST : constant Interfaces.Unsigned_32 := 10692987;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS : constant Interfaces.Unsigned_32 := 120001644;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT : constant Interfaces.Unsigned_32 := 190631043;
   WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS : constant Interfaces.Unsigned_32 := 291740885;
   WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION : constant Interfaces.Unsigned_32 := 329757886;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 : constant Interfaces.Unsigned_32 := 330273489;
   WIRE_TYPE_STD_MSGS_MSG_FLOAT64 : constant Interfaces.Unsigned_32 := 429464344;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE : constant Interfaces.Unsigned_32 := 444847766;
   WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY : constant Interfaces.Unsigned_32 := 470553110;
   WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE : constant Interfaces.Unsigned_32 := 640635596;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 674125851;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE : constant Interfaces.Unsigned_32 := 856739846;
   WIRE_TYPE_STD_MSGS_MSG_HEADER : constant Interfaces.Unsigned_32 := 1051438685;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 1082430533;
   WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 1127843338;
   WIRE_TYPE_STD_MSGS_MSG_STRING : constant Interfaces.Unsigned_32 := 1195749121;
   WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY : constant Interfaces.Unsigned_32 := 1303890382;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE : constant Interfaces.Unsigned_32 := 1385888647;
   WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT : constant Interfaces.Unsigned_32 := 1460987083;
   WIRE_TYPE_STD_MSGS_MSG_UINT8 : constant Interfaces.Unsigned_32 := 1462880640;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY : constant Interfaces.Unsigned_32 := 1468727807;
   WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT : constant Interfaces.Unsigned_32 := 1481005428;
   WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE : constant Interfaces.Unsigned_32 := 1522127028;
   WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION : constant Interfaces.Unsigned_32 := 1634692807;
   WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE : constant Interfaces.Unsigned_32 := 1731710282;
   WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE : constant Interfaces.Unsigned_32 := 1928177903;
   WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST : constant Interfaces.Unsigned_32 := 2003436992;
   WIRE_TYPE_STD_MSGS_MSG_UINT32 : constant Interfaces.Unsigned_32 := 2004587353;
   WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION : constant Interfaces.Unsigned_32 := 2007778622;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT : constant Interfaces.Unsigned_32 := 2062206021;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION : constant Interfaces.Unsigned_32 := 2076999440;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 2078656193;
   WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE : constant Interfaces.Unsigned_32 := 2115202616;
   WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE : constant Interfaces.Unsigned_32 := 2124629306;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY : constant Interfaces.Unsigned_32 := 2170580265;
   WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE : constant Interfaces.Unsigned_32 := 2224074000;
   WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST : constant Interfaces.Unsigned_32 := 2434480433;
   WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST : constant Interfaces.Unsigned_32 := 2478991880;
   WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST : constant Interfaces.Unsigned_32 := 2503681276;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL : constant Interfaces.Unsigned_32 := 2709551861;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST : constant Interfaces.Unsigned_32 := 2728878210;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME : constant Interfaces.Unsigned_32 := 2749373673;
   WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE : constant Interfaces.Unsigned_32 := 2777044750;
   WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE : constant Interfaces.Unsigned_32 := 2793640100;
   WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE : constant Interfaces.Unsigned_32 := 2818941008;
   WIRE_TYPE_STD_MSGS_MSG_BOOL : constant Interfaces.Unsigned_32 := 2889004680;
   WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY : constant Interfaces.Unsigned_32 := 2970347861;
   WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST : constant Interfaces.Unsigned_32 := 2975255862;
   WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER : constant Interfaces.Unsigned_32 := 3050940005;
   WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT : constant Interfaces.Unsigned_32 := 3073711352;
   WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE : constant Interfaces.Unsigned_32 := 3079258384;
   WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST : constant Interfaces.Unsigned_32 := 3404056546;
   WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST : constant Interfaces.Unsigned_32 := 3411689724;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 3490289368;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION : constant Interfaces.Unsigned_32 := 3542516987;
   WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION : constant Interfaces.Unsigned_32 := 3590859424;
   WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE : constant Interfaces.Unsigned_32 := 3591148025;
   WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST : constant Interfaces.Unsigned_32 := 3595526178;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO : constant Interfaces.Unsigned_32 := 3610239674;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM : constant Interfaces.Unsigned_32 := 3634546013;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 3637406015;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY : constant Interfaces.Unsigned_32 := 3690838273;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT : constant Interfaces.Unsigned_32 := 3732943991;
   WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES : constant Interfaces.Unsigned_32 := 3962115201;
   WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID : constant Interfaces.Unsigned_32 := 4013926049;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK : constant Interfaces.Unsigned_32 := 4103457345;
   WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE : constant Interfaces.Unsigned_32 := 4274181070;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED : constant Interfaces.Integer_32 := 6;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED : constant Interfaces.Integer_32 := 1;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED : constant Interfaces.Integer_32 := 5;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING : constant Interfaces.Integer_32 := 3;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING : constant Interfaces.Integer_32 := 2;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED : constant Interfaces.Integer_32 := 4;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED : constant Interfaces.Integer_32 := 3;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE : constant Interfaces.Integer_32 := 0;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED : constant Interfaces.Integer_32 := 1;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID : constant Interfaces.Integer_32 := 2;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED : constant Interfaces.Integer_32 := -5;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL : constant Interfaces.Integer_32 := -1;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS : constant Interfaces.Integer_32 := -2;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP : constant Interfaces.Integer_32 := -3;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED : constant Interfaces.Integer_32 := -4;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL : constant Interfaces.Integer_32 := 0;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION : constant Interfaces.Integer_32 := 5;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION : constant Interfaces.Integer_32 := 4;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS : constant Interfaces.Integer_32 := 1;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS : constant Interfaces.Integer_32 := 2;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS : constant Interfaces.Integer_32 := 3;
   CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO : constant Interfaces.Integer_32 := 3;
   CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT : constant Interfaces.Integer_32 := 1;
   CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO : constant Interfaces.Integer_32 := 4;
   CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT : constant Interfaces.Integer_32 := 2;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT : constant Interfaces.Integer_32 := 3;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL : constant Interfaces.Integer_32 := 5;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT : constant Interfaces.Integer_32 := 4;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL : constant Interfaces.Integer_32 := 1;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS : constant Interfaces.Integer_32 := 2;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS : constant Interfaces.Integer_32 := 1;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 : constant Interfaces.Integer_32 := 1;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 : constant Interfaces.Integer_32 := 2;
   CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED : constant Interfaces.Integer_32 := 0;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE : constant Interfaces.Integer_32 := 3;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED : constant Interfaces.Integer_32 := 4;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE : constant Interfaces.Integer_32 := 2;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED : constant Interfaces.Integer_32 := 1;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING : constant Interfaces.Integer_32 := 13;
   CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP : constant Interfaces.Integer_32 := 11;
   CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING : constant Interfaces.Integer_32 := 10;
   CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING : constant Interfaces.Integer_32 := 14;
   CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING : constant Interfaces.Integer_32 := 15;
   CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN : constant Interfaces.Integer_32 := 12;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE : constant Interfaces.Integer_32 := 3;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN : constant Interfaces.Integer_32 := 7;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR : constant Interfaces.Integer_32 := 99;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE : constant Interfaces.Integer_32 := 98;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS : constant Interfaces.Integer_32 := 97;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP : constant Interfaces.Integer_32 := 2;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE : constant Interfaces.Integer_32 := 1;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE : constant Interfaces.Integer_32 := 0;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE : constant Interfaces.Integer_32 := 4;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY : constant Interfaces.Integer_32 := 8;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN : constant Interfaces.Integer_32 := 6;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR : constant Interfaces.Integer_32 := 32;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE : constant Interfaces.Integer_32 := 31;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS : constant Interfaces.Integer_32 := 30;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR : constant Interfaces.Integer_32 := 22;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE : constant Interfaces.Integer_32 := 21;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS : constant Interfaces.Integer_32 := 20;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR : constant Interfaces.Integer_32 := 12;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE : constant Interfaces.Integer_32 := 11;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS : constant Interfaces.Integer_32 := 10;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR : constant Interfaces.Integer_32 := 42;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE : constant Interfaces.Integer_32 := 41;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS : constant Interfaces.Integer_32 := 40;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR : constant Interfaces.Integer_32 := 62;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE : constant Interfaces.Integer_32 := 61;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS : constant Interfaces.Integer_32 := 60;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR : constant Interfaces.Integer_32 := 52;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE : constant Interfaces.Integer_32 := 51;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS : constant Interfaces.Integer_32 := 50;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN : constant Interfaces.Integer_32 := 5;

   function Version return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_version";
   function Profile return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_profile";
   function Recode_Observation (Src : System.Address; N : Interfaces.C.size_t;
      Dst : System.Address; Cap : Interfaces.C.size_t; Reading : Interfaces.C.int;
      Bits : Interfaces.Unsigned_64) return Interfaces.C.size_t
     with Import, Convention => C, External_Name => "wros_plat_recode_observation";
   function Verify_Robot_Client return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_robot";
   function Verify_Agp return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_agp";
   function Verify_Parity return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_parity";
   function Agp_Page_Count (Total_Len : Interfaces.Unsigned_64; Page_Cap : Interfaces.Unsigned_32) return Interfaces.Unsigned_64
     with Import, Convention => C, External_Name => "wros_plat_agp_page_count";
   Domain_Dof              : constant Interfaces.Unsigned_32 := 7;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 1000;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 7;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "kuka.fri.CartesianVector";
   First_Native_Group      : constant String := "vendor_native";
   Kuka_Fri_Session_Idle : constant Interfaces.Integer_32 := 1;
   Kuka_Fri_Monitoring_Ready : constant Interfaces.Integer_32 := 2;
   Kuka_Fri_Commanding_Wait : constant Interfaces.Integer_32 := 3;
   Kuka_Fri_Commanding_Active : constant Interfaces.Integer_32 := 4;
   Kuka_Ctrl_Position : constant Interfaces.Integer_32 := 10;
   Kuka_Ctrl_Joint_Impedance : constant Interfaces.Integer_32 := 20;
   Kuka_Safety_Normal : constant Interfaces.Integer_32 := 0;
   Kuka_Drives_Enable : constant Interfaces.Integer_32 := 1;
   -- Record KukaFriSessionModeCmd: KUKA FRI/KSS session arming and control-mode configuration
   type Kuka_Fri_Session_Mode_Cmd is record
      Session_State_Req : Interfaces.Integer_32;
      Ctrl_Mode_Code : Interfaces.Integer_32;
      Drives_Enable_Bit : Interfaces.Integer_32;
      Safety_Ack_Bit : Interfaces.Integer_32;
      Sample_Rate_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kuka_Fri_Session_Mode_Cmd);
   -- Record KukaFriJointTorqueCmd: 1kHz KUKA LBR iiwa FRI joint position + stiffness + torque overlay
   type Kuka_Fri_Joint_Torque_Cmd is record
      Axis_Index : Interfaces.Integer_32;
      Pos_Q_Mrad : Interfaces.Integer_32;
      Stiffness_Nm_Rad : Interfaces.Integer_32;
      Damping_Permille : Interfaces.Integer_32;
      Torque_Overlay_Mnm : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kuka_Fri_Joint_Torque_Cmd);
   -- Record KukaRsiCartesianCmd: KUKA RSI Cartesian correction and KRC IO output command
   type Kuka_Rsi_Cartesian_Cmd is record
      Rsi_Frame_Id : Interfaces.Integer_32;
      Dx_Um : Interfaces.Integer_32;
      Dy_Um : Interfaces.Integer_32;
      Dz_Um : Interfaces.Integer_32;
      Krc_Dout_Mask : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kuka_Rsi_Cartesian_Cmd);
   -- Record KukaFriMonitorTelemetry: KUKA KssStatus, tracking quality, and measured joint torque telemetry
   type Kuka_Fri_Monitor_Telemetry is record
      Session_State_Code : Interfaces.Integer_32;
      Tracking_Perf_Pct : Interfaces.Integer_32;
      Meas_Q_Mrad : Interfaces.Integer_32;
      Ext_Tau_Mnm : Interfaces.Integer_32;
      Kss_Drives_On_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kuka_Fri_Monitor_Telemetry);
   function Domain_Dof_Query return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dom_dof";
   function Domain_Hz_Query return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dom_control_hz";
   function Verify_Domain_Workflow return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_domain_workflow";
   function Has_First_Native_Method return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_first_native_method";
   function Has_Native_Method_N (Name : System.Address; Len : Interfaces.C.size_t) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_native_method_n";
   function Has_Native_Group_N (Name : System.Address; Len : Interfaces.C.size_t) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_native_group_n";
   function Mujoco_Admit_Target_Mrad (Angle_Mrad : Interfaces.Integer_32) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_mujoco_admit_target_mrad";
   function Mujoco_Compute_Pd_Milli (Target_Mrad, Qpos_Mrad, Qvel_Mrad_S : Interfaces.Integer_32) return Interfaces.Integer_32
     with Import, Convention => C, External_Name => "wros_plat_mujoco_compute_pd_milli";
   function Mujoco_Encode_Driver_Submit (Seq, Deadline_Ns : Interfaces.Unsigned_64; Angle_Mrad : Interfaces.Integer_32; Dst : System.Address; Cap : Interfaces.C.size_t) return Interfaces.C.size_t
     with Import, Convention => C, External_Name => "wros_plat_mujoco_encode_driver_submit";
   function Mujoco_Decode_Driver_Result (Frame : System.Address; Len : Interfaces.C.size_t; Status_Out, Body_Len_Out, Seq_Out : System.Address) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_mujoco_decode_driver_result";
   function Verify_Mujoco_Protocol return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_mujoco_protocol";
   -- Subsystem KukaFriSessionClient (Kuka_Fri_Session_Client): KUKA::FRI::ClientApplication / kuka_drivers::KssController
   function Kuka_Fri_Session_Client_Configure_Fri_Session_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kuka_fri_session_client_configure_fri_session_mode";
   -- Subsystem KukaFriJointOverlayClient (Kuka_Fri_Joint_Overlay_Client): KUKA::FRI::LBRCommand::setJointPosition / setTorque
   function Kuka_Fri_Joint_Overlay_Client_Send_Fri_Joint_Impedance_Cmd (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd";
   -- Subsystem KukaRsiCartesianIoClient (Kuka_Rsi_Cartesian_Io_Client): kuka_drivers::RsiDriver / KRL IO
   function Kuka_Rsi_Cartesian_Io_Client_Send_Rsi_Cartesian_Corr (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr";
   -- Subsystem KukaFriMonitorClient (Kuka_Fri_Monitor_Client): kuka_driver_interfaces::msg::KssStatus / LBRState
   function Kuka_Fri_Monitor_Client_Read_Kss_And_Fri_Telemetry (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kuka_fri_monitor_client_read_kss_and_fri_telemetry";
   function wros_plat_encode_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_encode_at";
   function wros_plat_decode_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_decode_at";
   function wros_plat_feedback_submit_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_feedback_submit_at";
   function wros_plat_feedback_take_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_feedback_take_at";
   function wros_plat_command_submit_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_command_submit_at";
   function wros_plat_command_result_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_command_result_at";
end Wros_Robot;
