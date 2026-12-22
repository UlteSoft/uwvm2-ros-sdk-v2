/** Public fanuc Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_FANUC_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.fanuc.v1"
#define UWROSV2_FANUC_DEFAULT_VERSION UINT32_C(132352)
#define UWROSV2_FANUC_DEFAULT_PROFILE_ID UINT32_C(1130163310)
#define UWROSV2_FANUC_HAS_PROFILE 1
#define UWROSV2_FANUC_HAS_RT 0
#define UWROSV2_FANUC_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_FANUC_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_FANUC_WIRE_TYPE_COUNT 151u
#define UWROSV2_FANUC_PROFILE_COUNT 28u
#define UWROSV2_FANUC_OFFICIAL_RECORD_COUNT 151u
#define UWROSV2_FANUC_OFFICIAL_CONSTANT_COUNT 102u
#define UWROSV2_FANUC_ROUTE_COUNT 1274u
#define UWROSV2_FANUC_ROUTE_SAMPLE_COUNT 16u
#define UWROSV2_FANUC_FEEDBACK_ROUTE_COUNT 449u
#define UWROSV2_FANUC_COMMAND_ROUTE_COUNT 825u
#define UWROSV2_FANUC_RT_OP_COUNT 0u
#define UWROSV2_FANUC_NATIVE_METHOD_COUNT 65u
#define UWROSV2_FANUC_AGP_HEADER_LEN 24u
#define UWROSV2_FANUC_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_FANUC_PROFILE_GROOVY_0_1_0 UINT32_C(2064046720)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_0_0 UINT32_C(2366703953)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_0_1 UINT32_C(2349926334)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_0_2 UINT32_C(2333148715)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_0_3 UINT32_C(2316371096)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_0_4 UINT32_C(2433814429)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_1_0 UINT32_C(640984170)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_1_1 UINT32_C(657761789)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_2_0 UINT32_C(3793898267)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_2_1 UINT32_C(3777120648)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_2_2 UINT32_C(3827453505)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_2_3 UINT32_C(3810675886)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_3_0 UINT32_C(2068178484)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_4_0 UINT32_C(1633839325)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_5_0 UINT32_C(1508325206)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_6_0 UINT32_C(3066256519)
#define UWROSV2_FANUC_PROFILE_HUMBLE_1_7_0 UINT32_C(2956307872)
#define UWROSV2_FANUC_PROFILE_HYDRO_0_3_2 UINT32_C(835905910)
#define UWROSV2_FANUC_PROFILE_INDIGO_0_5_0 UINT32_C(159277864)
#define UWROSV2_FANUC_PROFILE_JAZZY_2_0_0 UINT32_C(1436092777)
#define UWROSV2_FANUC_PROFILE_JAZZY_2_1_0 UINT32_C(4005340290)
#define UWROSV2_FANUC_PROFILE_JAZZY_2_2_0 UINT32_C(2878852563)
#define UWROSV2_FANUC_PROFILE_JAZZY_2_3_0 UINT32_C(3290222252)
#define UWROSV2_FANUC_PROFILE_JAZZY_2_4_0 UINT32_C(708451029)
#define UWROSV2_FANUC_PROFILE_JAZZY_2_5_0 UINT32_C(1130163310)
#define UWROSV2_FANUC_PROFILE_KINETIC_0_5_1 UINT32_C(2777073044)
#define UWROSV2_FANUC_PROFILE_MELODIC_0_5_1 UINT32_C(2169937686)
#define UWROSV2_FANUC_PROFILE_NOETIC_0_6_0 UINT32_C(1779330961)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_NUMREGCMD UINT32_C(7549850)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_STOPPACKET UINT32_C(4217298)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_RESPONSE UINT32_C(76365647)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_RESPONSE UINT32_C(91557056)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_RESPONSE UINT32_C(98146261)
#define UWROSV2_FANUC_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS UINT32_C(120001644)
#define UWROSV2_FANUC_WIRE_TYPE_STD_MSGS_MSG_INT32 UINT32_C(122833988)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_REQUEST UINT32_C(128706345)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_REQUEST UINT32_C(188206925)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT UINT32_C(190631043)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADVALUE_RESPONSE UINT32_C(203924403)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYPACKET UINT32_C(309950424)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_FORCESENSOR UINT32_C(327343621)
#define UWROSV2_FANUC_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 UINT32_C(330273489)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_THRESHOLDPACKET UINT32_C(360963097)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_RESPONSE UINT32_C(364947643)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE UINT32_C(444847766)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_REQUEST UINT32_C(468073363)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_REQUEST UINT32_C(510452556)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_REQUEST UINT32_C(555678950)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_REQUEST UINT32_C(597069742)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_REQUEST UINT32_C(597920491)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_RESPONSE UINT32_C(610618826)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOSTATE UINT32_C(629255185)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_NUMREGSTATE UINT32_C(629370855)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_RESPONSE UINT32_C(657640201)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE UINT32_C(674125851)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_REQUEST UINT32_C(694009218)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUSEXT UINT32_C(726096617)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_RESPONSE UINT32_C(759866790)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETANALOGIO_RESPONSE UINT32_C(828454894)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE UINT32_C(856739846)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_CONNECTIONSTATUS UINT32_C(874311890)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_CFGFORCESENSOR_REQUEST UINT32_C(881556581)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_RESPONSE UINT32_C(950062172)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_COMMANDOPTIONS UINT32_C(1010178396)
#define UWROSV2_FANUC_WIRE_TYPE_STD_MSGS_MSG_HEADER UINT32_C(1051438685)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_REQUEST UINT32_C(1059825103)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST UINT32_C(1082430533)
#define UWROSV2_FANUC_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE UINT32_C(1127843338)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_RESPONSE UINT32_C(1146895861)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_RESET_REQUEST UINT32_C(1218254545)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_STARTPACKET UINT32_C(1218665202)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_CALLPARAM UINT32_C(1258377254)
#define UWROSV2_FANUC_WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY UINT32_C(1303890382)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE UINT32_C(1385888647)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_RESPONSE UINT32_C(1393132770)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_IOCMD UINT32_C(1454616436)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_RESPONSE UINT32_C(1466235283)
#define UWROSV2_FANUC_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY UINT32_C(1468727807)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEDATA_REQUEST UINT32_C(1480773790)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADCOMP_REQUEST UINT32_C(1489170575)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADCOMP_RESPONSE UINT32_C(1491160425)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETUFRAMEUTOOL_REQUEST UINT32_C(1600041227)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_RESPONSE UINT32_C(1699882006)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_JOINT UINT32_C(1711735479)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_RESPONSE UINT32_C(1728292410)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_NUMREG UINT32_C(1748400066)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_RESPONSE UINT32_C(1772975811)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS UINT32_C(1776930149)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_BOOLIO UINT32_C(1798212948)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETGROUPIO_REQUEST UINT32_C(1819070637)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_ROBOTSTATUSPACKET UINT32_C(1831910208)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDMOTIONINSTRUCTION_REQUEST UINT32_C(1904241964)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETUTOOLDATA_RESPONSE UINT32_C(1970869057)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_READERROR_RESPONSE UINT32_C(1992671492)
#define UWROSV2_FANUC_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION UINT32_C(2007778622)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_RESPONSE UINT32_C(2054636750)
#define UWROSV2_FANUC_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT UINT32_C(2062206021)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEDATA_REQUEST UINT32_C(2066363106)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETNUMREG_REQUEST UINT32_C(2076120976)
#define UWROSV2_FANUC_WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION UINT32_C(2076999440)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST UINT32_C(2078656193)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_IOTYPE UINT32_C(2148974604)
#define UWROSV2_FANUC_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY UINT32_C(2170580265)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_ROBOTSTATUS UINT32_C(2192752418)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_ROBOTTHRESHOLDPACKET UINT32_C(2193604909)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_REQUEST UINT32_C(2215336735)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_REQUEST UINT32_C(2216444508)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_READERROR_REQUEST UINT32_C(2220681192)
#define UWROSV2_FANUC_WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH UINT32_C(2294980202)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDCALL_REQUEST UINT32_C(2320868730)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETPOSREG_REQUEST UINT32_C(2372619850)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADVALUE_REQUEST UINT32_C(2419850257)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_RESPONSE UINT32_C(2427441892)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST UINT32_C(2478991880)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_COLLABORATIVESPEEDSCALING UINT32_C(2498559081)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_RESPONSE UINT32_C(2561557520)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETPAYLOADID_RESPONSE UINT32_C(2623665687)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDWAITDIN_RESPONSE UINT32_C(2662755642)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETTCPSPEED_RESPONSE UINT32_C(2692536560)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL UINT32_C(2709551861)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_RESPONSE UINT32_C(2726697022)
#define UWROSV2_FANUC_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST UINT32_C(2728878210)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDSETPAYLOAD_REQUEST UINT32_C(2738983420)
#define UWROSV2_FANUC_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME UINT32_C(2749373673)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_IOSTATE UINT32_C(2750721497)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST UINT32_C(2790603592)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE UINT32_C(2793640100)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDSETUTOOL_RESPONSE UINT32_C(2796348693)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDSETUFRAME_REQUEST UINT32_C(2802089958)
#define UWROSV2_FANUC_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE UINT32_C(2818941008)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETUFRAMEUTOOL_REQUEST UINT32_C(2821907503)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_COMMAND UINT32_C(2832082930)
#define UWROSV2_FANUC_WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED UINT32_C(2868157576)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETUTOOLDATA_RESPONSE UINT32_C(2891020581)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_CARTESIAN UINT32_C(2917943325)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGRESULTPACKET UINT32_C(2918260762)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_SPEEDTYPE UINT32_C(2926392392)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_RESPONSE UINT32_C(2969017396)
#define UWROSV2_FANUC_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST UINT32_C(2975255862)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_RESPONSE UINT32_C(2982272796)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_RESPONSE UINT32_C(3013927690)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIO UINT32_C(3018025292)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_RESPONSE UINT32_C(3035031639)
#define UWROSV2_FANUC_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT UINT32_C(3073711352)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_COMMANDPACKET UINT32_C(3181249567)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_MOTIONTYPE UINT32_C(3206014239)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_TERMTYPE UINT32_C(3258959983)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_FRAME UINT32_C(3415778373)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_RESET_RESPONSE UINT32_C(3450461199)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONFIGPACKET UINT32_C(3467115303)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_CONTROLLERCAPABILITYRESULTPACKET UINT32_C(3473914469)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE UINT32_C(3490289368)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETGENOVERRIDE_REQUEST UINT32_C(3513960664)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_REQUEST UINT32_C(3524519714)
#define UWROSV2_FANUC_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION UINT32_C(3542516987)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_MSG_REPRESENTATION UINT32_C(3581477712)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETBOOLIO_RESPONSE UINT32_C(3584878322)
#define UWROSV2_FANUC_WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO UINT32_C(3610239674)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETNUMREG_RESPONSE UINT32_C(3622615904)
#define UWROSV2_FANUC_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM UINT32_C(3634546013)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE UINT32_C(3637406015)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_CALLCOMMAND_REQUEST UINT32_C(3685928272)
#define UWROSV2_FANUC_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY UINT32_C(3690838273)
#define UWROSV2_FANUC_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT UINT32_C(3732943991)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_REQUEST UINT32_C(3840958099)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_RMISTATUS UINT32_C(3864657474)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETPAYLOADID_REQUEST UINT32_C(3964687389)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_GPIOCONTROLCONFIG UINT32_C(3987074524)
#define UWROSV2_FANUC_WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID UINT32_C(4013926049)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETBOOLIO_REQUEST UINT32_C(4022790034)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETCARTESIANPOSITION_RESPONSE UINT32_C(4033752129)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_SETANALOGIO_REQUEST UINT32_C(4063221494)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_MSG_ANALOGIOCMD UINT32_C(4066166876)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETPOSREG_REQUEST UINT32_C(4077657142)
#define UWROSV2_FANUC_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK UINT32_C(4103457345)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_MSGS_SRV_GETGROUPIO_REQUEST UINT32_C(4130791273)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_FORCESENSORCONFIGPACKET UINT32_C(4133314337)
#define UWROSV2_FANUC_WIRE_TYPE_RMI_MSGS_SRV_ADDWAITTIME_RESPONSE UINT32_C(4226210830)
#define UWROSV2_FANUC_WIRE_TYPE_FANUC_STREAM_MSG_V3ROBOTSTATUSPACKET UINT32_C(4271244445)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED INT32_C(6)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED INT32_C(1)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED INT32_C(5)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING INT32_C(3)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING INT32_C(2)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED INT32_C(4)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN INT32_C(0)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED INT32_C(3)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE INT32_C(0)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED INT32_C(1)
#define UWROSV2_FANUC_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID INT32_C(2)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED INT32_C(-5)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL INT32_C(-1)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS INT32_C(-2)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP INT32_C(-3)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED INT32_C(-4)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL INT32_C(0)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION INT32_C(5)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION INT32_C(4)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS INT32_C(1)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS INT32_C(2)
#define UWROSV2_FANUC_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS INT32_C(3)
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_AI "AI"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_AO "AO"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_DI "DI"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_DO "DO"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_F "F"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_GI "GI"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_GO "GO"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_M "M"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_RI "RI"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_RO "RO"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_SI "SI"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_SO "SO"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_UI "UI"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_UO "UO"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_WI "WI"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_WO "WO"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_WSI "WSI"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_IOTYPE_WSO "WSO"
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_DSBL INT32_C(3)
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_ESCP INT32_C(4)
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_NONE INT32_C(0)
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_SAFE INT32_C(1)
#define UWROSV2_FANUC_CONST_FANUC_MSGS_MSG_ROBOTSTATUS_CONTACT_STOP_MODE_STOP INT32_C(2)
#define UWROSV2_FANUC_CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_START INT32_C(1)
#define UWROSV2_FANUC_CONST_FANUC_MSGS_SRV_SWITCHCONTROLSTATE_REQUEST_STOP INT32_C(0)
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_AR "AR"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_FLOAT "FLOAT"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_INT "INT"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_INTEGER "INT"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_P "P"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_PR "PR"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_R "R"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_SR "SR"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_STR "String"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_CALLPARAM_STRING "String"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMAND_ABORT "ABORT"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMAND_INIT "INITIALIZE"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMAND_INITIAZLIE "INITIALIZE"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMAND_PAUSE "PAUSE"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMAND_RESUME "RESUME"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIDN "MSPIDN"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_MSPIUP "MSPIUP"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIDN "PSPIDN"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_PSPIUP "PSPIUP"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZERODN "ZERODN"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_PLTZ_ZEROUP "ZEROUP"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_OFF "OFF"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_COMMANDOPTIONS_RTSA_ON "ON"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_DB "DB"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TA "TA"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_LCB_TYPE_TB "TB"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DO INT32_C(1)
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_DOUT INT32_C(1)
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_RO INT32_C(2)
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONINSTRUCTIONOPTIONS_PORT_TYPE_ROUT INT32_C(2)
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONTYPE_C "C"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONTYPE_CIRCULAR "C"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONTYPE_J "J"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONTYPE_JOINT "J"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONTYPE_L "L"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONTYPE_LINEAR "L"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONTYPE_S "S"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_MOTIONTYPE_SPLINE "S"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_REPRESENTATION_C "CARTESIAN"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_REPRESENTATION_CART "CARTESIAN"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_REPRESENTATION_CARTESIAN "CARTESIAN"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_REPRESENTATION_J "JOINT"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_REPRESENTATION_JOINT "JOINT"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_SPEEDTYPE_INCHMIN "InchMin"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_SPEEDTYPE_MMSEC "mmSec"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_SPEEDTYPE_MSEC "mSec"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENT "Percent"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_SPEEDTYPE_PERCENTAGE "Percent"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_SPEEDTYPE_SEC "Time"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_SPEEDTYPE_SECONDS "Time"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_SPEEDTYPE_TIME "Time"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_TERMTYPE_CD "CD"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_TERMTYPE_CNT "CNT"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_TERMTYPE_CR "CR"
#define UWROSV2_FANUC_CONST_RMI_MSGS_MSG_TERMTYPE_FINE "FINE"

#if defined(__wasm__)
# define U2ROS_FANUC_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.fanuc.v1"), import_name(name)))
#else
# define U2ROS_FANUC_IMPORT(name)
#endif
U2ROS_FANUC_IMPORT("version") uint32_t u2ros_fanuc_version(void);
U2ROS_FANUC_IMPORT("profile") uint32_t u2ros_fanuc_profile(void);
U2ROS_FANUC_IMPORT("wire.decode") uint32_t u2ros_fanuc_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_FANUC_IMPORT("wire.encode") uint32_t u2ros_fanuc_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_FANUC_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_FANUC_IO(name, symbol) U2ROS_FANUC_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_FANUC_IO("feedback.submit", u2ros_fanuc_feedback_submit);
U2ROS_FANUC_IO("feedback.take", u2ros_fanuc_feedback_take);
U2ROS_FANUC_IO("command.submit", u2ros_fanuc_command_submit);
U2ROS_FANUC_IO("command.result", u2ros_fanuc_command_result);
#undef U2ROS_FANUC_IO
#undef U2ROS_FANUC_IMPORT

static const uint8_t uwrosv2_fanuc_observation_template[32] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x20, 0xc0, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x04, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0xbe, 0x02, 0x00, 0x00, 0x00
};

typedef struct {
    float force_x;
    float force_z;
    float moment_z;
    uint32_t fs_type;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[35];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_fanuc_observation_t;

static inline void uwrosv2_fanuc_observation_init(uwrosv2_fanuc_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->force_x = -2.5f;
    rec->force_z = 8.25f;
    rec->moment_z = -0.125f;
    rec->fs_type = 2u;
}
static inline uwrosv2_fanuc_observation_t uwrosv2_fanuc_observation_sample(void) {
    uwrosv2_fanuc_observation_t rec;
    uwrosv2_fanuc_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_fanuc_observation_decode(const uint8_t *data, size_t size, uwrosv2_fanuc_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)2u, (size_t)0u },
        { (size_t)5u, (size_t)0u },
        { (size_t)6u, (size_t)0u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_fanuc_observation_layout, sizeof uwrosv2_fanuc_observation_layout / sizeof uwrosv2_fanuc_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->force_x, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->force_z, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[2]; memcpy(&out->moment_z, &w_, sizeof w_); }
    out->fs_type = (uint32_t)bits[3];
    return 1;
}

static inline size_t uwrosv2_fanuc_observation_encode(const uwrosv2_fanuc_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_fanuc_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 12u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 24u;
    if (at2 > n || 4u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 28u;
    if (at3 > n || 4u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_fanuc_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->force_x), 4);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at0]), &_bits, 4u);
        #else
        (&(out[at0]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at0]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at0]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at0]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 2u; ++j) {
            uint8_t t = out[at0 + j];
            out[at0 + j] = out[at0 + 3u - j];
            out[at0 + 3u - j] = t;
        }
    }
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->force_z), 4);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at1]), &_bits, 4u);
        #else
        (&(out[at1]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at1]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at1]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at1]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 2u; ++j) {
            uint8_t t = out[at1 + j];
            out[at1 + j] = out[at1 + 3u - j];
            out[at1 + 3u - j] = t;
        }
    }
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->moment_z), 4);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at2]), &_bits, 4u);
        #else
        (&(out[at2]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at2]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at2]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at2]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 2u; ++j) {
            uint8_t t = out[at2 + j];
            out[at2 + j] = out[at2 + 3u - j];
            out[at2 + 3u - j] = t;
        }
    }
    {
        uint32_t _bits = (uint32_t)(rec->fs_type);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at3]), &_bits, 4u);
        #else
        (&(out[at3]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at3]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at3]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at3]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 2u; ++j) {
            uint8_t t = out[at3 + j];
            out[at3 + j] = out[at3 + 3u - j];
            out[at3 + 3u - j] = t;
        }
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_fanuc_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_fanuc_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_fanuc_client_t;

static inline uwrosv2_fanuc_client_t uwrosv2_fanuc_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_fanuc_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_fanuc_client_version(void) { return u2ros_fanuc_version(); }
static inline uint32_t uwrosv2_fanuc_client_profile(void) { return u2ros_fanuc_profile(); }

static inline uint32_t uwrosv2_fanuc_client_encode_wire_at(const uwrosv2_fanuc_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fanuc_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fanuc_client_decode_wire_at(const uwrosv2_fanuc_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fanuc_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fanuc_client_feedback_submit_at(const uwrosv2_fanuc_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fanuc_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fanuc_client_feedback_take_at(const uwrosv2_fanuc_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fanuc_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fanuc_client_command_submit_at(const uwrosv2_fanuc_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fanuc_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fanuc_client_command_result_at(const uwrosv2_fanuc_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fanuc_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fanuc_client_encode_wire(const uwrosv2_fanuc_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_FANUC_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fanuc_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fanuc_client_decode_wire(const uwrosv2_fanuc_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_FANUC_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fanuc_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fanuc_client_feedback_submit(const uwrosv2_fanuc_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fanuc_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fanuc_client_feedback_take(const uwrosv2_fanuc_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fanuc_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fanuc_client_command_submit(const uwrosv2_fanuc_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fanuc_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fanuc_client_command_result(const uwrosv2_fanuc_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fanuc_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fanuc_client_submit_command_seq(const uwrosv2_fanuc_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_fanuc_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_fanuc_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_fanuc_client_submit_feedback_seq(const uwrosv2_fanuc_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_fanuc_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_fanuc_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_fanuc_client_encode_observation_wire(const uwrosv2_fanuc_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_fanuc_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[35];
    size_t rlen = uwrosv2_fanuc_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_fanuc_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_fanuc_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_fanuc_has_official_record(const char *name) {
    static const char *const chunks[3] = {
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,fanuc_msgs/msg/AnalogIO,fanuc_msgs/msg/AnalogIOCmd,fanuc_msgs/msg/AnalogIOState,fanuc_msgs/msg/BoolIO,fanuc_msgs/msg/CollaborativeSpeedScaling,fanuc_msgs/msg/ConnectionStatus,fanuc_msgs/msg/ForceSensor,fanuc_msgs/msg/Frame,fanuc_msgs/msg/IOCmd,fanuc_msgs/msg/IOState,fanuc_msgs/msg/IOType,fanuc_msgs/msg/NumReg,fanuc_msgs/msg/NumRegCmd,fanuc_msgs/msg/NumRegState,fanuc_msgs/msg/RMIStatus,fanuc_msgs/msg/RobotStatus,fanuc_msgs/msg/RobotStatusExt,fanuc_msgs/srv/CfgForceSensor_Request,fanuc_msgs/srv/CfgForceSensor_Response,fanuc_msgs/srv/GetAnalogIO_Request,fanuc_msgs/srv/GetAnalogIO_Response,fanuc_msgs/srv/GetBoolIO_Request,fanuc_msgs/srv/GetBoolIO_Response,fanuc_msgs/srv/GetCartesianPosition_Request,fanuc_msgs/srv/GetCartesianPosition_Response,fanuc_msgs/srv/GetGroupIO_Request,fanuc_msgs/srv/GetGroupIO_Response,fanuc_msgs/srv/GetNumReg_Request,fanuc_msgs/srv/GetNumReg_Response,fanuc_msgs/srv/GetPayloadComp_Request,",
        ",fanuc_msgs/srv/GetPayloadComp_Response,fanuc_msgs/srv/GetPayloadID_Request,fanuc_msgs/srv/GetPayloadID_Response,fanuc_msgs/srv/GetPayloadValue_Request,fanuc_msgs/srv/GetPayloadValue_Response,fanuc_msgs/srv/GetPosReg_Request,fanuc_msgs/srv/GetPosReg_Response,fanuc_msgs/srv/GetTCPSpeed_Request,fanuc_msgs/srv/GetTCPSpeed_Response,fanuc_msgs/srv/GetUFrameData_Request,fanuc_msgs/srv/GetUFrameData_Response,fanuc_msgs/srv/GetUFrameUTool_Request,fanuc_msgs/srv/GetUFrameUTool_Response,fanuc_msgs/srv/GetUToolData_Request,fanuc_msgs/srv/GetUToolData_Response,fanuc_msgs/srv/ReadError_Request,fanuc_msgs/srv/ReadError_Response,fanuc_msgs/srv/Reset_Request,fanuc_msgs/srv/Reset_Response,fanuc_msgs/srv/SetAnalogIO_Request,fanuc_msgs/srv/SetAnalogIO_Response,fanuc_msgs/srv/SetBoolIO_Request,fanuc_msgs/srv/SetBoolIO_Response,fanuc_msgs/srv/SetGenOverride_Request,fanuc_msgs/srv/SetGenOverride_Response,fanuc_msgs/srv/SetGroupIO_Request,fanuc_msgs/srv/SetGroupIO_Response,fanuc_msgs/srv/SetNumReg_Request,fanuc_msgs/srv/SetNumReg_Response,fanuc_msgs/srv/SetPayloadComp_Request,fanuc_msgs/srv/SetPayloadComp_Response,fanuc_msgs/srv/SetPayloadID_Request,fanuc_msgs/srv/SetPayloadID_Response,fanuc_msgs/srv/SetPayloadValue_Request,fanuc_msgs/srv/SetPayloadValue_Response,fanuc_msgs/srv/SetPosReg_Request,fanuc_msgs/srv/SetPosReg_Response,fanuc_msgs/srv/SetUFrameData_Request,fanuc_msgs/srv/SetUFrameData_Response,fanuc_msgs/srv/SetUFrameUTool_Request,fanuc_msgs/srv/SetUFrameUTool_Response,fanuc_msgs/srv/SetUToolData_Request,fanuc_msgs/srv/SetUToolData_Response,fanuc_msgs/srv/SwitchControlState_Request,fanuc_msgs/srv/SwitchControlState_Response,fanuc_stream/msg/CommandPacket,fanuc_stream/msg/ControllerCapabilityPacket,fanuc_stream/msg/ControllerCapabilityResultPacket,",
        ",fanuc_stream/msg/ForceSensorConfigPacket,fanuc_stream/msg/GPIOConfigPacket,fanuc_stream/msg/GPIOConfigResultPacket,fanuc_stream/msg/GPIOControlConfig,fanuc_stream/msg/RobotStatusPacket,fanuc_stream/msg/RobotThresholdPacket,fanuc_stream/msg/StartPacket,fanuc_stream/msg/StopPacket,fanuc_stream/msg/ThresholdPacket,fanuc_stream/msg/V3RobotStatusPacket,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,rmi_msgs/msg/CallParam,rmi_msgs/msg/Cartesian,rmi_msgs/msg/Command,rmi_msgs/msg/CommandOptions,rmi_msgs/msg/Joint,rmi_msgs/msg/MotionInstructionOptions,rmi_msgs/msg/MotionType,rmi_msgs/msg/Representation,rmi_msgs/msg/SpeedType,rmi_msgs/msg/TermType,rmi_msgs/srv/AddCall_Request,rmi_msgs/srv/AddCall_Response,rmi_msgs/srv/AddMotionInstruction_Request,rmi_msgs/srv/AddMotionInstruction_Response,rmi_msgs/srv/AddSetPayload_Request,rmi_msgs/srv/AddSetPayload_Response,rmi_msgs/srv/AddSetUFrame_Request,rmi_msgs/srv/AddSetUFrame_Response,rmi_msgs/srv/AddSetUTool_Request,rmi_msgs/srv/AddSetUTool_Response,rmi_msgs/srv/AddWaitDIN_Request,rmi_msgs/srv/AddWaitDIN_Response,rmi_msgs/srv/AddWaitTime_Request,rmi_msgs/srv/AddWaitTime_Response,rmi_msgs/srv/CallCommand_Request,rmi_msgs/srv/CallCommand_Response,sensor_msgs/msg/JointState,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/Int32,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    };
    return uwrosv2_fanuc_chunk_contains(chunks, 3u, name);
}

static inline int uwrosv2_fanuc_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_path_command,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,"
    };
    return uwrosv2_fanuc_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_fanuc_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/feedback_states,/joint_states,/joint_trajectory_action/feedback,/joint_trajectory_action/result,/joint_trajectory_action/status,/robot_status,"
    };
    static const char *const cmd_chunks[1] = {
        ",/fanuc_gpio_controller/get_analog_io,/fanuc_gpio_controller/get_bool_io,/fanuc_gpio_controller/get_group_io,/fanuc_gpio_controller/get_num_reg,/joint_trajectory_controller/follow_joint_trajectory/_action/get_result,/joint_path_command,/stop_motion,/joint_trajectory_action/cancel,/joint_trajectory_action/goal,"
    };
    if (uwrosv2_fanuc_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_fanuc_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_fanuc_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_fanuc_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_fanuc_agp_page_t;

static inline size_t uwrosv2_fanuc_agp_encode_page(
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

static inline int uwrosv2_fanuc_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_fanuc_agp_page_t *out) {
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

/* Vendor Domain SDK: FANUC Stream Motion (8ms) + RMI SDK (6 DOF @ 125 Hz) */
#define UWROSV2_FANUC_DOMAIN_DOF 6u
#define UWROSV2_FANUC_DOMAIN_CONTROL_HZ 125u
#define UWROSV2_FANUC_FANUC_RMI_CONNECT INT32_C(1)
#define UWROSV2_FANUC_FANUC_RMI_INIT INT32_C(2)
#define UWROSV2_FANUC_FANUC_STREAM_START INT32_C(1)
#define UWROSV2_FANUC_FANUC_STREAM_STOP INT32_C(2)
#define UWROSV2_FANUC_FANUC_MOTION_JOINT INT32_C(0)
#define UWROSV2_FANUC_FANUC_MOTION_CARTESIAN INT32_C(1)
#define UWROSV2_FANUC_FANUC_DO_ON INT32_C(1)
#define UWROSV2_FANUC_FANUC_SAFETY_NORMAL INT32_C(0)

static inline void uwrosv2_fanuc_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_fanuc_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* FanucRmiModeCmd: FANUC RMI Connect/Initialize and Stream Motion start packet */
typedef struct {
    int32_t rmi_op_code; /* enum [0..5] */
    int32_t stream_mode_bit; /* bool [0..1] */
    int32_t motion_group_idx; /* group [1..4] */
    int32_t speed_override_pct; /* pct [1..100] */
    int32_t seq_sync_id; /* seq [1..999999] */
} uwrosv2_fanuc_fanuc_rmi_mode_cmd_t;
static inline uwrosv2_fanuc_fanuc_rmi_mode_cmd_t uwrosv2_fanuc_fanuc_rmi_mode_cmd_sample(void) {
    uwrosv2_fanuc_fanuc_rmi_mode_cmd_t r = { INT32_C(2), INT32_C(1), INT32_C(1), INT32_C(60), INT32_C(100) };
    return r;
}
static inline int uwrosv2_fanuc_fanuc_rmi_mode_cmd_validate(const uwrosv2_fanuc_fanuc_rmi_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->rmi_op_code < INT32_C(0) || r->rmi_op_code > INT32_C(5)) return 0;
    if (r->stream_mode_bit < INT32_C(0) || r->stream_mode_bit > INT32_C(1)) return 0;
    if (r->motion_group_idx < INT32_C(1) || r->motion_group_idx > INT32_C(4)) return 0;
    if (r->speed_override_pct < INT32_C(1) || r->speed_override_pct > INT32_C(100)) return 0;
    if (r->seq_sync_id < INT32_C(1) || r->seq_sync_id > INT32_C(999999)) return 0;
    return 1;
}
static inline size_t uwrosv2_fanuc_fanuc_rmi_mode_cmd_encode(const uwrosv2_fanuc_fanuc_rmi_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_fanuc_fanuc_rmi_mode_cmd_validate(r)) return 0u;
    uwrosv2_fanuc_put_i32_le(out, INT32_C(1464994561));
    uwrosv2_fanuc_put_i32_le(out + 4u, r->rmi_op_code);
    uwrosv2_fanuc_put_i32_le(out + 8u, r->stream_mode_bit);
    uwrosv2_fanuc_put_i32_le(out + 12u, r->motion_group_idx);
    uwrosv2_fanuc_put_i32_le(out + 16u, r->speed_override_pct);
    uwrosv2_fanuc_put_i32_le(out + 20u, r->seq_sync_id);
    return 24u;
}
static inline int uwrosv2_fanuc_fanuc_rmi_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_fanuc_fanuc_rmi_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_fanuc_get_i32_le(data) != INT32_C(1464994561)) return 0;
    out->rmi_op_code = uwrosv2_fanuc_get_i32_le(data + 4u);
    out->stream_mode_bit = uwrosv2_fanuc_get_i32_le(data + 8u);
    out->motion_group_idx = uwrosv2_fanuc_get_i32_le(data + 12u);
    out->speed_override_pct = uwrosv2_fanuc_get_i32_le(data + 16u);
    out->seq_sync_id = uwrosv2_fanuc_get_i32_le(data + 20u);
    return uwrosv2_fanuc_fanuc_rmi_mode_cmd_validate(out);
}

/* FanucStreamJointCmd: 8ms (125Hz) FANUC Stream Motion joint angle packet */
typedef struct {
    int32_t coord_select_code; /* enum [0..1] */
    int32_t axis_index; /* joint [0..5] */
    int32_t joint_cmd_mdeg; /* mdeg [-360000..360000] */
    int32_t io_type_code; /* enum [0..4] */
    int32_t last_packet_flag; /* bool [0..1] */
} uwrosv2_fanuc_fanuc_stream_joint_cmd_t;
static inline uwrosv2_fanuc_fanuc_stream_joint_cmd_t uwrosv2_fanuc_fanuc_stream_joint_cmd_sample(void) {
    uwrosv2_fanuc_fanuc_stream_joint_cmd_t r = { INT32_C(0), INT32_C(1), INT32_C(25000), INT32_C(0), INT32_C(0) };
    return r;
}
static inline int uwrosv2_fanuc_fanuc_stream_joint_cmd_validate(const uwrosv2_fanuc_fanuc_stream_joint_cmd_t *r) {
    if (!r) return 0;
    if (r->coord_select_code < INT32_C(0) || r->coord_select_code > INT32_C(1)) return 0;
    if (r->axis_index < INT32_C(0) || r->axis_index > INT32_C(5)) return 0;
    if (r->joint_cmd_mdeg < INT32_C(-360000) || r->joint_cmd_mdeg > INT32_C(360000)) return 0;
    if (r->io_type_code < INT32_C(0) || r->io_type_code > INT32_C(4)) return 0;
    if (r->last_packet_flag < INT32_C(0) || r->last_packet_flag > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_fanuc_fanuc_stream_joint_cmd_encode(const uwrosv2_fanuc_fanuc_stream_joint_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_fanuc_fanuc_stream_joint_cmd_validate(r)) return 0u;
    uwrosv2_fanuc_put_i32_le(out, INT32_C(1464994562));
    uwrosv2_fanuc_put_i32_le(out + 4u, r->coord_select_code);
    uwrosv2_fanuc_put_i32_le(out + 8u, r->axis_index);
    uwrosv2_fanuc_put_i32_le(out + 12u, r->joint_cmd_mdeg);
    uwrosv2_fanuc_put_i32_le(out + 16u, r->io_type_code);
    uwrosv2_fanuc_put_i32_le(out + 20u, r->last_packet_flag);
    return 24u;
}
static inline int uwrosv2_fanuc_fanuc_stream_joint_cmd_decode(const uint8_t *data, size_t len, uwrosv2_fanuc_fanuc_stream_joint_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_fanuc_get_i32_le(data) != INT32_C(1464994562)) return 0;
    out->coord_select_code = uwrosv2_fanuc_get_i32_le(data + 4u);
    out->axis_index = uwrosv2_fanuc_get_i32_le(data + 8u);
    out->joint_cmd_mdeg = uwrosv2_fanuc_get_i32_le(data + 12u);
    out->io_type_code = uwrosv2_fanuc_get_i32_le(data + 16u);
    out->last_packet_flag = uwrosv2_fanuc_get_i32_le(data + 20u);
    return uwrosv2_fanuc_fanuc_stream_joint_cmd_validate(out);
}

/* FanucToolIoRegCmd: FANUC numeric register and Digital/Robot Output write */
typedef struct {
    int32_t reg_kind_code; /* enum [0..3] */
    int32_t port_index; /* port [1..512] */
    int32_t reg_int_val; /* val [-100000..100000] */
    int32_t do_bit_val; /* bool [0..1] */
    int32_t group_mask; /* mask [1..15] */
} uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t;
static inline uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t uwrosv2_fanuc_fanuc_tool_io_reg_cmd_sample(void) {
    uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t r = { INT32_C(1), INT32_C(10), INT32_C(250), INT32_C(1), INT32_C(1) };
    return r;
}
static inline int uwrosv2_fanuc_fanuc_tool_io_reg_cmd_validate(const uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t *r) {
    if (!r) return 0;
    if (r->reg_kind_code < INT32_C(0) || r->reg_kind_code > INT32_C(3)) return 0;
    if (r->port_index < INT32_C(1) || r->port_index > INT32_C(512)) return 0;
    if (r->reg_int_val < INT32_C(-100000) || r->reg_int_val > INT32_C(100000)) return 0;
    if (r->do_bit_val < INT32_C(0) || r->do_bit_val > INT32_C(1)) return 0;
    if (r->group_mask < INT32_C(1) || r->group_mask > INT32_C(15)) return 0;
    return 1;
}
static inline size_t uwrosv2_fanuc_fanuc_tool_io_reg_cmd_encode(const uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_fanuc_fanuc_tool_io_reg_cmd_validate(r)) return 0u;
    uwrosv2_fanuc_put_i32_le(out, INT32_C(1464994563));
    uwrosv2_fanuc_put_i32_le(out + 4u, r->reg_kind_code);
    uwrosv2_fanuc_put_i32_le(out + 8u, r->port_index);
    uwrosv2_fanuc_put_i32_le(out + 12u, r->reg_int_val);
    uwrosv2_fanuc_put_i32_le(out + 16u, r->do_bit_val);
    uwrosv2_fanuc_put_i32_le(out + 20u, r->group_mask);
    return 24u;
}
static inline int uwrosv2_fanuc_fanuc_tool_io_reg_cmd_decode(const uint8_t *data, size_t len, uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_fanuc_get_i32_le(data) != INT32_C(1464994563)) return 0;
    out->reg_kind_code = uwrosv2_fanuc_get_i32_le(data + 4u);
    out->port_index = uwrosv2_fanuc_get_i32_le(data + 8u);
    out->reg_int_val = uwrosv2_fanuc_get_i32_le(data + 12u);
    out->do_bit_val = uwrosv2_fanuc_get_i32_le(data + 16u);
    out->group_mask = uwrosv2_fanuc_get_i32_le(data + 20u);
    return uwrosv2_fanuc_fanuc_tool_io_reg_cmd_validate(out);
}

/* FanucStreamStatusTelemetry: FANUC ForceSensor, servo ready, and Stream Motion echo telemetry */
typedef struct {
    int32_t stream_status_code; /* enum [0..8] */
    int32_t servo_ready_bit; /* bool [0..1] */
    int32_t meas_force_mn; /* mN [-500000..500000] */
    int32_t meas_joint_mdeg; /* mdeg [-360000..360000] */
    int32_t fault_code; /* err [0..99999] */
} uwrosv2_fanuc_fanuc_stream_status_telemetry_t;
static inline uwrosv2_fanuc_fanuc_stream_status_telemetry_t uwrosv2_fanuc_fanuc_stream_status_telemetry_sample(void) {
    uwrosv2_fanuc_fanuc_stream_status_telemetry_t r = { INT32_C(1), INT32_C(1), INT32_C(4200), INT32_C(24980), INT32_C(0) };
    return r;
}
static inline int uwrosv2_fanuc_fanuc_stream_status_telemetry_validate(const uwrosv2_fanuc_fanuc_stream_status_telemetry_t *r) {
    if (!r) return 0;
    if (r->stream_status_code < INT32_C(0) || r->stream_status_code > INT32_C(8)) return 0;
    if (r->servo_ready_bit < INT32_C(0) || r->servo_ready_bit > INT32_C(1)) return 0;
    if (r->meas_force_mn < INT32_C(-500000) || r->meas_force_mn > INT32_C(500000)) return 0;
    if (r->meas_joint_mdeg < INT32_C(-360000) || r->meas_joint_mdeg > INT32_C(360000)) return 0;
    if (r->fault_code < INT32_C(0) || r->fault_code > INT32_C(99999)) return 0;
    return 1;
}
static inline size_t uwrosv2_fanuc_fanuc_stream_status_telemetry_encode(const uwrosv2_fanuc_fanuc_stream_status_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_fanuc_fanuc_stream_status_telemetry_validate(r)) return 0u;
    uwrosv2_fanuc_put_i32_le(out, INT32_C(1464994564));
    uwrosv2_fanuc_put_i32_le(out + 4u, r->stream_status_code);
    uwrosv2_fanuc_put_i32_le(out + 8u, r->servo_ready_bit);
    uwrosv2_fanuc_put_i32_le(out + 12u, r->meas_force_mn);
    uwrosv2_fanuc_put_i32_le(out + 16u, r->meas_joint_mdeg);
    uwrosv2_fanuc_put_i32_le(out + 20u, r->fault_code);
    return 24u;
}
static inline int uwrosv2_fanuc_fanuc_stream_status_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_fanuc_fanuc_stream_status_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_fanuc_get_i32_le(data) != INT32_C(1464994564)) return 0;
    out->stream_status_code = uwrosv2_fanuc_get_i32_le(data + 4u);
    out->servo_ready_bit = uwrosv2_fanuc_get_i32_le(data + 8u);
    out->meas_force_mn = uwrosv2_fanuc_get_i32_le(data + 12u);
    out->meas_joint_mdeg = uwrosv2_fanuc_get_i32_le(data + 16u);
    out->fault_code = uwrosv2_fanuc_get_i32_le(data + 20u);
    return uwrosv2_fanuc_fanuc_stream_status_telemetry_validate(out);
}

/* FanucRmiControllerClient: Initialize RMI session and arm 8ms Stream Motion interface (FANUC::RMI::FRC_Initialize / StartStreamMotion) */
typedef struct {
    uwrosv2_fanuc_client_t *client;
    uint64_t next_seq;
} uwrosv2_fanuc_fanuc_rmi_controller_client_t;
static inline uwrosv2_fanuc_fanuc_rmi_controller_client_t uwrosv2_fanuc_fanuc_rmi_controller_client_init(uwrosv2_fanuc_client_t *client) {
    uwrosv2_fanuc_fanuc_rmi_controller_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_fanuc_fanuc_rmi_controller_client_initialize_rmi_and_start_stream(uwrosv2_fanuc_fanuc_rmi_controller_client_t *s, const uwrosv2_fanuc_fanuc_rmi_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_fanuc_fanuc_rmi_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_fanuc_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FanucStreamMotionClient: Dispatch 125Hz J519 Stream Motion joint command frames (FANUC::StreamMotion::CommandPacket) */
typedef struct {
    uwrosv2_fanuc_client_t *client;
    uint64_t next_seq;
} uwrosv2_fanuc_fanuc_stream_motion_client_t;
static inline uwrosv2_fanuc_fanuc_stream_motion_client_t uwrosv2_fanuc_fanuc_stream_motion_client_init(uwrosv2_fanuc_client_t *client) {
    uwrosv2_fanuc_fanuc_stream_motion_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_fanuc_fanuc_stream_motion_client_send_stream_joint_command(uwrosv2_fanuc_fanuc_stream_motion_client_t *s, const uwrosv2_fanuc_fanuc_stream_joint_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_fanuc_fanuc_stream_joint_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_fanuc_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FanucToolIoRegisterClient: Update FANUC controller DOUT flags and numeric registers (FANUC::RMI::FRC_WriteNumericRegister / WriteDOUT) */
typedef struct {
    uwrosv2_fanuc_client_t *client;
    uint64_t next_seq;
} uwrosv2_fanuc_fanuc_tool_io_register_client_t;
static inline uwrosv2_fanuc_fanuc_tool_io_register_client_t uwrosv2_fanuc_fanuc_tool_io_register_client_init(uwrosv2_fanuc_client_t *client) {
    uwrosv2_fanuc_fanuc_tool_io_register_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_fanuc_fanuc_tool_io_register_client_write_register_or_dout(uwrosv2_fanuc_fanuc_tool_io_register_client_t *s, const uwrosv2_fanuc_fanuc_tool_io_reg_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_fanuc_fanuc_tool_io_reg_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_fanuc_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FanucStreamStatusClient: Decode force sensor feedback and Stream Motion status bits (fanuc_msgs::msg::ForceSensor / StreamState) */
typedef struct {
    uwrosv2_fanuc_client_t *client;
    uint64_t next_seq;
} uwrosv2_fanuc_fanuc_stream_status_client_t;
static inline uwrosv2_fanuc_fanuc_stream_status_client_t uwrosv2_fanuc_fanuc_stream_status_client_init(uwrosv2_fanuc_client_t *client) {
    uwrosv2_fanuc_fanuc_stream_status_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_fanuc_fanuc_stream_status_client_read_force_and_stream_status(uwrosv2_fanuc_fanuc_stream_status_client_t *s, const uwrosv2_fanuc_fanuc_stream_status_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_fanuc_fanuc_stream_status_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_fanuc_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (65) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_FANUC_NATIVE_GROUP_COUNT 1u
#define UWROSV2_FANUC_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_FANUC_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_FANUC_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_FANUC_MUJOCO_MODEL "scene.xml"
#define UWROSV2_FANUC_MUJOCO_JOINT "J1"
#define UWROSV2_FANUC_MUJOCO_ACTUATOR "J1"
#define UWROSV2_FANUC_MUJOCO_ACTUATION "actuator"
#define UWROSV2_FANUC_MUJOCO_NQ 6u
#define UWROSV2_FANUC_MUJOCO_NV 6u
#define UWROSV2_FANUC_MUJOCO_NU 6u
#define UWROSV2_FANUC_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_FANUC_MUJOCO_DIRECT_POS_URAD INT64_C(23283)

static inline int uwrosv2_fanuc_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 51u) return 0;
    static const uint16_t slots[] = {
        0, 0, 35, 0, 0, 0, 50, 0, 0, 0, 0, 17, 34, 0, 0, 40,
        52, 0, 0, 0, 0, 20, 30, 24, 0, 11, 6, 0, 0, 0, 0, 1,
        0, 4, 0, 0, 0, 0, 0, 5, 28, 47, 56, 0, 0, 8, 0, 0,
        0, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 27, 0,
        0, 60, 0, 0, 0, 0, 0, 21, 19, 0, 0, 0, 0, 38, 0, 0,
        0, 0, 0, 36, 33, 3, 0, 0, 58, 65, 59, 0, 0, 0, 54, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 43, 22, 14,
        0, 0, 0, 25, 0, 0, 0, 0, 0, 29, 0, 0, 0, 0, 0, 0,
        0, 0, 31, 0, 55, 57, 0, 0, 0, 0, 0, 0, 0, 12, 0, 0,
        0, 0, 0, 0, 13, 26, 0, 0, 0, 0, 37, 0, 0, 0, 0, 0,
        0, 0, 16, 61, 0, 0, 0, 0, 0, 44, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 32,
        0, 0, 10, 39, 0, 0, 63, 0, 2, 0, 51, 0, 0, 46, 53, 0,
        41, 0, 0, 0, 0, 0, 0, 0, 0, 23, 0, 15, 0, 0, 0, 0,
        0, 48, 9, 45, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 62,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "fanuc_stream/msg/CommandPacket", 30u },
        { "fanuc_stream/msg/ControllerCapabilityPacket", 43u },
        { "fanuc_stream/msg/ControllerCapabilityResultPacket", 49u },
        { "fanuc_stream/msg/ForceSensorConfigPacket", 40u },
        { "fanuc_stream/msg/GPIOConfigPacket", 33u },
        { "fanuc_stream/msg/GPIOConfigResultPacket", 39u },
        { "fanuc_stream/msg/RobotStatusPacket", 34u },
        { "fanuc_stream/msg/RobotThresholdPacket", 37u },
        { "fanuc_stream/msg/StartPacket", 28u },
        { "fanuc_stream/msg/StopPacket", 27u },
        { "fanuc_stream/msg/ThresholdPacket", 32u },
        { "fanuc_stream/msg/V3RobotStatusPacket", 36u },
        { "action_msgs/srv/CancelGoal", 26u },
        { "control_msgs/action/FollowJointTrajectory_GetResult", 51u },
        { "control_msgs/action/FollowJointTrajectory_SendGoal", 50u },
        { "control_msgs/srv/QueryTrajectoryState", 37u },
        { "fanuc_msgs/srv/CfgForceSensor", 29u },
        { "fanuc_msgs/srv/GetAnalogIO", 26u },
        { "fanuc_msgs/srv/GetBoolIO", 24u },
        { "fanuc_msgs/srv/GetCartesianPosition", 35u },
        { "fanuc_msgs/srv/GetGroupIO", 25u },
        { "fanuc_msgs/srv/GetNumReg", 24u },
        { "fanuc_msgs/srv/GetPayloadComp", 29u },
        { "fanuc_msgs/srv/GetPayloadID", 27u },
        { "fanuc_msgs/srv/GetPayloadValue", 30u },
        { "fanuc_msgs/srv/GetPosReg", 24u },
        { "fanuc_msgs/srv/GetTCPSpeed", 26u },
        { "fanuc_msgs/srv/GetUFrameData", 28u },
        { "fanuc_msgs/srv/GetUFrameUTool", 29u },
        { "fanuc_msgs/srv/GetUToolData", 27u },
        { "fanuc_msgs/srv/ReadError", 24u },
        { "fanuc_msgs/srv/Reset", 20u },
        { "fanuc_msgs/srv/SetAnalogIO", 26u },
        { "fanuc_msgs/srv/SetBoolIO", 24u },
        { "fanuc_msgs/srv/SetGenOverride", 29u },
        { "fanuc_msgs/srv/SetGroupIO", 25u },
        { "fanuc_msgs/srv/SetNumReg", 24u },
        { "fanuc_msgs/srv/SetPayloadComp", 29u },
        { "fanuc_msgs/srv/SetPayloadID", 27u },
        { "fanuc_msgs/srv/SetPayloadValue", 30u },
        { "fanuc_msgs/srv/SetPosReg", 24u },
        { "fanuc_msgs/srv/SetUFrameData", 28u },
        { "fanuc_msgs/srv/SetUFrameUTool", 29u },
        { "fanuc_msgs/srv/SetUToolData", 27u },
        { "fanuc_msgs/srv/SwitchControlState", 33u },
        { "industrial_msgs/srv/CmdJointTrajectory", 38u },
        { "industrial_msgs/srv/GetRobotInfo", 32u },
        { "industrial_msgs/srv/SetDrivePower", 33u },
        { "industrial_msgs/srv/SetRemoteLoggerLevel", 40u },
        { "industrial_msgs/srv/StartMotion", 31u },
        { "industrial_msgs/srv/StopMotion", 30u },
        { "rmi_msgs/srv/AddCall", 20u },
        { "rmi_msgs/srv/AddMotionInstruction", 33u },
        { "rmi_msgs/srv/AddSetPayload", 26u },
        { "rmi_msgs/srv/AddSetUFrame", 25u },
        { "rmi_msgs/srv/AddSetUTool", 24u },
        { "rmi_msgs/srv/AddWaitDIN", 23u },
        { "rmi_msgs/srv/AddWaitTime", 24u },
        { "rmi_msgs/srv/CallCommand", 24u },
        { "fanuc_rmi::Connect", 18u },
        { "fanuc_rmi::Initialize", 21u },
        { "fanuc_rmi::ReadJointAngles", 26u },
        { "fanuc_rmi::SetSpeedOverride", 27u },
        { "fanuc_rmi::Abort", 16u },
        { "fanuc_rmi::Reset", 16u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 2u; ++i) {
        const uint16_t slot = slots[(h + i) & 255u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_fanuc_has_native_method(const char *name) {
    return name && uwrosv2_fanuc_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_fanuc_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",fanuc_stream,"
    };
    return uwrosv2_fanuc_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_fanuc_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_fanuc_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_fanuc_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_fanuc_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_fanuc_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_fanuc_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_fanuc_put_u64_le(out, seq);
    uwrosv2_fanuc_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_fanuc_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_fanuc_put_u64_le(out + 256u, abits);
    uwrosv2_fanuc_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_fanuc_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_fanuc_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_fanuc_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_fanuc_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
