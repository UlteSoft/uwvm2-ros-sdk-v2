/** Public fourier Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_FOURIER_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.fourier.v1"
#define UWROSV2_FOURIER_DEFAULT_VERSION UINT32_C(262401)
#define UWROSV2_FOURIER_DEFAULT_PROFILE_ID UINT32_C(2370013281)
#define UWROSV2_FOURIER_HAS_PROFILE 1
#define UWROSV2_FOURIER_HAS_RT 0
#define UWROSV2_FOURIER_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_FOURIER_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_FOURIER_WIRE_TYPE_COUNT 45u
#define UWROSV2_FOURIER_PROFILE_COUNT 107u
#define UWROSV2_FOURIER_OFFICIAL_RECORD_COUNT 45u
#define UWROSV2_FOURIER_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_FOURIER_ROUTE_COUNT 7172u
#define UWROSV2_FOURIER_ROUTE_SAMPLE_COUNT 16u
#define UWROSV2_FOURIER_FEEDBACK_ROUTE_COUNT 229u
#define UWROSV2_FOURIER_COMMAND_ROUTE_COUNT 6943u
#define UWROSV2_FOURIER_RT_OP_COUNT 0u
#define UWROSV2_FOURIER_NATIVE_METHOD_COUNT 16u
#define UWROSV2_FOURIER_AGP_HEADER_LEN 24u
#define UWROSV2_FOURIER_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_FOURIER_PROFILE_AURORA_CLIENT_0_1_1 UINT32_C(2892376631)
#define UWROSV2_FOURIER_PROFILE_AURORA_CLIENT_0_1_8 UINT32_C(2741378060)
#define UWROSV2_FOURIER_PROFILE_AURORA_1_3_0 UINT32_C(2011830247)
#define UWROSV2_FOURIER_PROFILE_AURORA_1_3_0_MAIN UINT32_C(2376261751)
#define UWROSV2_FOURIER_PROFILE_AURORA_4_0_6 UINT32_C(3978289731)
#define UWROSV2_FOURIER_PROFILE_AURORA_4_0_6_INTEGRATION UINT32_C(4240708892)
#define UWROSV2_FOURIER_PROFILE_AURORA_4_1_0 UINT32_C(2353235662)
#define UWROSV2_FOURIER_PROFILE_AURORA_4_1_1 UINT32_C(2370013281)
#define UWROSV2_FOURIER_PROFILE_AURORA_4_1_1_PREMERGE UINT32_C(3803469215)
#define UWROSV2_FOURIER_PROFILE_DEXHAND_0_2_2 UINT32_C(2943553531)
#define UWROSV2_FOURIER_PROFILE_DEXHAND_0_2_4 UINT32_C(3044219245)
#define UWROSV2_FOURIER_PROFILE_DHX_0_0_2 UINT32_C(1420821209)
#define UWROSV2_FOURIER_PROFILE_DYNALINK_GR1_0_0_0 UINT32_C(1436029982)
#define UWROSV2_FOURIER_PROFILE_DYNALINK_GR2_0_0_0 UINT32_C(1218649427)
#define UWROSV2_FOURIER_PROFILE_DYNALINK_M4_0_0_0 UINT32_C(1017925311)
#define UWROSV2_FOURIER_PROFILE_DYNALINK_N1_4_0_0 UINT32_C(3786196247)
#define UWROSV2_FOURIER_PROFILE_FSA_CPP_2_0_0_2 UINT32_C(1514622335)
#define UWROSV2_FOURIER_PROFILE_FSA_CPP_3_0_0_15 UINT32_C(411255628)
#define UWROSV2_FOURIER_PROFILE_FSA_0_1_1 UINT32_C(578879137)
#define UWROSV2_FOURIER_PROFILE_FSA_0_2_4 UINT32_C(3668693491)
#define UWROSV2_FOURIER_PROFILE_FSA_0_2_6 UINT32_C(3702248729)
#define UWROSV2_FOURIER_PROFILE_FSA_0_2_7 UINT32_C(3685471110)
#define UWROSV2_FOURIER_PROFILE_FSA_0_2_8 UINT32_C(3870024919)
#define UWROSV2_FOURIER_PROFILE_FSA_0_2_9 UINT32_C(3853247300)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_1 UINT32_C(4174293867)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_10 UINT32_C(139968577)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_11 UINT32_C(123190958)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_12 UINT32_C(106413339)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_13 UINT32_C(89635720)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_14 UINT32_C(207079053)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_15 UINT32_C(190301434)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_16 UINT32_C(173523815)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_17 UINT32_C(156746196)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_2 UINT32_C(4191071486)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_3 UINT32_C(4207849105)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_6 UINT32_C(4258181962)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_7 UINT32_C(4274959581)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_8 UINT32_C(4023295296)
#define UWROSV2_FOURIER_PROFILE_FSA_0_3_9 UINT32_C(4040072915)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_1_0 UINT32_C(2637727115)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_1_1 UINT32_C(2620949496)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_1_1_RC_3 UINT32_C(3537502543)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_1_1_RC_6 UINT32_C(3453614448)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_1_2 UINT32_C(2671282353)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_1_3 UINT32_C(2654504734)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_1_4 UINT32_C(2704837591)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_1_5 UINT32_C(2688059972)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0_DEVEL UINT32_C(2570195493)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0_MAIN UINT32_C(4250951320)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0A1 UINT32_C(2055065136)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0A3 UINT32_C(2088620374)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0A4 UINT32_C(2138953231)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0A5 UINT32_C(2122175612)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0A6 UINT32_C(2172508469)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0A7 UINT32_C(2155730850)
#define UWROSV2_FOURIER_PROFILE_GRX_CLIENT_0_2_0A8 UINT32_C(2206063707)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_0B0 UINT32_C(89502285)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_2B0 UINT32_C(3666791687)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_3B0 UINT32_C(3818782136)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_4B0 UINT32_C(1216222561)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_5B0 UINT32_C(3795812666)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_6B0 UINT32_C(2645976731)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_7B0 UINT32_C(660877708)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_8B0 UINT32_C(2353285429)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_1_9B0 UINT32_C(627565646)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_1A0 UINT32_C(2549930728)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_2A0 UINT32_C(1206630649)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_3A0 UINT32_C(986543986)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_3B0 UINT32_C(885731177)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_4A0 UINT32_C(1643297115)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_4B0 UINT32_C(3488290752)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_5_DEV1 UINT32_C(3026990059)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_5B0 UINT32_C(1178422479)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_6_DEV1 UINT32_C(3331445604)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_6_DEV2 UINT32_C(3381778461)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_6B0 UINT32_C(2328258414)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_7A0 UINT32_C(2007358942)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_7B0 UINT32_C(1906546133)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_8_DEV1 UINT32_C(962966290)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_8A0 UINT32_C(2622535367)
#define UWROSV2_FOURIER_PROFILE_GRX_DDS_0_2_8B0 UINT32_C(172561708)
#define UWROSV2_FOURIER_PROFILE_GRX_DEPLOY_0_0_0 UINT32_C(1209231448)
#define UWROSV2_FOURIER_PROFILE_NOETIC_0_0_0 UINT32_C(2478883527)
#define UWROSV2_FOURIER_PROFILE_NOETIC_0_0_0_FEATURE_STAND UINT32_C(3090560993)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_1_3 UINT32_C(2261680913)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_1_4 UINT32_C(2278458532)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_2_0 UINT32_C(341653109)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_2_1 UINT32_C(324875490)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_2_2 UINT32_C(308097871)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_2_3 UINT32_C(291320252)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_2_4 UINT32_C(274542633)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_2_6 UINT32_C(240987395)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_2_7 UINT32_C(224209776)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_2_8 UINT32_C(475874061)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_0 UINT32_C(2910900622)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_1 UINT32_C(2927678241)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_10 UINT32_C(3318498243)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_11 UINT32_C(3301720624)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_2 UINT32_C(2877345384)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_3 UINT32_C(2894123003)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_4 UINT32_C(2978011098)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_5 UINT32_C(2994788717)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_6 UINT32_C(2944455860)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_7 UINT32_C(2961233479)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_8 UINT32_C(2776679670)
#define UWROSV2_FOURIER_PROFILE_ROCS_1_3_9 UINT32_C(2793457289)
#define UWROSV2_FOURIER_PROFILE_WEBOTS_0_0_1 UINT32_C(2437704512)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT UINT32_C(55612778)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND UINT32_C(266683178)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT UINT32_C(291363906)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT UINT32_C(330320585)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY UINT32_C(365132990)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT UINT32_C(439292324)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS UINT32_C(533032029)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT UINT32_C(576723152)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER UINT32_C(769455799)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT UINT32_C(869664793)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT UINT32_C(995209720)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA UINT32_C(1180376929)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES UINT32_C(1188020143)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY UINT32_C(1201726192)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA UINT32_C(1260248895)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE UINT32_C(1520577427)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND UINT32_C(1602578552)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE UINT32_C(1616528380)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO UINT32_C(1764886989)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM UINT32_C(1799113704)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT UINT32_C(1983510070)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY UINT32_C(2112844464)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO UINT32_C(2245434116)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE UINT32_C(2283311854)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE UINT32_C(2375212114)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND UINT32_C(2486149816)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE UINT32_C(2565791024)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT UINT32_C(2728161305)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT UINT32_C(2734410941)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND UINT32_C(2788916863)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT UINT32_C(2954359500)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND UINT32_C(3088926404)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT UINT32_C(3236017369)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM UINT32_C(3236428031)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS UINT32_C(3326552388)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT UINT32_C(3355762774)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS UINT32_C(3577675531)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION UINT32_C(3627151910)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS UINT32_C(4017605162)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT UINT32_C(4069950077)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT UINT32_C(4158059459)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND UINT32_C(4186617398)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND UINT32_C(4189478350)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA UINT32_C(4255332106)
#define UWROSV2_FOURIER_WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS UINT32_C(4294830324)
#define UWROSV2_FOURIER_CONST_FOURIER_FSMSTATE_PASSIVE INT32_C(0)
#define UWROSV2_FOURIER_CONST_FOURIER_FSMSTATE_PD_STAND INT32_C(1)
#define UWROSV2_FOURIER_CONST_FOURIER_FSMSTATE_WALK INT32_C(2)
#define UWROSV2_FOURIER_CONST_FOURIER_FSMSTATE_RL_LOCOMOTION INT32_C(10)
#define UWROSV2_FOURIER_CONST_FOURIER_UPPERBODYMODE_IDLE INT32_C(0)
#define UWROSV2_FOURIER_CONST_FOURIER_UPPERBODYMODE_ACTUATED INT32_C(1)
#define UWROSV2_FOURIER_CONST_FOURIER_HANDSIDE_LEFT INT32_C(0)
#define UWROSV2_FOURIER_CONST_FOURIER_HANDSIDE_RIGHT INT32_C(1)
#define UWROSV2_FOURIER_CONST_FOURIER_CONTROLMODE_TORQUE INT32_C(0)
#define UWROSV2_FOURIER_CONST_FOURIER_CONTROLMODE_VELOCITY INT32_C(1)
#define UWROSV2_FOURIER_CONST_FOURIER_CONTROLMODE_POSITION INT32_C(2)
#define UWROSV2_FOURIER_CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE INT32_C(3)
#define UWROSV2_FOURIER_CONST_FOURIER_AURORASTATUS_OK INT32_C(0)

#if defined(__wasm__)
# define U2ROS_FOURIER_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.fourier.v1"), import_name(name)))
#else
# define U2ROS_FOURIER_IMPORT(name)
#endif
U2ROS_FOURIER_IMPORT("version") uint32_t u2ros_fourier_version(void);
U2ROS_FOURIER_IMPORT("profile") uint32_t u2ros_fourier_profile(void);
U2ROS_FOURIER_IMPORT("wire.decode") uint32_t u2ros_fourier_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_FOURIER_IMPORT("wire.encode") uint32_t u2ros_fourier_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_FOURIER_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_FOURIER_IO(name, symbol) U2ROS_FOURIER_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_FOURIER_IO("feedback.submit", u2ros_fourier_feedback_submit);
U2ROS_FOURIER_IO("feedback.take", u2ros_fourier_feedback_take);
U2ROS_FOURIER_IO("command.submit", u2ros_fourier_command_submit);
U2ROS_FOURIER_IO("command.result", u2ros_fourier_command_result);
#undef U2ROS_FOURIER_IO
#undef U2ROS_FOURIER_IMPORT

static const uint8_t uwrosv2_fourier_observation_template[196] = {
    0x4a, 0xbe, 0xc5, 0x2f, 0x17, 0xed, 0xd1, 0x1f, 0x00, 0x00, 0x00, 0x01,
    0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe8, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};

typedef struct {
    int64_t timestamp;
    double q;
    double q_dot;
    double lf_touch;
    double rf_touch;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[5];
} uwrosv2_fourier_observation_t;

static inline void uwrosv2_fourier_observation_init(uwrosv2_fourier_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->timestamp = INT64_C(4294967302);
    rec->q = -0.125;
    rec->q_dot = 0.5;
    rec->lf_touch = 0.25;
    rec->rf_touch = 0.75;
}
static inline uwrosv2_fourier_observation_t uwrosv2_fourier_observation_sample(void) {
    uwrosv2_fourier_observation_t rec;
    uwrosv2_fourier_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_fourier_observation_decode(const uint8_t *data, size_t size, uwrosv2_fourier_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[5];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)2u, (size_t)1u },
        { (size_t)3u, (size_t)1u },
        { (size_t)7u, (size_t)0u },
        { (size_t)8u, (size_t)0u },
    };
    uint64_t bits[5];
    if (!uwrosv2_obs_project_batch_at(data, size, 2u, uwrosv2_fourier_observation_layout, sizeof uwrosv2_fourier_observation_layout / sizeof uwrosv2_fourier_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint64_t w_ = (uint64_t)bits[0]; memcpy(&out->timestamp, &w_, sizeof w_); }
    { const uint64_t w_ = (uint64_t)bits[1]; memcpy(&out->q, &w_, sizeof w_); }
    { const uint64_t w_ = (uint64_t)bits[2]; memcpy(&out->q_dot, &w_, sizeof w_); }
    { const uint64_t w_ = (uint64_t)bits[3]; memcpy(&out->lf_touch, &w_, sizeof w_); }
    { const uint64_t w_ = (uint64_t)bits[4]; memcpy(&out->rf_touch, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_fourier_observation_encode(const uwrosv2_fourier_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_fourier_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 8u;
    if (at0 > n || 8u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 28u;
    if (at1 > n || 8u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 44u;
    if (at2 > n || 8u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 132u;
    if (at3 > n || 8u > n - at3) return 0u;
    size_t at4 = rec->wire_size ? rec->wire_positions[4] : 140u;
    if (at4 > n || 8u > n - at4) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_fourier_observation_template, n);
    {
        uint64_t _bits = (uint64_t)(rec->timestamp);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        _bits = __builtin_bswap64(_bits);
        memcpy(&(out[at0]), &_bits, 8u);
        #else
        (&(out[at0]))[0] = (uint8_t)((_bits >> 56) & 0xffu);
        (&(out[at0]))[1] = (uint8_t)((_bits >> 48) & 0xffu);
        (&(out[at0]))[2] = (uint8_t)((_bits >> 40) & 0xffu);
        (&(out[at0]))[3] = (uint8_t)((_bits >> 32) & 0xffu);
        (&(out[at0]))[4] = (uint8_t)((_bits >> 24) & 0xffu);
        (&(out[at0]))[5] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at0]))[6] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at0]))[7] = (uint8_t)((_bits >> 0) & 0xffu);
        #endif
    }
    {
        uint64_t _bits = 0; memcpy(&_bits, &(rec->q), 8);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        _bits = __builtin_bswap64(_bits);
        memcpy(&(out[at1]), &_bits, 8u);
        #else
        (&(out[at1]))[0] = (uint8_t)((_bits >> 56) & 0xffu);
        (&(out[at1]))[1] = (uint8_t)((_bits >> 48) & 0xffu);
        (&(out[at1]))[2] = (uint8_t)((_bits >> 40) & 0xffu);
        (&(out[at1]))[3] = (uint8_t)((_bits >> 32) & 0xffu);
        (&(out[at1]))[4] = (uint8_t)((_bits >> 24) & 0xffu);
        (&(out[at1]))[5] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at1]))[6] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at1]))[7] = (uint8_t)((_bits >> 0) & 0xffu);
        #endif
    }
    {
        uint64_t _bits = 0; memcpy(&_bits, &(rec->q_dot), 8);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        _bits = __builtin_bswap64(_bits);
        memcpy(&(out[at2]), &_bits, 8u);
        #else
        (&(out[at2]))[0] = (uint8_t)((_bits >> 56) & 0xffu);
        (&(out[at2]))[1] = (uint8_t)((_bits >> 48) & 0xffu);
        (&(out[at2]))[2] = (uint8_t)((_bits >> 40) & 0xffu);
        (&(out[at2]))[3] = (uint8_t)((_bits >> 32) & 0xffu);
        (&(out[at2]))[4] = (uint8_t)((_bits >> 24) & 0xffu);
        (&(out[at2]))[5] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at2]))[6] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at2]))[7] = (uint8_t)((_bits >> 0) & 0xffu);
        #endif
    }
    {
        uint64_t _bits = 0; memcpy(&_bits, &(rec->lf_touch), 8);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        _bits = __builtin_bswap64(_bits);
        memcpy(&(out[at3]), &_bits, 8u);
        #else
        (&(out[at3]))[0] = (uint8_t)((_bits >> 56) & 0xffu);
        (&(out[at3]))[1] = (uint8_t)((_bits >> 48) & 0xffu);
        (&(out[at3]))[2] = (uint8_t)((_bits >> 40) & 0xffu);
        (&(out[at3]))[3] = (uint8_t)((_bits >> 32) & 0xffu);
        (&(out[at3]))[4] = (uint8_t)((_bits >> 24) & 0xffu);
        (&(out[at3]))[5] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at3]))[6] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at3]))[7] = (uint8_t)((_bits >> 0) & 0xffu);
        #endif
    }
    {
        uint64_t _bits = 0; memcpy(&_bits, &(rec->rf_touch), 8);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        _bits = __builtin_bswap64(_bits);
        memcpy(&(out[at4]), &_bits, 8u);
        #else
        (&(out[at4]))[0] = (uint8_t)((_bits >> 56) & 0xffu);
        (&(out[at4]))[1] = (uint8_t)((_bits >> 48) & 0xffu);
        (&(out[at4]))[2] = (uint8_t)((_bits >> 40) & 0xffu);
        (&(out[at4]))[3] = (uint8_t)((_bits >> 32) & 0xffu);
        (&(out[at4]))[4] = (uint8_t)((_bits >> 24) & 0xffu);
        (&(out[at4]))[5] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at4]))[6] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at4]))[7] = (uint8_t)((_bits >> 0) & 0xffu);
        #endif
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_fourier_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_fourier_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_fourier_client_t;

static inline uwrosv2_fourier_client_t uwrosv2_fourier_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_fourier_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_fourier_client_version(void) { return u2ros_fourier_version(); }
static inline uint32_t uwrosv2_fourier_client_profile(void) { return u2ros_fourier_profile(); }

static inline uint32_t uwrosv2_fourier_client_encode_wire_at(const uwrosv2_fourier_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fourier_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fourier_client_decode_wire_at(const uwrosv2_fourier_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fourier_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fourier_client_feedback_submit_at(const uwrosv2_fourier_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fourier_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fourier_client_feedback_take_at(const uwrosv2_fourier_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fourier_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fourier_client_command_submit_at(const uwrosv2_fourier_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fourier_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fourier_client_command_result_at(const uwrosv2_fourier_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_fourier_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_fourier_client_encode_wire(const uwrosv2_fourier_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_FOURIER_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fourier_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fourier_client_decode_wire(const uwrosv2_fourier_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_FOURIER_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fourier_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fourier_client_feedback_submit(const uwrosv2_fourier_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fourier_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fourier_client_feedback_take(const uwrosv2_fourier_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fourier_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fourier_client_command_submit(const uwrosv2_fourier_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fourier_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fourier_client_command_result(const uwrosv2_fourier_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_fourier_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_fourier_client_submit_command_seq(const uwrosv2_fourier_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_fourier_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_fourier_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_fourier_client_submit_feedback_seq(const uwrosv2_fourier_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_fourier_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_fourier_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_fourier_client_encode_observation_wire(const uwrosv2_fourier_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_fourier_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_fourier_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_fourier_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_fourier_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_fourier_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",fourier_aurora/msg/AuroraState,fourier_aurora/msg/AuroraState_Result,fourier_aurora/msg/AuthorityResourceStatus,fourier_aurora/msg/BaseData,fourier_aurora/msg/BaseData_Result,fourier_aurora/msg/CartesianCommand,fourier_aurora/msg/CartesianStateEntry,fourier_aurora/msg/ConnectionOptions,fourier_aurora/msg/ContactData,fourier_aurora/msg/ContactData_Result,fourier_aurora/msg/ControlGroupCommand,fourier_aurora/msg/ControlGroupCommand_Result,fourier_aurora/msg/ControlGroupState,fourier_aurora/msg/ControlGroupStateEntry,fourier_aurora/msg/ControlGroupState_Result,fourier_aurora/msg/ControllerParam,fourier_aurora/msg/EndpointMatchStatus,fourier_aurora/msg/EndpointStatus,fourier_aurora/msg/ErrorCodeEntry,fourier_aurora/msg/ErrorCodes,fourier_aurora/msg/ErrorCodes_Result,fourier_aurora/msg/EstimatorData,fourier_aurora/msg/EstimatorData_Result,fourier_aurora/msg/GroupOverrideParam,fourier_aurora/msg/JointCommand,fourier_aurora/msg/LeaseOption,fourier_aurora/msg/LeaseResult,fourier_aurora/msg/MessageHeader,fourier_aurora/msg/MotionCommand,fourier_aurora/msg/MotionCommand_Result,fourier_aurora/msg/MotionState,fourier_aurora/msg/MotionState_Result,fourier_aurora/msg/MotorConfigurationCommand,fourier_aurora/msg/MotorConfigurationCommand_Result,fourier_aurora/msg/MotorConfigurationGroupCommand,fourier_aurora/msg/MotorConfigurationGroupState,fourier_aurora/msg/MotorConfigurationState,fourier_aurora/msg/MotorConfigurationState_Result,fourier_aurora/msg/OperationResult,fourier_aurora/msg/RobotInfo,fourier_aurora/msg/StateInfo,fourier_aurora/msg/SubControllerCommand,fourier_aurora/msg/SubControllerCommand_Result,fourier_bridge/msg/Arguments,fourier_bridge/msg/Result,"
    };
    return uwrosv2_fourier_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_fourier_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,"
    };
    return uwrosv2_fourier_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_fourier_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/aurora_state,/base_data_pub,/contact_data_pub,/dds/aurora_state,/dds/base_data_pub,/dds/contact_data_pub,"
    };
    static const char *const cmd_chunks[1] = {
        ",/fourier_aurora_client/AuroraClient/get_base_data,/fourier_aurora_client/AuroraClient/get_cartesian_state,/fourier_aurora_client/AuroraClient/get_contact_data,/fourier_aurora_client/AuroraClient/get_fsm_state,/fourier_aurora_client/AuroraClient/get_group_state,/fourier_aurora_client/AuroraClient/close,/fourier_aurora_client/AuroraClient/set_fsm_state,/fourier_aurora_client/AuroraClient/set_joint_positions,/fourier_aurora_client/AuroraClient/set_motor_cfg,/fourier_aurora_client/AuroraClient/set_stand_pose,"
    };
    if (uwrosv2_fourier_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_fourier_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_fourier_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_fourier_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_fourier_agp_page_t;

static inline size_t uwrosv2_fourier_agp_encode_page(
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

static inline int uwrosv2_fourier_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_fourier_agp_page_t *out) {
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

/* Vendor Domain SDK: Fourier Intelligence Aurora GR-1 / GR-2 SDK (32 DOF @ 500 Hz) */
#define UWROSV2_FOURIER_DOMAIN_DOF 32u
#define UWROSV2_FOURIER_DOMAIN_CONTROL_HZ 500u
#define UWROSV2_FOURIER_FOURIER_FSM_PASSIVE INT32_C(0)
#define UWROSV2_FOURIER_FOURIER_FSM_STAND_UP INT32_C(1)
#define UWROSV2_FOURIER_FOURIER_FSM_WALK INT32_C(2)
#define UWROSV2_FOURIER_FOURIER_FSM_RL_CONTROL INT32_C(10)
#define UWROSV2_FOURIER_FOURIER_PD_LOW_LEVEL INT32_C(1)
#define UWROSV2_FOURIER_FOURIER_HAND_LEFT INT32_C(0)
#define UWROSV2_FOURIER_FOURIER_HAND_RIGHT INT32_C(1)
#define UWROSV2_FOURIER_FOURIER_UPPER_ACTIVE INT32_C(1)

static inline void uwrosv2_fourier_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_fourier_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* FourierFsmStateCmd: Fourier Aurora FSM transition and upper-body enable command */
typedef struct {
    int32_t fsm_state_code; /* enum [0..12] */
    int32_t upper_mode_code; /* enum [0..4] */
    int32_t vx_cmd_mm_s; /* mm/s [-1500..2000] */
    int32_t vyaw_mrad_s; /* mrad/s [-1500..1500] */
    int32_t safety_stand_bit; /* bool [0..1] */
} uwrosv2_fourier_fourier_fsm_state_cmd_t;
static inline uwrosv2_fourier_fourier_fsm_state_cmd_t uwrosv2_fourier_fourier_fsm_state_cmd_sample(void) {
    uwrosv2_fourier_fourier_fsm_state_cmd_t r = { INT32_C(2), INT32_C(1), INT32_C(500), INT32_C(0), INT32_C(1) };
    return r;
}
static inline int uwrosv2_fourier_fourier_fsm_state_cmd_validate(const uwrosv2_fourier_fourier_fsm_state_cmd_t *r) {
    if (!r) return 0;
    if (r->fsm_state_code < INT32_C(0) || r->fsm_state_code > INT32_C(12)) return 0;
    if (r->upper_mode_code < INT32_C(0) || r->upper_mode_code > INT32_C(4)) return 0;
    if (r->vx_cmd_mm_s < INT32_C(-1500) || r->vx_cmd_mm_s > INT32_C(2000)) return 0;
    if (r->vyaw_mrad_s < INT32_C(-1500) || r->vyaw_mrad_s > INT32_C(1500)) return 0;
    if (r->safety_stand_bit < INT32_C(0) || r->safety_stand_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_fourier_fourier_fsm_state_cmd_encode(const uwrosv2_fourier_fourier_fsm_state_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_fourier_fourier_fsm_state_cmd_validate(r)) return 0u;
    uwrosv2_fourier_put_i32_le(out, INT32_C(1464995073));
    uwrosv2_fourier_put_i32_le(out + 4u, r->fsm_state_code);
    uwrosv2_fourier_put_i32_le(out + 8u, r->upper_mode_code);
    uwrosv2_fourier_put_i32_le(out + 12u, r->vx_cmd_mm_s);
    uwrosv2_fourier_put_i32_le(out + 16u, r->vyaw_mrad_s);
    uwrosv2_fourier_put_i32_le(out + 20u, r->safety_stand_bit);
    return 24u;
}
static inline int uwrosv2_fourier_fourier_fsm_state_cmd_decode(const uint8_t *data, size_t len, uwrosv2_fourier_fourier_fsm_state_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_fourier_get_i32_le(data) != INT32_C(1464995073)) return 0;
    out->fsm_state_code = uwrosv2_fourier_get_i32_le(data + 4u);
    out->upper_mode_code = uwrosv2_fourier_get_i32_le(data + 8u);
    out->vx_cmd_mm_s = uwrosv2_fourier_get_i32_le(data + 12u);
    out->vyaw_mrad_s = uwrosv2_fourier_get_i32_le(data + 16u);
    out->safety_stand_bit = uwrosv2_fourier_get_i32_le(data + 20u);
    return uwrosv2_fourier_fourier_fsm_state_cmd_validate(out);
}

/* FourierWholeBodyPdCmd: 500Hz Fourier whole-body joint PD target command */
typedef struct {
    int32_t body_segment_code; /* enum [0..4] */
    int32_t joint_index; /* joint [0..31] */
    int32_t q_des_mrad; /* mrad [-3142..3142] */
    int32_t dq_des_mrad_s; /* mrad/s [-8000..8000] */
    int32_t kp_gain_milli; /* mNm/rad [0..600000] */
} uwrosv2_fourier_fourier_whole_body_pd_cmd_t;
static inline uwrosv2_fourier_fourier_whole_body_pd_cmd_t uwrosv2_fourier_fourier_whole_body_pd_cmd_sample(void) {
    uwrosv2_fourier_fourier_whole_body_pd_cmd_t r = { INT32_C(0), INT32_C(5), INT32_C(250), INT32_C(400), INT32_C(120000) };
    return r;
}
static inline int uwrosv2_fourier_fourier_whole_body_pd_cmd_validate(const uwrosv2_fourier_fourier_whole_body_pd_cmd_t *r) {
    if (!r) return 0;
    if (r->body_segment_code < INT32_C(0) || r->body_segment_code > INT32_C(4)) return 0;
    if (r->joint_index < INT32_C(0) || r->joint_index > INT32_C(31)) return 0;
    if (r->q_des_mrad < INT32_C(-3142) || r->q_des_mrad > INT32_C(3142)) return 0;
    if (r->dq_des_mrad_s < INT32_C(-8000) || r->dq_des_mrad_s > INT32_C(8000)) return 0;
    if (r->kp_gain_milli < INT32_C(0) || r->kp_gain_milli > INT32_C(600000)) return 0;
    return 1;
}
static inline size_t uwrosv2_fourier_fourier_whole_body_pd_cmd_encode(const uwrosv2_fourier_fourier_whole_body_pd_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_fourier_fourier_whole_body_pd_cmd_validate(r)) return 0u;
    uwrosv2_fourier_put_i32_le(out, INT32_C(1464995074));
    uwrosv2_fourier_put_i32_le(out + 4u, r->body_segment_code);
    uwrosv2_fourier_put_i32_le(out + 8u, r->joint_index);
    uwrosv2_fourier_put_i32_le(out + 12u, r->q_des_mrad);
    uwrosv2_fourier_put_i32_le(out + 16u, r->dq_des_mrad_s);
    uwrosv2_fourier_put_i32_le(out + 20u, r->kp_gain_milli);
    return 24u;
}
static inline int uwrosv2_fourier_fourier_whole_body_pd_cmd_decode(const uint8_t *data, size_t len, uwrosv2_fourier_fourier_whole_body_pd_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_fourier_get_i32_le(data) != INT32_C(1464995074)) return 0;
    out->body_segment_code = uwrosv2_fourier_get_i32_le(data + 4u);
    out->joint_index = uwrosv2_fourier_get_i32_le(data + 8u);
    out->q_des_mrad = uwrosv2_fourier_get_i32_le(data + 12u);
    out->dq_des_mrad_s = uwrosv2_fourier_get_i32_le(data + 16u);
    out->kp_gain_milli = uwrosv2_fourier_get_i32_le(data + 20u);
    return uwrosv2_fourier_fourier_whole_body_pd_cmd_validate(out);
}

/* FourierDexHandCmd: Fourier dexterous 6-DOF hand finger target command */
typedef struct {
    int32_t hand_side_code; /* side [0..1] */
    int32_t finger_idx; /* joint [0..5] */
    int32_t angle_permille; /* 0.1% [0..1000] */
    int32_t force_cap_mn; /* mN [200..20000] */
    int32_t speed_permille; /* 0.1% [10..1000] */
} uwrosv2_fourier_fourier_dex_hand_cmd_t;
static inline uwrosv2_fourier_fourier_dex_hand_cmd_t uwrosv2_fourier_fourier_dex_hand_cmd_sample(void) {
    uwrosv2_fourier_fourier_dex_hand_cmd_t r = { INT32_C(1), INT32_C(0), INT32_C(650), INT32_C(6000), INT32_C(500) };
    return r;
}
static inline int uwrosv2_fourier_fourier_dex_hand_cmd_validate(const uwrosv2_fourier_fourier_dex_hand_cmd_t *r) {
    if (!r) return 0;
    if (r->hand_side_code < INT32_C(0) || r->hand_side_code > INT32_C(1)) return 0;
    if (r->finger_idx < INT32_C(0) || r->finger_idx > INT32_C(5)) return 0;
    if (r->angle_permille < INT32_C(0) || r->angle_permille > INT32_C(1000)) return 0;
    if (r->force_cap_mn < INT32_C(200) || r->force_cap_mn > INT32_C(20000)) return 0;
    if (r->speed_permille < INT32_C(10) || r->speed_permille > INT32_C(1000)) return 0;
    return 1;
}
static inline size_t uwrosv2_fourier_fourier_dex_hand_cmd_encode(const uwrosv2_fourier_fourier_dex_hand_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_fourier_fourier_dex_hand_cmd_validate(r)) return 0u;
    uwrosv2_fourier_put_i32_le(out, INT32_C(1464995075));
    uwrosv2_fourier_put_i32_le(out + 4u, r->hand_side_code);
    uwrosv2_fourier_put_i32_le(out + 8u, r->finger_idx);
    uwrosv2_fourier_put_i32_le(out + 12u, r->angle_permille);
    uwrosv2_fourier_put_i32_le(out + 16u, r->force_cap_mn);
    uwrosv2_fourier_put_i32_le(out + 20u, r->speed_permille);
    return 24u;
}
static inline int uwrosv2_fourier_fourier_dex_hand_cmd_decode(const uint8_t *data, size_t len, uwrosv2_fourier_fourier_dex_hand_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_fourier_get_i32_le(data) != INT32_C(1464995075)) return 0;
    out->hand_side_code = uwrosv2_fourier_get_i32_le(data + 4u);
    out->finger_idx = uwrosv2_fourier_get_i32_le(data + 8u);
    out->angle_permille = uwrosv2_fourier_get_i32_le(data + 12u);
    out->force_cap_mn = uwrosv2_fourier_get_i32_le(data + 16u);
    out->speed_permille = uwrosv2_fourier_get_i32_le(data + 20u);
    return uwrosv2_fourier_fourier_dex_hand_cmd_validate(out);
}

/* FourierAuroraTelemetry: Fourier Aurora LCM simulator/hardware state telemetry */
typedef struct {
    int32_t fsm_state_code; /* enum [0..12] */
    int32_t base_vx_mm_s; /* mm/s [-2000..2500] */
    int32_t joint_q_mrad; /* mrad [-3142..3142] */
    int32_t imu_pitch_mrad; /* mrad [-1570..1570] */
    int32_t batt_soc_pct; /* pct [0..100] */
} uwrosv2_fourier_fourier_aurora_telemetry_t;
static inline uwrosv2_fourier_fourier_aurora_telemetry_t uwrosv2_fourier_fourier_aurora_telemetry_sample(void) {
    uwrosv2_fourier_fourier_aurora_telemetry_t r = { INT32_C(2), INT32_C(495), INT32_C(248), INT32_C(15), INT32_C(91) };
    return r;
}
static inline int uwrosv2_fourier_fourier_aurora_telemetry_validate(const uwrosv2_fourier_fourier_aurora_telemetry_t *r) {
    if (!r) return 0;
    if (r->fsm_state_code < INT32_C(0) || r->fsm_state_code > INT32_C(12)) return 0;
    if (r->base_vx_mm_s < INT32_C(-2000) || r->base_vx_mm_s > INT32_C(2500)) return 0;
    if (r->joint_q_mrad < INT32_C(-3142) || r->joint_q_mrad > INT32_C(3142)) return 0;
    if (r->imu_pitch_mrad < INT32_C(-1570) || r->imu_pitch_mrad > INT32_C(1570)) return 0;
    if (r->batt_soc_pct < INT32_C(0) || r->batt_soc_pct > INT32_C(100)) return 0;
    return 1;
}
static inline size_t uwrosv2_fourier_fourier_aurora_telemetry_encode(const uwrosv2_fourier_fourier_aurora_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_fourier_fourier_aurora_telemetry_validate(r)) return 0u;
    uwrosv2_fourier_put_i32_le(out, INT32_C(1464995076));
    uwrosv2_fourier_put_i32_le(out + 4u, r->fsm_state_code);
    uwrosv2_fourier_put_i32_le(out + 8u, r->base_vx_mm_s);
    uwrosv2_fourier_put_i32_le(out + 12u, r->joint_q_mrad);
    uwrosv2_fourier_put_i32_le(out + 16u, r->imu_pitch_mrad);
    uwrosv2_fourier_put_i32_le(out + 20u, r->batt_soc_pct);
    return 24u;
}
static inline int uwrosv2_fourier_fourier_aurora_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_fourier_fourier_aurora_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_fourier_get_i32_le(data) != INT32_C(1464995076)) return 0;
    out->fsm_state_code = uwrosv2_fourier_get_i32_le(data + 4u);
    out->base_vx_mm_s = uwrosv2_fourier_get_i32_le(data + 8u);
    out->joint_q_mrad = uwrosv2_fourier_get_i32_le(data + 12u);
    out->imu_pitch_mrad = uwrosv2_fourier_get_i32_le(data + 16u);
    out->batt_soc_pct = uwrosv2_fourier_get_i32_le(data + 20u);
    return uwrosv2_fourier_fourier_aurora_telemetry_validate(out);
}

/* FourierFsmLifecycleClient: Command Aurora FSM transitions (Passive/Stand/Walk/RL) (fourier_aurora::AuroraClient::SetFsmState) */
typedef struct {
    uwrosv2_fourier_client_t *client;
    uint64_t next_seq;
} uwrosv2_fourier_fourier_fsm_lifecycle_client_t;
static inline uwrosv2_fourier_fourier_fsm_lifecycle_client_t uwrosv2_fourier_fourier_fsm_lifecycle_client_init(uwrosv2_fourier_client_t *client) {
    uwrosv2_fourier_fourier_fsm_lifecycle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_fourier_fourier_fsm_lifecycle_client_set_aurora_fsm_state(uwrosv2_fourier_fourier_fsm_lifecycle_client_t *s, const uwrosv2_fourier_fourier_fsm_state_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_fourier_fourier_fsm_state_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_fourier_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FourierWholeBodyPdClient: Stream 500Hz whole-body PD joint targets over LCM/DDS (fourier_aurora::AuroraClient::SetJointCmd) */
typedef struct {
    uwrosv2_fourier_client_t *client;
    uint64_t next_seq;
} uwrosv2_fourier_fourier_whole_body_pd_client_t;
static inline uwrosv2_fourier_fourier_whole_body_pd_client_t uwrosv2_fourier_fourier_whole_body_pd_client_init(uwrosv2_fourier_client_t *client) {
    uwrosv2_fourier_fourier_whole_body_pd_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_fourier_fourier_whole_body_pd_client_set_joint_pd_command(uwrosv2_fourier_fourier_whole_body_pd_client_t *s, const uwrosv2_fourier_fourier_whole_body_pd_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_fourier_fourier_whole_body_pd_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_fourier_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FourierDexHandClient: Drive Fourier GR dexterous hand fingers with force caps (fourier_aurora::AuroraClient::SetDexHand) */
typedef struct {
    uwrosv2_fourier_client_t *client;
    uint64_t next_seq;
} uwrosv2_fourier_fourier_dex_hand_client_t;
static inline uwrosv2_fourier_fourier_dex_hand_client_t uwrosv2_fourier_fourier_dex_hand_client_init(uwrosv2_fourier_client_t *client) {
    uwrosv2_fourier_fourier_dex_hand_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_fourier_fourier_dex_hand_client_set_dex_hand_fingers(uwrosv2_fourier_fourier_dex_hand_client_t *s, const uwrosv2_fourier_fourier_dex_hand_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_fourier_fourier_dex_hand_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_fourier_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FourierAuroraTelemetryClient: Decode LCM simulator/robot telemetry frames and health bits (fourier::simulator_pub_msg) */
typedef struct {
    uwrosv2_fourier_client_t *client;
    uint64_t next_seq;
} uwrosv2_fourier_fourier_aurora_telemetry_client_t;
static inline uwrosv2_fourier_fourier_aurora_telemetry_client_t uwrosv2_fourier_fourier_aurora_telemetry_client_init(uwrosv2_fourier_client_t *client) {
    uwrosv2_fourier_fourier_aurora_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_fourier_fourier_aurora_telemetry_client_decode_aurora_state(uwrosv2_fourier_fourier_aurora_telemetry_client_t *s, const uwrosv2_fourier_fourier_aurora_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_fourier_fourier_aurora_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_fourier_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_FOURIER_NATIVE_GROUP_COUNT 2u
#define UWROSV2_FOURIER_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_FOURIER_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_FOURIER_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_FOURIER_MUJOCO_MODEL "scene.xml"
#define UWROSV2_FOURIER_MUJOCO_JOINT "left_hip_pitch_joint"
#define UWROSV2_FOURIER_MUJOCO_ACTUATOR "left_hip_pitch_link"
#define UWROSV2_FOURIER_MUJOCO_ACTUATION "actuator"
#define UWROSV2_FOURIER_MUJOCO_NQ 30u
#define UWROSV2_FOURIER_MUJOCO_NV 29u
#define UWROSV2_FOURIER_MUJOCO_NU 23u
#define UWROSV2_FOURIER_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_FOURIER_MUJOCO_DIRECT_POS_URAD INT64_C(-82745)

static inline int uwrosv2_fourier_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 32u) return 0;
    static const uint16_t slots[] = {
        0, 0, 4, 0, 1, 10, 6, 0, 0, 0, 13, 14, 15, 3, 5, 12,
        0, 2, 8, 0, 16, 7, 9, 0, 0, 0, 0, 0, 11, 0, 0, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "AuroraClient::Init", 18u },
        { "AuroraClient::SetFsmState", 25u },
        { "AuroraClient::GetFsmState", 25u },
        { "AuroraClient::SetVelocityCommand", 32u },
        { "AuroraClient::SetJointPosition", 30u },
        { "AuroraClient::SetJointPd", 24u },
        { "AuroraClient::SetUpperBodyMode", 30u },
        { "AuroraClient::GetJointPosition", 30u },
        { "AuroraClient::GetJointVelocity", 30u },
        { "AuroraClient::GetJointEffort", 28u },
        { "AuroraClient::GetBaseRpy", 24u },
        { "AuroraClient::GetBaseOmega", 26u },
        { "AuroraClient::SetDexHand", 24u },
        { "AuroraClient::GetDexHandState", 29u },
        { "AuroraClient::Close", 19u },
        { "AuroraClient::GetBatteryState", 29u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 3u; ++i) {
        const uint16_t slot = slots[(h + i) & 31u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_fourier_has_native_method(const char *name) {
    return name && uwrosv2_fourier_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_fourier_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",fourier_aurora,lcm_wire,"
    };
    return uwrosv2_fourier_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_fourier_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_fourier_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_fourier_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_fourier_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_fourier_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_fourier_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_fourier_put_u64_le(out, seq);
    uwrosv2_fourier_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_fourier_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_fourier_put_u64_le(out + 256u, abits);
    uwrosv2_fourier_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_fourier_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_fourier_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_fourier_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_fourier_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
