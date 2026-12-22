/** Public kuka Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_KUKA_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.kuka.v1"
#define UWROSV2_KUKA_DEFAULT_VERSION UINT32_C(131072)
#define UWROSV2_KUKA_DEFAULT_PROFILE_ID UINT32_C(1645821729)
#define UWROSV2_KUKA_HAS_PROFILE 1
#define UWROSV2_KUKA_HAS_RT 0
#define UWROSV2_KUKA_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_KUKA_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_KUKA_WIRE_TYPE_COUNT 67u
#define UWROSV2_KUKA_PROFILE_COUNT 104u
#define UWROSV2_KUKA_OFFICIAL_RECORD_COUNT 67u
#define UWROSV2_KUKA_OFFICIAL_CONSTANT_COUNT 76u
#define UWROSV2_KUKA_ROUTE_COUNT 3575u
#define UWROSV2_KUKA_ROUTE_SAMPLE_COUNT 16u
#define UWROSV2_KUKA_FEEDBACK_ROUTE_COUNT 1850u
#define UWROSV2_KUKA_COMMAND_ROUTE_COUNT 1725u
#define UWROSV2_KUKA_RT_OP_COUNT 0u
#define UWROSV2_KUKA_NATIVE_METHOD_COUNT 24u
#define UWROSV2_KUKA_AGP_HEADER_LEN 24u
#define UWROSV2_KUKA_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_KUKA_PROFILE_EAC_HEAD_2_0_0 UINT32_C(1769215551)
#define UWROSV2_KUKA_PROFILE_EAC_1_3_0 UINT32_C(2434008114)
#define UWROSV2_KUKA_PROFILE_EAC_1_3_1 UINT32_C(2450785733)
#define UWROSV2_KUKA_PROFILE_EAC_1_4_0 UINT32_C(2722190991)
#define UWROSV2_KUKA_PROFILE_EAC_1_4_1 UINT32_C(2705413372)
#define UWROSV2_KUKA_PROFILE_EAC_2_0_0 UINT32_C(4204571414)
#define UWROSV2_KUKA_PROFILE_FRI_1_11_0 UINT32_C(2677494039)
#define UWROSV2_KUKA_PROFILE_FRI_1_13_0 UINT32_C(1234734253)
#define UWROSV2_KUKA_PROFILE_FRI_1_14_0 UINT32_C(3837293828)
#define UWROSV2_KUKA_PROFILE_FRI_1_15_0 UINT32_C(3405135787)
#define UWROSV2_KUKA_PROFILE_FRI_1_16_0 UINT32_C(2389311162)
#define UWROSV2_KUKA_PROFILE_FRI_1_17_0 UINT32_C(4125476705)
#define UWROSV2_KUKA_PROFILE_FRI_2_5_0 UINT32_C(513508745)
#define UWROSV2_KUKA_PROFILE_FRI_2_6_0 UINT32_C(240891340)
#define UWROSV2_KUKA_PROFILE_FRI_2_7_0 UINT32_C(1956268531)
#define UWROSV2_KUKA_PROFILE_IIQKA_OS2_HUMBLE_1_1_0 UINT32_C(2919605201)
#define UWROSV2_KUKA_PROFILE_IIQKA_OS2_SDK_BASELINE_2_0_0 UINT32_C(1798136452)
#define UWROSV2_KUKA_PROFILE_IIQKA_OS2_2_0_0 UINT32_C(1645821729)
#define UWROSV2_KUKA_PROFILE_IIWA_MOVEIT_1_4_0 UINT32_C(260836321)
#define UWROSV2_KUKA_PROFILE_IIWA_1_1_0 UINT32_C(2635446719)
#define UWROSV2_KUKA_PROFILE_IIWA_1_2_0 UINT32_C(3756711566)
#define UWROSV2_KUKA_PROFILE_IIWA_1_2_5 UINT32_C(3840599661)
#define UWROSV2_KUKA_PROFILE_IIWA_1_3_0 UINT32_C(1187464053)
#define UWROSV2_KUKA_PROFILE_IIWA_2_3_1 UINT32_C(51942631)
#define UWROSV2_KUKA_PROFILE_KROSHU_2_0_0_2_0_0 UINT32_C(2628871860)
#define UWROSV2_KUKA_PROFILE_KROSHU_HUMBLE_1_1_0 UINT32_C(1551120567)
#define UWROSV2_KUKA_PROFILE_KROSHU_ROLLING_0_9_0 UINT32_C(2296793338)
#define UWROSV2_KUKA_PROFILE_KROSHU_SUNRISE_DRIVER_0_0_0 UINT32_C(943347448)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_0_1 UINT32_C(2108413734)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_0_2 UINT32_C(2091636115)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_0_3 UINT32_C(2074858496)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_0_4 UINT32_C(2192301829)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_0_5 UINT32_C(2175524210)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_0_6 UINT32_C(2158746591)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_0_7 UINT32_C(2141968972)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_9_0 UINT32_C(2402084634)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_9_1 UINT32_C(2418862253)
#define UWROSV2_KUKA_PROFILE_KROSHU_0_9_2 UINT32_C(2368529396)
#define UWROSV2_KUKA_PROFILE_KROSHU_1_0_0 UINT32_C(1859239526)
#define UWROSV2_KUKA_PROFILE_KROSHU_1_1_0 UINT32_C(1974411053)
#define UWROSV2_KUKA_PROFILE_KROSHU_2_0_0 UINT32_C(3283853459)
#define UWROSV2_KUKA_PROFILE_KSS_EKI_2_0_0 UINT32_C(3967730588)
#define UWROSV2_KUKA_PROFILE_KSS_MXA_2_0_0 UINT32_C(573768899)
#define UWROSV2_KUKA_PROFILE_KSS_RSI_2_0_0 UINT32_C(589044077)
#define UWROSV2_KUKA_PROFILE_LBR_FOXY_FOXY_V1_1_5_1_1_5 UINT32_C(3816900930)
#define UWROSV2_KUKA_PROFILE_LBR_FOXY_1_1_3 UINT32_C(2059532327)
#define UWROSV2_KUKA_PROFILE_LBR_FOXY_1_1_5 UINT32_C(2025977089)
#define UWROSV2_KUKA_PROFILE_LBR_GALACTIC_1_0_0 UINT32_C(1249361429)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_1_2_0_0 UINT32_C(2174109963)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_1_2_1_0 UINT32_C(437944420)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_1_2_1_1 UINT32_C(454722039)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_1_2_1_2 UINT32_C(471499658)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_1_2_2_0 UINT32_C(726127297)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_1_2_2_1 UINT32_C(709349678)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_1_2_2_2 UINT32_C(692572059)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_1_2_2_3 UINT32_C(675794440)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_2_2_0_0 UINT32_C(3790340246)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_2_2_1_0 UINT32_C(3915854365)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_2_2_1_1 UINT32_C(3899076746)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_2_2_1_2 UINT32_C(3882299127)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_2_2_2_0 UINT32_C(943355616)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_2_2_2_1 UINT32_C(960133235)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_2_2_2_2 UINT32_C(976910854)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_FRI_2_2_2_3 UINT32_C(993688473)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_2_0 UINT32_C(2269821660)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_2_1 UINT32_C(2286599279)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_2_2 UINT32_C(2303376898)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_2_3 UINT32_C(2320154517)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_2_4 UINT32_C(2202711184)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_2_5 UINT32_C(2219488803)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_3_0 UINT32_C(3995541443)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_3_1 UINT32_C(3978763824)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_4_0 UINT32_C(2246852190)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_4_1 UINT32_C(2263629809)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_4_2 UINT32_C(2213296952)
#define UWROSV2_KUKA_PROFILE_LBR_HUMBLE_1_4_3 UINT32_C(2230074571)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_1_JAZZY_V2_5_0_2_5_0 UINT32_C(1870294616)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_1_ROLLING_2_5_0 UINT32_C(105816459)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_1_2_3_0 UINT32_C(763813541)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_1_2_4_0 UINT32_C(3345584764)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_1_2_4_1 UINT32_C(3362362383)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_1_2_4_2 UINT32_C(3379140002)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_1_2_4_3 UINT32_C(3395917621)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_1_2_5_0 UINT32_C(2923872483)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_2_JAZZY_V2_5_0_2_5_0 UINT32_C(3920909543)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_2_ROLLING_2_5_0 UINT32_C(2569487334)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_2_2_3_0 UINT32_C(2320831212)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_2_2_4_0 UINT32_C(4034027285)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_2_2_4_1 UINT32_C(4017249666)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_2_2_4_2 UINT32_C(4000472047)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_2_2_4_3 UINT32_C(3983694428)
#define UWROSV2_KUKA_PROFILE_LBR_JAZZY_FRI_2_2_5_0 UINT32_C(160772270)
#define UWROSV2_KUKA_PROFILE_LBR_MELODIC_0_0_0 UINT32_C(3308160899)
#define UWROSV2_KUKA_PROFILE_LBR_NOETIC_0_0_0 UINT32_C(2698457472)
#define UWROSV2_KUKA_PROFILE_ROS_INDUSTRIAL_HYDRO_0_0_1 UINT32_C(2703669497)
#define UWROSV2_KUKA_PROFILE_ROS_INDUSTRIAL_INDIGO_0_1_0 UINT32_C(3422665589)
#define UWROSV2_KUKA_PROFILE_ROS_INDUSTRIAL_MELODIC_0_1_0 UINT32_C(878580702)
#define UWROSV2_KUKA_PROFILE_YOUBOT_HYDRO_1_1_0 UINT32_C(1783703798)
#define UWROSV2_KUKA_PROFILE_YOUBOT_INDIGO_1_1_2 UINT32_C(1277631664)
#define UWROSV2_KUKA_PROFILE_YOUBOT_1_0_0 UINT32_C(3468441526)
#define UWROSV2_KUKA_PROFILE_YOUBOT_1_1_0 UINT32_C(3573167293)
#define UWROSV2_KUKA_PROFILE_YOUBOT_1_1_1 UINT32_C(3556389674)
#define UWROSV2_KUKA_PROFILE_YOUBOT_1_1_2 UINT32_C(3539612055)
#define UWROSV2_KUKA_PROFILE_YOUBOT_1_1_3 UINT32_C(3522834436)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_REQUEST UINT32_C(10692987)
#define UWROSV2_KUKA_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS UINT32_C(120001644)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT UINT32_C(190631043)
#define UWROSV2_KUKA_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS UINT32_C(291740885)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITION UINT32_C(329757886)
#define UWROSV2_KUKA_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 UINT32_C(330273489)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_FLOAT64 UINT32_C(429464344)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE UINT32_C(444847766)
#define UWROSV2_KUKA_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUSARRAY UINT32_C(470553110)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_RESPONSE UINT32_C(640635596)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE UINT32_C(674125851)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE UINT32_C(856739846)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_HEADER UINT32_C(1051438685)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST UINT32_C(1082430533)
#define UWROSV2_KUKA_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE UINT32_C(1127843338)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_STRING UINT32_C(1195749121)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY UINT32_C(1303890382)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE UINT32_C(1385888647)
#define UWROSV2_KUKA_WIRE_TYPE_RCL_INTERFACES_MSG_SETPARAMETERSRESULT UINT32_C(1460987083)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_UINT8 UINT32_C(1462880640)
#define UWROSV2_KUKA_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY UINT32_C(1468727807)
#define UWROSV2_KUKA_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_HARDWAREEVENT UINT32_C(1481005428)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_MSG_INTERFACEVALUE UINT32_C(1522127028)
#define UWROSV2_KUKA_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRICONFIGURATION UINT32_C(1634692807)
#define UWROSV2_KUKA_WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETERVALUE UINT32_C(1731710282)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_RESPONSE UINT32_C(1928177903)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLETRANSITIONS_REQUEST UINT32_C(2003436992)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_UINT32 UINT32_C(2004587353)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION UINT32_C(2007778622)
#define UWROSV2_KUKA_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT UINT32_C(2062206021)
#define UWROSV2_KUKA_WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION UINT32_C(2076999440)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST UINT32_C(2078656193)
#define UWROSV2_KUKA_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATE UINT32_C(2115202616)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_MSG_STATE UINT32_C(2124629306)
#define UWROSV2_KUKA_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY UINT32_C(2170580265)
#define UWROSV2_KUKA_WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_RESPONSE UINT32_C(2224074000)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST UINT32_C(2434480433)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST UINT32_C(2478991880)
#define UWROSV2_KUKA_WIRE_TYPE_RCL_INTERFACES_SRV_SETPARAMETERS_REQUEST UINT32_C(2503681276)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL UINT32_C(2709551861)
#define UWROSV2_KUKA_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST UINT32_C(2728878210)
#define UWROSV2_KUKA_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME UINT32_C(2749373673)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_RESPONSE UINT32_C(2777044750)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE UINT32_C(2793640100)
#define UWROSV2_KUKA_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE UINT32_C(2818941008)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_BOOL UINT32_C(2889004680)
#define UWROSV2_KUKA_WIRE_TYPE_KUKA_DRIVER_INTERFACES_MSG_FRISTATEARRAY UINT32_C(2970347861)
#define UWROSV2_KUKA_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST UINT32_C(2975255862)
#define UWROSV2_KUKA_WIRE_TYPE_RCL_INTERFACES_MSG_PARAMETER UINT32_C(3050940005)
#define UWROSV2_KUKA_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT UINT32_C(3073711352)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_RESPONSE UINT32_C(3079258384)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_REQUEST UINT32_C(3404056546)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_SRV_CHANGESTATE_REQUEST UINT32_C(3411689724)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE UINT32_C(3490289368)
#define UWROSV2_KUKA_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION UINT32_C(3542516987)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_MSG_TRANSITIONDESCRIPTION UINT32_C(3590859424)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROLLER_MANAGER_MSGS_SRV_SETHARDWARECOMPONENTSTATE_RESPONSE UINT32_C(3591148025)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETSTATE_REQUEST UINT32_C(3595526178)
#define UWROSV2_KUKA_WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO UINT32_C(3610239674)
#define UWROSV2_KUKA_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM UINT32_C(3634546013)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE UINT32_C(3637406015)
#define UWROSV2_KUKA_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY UINT32_C(3690838273)
#define UWROSV2_KUKA_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT UINT32_C(3732943991)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_MSG_DYNAMICINTERFACEGROUPVALUES UINT32_C(3962115201)
#define UWROSV2_KUKA_WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID UINT32_C(4013926049)
#define UWROSV2_KUKA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK UINT32_C(4103457345)
#define UWROSV2_KUKA_WIRE_TYPE_LIFECYCLE_MSGS_SRV_GETAVAILABLESTATES_RESPONSE UINT32_C(4274181070)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED INT32_C(6)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED INT32_C(1)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED INT32_C(5)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING INT32_C(3)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING INT32_C(2)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED INT32_C(4)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN INT32_C(0)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED INT32_C(3)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE INT32_C(0)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED INT32_C(1)
#define UWROSV2_KUKA_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID INT32_C(2)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED INT32_C(-5)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL INT32_C(-1)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS INT32_C(-2)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP INT32_C(-3)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED INT32_C(-4)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL INT32_C(0)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION INT32_C(5)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION INT32_C(4)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS INT32_C(1)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS INT32_C(2)
#define UWROSV2_KUKA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS INT32_C(3)
#define UWROSV2_KUKA_CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_AUTO INT32_C(3)
#define UWROSV2_KUKA_CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_BEST_EFFORT INT32_C(1)
#define UWROSV2_KUKA_CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_FORCE_AUTO INT32_C(4)
#define UWROSV2_KUKA_CONST_CONTROLLER_MANAGER_MSGS_SRV_SWITCHCONTROLLER_REQUEST_STRICT INT32_C(2)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_AUT INT32_C(3)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_CARTESIAN_POSITION_CONTROL INT32_C(5)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_EXT INT32_C(4)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_JOINT_POSITION_CONTROL INT32_C(1)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_12MS INT32_C(2)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_RSI_4MS INT32_C(1)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T1 INT32_C(1)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_T2 INT32_C(2)
#define UWROSV2_KUKA_CONST_KUKA_DRIVER_INTERFACES_MSG_KSSSTATUS_UNSPECIFIED INT32_C(0)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE INT32_C(3)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED INT32_C(4)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE INT32_C(2)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED INT32_C(1)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNKNOWN INT32_C(0)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ACTIVATING INT32_C(13)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CLEANINGUP INT32_C(11)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_CONFIGURING INT32_C(10)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_DEACTIVATING INT32_C(14)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_ERRORPROCESSING INT32_C(15)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_STATE_TRANSITION_STATE_SHUTTINGDOWN INT32_C(12)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE INT32_C(3)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVE_SHUTDOWN INT32_C(7)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_ERROR INT32_C(99)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_FAILURE INT32_C(98)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CALLBACK_SUCCESS INT32_C(97)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP INT32_C(2)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE INT32_C(1)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CREATE INT32_C(0)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE INT32_C(4)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DESTROY INT32_C(8)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_INACTIVE_SHUTDOWN INT32_C(6)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_ERROR INT32_C(32)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_FAILURE INT32_C(31)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ACTIVATE_SUCCESS INT32_C(30)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_ERROR INT32_C(22)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_FAILURE INT32_C(21)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CLEANUP_SUCCESS INT32_C(20)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_ERROR INT32_C(12)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_FAILURE INT32_C(11)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_CONFIGURE_SUCCESS INT32_C(10)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_ERROR INT32_C(42)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_FAILURE INT32_C(41)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_DEACTIVATE_SUCCESS INT32_C(40)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_ERROR INT32_C(62)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_FAILURE INT32_C(61)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_ERROR_SUCCESS INT32_C(60)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_ERROR INT32_C(52)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_FAILURE INT32_C(51)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ON_SHUTDOWN_SUCCESS INT32_C(50)
#define UWROSV2_KUKA_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN INT32_C(5)

#if defined(__wasm__)
# define U2ROS_KUKA_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.kuka.v1"), import_name(name)))
#else
# define U2ROS_KUKA_IMPORT(name)
#endif
U2ROS_KUKA_IMPORT("version") uint32_t u2ros_kuka_version(void);
U2ROS_KUKA_IMPORT("profile") uint32_t u2ros_kuka_profile(void);
U2ROS_KUKA_IMPORT("wire.decode") uint32_t u2ros_kuka_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_KUKA_IMPORT("wire.encode") uint32_t u2ros_kuka_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_KUKA_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_KUKA_IO(name, symbol) U2ROS_KUKA_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_KUKA_IO("feedback.submit", u2ros_kuka_feedback_submit);
U2ROS_KUKA_IO("feedback.take", u2ros_kuka_feedback_take);
U2ROS_KUKA_IO("command.submit", u2ros_kuka_command_submit);
U2ROS_KUKA_IO("command.result", u2ros_kuka_command_result);
#undef U2ROS_KUKA_IO
#undef U2ROS_KUKA_IMPORT

static const uint8_t uwrosv2_kuka_observation_template[13] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
};

typedef struct {
    uint8_t cycle_time;
    uint8_t drives_powered;
    uint8_t guard_stop;
    uint8_t operation_mode;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[16];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_kuka_observation_t;

static inline void uwrosv2_kuka_observation_init(uwrosv2_kuka_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->cycle_time = 2;
    rec->drives_powered = 1u;
    rec->guard_stop = 0u;
    rec->operation_mode = 3;
}
static inline uwrosv2_kuka_observation_t uwrosv2_kuka_observation_sample(void) {
    uwrosv2_kuka_observation_t rec;
    uwrosv2_kuka_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_kuka_observation_decode(const uint8_t *data, size_t size, uwrosv2_kuka_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)1u, (size_t)0u },
        { (size_t)2u, (size_t)0u },
        { (size_t)4u, (size_t)0u },
        { (size_t)7u, (size_t)0u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_kuka_observation_layout, sizeof uwrosv2_kuka_observation_layout / sizeof uwrosv2_kuka_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->cycle_time = (uint8_t)bits[0];
    out->drives_powered = (bits[1] != 0u) ? 1u : 0u;
    out->guard_stop = (bits[2] != 0u) ? 1u : 0u;
    out->operation_mode = (uint8_t)bits[3];
    return 1;
}

static inline size_t uwrosv2_kuka_observation_encode(const uwrosv2_kuka_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_kuka_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 5u;
    if (at0 > n || 1u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 6u;
    if (at1 > n || 1u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 8u;
    if (at2 > n || 1u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 11u;
    if (at3 > n || 1u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_kuka_observation_template, n);
    {
        out[at0] = (uint8_t)(rec->cycle_time);
    }
    {
        out[at1] = (uint8_t)(rec->drives_powered);
    }
    {
        out[at2] = (uint8_t)(rec->guard_stop);
    }
    {
        out[at3] = (uint8_t)(rec->operation_mode);
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_kuka_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_kuka_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
    if (!frame || frame_len < 8u || !sequence_out) return 0;
    uint64_t seq = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&seq, frame, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) seq |= ((uint64_t)frame[i]) << (8u * i);
#endif
    *sequence_out = seq;
    if (payload_out) *payload_out = frame + 8u;
    if (payload_len_out) *payload_len_out = frame_len - 8u;
    return 1;
}

/* Pointer/slice overloads require memory zero. Use _at with offsets in the selected memory. */
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_kuka_client_t;

static inline uwrosv2_kuka_client_t uwrosv2_kuka_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_kuka_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_kuka_client_version(void) { return u2ros_kuka_version(); }
static inline uint32_t uwrosv2_kuka_client_profile(void) { return u2ros_kuka_profile(); }

static inline uint32_t uwrosv2_kuka_client_encode_wire_at(const uwrosv2_kuka_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kuka_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kuka_client_decode_wire_at(const uwrosv2_kuka_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kuka_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kuka_client_feedback_submit_at(const uwrosv2_kuka_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kuka_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kuka_client_feedback_take_at(const uwrosv2_kuka_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kuka_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kuka_client_command_submit_at(const uwrosv2_kuka_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kuka_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kuka_client_command_result_at(const uwrosv2_kuka_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kuka_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kuka_client_encode_wire(const uwrosv2_kuka_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_KUKA_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kuka_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kuka_client_decode_wire(const uwrosv2_kuka_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_KUKA_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kuka_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kuka_client_feedback_submit(const uwrosv2_kuka_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kuka_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kuka_client_feedback_take(const uwrosv2_kuka_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kuka_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kuka_client_command_submit(const uwrosv2_kuka_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kuka_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kuka_client_command_result(const uwrosv2_kuka_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kuka_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kuka_client_submit_command_seq(const uwrosv2_kuka_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_kuka_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_kuka_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_kuka_client_submit_feedback_seq(const uwrosv2_kuka_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_kuka_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_kuka_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_kuka_client_encode_observation_wire(const uwrosv2_kuka_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_kuka_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[16];
    size_t rlen = uwrosv2_kuka_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_kuka_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_kuka_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
    if (!chunks || !name || !name[0]) return 0;
    size_t nlen = strlen(name);
    if (memchr(name, ',', nlen) != NULL) return 0;
    for (size_t c = 0u; c < nchunks; ++c) {
        const char *ch = chunks[c];
        if (!ch) continue;
        size_t clen = strlen(ch);
        if (clen < nlen + 2u) continue;
        const char *p = ch;
        const char *limit = ch + (clen - nlen - 1u);
        while (p < limit) {
            p = (const char *)memchr(p, ',', (size_t)(limit - p));
            if (!p) break;
            if (memcmp(p + 1u, name, nlen) == 0 && p[1u + nlen] == ',') return 1;
            ++p;
        }
    }
    return 0;
}

static inline int uwrosv2_kuka_has_official_record(const char *name) {
    static const char *const chunks[2] = {
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/DynamicInterfaceGroupValues,control_msgs/msg/InterfaceValue,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,controller_manager_msgs/srv/SetHardwareComponentState_Request,controller_manager_msgs/srv/SetHardwareComponentState_Response,controller_manager_msgs/srv/SwitchController_Request,controller_manager_msgs/srv/SwitchController_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,kuka_driver_interfaces/msg/FRIState,kuka_driver_interfaces/msg/FRIStateArray,kuka_driver_interfaces/msg/FriConfiguration,kuka_driver_interfaces/msg/HardwareEvent,kuka_driver_interfaces/msg/KssStatus,kuka_driver_interfaces/msg/KssStatusArray,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/msg/TransitionDescription,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,lifecycle_msgs/srv/GetAvailableStates_Request,lifecycle_msgs/srv/GetAvailableStates_Response,",
        ",lifecycle_msgs/srv/GetAvailableTransitions_Request,lifecycle_msgs/srv/GetAvailableTransitions_Response,lifecycle_msgs/srv/GetState_Request,lifecycle_msgs/srv/GetState_Response,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/msg/SetParametersResult,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,std_msgs/msg/String,std_msgs/msg/UInt32,std_msgs/msg/UInt8,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    };
    return uwrosv2_kuka_chunk_contains(chunks, 2u, name);
}

static inline int uwrosv2_kuka_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/eac/MotionStateExternal,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,"
    };
    return uwrosv2_kuka_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_kuka_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/eac/MotionStateExternal,"
    };
    static const char *const cmd_chunks[1] = {
        ",/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/robot_manager/get_available_states,/robot_manager/get_available_transitions,/robot_manager/get_state,/robot_manager/get_transition_graph,/eac/kuka.ecs.v1.ExternalControlService/ObserveControlState,/eac/kuka.ecs.v1.ExternalControlService/OpenControlChannel,/eac/kuka.ecs.v1.ExternalControlService/SetQoSProfile,/eac/kuka.ecs.v1.ExternalControlService/StartMonitoring,/eac/kuka.ecs.v1.ExternalControlService/StopMonitoring,"
    };
    if (uwrosv2_kuka_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_kuka_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_kuka_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_kuka_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_kuka_agp_page_t;

static inline size_t uwrosv2_kuka_agp_encode_page(
    uint32_t flags, uint64_t total_len, uint32_t page_offset,
    const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {
    if (!out || (page_len && !payload)) return 0u;
    if ((uint64_t)page_offset + (uint64_t)page_len > total_len) return 0u;
    if ((uint64_t)capacity < UINT64_C(24) + (uint64_t)page_len) return 0u;
    out[0] = 0x41u; out[1] = 0x47u; out[2] = 0x50u; out[3] = 0x01u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out + 4u, &flags, 4u); memcpy(out + 8u, &total_len, 8u);
    memcpy(out + 16u, &page_offset, 4u); memcpy(out + 20u, &page_len, 4u);
#else
    for (size_t i = 0u; i < 4u; ++i) out[4u + i] = (uint8_t)((flags >> (8u * i)) & 0xffu);
    for (size_t i = 0u; i < 8u; ++i) out[8u + i] = (uint8_t)((total_len >> (8u * i)) & 0xffu);
    for (size_t i = 0u; i < 4u; ++i) out[16u + i] = (uint8_t)((page_offset >> (8u * i)) & 0xffu);
    for (size_t i = 0u; i < 4u; ++i) out[20u + i] = (uint8_t)((page_len >> (8u * i)) & 0xffu);
#endif
    if (page_len) memcpy(out + 24u, payload, (size_t)page_len);
    return (size_t)24u + (size_t)page_len;
}

static inline int uwrosv2_kuka_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_kuka_agp_page_t *out) {
    if (!frame || !out || frame_len < 24u) return 0;
    if (frame[0] != 0x41u || frame[1] != 0x47u || frame[2] != 0x50u || frame[3] != 0x01u) return 0;
    uint32_t flags = 0u; uint64_t total_len = 0u; uint32_t off = 0u; uint32_t plen = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&flags, frame + 4u, 4u); memcpy(&total_len, frame + 8u, 8u);
    memcpy(&off, frame + 16u, 4u); memcpy(&plen, frame + 20u, 4u);
#else
    for (size_t i = 0u; i < 4u; ++i) flags |= ((uint32_t)frame[4u + i]) << (8u * i);
    for (size_t i = 0u; i < 8u; ++i) total_len |= ((uint64_t)frame[8u + i]) << (8u * i);
    for (size_t i = 0u; i < 4u; ++i) off |= ((uint32_t)frame[16u + i]) << (8u * i);
    for (size_t i = 0u; i < 4u; ++i) plen |= ((uint32_t)frame[20u + i]) << (8u * i);
#endif
    if (UINT64_C(24) + (uint64_t)plen != (uint64_t)frame_len) return 0;
    if ((uint64_t)off + (uint64_t)plen > total_len) return 0;
    out->flags = flags; out->total_len = total_len; out->page_offset = off; out->page_len = plen;
    out->payload = frame + 24u;
    return 1;
}

/* Vendor Domain SDK: KUKA LBR iiwa FRI + RSI + KSS Driver SDK (7 DOF @ 1000 Hz) */
#define UWROSV2_KUKA_DOMAIN_DOF 7u
#define UWROSV2_KUKA_DOMAIN_CONTROL_HZ 1000u
#define UWROSV2_KUKA_KUKA_FRI_SESSION_IDLE INT32_C(1)
#define UWROSV2_KUKA_KUKA_FRI_MONITORING_READY INT32_C(2)
#define UWROSV2_KUKA_KUKA_FRI_COMMANDING_WAIT INT32_C(3)
#define UWROSV2_KUKA_KUKA_FRI_COMMANDING_ACTIVE INT32_C(4)
#define UWROSV2_KUKA_KUKA_CTRL_POSITION INT32_C(10)
#define UWROSV2_KUKA_KUKA_CTRL_JOINT_IMPEDANCE INT32_C(20)
#define UWROSV2_KUKA_KUKA_SAFETY_NORMAL INT32_C(0)
#define UWROSV2_KUKA_KUKA_DRIVES_ENABLE INT32_C(1)

static inline void uwrosv2_kuka_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_kuka_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* KukaFriSessionModeCmd: KUKA FRI/KSS session arming and control-mode configuration */
typedef struct {
    int32_t session_state_req; /* enum [1..5] */
    int32_t ctrl_mode_code; /* enum [10..30] */
    int32_t drives_enable_bit; /* bool [0..1] */
    int32_t safety_ack_bit; /* bool [0..1] */
    int32_t sample_rate_ms; /* ms [1..20] */
} uwrosv2_kuka_kuka_fri_session_mode_cmd_t;
static inline uwrosv2_kuka_kuka_fri_session_mode_cmd_t uwrosv2_kuka_kuka_fri_session_mode_cmd_sample(void) {
    uwrosv2_kuka_kuka_fri_session_mode_cmd_t r = { INT32_C(4), INT32_C(20), INT32_C(1), INT32_C(1), INT32_C(1) };
    return r;
}
static inline int uwrosv2_kuka_kuka_fri_session_mode_cmd_validate(const uwrosv2_kuka_kuka_fri_session_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->session_state_req < INT32_C(1) || r->session_state_req > INT32_C(5)) return 0;
    if (r->ctrl_mode_code < INT32_C(10) || r->ctrl_mode_code > INT32_C(30)) return 0;
    if (r->drives_enable_bit < INT32_C(0) || r->drives_enable_bit > INT32_C(1)) return 0;
    if (r->safety_ack_bit < INT32_C(0) || r->safety_ack_bit > INT32_C(1)) return 0;
    if (r->sample_rate_ms < INT32_C(1) || r->sample_rate_ms > INT32_C(20)) return 0;
    return 1;
}
static inline size_t uwrosv2_kuka_kuka_fri_session_mode_cmd_encode(const uwrosv2_kuka_kuka_fri_session_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_kuka_kuka_fri_session_mode_cmd_validate(r)) return 0u;
    uwrosv2_kuka_put_i32_le(out, INT32_C(1464996097));
    uwrosv2_kuka_put_i32_le(out + 4u, r->session_state_req);
    uwrosv2_kuka_put_i32_le(out + 8u, r->ctrl_mode_code);
    uwrosv2_kuka_put_i32_le(out + 12u, r->drives_enable_bit);
    uwrosv2_kuka_put_i32_le(out + 16u, r->safety_ack_bit);
    uwrosv2_kuka_put_i32_le(out + 20u, r->sample_rate_ms);
    return 24u;
}
static inline int uwrosv2_kuka_kuka_fri_session_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_kuka_kuka_fri_session_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_kuka_get_i32_le(data) != INT32_C(1464996097)) return 0;
    out->session_state_req = uwrosv2_kuka_get_i32_le(data + 4u);
    out->ctrl_mode_code = uwrosv2_kuka_get_i32_le(data + 8u);
    out->drives_enable_bit = uwrosv2_kuka_get_i32_le(data + 12u);
    out->safety_ack_bit = uwrosv2_kuka_get_i32_le(data + 16u);
    out->sample_rate_ms = uwrosv2_kuka_get_i32_le(data + 20u);
    return uwrosv2_kuka_kuka_fri_session_mode_cmd_validate(out);
}

/* KukaFriJointTorqueCmd: 1kHz KUKA LBR iiwa FRI joint position + stiffness + torque overlay */
typedef struct {
    int32_t axis_index; /* joint [0..6] */
    int32_t pos_q_mrad; /* mrad [-2967..2967] */
    int32_t stiffness_nm_rad; /* Nm/rad [0..3000] */
    int32_t damping_permille; /* 0.1% [0..1000] */
    int32_t torque_overlay_mnm; /* mNm [-176000..176000] */
} uwrosv2_kuka_kuka_fri_joint_torque_cmd_t;
static inline uwrosv2_kuka_kuka_fri_joint_torque_cmd_t uwrosv2_kuka_kuka_fri_joint_torque_cmd_sample(void) {
    uwrosv2_kuka_kuka_fri_joint_torque_cmd_t r = { INT32_C(3), INT32_C(500), INT32_C(450), INT32_C(700), INT32_C(8000) };
    return r;
}
static inline int uwrosv2_kuka_kuka_fri_joint_torque_cmd_validate(const uwrosv2_kuka_kuka_fri_joint_torque_cmd_t *r) {
    if (!r) return 0;
    if (r->axis_index < INT32_C(0) || r->axis_index > INT32_C(6)) return 0;
    if (r->pos_q_mrad < INT32_C(-2967) || r->pos_q_mrad > INT32_C(2967)) return 0;
    if (r->stiffness_nm_rad < INT32_C(0) || r->stiffness_nm_rad > INT32_C(3000)) return 0;
    if (r->damping_permille < INT32_C(0) || r->damping_permille > INT32_C(1000)) return 0;
    if (r->torque_overlay_mnm < INT32_C(-176000) || r->torque_overlay_mnm > INT32_C(176000)) return 0;
    return 1;
}
static inline size_t uwrosv2_kuka_kuka_fri_joint_torque_cmd_encode(const uwrosv2_kuka_kuka_fri_joint_torque_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_kuka_kuka_fri_joint_torque_cmd_validate(r)) return 0u;
    uwrosv2_kuka_put_i32_le(out, INT32_C(1464996098));
    uwrosv2_kuka_put_i32_le(out + 4u, r->axis_index);
    uwrosv2_kuka_put_i32_le(out + 8u, r->pos_q_mrad);
    uwrosv2_kuka_put_i32_le(out + 12u, r->stiffness_nm_rad);
    uwrosv2_kuka_put_i32_le(out + 16u, r->damping_permille);
    uwrosv2_kuka_put_i32_le(out + 20u, r->torque_overlay_mnm);
    return 24u;
}
static inline int uwrosv2_kuka_kuka_fri_joint_torque_cmd_decode(const uint8_t *data, size_t len, uwrosv2_kuka_kuka_fri_joint_torque_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_kuka_get_i32_le(data) != INT32_C(1464996098)) return 0;
    out->axis_index = uwrosv2_kuka_get_i32_le(data + 4u);
    out->pos_q_mrad = uwrosv2_kuka_get_i32_le(data + 8u);
    out->stiffness_nm_rad = uwrosv2_kuka_get_i32_le(data + 12u);
    out->damping_permille = uwrosv2_kuka_get_i32_le(data + 16u);
    out->torque_overlay_mnm = uwrosv2_kuka_get_i32_le(data + 20u);
    return uwrosv2_kuka_kuka_fri_joint_torque_cmd_validate(out);
}

/* KukaRsiCartesianCmd: KUKA RSI Cartesian correction and KRC IO output command */
typedef struct {
    int32_t rsi_frame_id; /* id [1..99999] */
    int32_t dx_um; /* um [-50000..50000] */
    int32_t dy_um; /* um [-50000..50000] */
    int32_t dz_um; /* um [-50000..50000] */
    int32_t krc_dout_mask; /* mask [0..255] */
} uwrosv2_kuka_kuka_rsi_cartesian_cmd_t;
static inline uwrosv2_kuka_kuka_rsi_cartesian_cmd_t uwrosv2_kuka_kuka_rsi_cartesian_cmd_sample(void) {
    uwrosv2_kuka_kuka_rsi_cartesian_cmd_t r = { INT32_C(42), INT32_C(1200), INT32_C(-500), INT32_C(800), INT32_C(1) };
    return r;
}
static inline int uwrosv2_kuka_kuka_rsi_cartesian_cmd_validate(const uwrosv2_kuka_kuka_rsi_cartesian_cmd_t *r) {
    if (!r) return 0;
    if (r->rsi_frame_id < INT32_C(1) || r->rsi_frame_id > INT32_C(99999)) return 0;
    if (r->dx_um < INT32_C(-50000) || r->dx_um > INT32_C(50000)) return 0;
    if (r->dy_um < INT32_C(-50000) || r->dy_um > INT32_C(50000)) return 0;
    if (r->dz_um < INT32_C(-50000) || r->dz_um > INT32_C(50000)) return 0;
    if (r->krc_dout_mask < INT32_C(0) || r->krc_dout_mask > INT32_C(255)) return 0;
    return 1;
}
static inline size_t uwrosv2_kuka_kuka_rsi_cartesian_cmd_encode(const uwrosv2_kuka_kuka_rsi_cartesian_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_kuka_kuka_rsi_cartesian_cmd_validate(r)) return 0u;
    uwrosv2_kuka_put_i32_le(out, INT32_C(1464996099));
    uwrosv2_kuka_put_i32_le(out + 4u, r->rsi_frame_id);
    uwrosv2_kuka_put_i32_le(out + 8u, r->dx_um);
    uwrosv2_kuka_put_i32_le(out + 12u, r->dy_um);
    uwrosv2_kuka_put_i32_le(out + 16u, r->dz_um);
    uwrosv2_kuka_put_i32_le(out + 20u, r->krc_dout_mask);
    return 24u;
}
static inline int uwrosv2_kuka_kuka_rsi_cartesian_cmd_decode(const uint8_t *data, size_t len, uwrosv2_kuka_kuka_rsi_cartesian_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_kuka_get_i32_le(data) != INT32_C(1464996099)) return 0;
    out->rsi_frame_id = uwrosv2_kuka_get_i32_le(data + 4u);
    out->dx_um = uwrosv2_kuka_get_i32_le(data + 8u);
    out->dy_um = uwrosv2_kuka_get_i32_le(data + 12u);
    out->dz_um = uwrosv2_kuka_get_i32_le(data + 16u);
    out->krc_dout_mask = uwrosv2_kuka_get_i32_le(data + 20u);
    return uwrosv2_kuka_kuka_rsi_cartesian_cmd_validate(out);
}

/* KukaFriMonitorTelemetry: KUKA KssStatus, tracking quality, and measured joint torque telemetry */
typedef struct {
    int32_t session_state_code; /* enum [1..5] */
    int32_t tracking_perf_pct; /* pct [0..100] */
    int32_t meas_q_mrad; /* mrad [-2967..2967] */
    int32_t ext_tau_mnm; /* mNm [-176000..176000] */
    int32_t kss_drives_on_bit; /* bool [0..1] */
} uwrosv2_kuka_kuka_fri_monitor_telemetry_t;
static inline uwrosv2_kuka_kuka_fri_monitor_telemetry_t uwrosv2_kuka_kuka_fri_monitor_telemetry_sample(void) {
    uwrosv2_kuka_kuka_fri_monitor_telemetry_t r = { INT32_C(4), INT32_C(98), INT32_C(499), INT32_C(650), INT32_C(1) };
    return r;
}
static inline int uwrosv2_kuka_kuka_fri_monitor_telemetry_validate(const uwrosv2_kuka_kuka_fri_monitor_telemetry_t *r) {
    if (!r) return 0;
    if (r->session_state_code < INT32_C(1) || r->session_state_code > INT32_C(5)) return 0;
    if (r->tracking_perf_pct < INT32_C(0) || r->tracking_perf_pct > INT32_C(100)) return 0;
    if (r->meas_q_mrad < INT32_C(-2967) || r->meas_q_mrad > INT32_C(2967)) return 0;
    if (r->ext_tau_mnm < INT32_C(-176000) || r->ext_tau_mnm > INT32_C(176000)) return 0;
    if (r->kss_drives_on_bit < INT32_C(0) || r->kss_drives_on_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_kuka_kuka_fri_monitor_telemetry_encode(const uwrosv2_kuka_kuka_fri_monitor_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_kuka_kuka_fri_monitor_telemetry_validate(r)) return 0u;
    uwrosv2_kuka_put_i32_le(out, INT32_C(1464996100));
    uwrosv2_kuka_put_i32_le(out + 4u, r->session_state_code);
    uwrosv2_kuka_put_i32_le(out + 8u, r->tracking_perf_pct);
    uwrosv2_kuka_put_i32_le(out + 12u, r->meas_q_mrad);
    uwrosv2_kuka_put_i32_le(out + 16u, r->ext_tau_mnm);
    uwrosv2_kuka_put_i32_le(out + 20u, r->kss_drives_on_bit);
    return 24u;
}
static inline int uwrosv2_kuka_kuka_fri_monitor_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_kuka_kuka_fri_monitor_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_kuka_get_i32_le(data) != INT32_C(1464996100)) return 0;
    out->session_state_code = uwrosv2_kuka_get_i32_le(data + 4u);
    out->tracking_perf_pct = uwrosv2_kuka_get_i32_le(data + 8u);
    out->meas_q_mrad = uwrosv2_kuka_get_i32_le(data + 12u);
    out->ext_tau_mnm = uwrosv2_kuka_get_i32_le(data + 16u);
    out->kss_drives_on_bit = uwrosv2_kuka_get_i32_le(data + 20u);
    return uwrosv2_kuka_kuka_fri_monitor_telemetry_validate(out);
}

/* KukaFriSessionClient: Arm KSS drives and synchronize FRI monitoring/commanding state (KUKA::FRI::ClientApplication / kuka_drivers::KssController) */
typedef struct {
    uwrosv2_kuka_client_t *client;
    uint64_t next_seq;
} uwrosv2_kuka_kuka_fri_session_client_t;
static inline uwrosv2_kuka_kuka_fri_session_client_t uwrosv2_kuka_kuka_fri_session_client_init(uwrosv2_kuka_client_t *client) {
    uwrosv2_kuka_kuka_fri_session_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_kuka_kuka_fri_session_client_configure_fri_session_mode(uwrosv2_kuka_kuka_fri_session_client_t *s, const uwrosv2_kuka_kuka_fri_session_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_kuka_kuka_fri_session_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_kuka_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KukaFriJointOverlayClient: Stream 1kHz FRI 7-DOF position, impedance, and torque overlay (KUKA::FRI::LBRCommand::setJointPosition / setTorque) */
typedef struct {
    uwrosv2_kuka_client_t *client;
    uint64_t next_seq;
} uwrosv2_kuka_kuka_fri_joint_overlay_client_t;
static inline uwrosv2_kuka_kuka_fri_joint_overlay_client_t uwrosv2_kuka_kuka_fri_joint_overlay_client_init(uwrosv2_kuka_client_t *client) {
    uwrosv2_kuka_kuka_fri_joint_overlay_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_kuka_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd(uwrosv2_kuka_kuka_fri_joint_overlay_client_t *s, const uwrosv2_kuka_kuka_fri_joint_torque_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_kuka_kuka_fri_joint_torque_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_kuka_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KukaRsiCartesianIoClient: Apply RSI cyclic Cartesian corrections and KRC digital outputs (kuka_drivers::RsiDriver / KRL IO) */
typedef struct {
    uwrosv2_kuka_client_t *client;
    uint64_t next_seq;
} uwrosv2_kuka_kuka_rsi_cartesian_io_client_t;
static inline uwrosv2_kuka_kuka_rsi_cartesian_io_client_t uwrosv2_kuka_kuka_rsi_cartesian_io_client_init(uwrosv2_kuka_client_t *client) {
    uwrosv2_kuka_kuka_rsi_cartesian_io_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_kuka_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr(uwrosv2_kuka_kuka_rsi_cartesian_io_client_t *s, const uwrosv2_kuka_kuka_rsi_cartesian_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_kuka_kuka_rsi_cartesian_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_kuka_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KukaFriMonitorClient: Monitor FRI link quality, KssStatus drives, and external torques (kuka_driver_interfaces::msg::KssStatus / LBRState) */
typedef struct {
    uwrosv2_kuka_client_t *client;
    uint64_t next_seq;
} uwrosv2_kuka_kuka_fri_monitor_client_t;
static inline uwrosv2_kuka_kuka_fri_monitor_client_t uwrosv2_kuka_kuka_fri_monitor_client_init(uwrosv2_kuka_client_t *client) {
    uwrosv2_kuka_kuka_fri_monitor_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_kuka_kuka_fri_monitor_client_read_kss_and_fri_telemetry(uwrosv2_kuka_kuka_fri_monitor_client_t *s, const uwrosv2_kuka_kuka_fri_monitor_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_kuka_kuka_fri_monitor_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_kuka_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (24) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_KUKA_NATIVE_GROUP_COUNT 1u
#define UWROSV2_KUKA_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_KUKA_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_KUKA_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_KUKA_MUJOCO_MODEL "scene.xml"
#define UWROSV2_KUKA_MUJOCO_JOINT "joint1"
#define UWROSV2_KUKA_MUJOCO_ACTUATOR "actuator1"
#define UWROSV2_KUKA_MUJOCO_ACTUATION "actuator"
#define UWROSV2_KUKA_MUJOCO_NQ 7u
#define UWROSV2_KUKA_MUJOCO_NV 7u
#define UWROSV2_KUKA_MUJOCO_NU 7u
#define UWROSV2_KUKA_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_KUKA_MUJOCO_DIRECT_POS_URAD INT64_C(-6819)

static inline int uwrosv2_kuka_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 45u) return 0;
    static const uint16_t slots[] = {
        0, 0, 0, 0, 21, 0, 0, 0, 0, 0, 0, 0, 8, 10, 0, 0,
        0, 0, 5, 11, 0, 3, 7, 0, 0, 0, 4, 0, 0, 9, 12, 15,
        0, 0, 0, 0, 6, 0, 2, 13, 22, 0, 14, 0, 16, 0, 24, 0,
        0, 0, 20, 17, 23, 19, 0, 0, 0, 0, 0, 1, 0, 18, 0, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "kuka.fri.CartesianVector", 24u },
        { "kuka.fri.ConnectionInfo", 23u },
        { "kuka.fri.FRICommandMessage", 26u },
        { "kuka.fri.FRIMonitoringMessage", 29u },
        { "kuka.fri.FriIOValue", 19u },
        { "kuka.fri.JointValues", 20u },
        { "kuka.fri.MessageCommandData", 27u },
        { "kuka.fri.MessageHeader", 22u },
        { "kuka.fri.MessageIpoData", 23u },
        { "kuka.fri.MessageMonitorData", 27u },
        { "kuka.fri.QuaternionTransformation", 33u },
        { "kuka.fri.RedundancyInformation", 30u },
        { "kuka.fri.RobotInfo", 18u },
        { "kuka.fri.TimeStamp", 18u },
        { "kuka/fri_wire/FRICommandMessage", 31u },
        { "kuka/fri_wire/FRIMonitoringMessage", 34u },
        { "kuka::fri::ClientApplication::connect", 37u },
        { "kuka::fri::ClientApplication::step", 34u },
        { "kuka::fri::ClientApplication::disconnect", 40u },
        { "kuka::fri::LBRClient::waitForCommand", 36u },
        { "kuka::fri::LBRClient::command", 29u },
        { "kuka::fri::LBRClient::monitor", 29u },
        { "kuka::fri::LBRState::getMeasuredJointPosition", 45u },
        { "kuka::fri::LBRCommand::setJointPosition", 39u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 3u; ++i) {
        const uint16_t slot = slots[(h + i) & 63u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_kuka_has_native_method(const char *name) {
    return name && uwrosv2_kuka_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_kuka_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",vendor_native,"
    };
    return uwrosv2_kuka_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_kuka_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_kuka_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_kuka_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_kuka_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_kuka_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
    static const uint8_t tmpl[288] = {
        0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u,
        0x08u, 0x01u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x01u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u,
        0x01u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x01u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u,
        0x01u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x01u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u,
        0x01u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x13u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u,
        0x73u, 0x69u, 0x6du, 0x75u, 0x6cu, 0x61u, 0x74u, 0x69u, 0x6fu, 0x6eu, 0x2eu, 0x70u, 0x6fu, 0x73u, 0x69u, 0x74u,
        0x69u, 0x6fu, 0x6eu, 0x20u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x24u, 0xaeu, 0x95u, 0x88u, 0x42u,
        0x51u, 0x20u, 0xe8u, 0xf9u, 0x80u, 0x6au, 0x7cu, 0xb1u, 0x67u, 0x77u, 0x99u, 0xb1u, 0x4cu, 0xe7u, 0xd9u, 0x15u,
        0xe8u, 0x2fu, 0xc3u, 0x3bu, 0x7eu, 0xf6u, 0xb1u, 0x69u, 0x7eu, 0xbcu, 0xc4u, 0x19u, 0x00u, 0x00u, 0x00u, 0x00u,
        0x00u, 0x00u, 0x00u, 0x73u, 0x69u, 0x6du, 0x75u, 0x6cu, 0x61u, 0x74u, 0x69u, 0x6fu, 0x6eu, 0x2eu, 0x72u, 0x61u,
        0x64u, 0x69u, 0x61u, 0x6eu, 0x2eu, 0x6cu, 0x6fu, 0x67u, 0x69u, 0x63u, 0x61u, 0x6cu, 0x20u, 0x00u, 0x00u, 0x00u,
        0x00u, 0x00u, 0x00u, 0x00u, 0xddu, 0x64u, 0x8eu, 0xc1u, 0xe0u, 0x0bu, 0xb0u, 0xacu, 0x63u, 0x44u, 0x0eu, 0x21u,
        0x22u, 0xc9u, 0xe3u, 0xdcu, 0x9bu, 0xe9u, 0xe6u, 0x35u, 0xffu, 0x3bu, 0xb2u, 0xf7u, 0x7cu, 0x8au, 0x45u, 0x3au,
        0x20u, 0x04u, 0xaau, 0x24u, 0x10u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x73u, 0x69u, 0x6du, 0x75u,
        0x6cu, 0x61u, 0x74u, 0x69u, 0x6fu, 0x6eu, 0x2eu, 0x6au, 0x6fu, 0x69u, 0x6eu, 0x74u, 0x04u, 0x00u, 0x00u, 0x00u,
        0x00u, 0x00u, 0x00u, 0x00u, 0x6cu, 0x65u, 0x36u, 0x34u, 0x08u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u,
        0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u,
        0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u, 0x00u
    };
    if (!out || cap < 288u || !uwrosv2_kuka_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_kuka_put_u64_le(out, seq);
    uwrosv2_kuka_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_kuka_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_kuka_put_u64_le(out + 256u, abits);
    uwrosv2_kuka_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_kuka_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_kuka_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_kuka_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_kuka_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
