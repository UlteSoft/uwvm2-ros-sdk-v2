/** Public kinova Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_KINOVA_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.kinova.v1"
#define UWROSV2_KINOVA_DEFAULT_VERSION UINT32_C(518)
#define UWROSV2_KINOVA_DEFAULT_PROFILE_ID UINT32_C(1530776326)
#define UWROSV2_KINOVA_HAS_PROFILE 1
#define UWROSV2_KINOVA_HAS_RT 0
#define UWROSV2_KINOVA_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_KINOVA_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_KINOVA_WIRE_TYPE_COUNT 55u
#define UWROSV2_KINOVA_PROFILE_COUNT 55u
#define UWROSV2_KINOVA_OFFICIAL_RECORD_COUNT 55u
#define UWROSV2_KINOVA_OFFICIAL_CONSTANT_COUNT 22u
#define UWROSV2_KINOVA_ROUTE_COUNT 11489u
#define UWROSV2_KINOVA_ROUTE_SAMPLE_COUNT 16u
#define UWROSV2_KINOVA_FEEDBACK_ROUTE_COUNT 1921u
#define UWROSV2_KINOVA_COMMAND_ROUTE_COUNT 9568u
#define UWROSV2_KINOVA_RT_OP_COUNT 0u
#define UWROSV2_KINOVA_NATIVE_METHOD_COUNT 601u
#define UWROSV2_KINOVA_AGP_HEADER_LEN 24u
#define UWROSV2_KINOVA_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_KINOVA_PROFILE_JACO_1_0_0_1_0_0 UINT32_C(996754363)
#define UWROSV2_KINOVA_PROFILE_JACO_1_0_1_1_0_1 UINT32_C(4252020531)
#define UWROSV2_KINOVA_PROFILE_JACO_INDIGO_0_0_1 UINT32_C(2517841796)
#define UWROSV2_KINOVA_PROFILE_JACO_JACO_0_0_1_0_0_1 UINT32_C(1537690239)
#define UWROSV2_KINOVA_PROFILE_JACO_KINETIC_0_0_1 UINT32_C(1110659435)
#define UWROSV2_KINOVA_PROFILE_JACO_MELODIC_0_0_1 UINT32_C(2070572997)
#define UWROSV2_KINOVA_PROFILE_JACO_NOETIC_0_0_1 UINT32_C(1004187800)
#define UWROSV2_KINOVA_PROFILE_JACO_V1_1_0_1_1_0 UINT32_C(2626538407)
#define UWROSV2_KINOVA_PROFILE_JACO_V1_1_1_1_1_1 UINT32_C(3778592903)
#define UWROSV2_KINOVA_PROFILE_JACO_V1_2_1_1_2_1 UINT32_C(237490063)
#define UWROSV2_KINOVA_PROFILE_KORTEX_2_0_0 UINT32_C(1316056010)
#define UWROSV2_KINOVA_PROFILE_KORTEX_2_1_0 UINT32_C(894343729)
#define UWROSV2_KINOVA_PROFILE_KORTEX_2_2_0 UINT32_C(2764038676)
#define UWROSV2_KINOVA_PROFILE_KORTEX_2_3_0 UINT32_C(2342326395)
#define UWROSV2_KINOVA_PROFILE_KORTEX_2_5_0 UINT32_C(161479101)
#define UWROSV2_KINOVA_PROFILE_KORTEX_2_6_0 UINT32_C(3631379712)
#define UWROSV2_KINOVA_PROFILE_KORTEX_2_7_0 UINT32_C(3762116711)
#define UWROSV2_KINOVA_PROFILE_KORTEX_2_8_0 UINT32_C(3618856002)
#define UWROSV2_KINOVA_PROFILE_KORTEX_3_2_0 UINT32_C(654712647)
#define UWROSV2_KINOVA_PROFILE_KORTEX_3_3_0 UINT32_C(544764000)
#define UWROSV2_KINOVA_PROFILE_KORTEX_3_4_0 UINT32_C(4250127377)
#define UWROSV2_KINOVA_PROFILE_LINK6_HUMBLE_1_0_0 UINT32_C(1324670092)
#define UWROSV2_KINOVA_PROFILE_LINK6_JAZZY_1_0_0 UINT32_C(1330559455)
#define UWROSV2_KINOVA_PROFILE_MOVO_KINETIC_1_0_0 UINT32_C(1002977135)
#define UWROSV2_KINOVA_PROFILE_MOVO_MASTER_1_0_0 UINT32_C(551253184)
#define UWROSV2_KINOVA_PROFILE_MOVO_V1_0_0_1_0_0 UINT32_C(395688067)
#define UWROSV2_KINOVA_PROFILE_MOVO_V1_1_0_1_1_0 UINT32_C(1701847651)
#define UWROSV2_KINOVA_PROFILE_ROS1_1_1_4_1_1_4 UINT32_C(2728073951)
#define UWROSV2_KINOVA_PROFILE_ROS1_KINETIC_2_2_2 UINT32_C(233354514)
#define UWROSV2_KINOVA_PROFILE_ROS1_MELODIC_2_2_2 UINT32_C(3908212288)
#define UWROSV2_KINOVA_PROFILE_ROS1_NOETIC_2_2_2 UINT32_C(1737363909)
#define UWROSV2_KINOVA_PROFILE_ROS1_V1_1_6_1_1_6 UINT32_C(1224086875)
#define UWROSV2_KINOVA_PROFILE_ROS1_V2_0_0_2_0_0 UINT32_C(2412909835)
#define UWROSV2_KINOVA_PROFILE_ROS1_V2_1_0_2_1_0 UINT32_C(3121615379)
#define UWROSV2_KINOVA_PROFILE_ROS1_V2_1_1_2_1_1 UINT32_C(1120935907)
#define UWROSV2_KINOVA_PROFILE_ROS1_V2_2_0_2_2_0 UINT32_C(523281883)
#define UWROSV2_KINOVA_PROFILE_ROS1_V2_2_1_2_2_1 UINT32_C(1445346019)
#define UWROSV2_KINOVA_PROFILE_ROS1_V2_2_2_2_2_2 UINT32_C(3150080011)
#define UWROSV2_KINOVA_PROFILE_ROS1_V2_3_0_2_3_0 UINT32_C(3458421539)
#define UWROSV2_KINOVA_PROFILE_ROS1_V2_5_2_2_5_2 UINT32_C(3913900867)
#define UWROSV2_KINOVA_PROFILE_ROS2_0_1_0_0_1_0 UINT32_C(1953192282)
#define UWROSV2_KINOVA_PROFILE_ROS2_0_2_0_0_2_0 UINT32_C(2493831218)
#define UWROSV2_KINOVA_PROFILE_ROS2_0_2_1_0_2_1 UINT32_C(532909482)
#define UWROSV2_KINOVA_PROFILE_ROS2_0_2_2_0_2_2 UINT32_C(1078484162)
#define UWROSV2_KINOVA_PROFILE_ROS2_0_2_3_0_2_3 UINT32_C(3236675610)
#define UWROSV2_KINOVA_PROFILE_ROS2_0_2_4_0_2_4 UINT32_C(3299391026)
#define UWROSV2_KINOVA_PROFILE_ROS2_0_2_5_0_2_5 UINT32_C(462246282)
#define UWROSV2_KINOVA_PROFILE_ROS2_0_2_6_0_2_6 UINT32_C(1379672706)
#define UWROSV2_KINOVA_PROFILE_ROS2_04_24_2023_FREEZE_0_1_0 UINT32_C(957899054)
#define UWROSV2_KINOVA_PROFILE_ROS2_HUMBLE_0_2_3 UINT32_C(3128152166)
#define UWROSV2_KINOVA_PROFILE_ROS2_JAZZY_0_2_6 UINT32_C(1530776326)
#define UWROSV2_KINOVA_PROFILE_ROS2_MAIN_0_2_5 UINT32_C(826630046)
#define UWROSV2_KINOVA_PROFILE_VISION1_1_1_4_1_1_4 UINT32_C(3432281237)
#define UWROSV2_KINOVA_PROFILE_VISION1_MASTER_1_0_0 UINT32_C(2160365658)
#define UWROSV2_KINOVA_PROFILE_VISION2_ROS2_1_0_0 UINT32_C(1004327165)
#define UWROSV2_KINOVA_WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL UINT32_C(73513993)
#define UWROSV2_KINOVA_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS UINT32_C(120001644)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT UINT32_C(190631043)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE UINT32_C(233314272)
#define UWROSV2_KINOVA_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 UINT32_C(330273489)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST UINT32_C(384301588)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND UINT32_C(386927652)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL UINT32_C(406361709)
#define UWROSV2_KINOVA_WIRE_TYPE_STD_MSGS_MSG_FLOAT64 UINT32_C(429464344)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE UINT32_C(444847766)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE UINT32_C(504552599)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE UINT32_C(674125851)
#define UWROSV2_KINOVA_WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE UINT32_C(676667939)
#define UWROSV2_KINOVA_WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST UINT32_C(828386813)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE UINT32_C(856739846)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE UINT32_C(966192562)
#define UWROSV2_KINOVA_WIRE_TYPE_STD_MSGS_MSG_HEADER UINT32_C(1051438685)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST UINT32_C(1082430533)
#define UWROSV2_KINOVA_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE UINT32_C(1127843338)
#define UWROSV2_KINOVA_WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY UINT32_C(1303890382)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE UINT32_C(1385888647)
#define UWROSV2_KINOVA_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY UINT32_C(1468727807)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT UINT32_C(1954551322)
#define UWROSV2_KINOVA_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION UINT32_C(2007778622)
#define UWROSV2_KINOVA_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT UINT32_C(2062206021)
#define UWROSV2_KINOVA_WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION UINT32_C(2076999440)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST UINT32_C(2078656193)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT UINT32_C(2159287147)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST UINT32_C(2164356777)
#define UWROSV2_KINOVA_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY UINT32_C(2170580265)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK UINT32_C(2443909577)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST UINT32_C(2478991880)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST UINT32_C(2481692989)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE UINT32_C(2612483939)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL UINT32_C(2709551861)
#define UWROSV2_KINOVA_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST UINT32_C(2728878210)
#define UWROSV2_KINOVA_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME UINT32_C(2749373673)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE UINT32_C(2793640100)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST UINT32_C(2795060334)
#define UWROSV2_KINOVA_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE UINT32_C(2818941008)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL UINT32_C(2875813468)
#define UWROSV2_KINOVA_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST UINT32_C(2975255862)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE UINT32_C(2989102479)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK UINT32_C(3026667480)
#define UWROSV2_KINOVA_WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT UINT32_C(3073711352)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE UINT32_C(3490289368)
#define UWROSV2_KINOVA_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION UINT32_C(3542516987)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE UINT32_C(3604609272)
#define UWROSV2_KINOVA_WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO UINT32_C(3610239674)
#define UWROSV2_KINOVA_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM UINT32_C(3634546013)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE UINT32_C(3637406015)
#define UWROSV2_KINOVA_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY UINT32_C(3690838273)
#define UWROSV2_KINOVA_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT UINT32_C(3732943991)
#define UWROSV2_KINOVA_WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID UINT32_C(4013926049)
#define UWROSV2_KINOVA_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK UINT32_C(4103457345)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED INT32_C(6)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED INT32_C(1)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED INT32_C(5)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING INT32_C(3)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING INT32_C(2)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED INT32_C(4)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN INT32_C(0)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED INT32_C(3)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE INT32_C(0)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED INT32_C(1)
#define UWROSV2_KINOVA_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID INT32_C(2)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED INT32_C(-5)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL INT32_C(-1)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS INT32_C(-2)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP INT32_C(-3)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED INT32_C(-4)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL INT32_C(0)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION INT32_C(5)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION INT32_C(4)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS INT32_C(1)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS INT32_C(2)
#define UWROSV2_KINOVA_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS INT32_C(3)

#if defined(__wasm__)
# define U2ROS_KINOVA_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.kinova.v1"), import_name(name)))
#else
# define U2ROS_KINOVA_IMPORT(name)
#endif
U2ROS_KINOVA_IMPORT("version") uint32_t u2ros_kinova_version(void);
U2ROS_KINOVA_IMPORT("profile") uint32_t u2ros_kinova_profile(void);
U2ROS_KINOVA_IMPORT("wire.decode") uint32_t u2ros_kinova_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_KINOVA_IMPORT("wire.encode") uint32_t u2ros_kinova_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_KINOVA_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_KINOVA_IO(name, symbol) U2ROS_KINOVA_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_KINOVA_IO("feedback.submit", u2ros_kinova_feedback_submit);
U2ROS_KINOVA_IO("feedback.take", u2ros_kinova_feedback_take);
U2ROS_KINOVA_IO("command.submit", u2ros_kinova_command_submit);
U2ROS_KINOVA_IO("command.result", u2ros_kinova_command_result);
#undef U2ROS_KINOVA_IO
#undef U2ROS_KINOVA_IMPORT

static const uint8_t uwrosv2_kinova_observation_template[56] = {
    0xd2, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x96, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x42, 0x00, 0x00, 0x29, 0x42,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

typedef struct {
    uint32_t feedback_id_identifier;
    uint32_t jitter_comm;
    float voltage;
    float temperature_motor;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[56];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_kinova_observation_t;

static inline void uwrosv2_kinova_observation_init(uwrosv2_kinova_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->feedback_id_identifier = 1234u;
    rec->jitter_comm = 150u;
    rec->voltage = 47.5f;
    rec->temperature_motor = 42.25f;
}
static inline uwrosv2_kinova_observation_t uwrosv2_kinova_observation_sample(void) {
    uwrosv2_kinova_observation_t rec;
    uwrosv2_kinova_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_kinova_observation_decode(const uint8_t *data, size_t size, uwrosv2_kinova_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)2u, (size_t)0u },
        { (size_t)7u, (size_t)0u },
        { (size_t)8u, (size_t)0u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 0u, uwrosv2_kinova_observation_layout, sizeof uwrosv2_kinova_observation_layout / sizeof uwrosv2_kinova_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->feedback_id_identifier = (uint32_t)bits[0];
    out->jitter_comm = (uint32_t)bits[1];
    { const uint32_t w_ = (uint32_t)bits[2]; memcpy(&out->voltage, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[3]; memcpy(&out->temperature_motor, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_kinova_observation_encode(const uwrosv2_kinova_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_kinova_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 0u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 8u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 28u;
    if (at2 > n || 4u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 32u;
    if (at3 > n || 4u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_kinova_observation_template, n);
    {
        uint32_t _bits = (uint32_t)(rec->feedback_id_identifier);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at0]), &_bits, 4u);
        #else
        (&(out[at0]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at0]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at0]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at0]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    {
        uint32_t _bits = (uint32_t)(rec->jitter_comm);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at1]), &_bits, 4u);
        #else
        (&(out[at1]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at1]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at1]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at1]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->voltage), 4);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at2]), &_bits, 4u);
        #else
        (&(out[at2]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at2]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at2]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at2]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->temperature_motor), 4);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at3]), &_bits, 4u);
        #else
        (&(out[at3]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at3]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at3]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at3]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_kinova_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_kinova_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_kinova_client_t;

static inline uwrosv2_kinova_client_t uwrosv2_kinova_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_kinova_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_kinova_client_version(void) { return u2ros_kinova_version(); }
static inline uint32_t uwrosv2_kinova_client_profile(void) { return u2ros_kinova_profile(); }

static inline uint32_t uwrosv2_kinova_client_encode_wire_at(const uwrosv2_kinova_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kinova_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kinova_client_decode_wire_at(const uwrosv2_kinova_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kinova_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kinova_client_feedback_submit_at(const uwrosv2_kinova_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kinova_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kinova_client_feedback_take_at(const uwrosv2_kinova_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kinova_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kinova_client_command_submit_at(const uwrosv2_kinova_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kinova_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kinova_client_command_result_at(const uwrosv2_kinova_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_kinova_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_kinova_client_encode_wire(const uwrosv2_kinova_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_KINOVA_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kinova_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kinova_client_decode_wire(const uwrosv2_kinova_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_KINOVA_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kinova_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kinova_client_feedback_submit(const uwrosv2_kinova_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kinova_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kinova_client_feedback_take(const uwrosv2_kinova_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kinova_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kinova_client_command_submit(const uwrosv2_kinova_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kinova_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kinova_client_command_result(const uwrosv2_kinova_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_kinova_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_kinova_client_submit_command_seq(const uwrosv2_kinova_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_kinova_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_kinova_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_kinova_client_submit_feedback_seq(const uwrosv2_kinova_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_kinova_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_kinova_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_kinova_client_encode_observation_wire(const uwrosv2_kinova_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_kinova_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[56];
    size_t rlen = uwrosv2_kinova_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_kinova_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_kinova_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_kinova_has_official_record(const char *name) {
    static const char *const chunks[2] = {
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/action/ParallelGripperCommand_Feedback,control_msgs/action/ParallelGripperCommand_FeedbackMessage,control_msgs/action/ParallelGripperCommand_GetResult_Request,control_msgs/action/ParallelGripperCommand_GetResult_Response,control_msgs/action/ParallelGripperCommand_Goal,control_msgs/action/ParallelGripperCommand_Result,control_msgs/action/ParallelGripperCommand_SendGoal_Request,control_msgs/action/ParallelGripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,example_interfaces/msg/Bool,",
        ",example_interfaces/srv/Trigger_Request,example_interfaces/srv/Trigger_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/Vector3,sensor_msgs/msg/JointState,std_msgs/msg/Float64,std_msgs/msg/Float64MultiArray,std_msgs/msg/Header,std_msgs/msg/MultiArrayDimension,std_msgs/msg/MultiArrayLayout,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    };
    return uwrosv2_kinova_chunk_contains(chunks, 2u, name);
}

static inline int uwrosv2_kinova_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/arm_joint_angles/feedback,/arm_joint_angles/result,/arm_joint_angles/status,/arm_pose/feedback,/arm_pose/result,/arm_pose/status,/classic/comm/GetDeviceCount,/classic/comm/GetDevices,/classic/usbcommand/GetAPIVersion,/classic/usbcommand/GetActualTrajectoryInfo,/classic/usbcommand/GetActuatorAcceleration,/classic/comm/CloseCommunication,/classic/comm/InitCommunication,/classic/comm/ScanForNewDevice,/classic/comm/SendPacket,/classic/comm/SetActiveDevice,"
    };
    return uwrosv2_kinova_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_kinova_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/arm_joint_angles/feedback,/arm_joint_angles/result,/arm_joint_angles/status,/arm_pose/feedback,/arm_pose/result,/arm_pose/status,"
    };
    static const char *const cmd_chunks[1] = {
        ",/classic/comm/GetDeviceCount,/classic/comm/GetDevices,/classic/usbcommand/GetAPIVersion,/classic/usbcommand/GetActualTrajectoryInfo,/classic/usbcommand/GetActuatorAcceleration,/classic/comm/CloseCommunication,/classic/comm/InitCommunication,/classic/comm/ScanForNewDevice,/classic/comm/SendPacket,/classic/comm/SetActiveDevice,"
    };
    if (uwrosv2_kinova_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_kinova_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_kinova_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_kinova_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_kinova_agp_page_t;

static inline size_t uwrosv2_kinova_agp_encode_page(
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

static inline int uwrosv2_kinova_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_kinova_agp_page_t *out) {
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

/* Vendor Domain SDK: Kinova Kortex Gen3 / Gen3 Lite API (7 DOF @ 1000 Hz) */
#define UWROSV2_KINOVA_DOMAIN_DOF 7u
#define UWROSV2_KINOVA_DOMAIN_CONTROL_HZ 1000u
#define UWROSV2_KINOVA_KORTEX_SERVO_SINGLE_LEVEL INT32_C(2)
#define UWROSV2_KINOVA_KORTEX_SERVO_LOW_LEVEL INT32_C(3)
#define UWROSV2_KINOVA_KORTEX_ARM_READY INT32_C(3)
#define UWROSV2_KINOVA_KORTEX_FAULT_CLEAR INT32_C(1)
#define UWROSV2_KINOVA_KORTEX_CTRL_POSITION INT32_C(1)
#define UWROSV2_KINOVA_KORTEX_CTRL_TORQUE INT32_C(3)
#define UWROSV2_KINOVA_KORTEX_GRIPPER_POSITION INT32_C(3)
#define UWROSV2_KINOVA_KORTEX_TOOL_TWIST INT32_C(2)

static inline void uwrosv2_kinova_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_kinova_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* KortexServoingModeCmd: Kortex SetServoingMode, ClearFaults, and ActuatorConfig mode */
typedef struct {
    int32_t servoing_mode_code; /* enum [0..4] */
    int32_t ctrl_mode_code; /* enum [0..4] */
    int32_t clear_faults_bit; /* bool [0..1] */
    int32_t brake_engage_bit; /* bool [0..1] */
    int32_t session_id; /* id [1..99999] */
} uwrosv2_kinova_kortex_servoing_mode_cmd_t;
static inline uwrosv2_kinova_kortex_servoing_mode_cmd_t uwrosv2_kinova_kortex_servoing_mode_cmd_sample(void) {
    uwrosv2_kinova_kortex_servoing_mode_cmd_t r = { INT32_C(3), INT32_C(1), INT32_C(1), INT32_C(0), INT32_C(100) };
    return r;
}
static inline int uwrosv2_kinova_kortex_servoing_mode_cmd_validate(const uwrosv2_kinova_kortex_servoing_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->servoing_mode_code < INT32_C(0) || r->servoing_mode_code > INT32_C(4)) return 0;
    if (r->ctrl_mode_code < INT32_C(0) || r->ctrl_mode_code > INT32_C(4)) return 0;
    if (r->clear_faults_bit < INT32_C(0) || r->clear_faults_bit > INT32_C(1)) return 0;
    if (r->brake_engage_bit < INT32_C(0) || r->brake_engage_bit > INT32_C(1)) return 0;
    if (r->session_id < INT32_C(1) || r->session_id > INT32_C(99999)) return 0;
    return 1;
}
static inline size_t uwrosv2_kinova_kortex_servoing_mode_cmd_encode(const uwrosv2_kinova_kortex_servoing_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_kinova_kortex_servoing_mode_cmd_validate(r)) return 0u;
    uwrosv2_kinova_put_i32_le(out, INT32_C(1464995841));
    uwrosv2_kinova_put_i32_le(out + 4u, r->servoing_mode_code);
    uwrosv2_kinova_put_i32_le(out + 8u, r->ctrl_mode_code);
    uwrosv2_kinova_put_i32_le(out + 12u, r->clear_faults_bit);
    uwrosv2_kinova_put_i32_le(out + 16u, r->brake_engage_bit);
    uwrosv2_kinova_put_i32_le(out + 20u, r->session_id);
    return 24u;
}
static inline int uwrosv2_kinova_kortex_servoing_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_kinova_kortex_servoing_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_kinova_get_i32_le(data) != INT32_C(1464995841)) return 0;
    out->servoing_mode_code = uwrosv2_kinova_get_i32_le(data + 4u);
    out->ctrl_mode_code = uwrosv2_kinova_get_i32_le(data + 8u);
    out->clear_faults_bit = uwrosv2_kinova_get_i32_le(data + 12u);
    out->brake_engage_bit = uwrosv2_kinova_get_i32_le(data + 16u);
    out->session_id = uwrosv2_kinova_get_i32_le(data + 20u);
    return uwrosv2_kinova_kortex_servoing_mode_cmd_validate(out);
}

/* KortexCyclicActuatorCmd: 1kHz Kinova BaseCyclic actuator position/velocity/torque command */
typedef struct {
    int32_t actuator_idx; /* joint [0..6] */
    int32_t cmd_flags; /* mask [0..15] */
    int32_t position_mdeg; /* mdeg [0..360000] */
    int32_t velocity_mdeg_s; /* mdeg/s [-80000..80000] */
    int32_t torque_mnm; /* mNm [-50000..50000] */
} uwrosv2_kinova_kortex_cyclic_actuator_cmd_t;
static inline uwrosv2_kinova_kortex_cyclic_actuator_cmd_t uwrosv2_kinova_kortex_cyclic_actuator_cmd_sample(void) {
    uwrosv2_kinova_kortex_cyclic_actuator_cmd_t r = { INT32_C(2), INT32_C(1), INT32_C(90000), INT32_C(12000), INT32_C(4200) };
    return r;
}
static inline int uwrosv2_kinova_kortex_cyclic_actuator_cmd_validate(const uwrosv2_kinova_kortex_cyclic_actuator_cmd_t *r) {
    if (!r) return 0;
    if (r->actuator_idx < INT32_C(0) || r->actuator_idx > INT32_C(6)) return 0;
    if (r->cmd_flags < INT32_C(0) || r->cmd_flags > INT32_C(15)) return 0;
    if (r->position_mdeg < INT32_C(0) || r->position_mdeg > INT32_C(360000)) return 0;
    if (r->velocity_mdeg_s < INT32_C(-80000) || r->velocity_mdeg_s > INT32_C(80000)) return 0;
    if (r->torque_mnm < INT32_C(-50000) || r->torque_mnm > INT32_C(50000)) return 0;
    return 1;
}
static inline size_t uwrosv2_kinova_kortex_cyclic_actuator_cmd_encode(const uwrosv2_kinova_kortex_cyclic_actuator_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_kinova_kortex_cyclic_actuator_cmd_validate(r)) return 0u;
    uwrosv2_kinova_put_i32_le(out, INT32_C(1464995842));
    uwrosv2_kinova_put_i32_le(out + 4u, r->actuator_idx);
    uwrosv2_kinova_put_i32_le(out + 8u, r->cmd_flags);
    uwrosv2_kinova_put_i32_le(out + 12u, r->position_mdeg);
    uwrosv2_kinova_put_i32_le(out + 16u, r->velocity_mdeg_s);
    uwrosv2_kinova_put_i32_le(out + 20u, r->torque_mnm);
    return 24u;
}
static inline int uwrosv2_kinova_kortex_cyclic_actuator_cmd_decode(const uint8_t *data, size_t len, uwrosv2_kinova_kortex_cyclic_actuator_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_kinova_get_i32_le(data) != INT32_C(1464995842)) return 0;
    out->actuator_idx = uwrosv2_kinova_get_i32_le(data + 4u);
    out->cmd_flags = uwrosv2_kinova_get_i32_le(data + 8u);
    out->position_mdeg = uwrosv2_kinova_get_i32_le(data + 12u);
    out->velocity_mdeg_s = uwrosv2_kinova_get_i32_le(data + 16u);
    out->torque_mnm = uwrosv2_kinova_get_i32_le(data + 20u);
    return uwrosv2_kinova_kortex_cyclic_actuator_cmd_validate(out);
}

/* KortexGripperFingerCmd: Kinova Robotiq 2F-85 gripper finger position/speed/force */
typedef struct {
    int32_t gripper_mode_code; /* enum [1..3] */
    int32_t finger_id; /* finger [0..1] */
    int32_t position_permille; /* 0.1% [0..1000] */
    int32_t speed_permille; /* 0.1% [0..1000] */
    int32_t force_permille; /* 0.1% [0..1000] */
} uwrosv2_kinova_kortex_gripper_finger_cmd_t;
static inline uwrosv2_kinova_kortex_gripper_finger_cmd_t uwrosv2_kinova_kortex_gripper_finger_cmd_sample(void) {
    uwrosv2_kinova_kortex_gripper_finger_cmd_t r = { INT32_C(3), INT32_C(0), INT32_C(480), INT32_C(500), INT32_C(350) };
    return r;
}
static inline int uwrosv2_kinova_kortex_gripper_finger_cmd_validate(const uwrosv2_kinova_kortex_gripper_finger_cmd_t *r) {
    if (!r) return 0;
    if (r->gripper_mode_code < INT32_C(1) || r->gripper_mode_code > INT32_C(3)) return 0;
    if (r->finger_id < INT32_C(0) || r->finger_id > INT32_C(1)) return 0;
    if (r->position_permille < INT32_C(0) || r->position_permille > INT32_C(1000)) return 0;
    if (r->speed_permille < INT32_C(0) || r->speed_permille > INT32_C(1000)) return 0;
    if (r->force_permille < INT32_C(0) || r->force_permille > INT32_C(1000)) return 0;
    return 1;
}
static inline size_t uwrosv2_kinova_kortex_gripper_finger_cmd_encode(const uwrosv2_kinova_kortex_gripper_finger_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_kinova_kortex_gripper_finger_cmd_validate(r)) return 0u;
    uwrosv2_kinova_put_i32_le(out, INT32_C(1464995843));
    uwrosv2_kinova_put_i32_le(out + 4u, r->gripper_mode_code);
    uwrosv2_kinova_put_i32_le(out + 8u, r->finger_id);
    uwrosv2_kinova_put_i32_le(out + 12u, r->position_permille);
    uwrosv2_kinova_put_i32_le(out + 16u, r->speed_permille);
    uwrosv2_kinova_put_i32_le(out + 20u, r->force_permille);
    return 24u;
}
static inline int uwrosv2_kinova_kortex_gripper_finger_cmd_decode(const uint8_t *data, size_t len, uwrosv2_kinova_kortex_gripper_finger_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_kinova_get_i32_le(data) != INT32_C(1464995843)) return 0;
    out->gripper_mode_code = uwrosv2_kinova_get_i32_le(data + 4u);
    out->finger_id = uwrosv2_kinova_get_i32_le(data + 8u);
    out->position_permille = uwrosv2_kinova_get_i32_le(data + 12u);
    out->speed_permille = uwrosv2_kinova_get_i32_le(data + 16u);
    out->force_permille = uwrosv2_kinova_get_i32_le(data + 20u);
    return uwrosv2_kinova_kortex_gripper_finger_cmd_validate(out);
}

/* KortexCyclicTelemetry: Kortex ActuatorCyclic_Feedback voltage, current, and torque */
typedef struct {
    int32_t arm_state_code; /* enum [0..8] */
    int32_t bus_voltage_mv; /* mV [18000..29000] */
    int32_t actuator_pos_mdeg; /* mdeg [0..360000] */
    int32_t motor_current_ma; /* mA [-10000..10000] */
    int32_t fault_bank_a; /* mask [0..65535] */
} uwrosv2_kinova_kortex_cyclic_telemetry_t;
static inline uwrosv2_kinova_kortex_cyclic_telemetry_t uwrosv2_kinova_kortex_cyclic_telemetry_sample(void) {
    uwrosv2_kinova_kortex_cyclic_telemetry_t r = { INT32_C(3), INT32_C(24100), INT32_C(89980), INT32_C(1450), INT32_C(0) };
    return r;
}
static inline int uwrosv2_kinova_kortex_cyclic_telemetry_validate(const uwrosv2_kinova_kortex_cyclic_telemetry_t *r) {
    if (!r) return 0;
    if (r->arm_state_code < INT32_C(0) || r->arm_state_code > INT32_C(8)) return 0;
    if (r->bus_voltage_mv < INT32_C(18000) || r->bus_voltage_mv > INT32_C(29000)) return 0;
    if (r->actuator_pos_mdeg < INT32_C(0) || r->actuator_pos_mdeg > INT32_C(360000)) return 0;
    if (r->motor_current_ma < INT32_C(-10000) || r->motor_current_ma > INT32_C(10000)) return 0;
    if (r->fault_bank_a < INT32_C(0) || r->fault_bank_a > INT32_C(65535)) return 0;
    return 1;
}
static inline size_t uwrosv2_kinova_kortex_cyclic_telemetry_encode(const uwrosv2_kinova_kortex_cyclic_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_kinova_kortex_cyclic_telemetry_validate(r)) return 0u;
    uwrosv2_kinova_put_i32_le(out, INT32_C(1464995844));
    uwrosv2_kinova_put_i32_le(out + 4u, r->arm_state_code);
    uwrosv2_kinova_put_i32_le(out + 8u, r->bus_voltage_mv);
    uwrosv2_kinova_put_i32_le(out + 12u, r->actuator_pos_mdeg);
    uwrosv2_kinova_put_i32_le(out + 16u, r->motor_current_ma);
    uwrosv2_kinova_put_i32_le(out + 20u, r->fault_bank_a);
    return 24u;
}
static inline int uwrosv2_kinova_kortex_cyclic_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_kinova_kortex_cyclic_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_kinova_get_i32_le(data) != INT32_C(1464995844)) return 0;
    out->arm_state_code = uwrosv2_kinova_get_i32_le(data + 4u);
    out->bus_voltage_mv = uwrosv2_kinova_get_i32_le(data + 8u);
    out->actuator_pos_mdeg = uwrosv2_kinova_get_i32_le(data + 12u);
    out->motor_current_ma = uwrosv2_kinova_get_i32_le(data + 16u);
    out->fault_bank_a = uwrosv2_kinova_get_i32_le(data + 20u);
    return uwrosv2_kinova_kortex_cyclic_telemetry_validate(out);
}

/* KortexBaseConfigClient: Switch between high-level and 1kHz low-level Kortex servoing (Kinova::Api::Base::BaseClient / ActuatorConfigClient) */
typedef struct {
    uwrosv2_kinova_client_t *client;
    uint64_t next_seq;
} uwrosv2_kinova_kortex_base_config_client_t;
static inline uwrosv2_kinova_kortex_base_config_client_t uwrosv2_kinova_kortex_base_config_client_init(uwrosv2_kinova_client_t *client) {
    uwrosv2_kinova_kortex_base_config_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_kinova_kortex_base_config_client_configure_servoing_and_faults(uwrosv2_kinova_kortex_base_config_client_t *s, const uwrosv2_kinova_kortex_servoing_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_kinova_kortex_servoing_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_kinova_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KortexBaseCyclicClient: Exchange 1kHz BaseCyclic actuator position/current/torque frames (Kinova::Api::BaseCyclic::BaseCyclicClient::Refresh) */
typedef struct {
    uwrosv2_kinova_client_t *client;
    uint64_t next_seq;
} uwrosv2_kinova_kortex_base_cyclic_client_t;
static inline uwrosv2_kinova_kortex_base_cyclic_client_t uwrosv2_kinova_kortex_base_cyclic_client_init(uwrosv2_kinova_client_t *client) {
    uwrosv2_kinova_kortex_base_cyclic_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_kinova_kortex_base_cyclic_client_refresh_cyclic_actuator_cmd(uwrosv2_kinova_kortex_base_cyclic_client_t *s, const uwrosv2_kinova_kortex_cyclic_actuator_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_kinova_kortex_cyclic_actuator_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_kinova_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KortexGripperClient: Control Robotiq 2F-85 finger stroke, speed, and force (Kinova::Api::Base::SendGripperCommand) */
typedef struct {
    uwrosv2_kinova_client_t *client;
    uint64_t next_seq;
} uwrosv2_kinova_kortex_gripper_client_t;
static inline uwrosv2_kinova_kortex_gripper_client_t uwrosv2_kinova_kortex_gripper_client_init(uwrosv2_kinova_client_t *client) {
    uwrosv2_kinova_kortex_gripper_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_kinova_kortex_gripper_client_send_gripper_command(uwrosv2_kinova_kortex_gripper_client_t *s, const uwrosv2_kinova_kortex_gripper_finger_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_kinova_kortex_gripper_finger_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_kinova_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KortexFeedbackTelemetryClient: Decode actuator voltage, current, position, and fault banks (kortex_driver::ActuatorCyclic_Feedback) */
typedef struct {
    uwrosv2_kinova_client_t *client;
    uint64_t next_seq;
} uwrosv2_kinova_kortex_feedback_telemetry_client_t;
static inline uwrosv2_kinova_kortex_feedback_telemetry_client_t uwrosv2_kinova_kortex_feedback_telemetry_client_init(uwrosv2_kinova_client_t *client) {
    uwrosv2_kinova_kortex_feedback_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_kinova_kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback(uwrosv2_kinova_kortex_feedback_telemetry_client_t *s, const uwrosv2_kinova_kortex_cyclic_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_kinova_kortex_cyclic_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_kinova_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (601) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_KINOVA_NATIVE_GROUP_COUNT 3u
#define UWROSV2_KINOVA_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_KINOVA_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_KINOVA_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_KINOVA_MUJOCO_MODEL "scene.xml"
#define UWROSV2_KINOVA_MUJOCO_JOINT "joint_1"
#define UWROSV2_KINOVA_MUJOCO_ACTUATOR "joint_1"
#define UWROSV2_KINOVA_MUJOCO_ACTUATION "actuator"
#define UWROSV2_KINOVA_MUJOCO_NQ 7u
#define UWROSV2_KINOVA_MUJOCO_NV 7u
#define UWROSV2_KINOVA_MUJOCO_NU 7u
#define UWROSV2_KINOVA_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_KINOVA_MUJOCO_DIRECT_POS_URAD INT64_C(4)

static inline int uwrosv2_kinova_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 61u) return 0;
    static const uint16_t slots[] = {
        92, 0, 0, 0, 455, 0, 0, 0, 535, 383, 362, 163, 523, 537, 0, 0,
        56, 0, 0, 0, 0, 0, 522, 0, 426, 506, 0, 0, 5, 430, 0, 0,
        59, 0, 0, 0, 0, 0, 0, 0, 0, 198, 17, 0, 0, 0, 244, 503,
        194, 0, 0, 22, 0, 427, 459, 0, 0, 396, 0, 0, 384, 0, 264, 0,
        0, 0, 0, 0, 0, 0, 420, 0, 0, 0, 105, 360, 0, 0, 0, 275,
        526, 0, 85, 161, 96, 100, 406, 553, 0, 432, 0, 0, 46, 0, 0, 0,
        134, 302, 0, 0, 0, 0, 0, 367, 0, 0, 0, 0, 0, 0, 0, 0,
        520, 0, 0, 0, 111, 0, 0, 0, 447, 0, 0, 0, 0, 0, 425, 200,
        0, 353, 0, 0, 0, 94, 222, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 44, 0, 0, 567, 0, 0, 326, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 291, 0, 0, 0, 415, 0, 0, 24, 0, 0, 0, 0, 0,
        289, 0, 36, 0, 0, 0, 0, 0, 0, 0, 465, 0, 174, 334, 0, 0,
        0, 0, 368, 0, 0, 541, 0, 412, 528, 0, 0, 0, 0, 423, 0, 274,
        38, 341, 0, 0, 0, 165, 251, 294, 0, 190, 0, 0, 0, 58, 295, 594,
        0, 216, 0, 0, 0, 0, 0, 0, 0, 0, 27, 270, 0, 0, 0, 0,
        0, 143, 0, 0, 386, 0, 88, 0, 0, 0, 337, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 271, 563, 0, 550, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 568, 0, 258, 0, 0, 433, 529, 0, 390, 0, 0, 138,
        569, 0, 572, 0, 0, 86, 0, 0, 0, 0, 0, 0, 0, 558, 414, 0,
        0, 124, 0, 0, 0, 0, 0, 0, 0, 148, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 323, 0, 357, 0, 596, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 322, 350, 0, 0, 0, 0, 286, 0, 0, 0,
        0, 0, 498, 308, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 304,
        0, 0, 0, 0, 0, 443, 0, 12, 0, 77, 0, 387, 0, 272, 319, 0,
        0, 0, 0, 457, 0, 0, 0, 0, 26, 0, 285, 556, 0, 0, 0, 0,
        0, 0, 453, 0, 0, 0, 0, 0, 309, 477, 0, 0, 0, 0, 223, 0,
        0, 188, 0, 0, 0, 0, 241, 0, 0, 0, 0, 486, 0, 407, 0, 0,
        0, 0, 0, 0, 107, 79, 93, 110, 114, 0, 0, 324, 0, 0, 0, 0,
        0, 0, 0, 157, 0, 0, 0, 0, 403, 0, 0, 0, 0, 0, 0, 409,
        0, 0, 0, 0, 0, 0, 267, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 446, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 392, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 37, 0,
        53, 0, 57, 0, 0, 495, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        208, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 280, 0,
        0, 0, 0, 0, 0, 0, 317, 332, 0, 0, 0, 0, 74, 0, 0, 0,
        50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 514, 0, 0, 0, 0, 253,
        544, 0, 0, 0, 340, 0, 0, 0, 0, 232, 0, 0, 0, 547, 89, 98,
        0, 0, 0, 0, 497, 394, 0, 0, 437, 228, 0, 0, 0, 0, 0, 483,
        0, 0, 0, 0, 0, 193, 460, 0, 177, 0, 215, 408, 76, 565, 0, 0,
        0, 0, 349, 0, 0, 15, 470, 589, 123, 388, 0, 0, 0, 0, 442, 243,
        0, 0, 0, 0, 0, 70, 0, 279, 0, 0, 33, 0, 1, 0, 0, 220,
        48, 0, 0, 0, 0, 0, 310, 472, 421, 0, 201, 524, 0, 0, 0, 0,
        0, 0, 0, 113, 71, 0, 0, 153, 0, 313, 0, 0, 0, 0, 0, 0,
        0, 293, 0, 0, 0, 0, 0, 0, 217, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 478, 0, 0, 0, 0, 127, 510, 0, 0, 282, 214, 0, 297, 0,
        0, 90, 303, 0, 0, 0, 0, 142, 428, 156, 554, 0, 0, 0, 80, 0,
        0, 462, 525, 0, 590, 0, 112, 364, 598, 0, 247, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 205, 0, 0, 0, 338, 0,
        0, 171, 0, 0, 0, 0, 0, 0, 476, 417, 0, 0, 0, 0, 99, 0,
        0, 0, 0, 0, 0, 518, 0, 0, 221, 175, 424, 441, 0, 331, 0, 0,
        0, 0, 0, 0, 0, 55, 342, 0, 0, 0, 561, 0, 0, 0, 0, 0,
        570, 345, 137, 0, 0, 0, 0, 0, 0, 61, 0, 144, 0, 0, 0, 168,
        344, 484, 0, 0, 0, 0, 159, 352, 579, 0, 0, 0, 0, 376, 238, 454,
        209, 0, 0, 239, 0, 284, 0, 374, 32, 456, 0, 0, 548, 0, 329, 0,
        505, 0, 0, 0, 0, 0, 97, 180, 0, 103, 366, 585, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 378, 0, 0, 0, 398, 0, 0, 0, 0, 257, 474,
        0, 0, 0, 0, 154, 0, 0, 0, 0, 84, 0, 546, 467, 0, 0, 0,
        0, 399, 0, 0, 0, 0, 0, 0, 593, 49, 501, 0, 306, 0, 0, 0,
        296, 422, 0, 0, 346, 0, 0, 0, 0, 0, 262, 8, 51, 373, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 576, 0, 0, 0, 0, 0,
        0, 0, 196, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 475, 0, 131,
        539, 0, 0, 182, 361, 0, 0, 0, 0, 0, 0, 11, 540, 0, 212, 0,
        10, 0, 413, 0, 0, 0, 461, 0, 0, 473, 0, 464, 41, 0, 0, 0,
        0, 0, 0, 559, 0, 0, 0, 0, 176, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 250, 327, 0, 0, 0,
        395, 45, 436, 521, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 256, 0, 0, 287, 67, 0, 0, 0, 0, 139, 0,
        0, 0, 28, 0, 292, 246, 0, 0, 0, 0, 0, 0, 0, 259, 0, 0,
        0, 0, 0, 0, 0, 0, 106, 0, 0, 0, 0, 0, 0, 187, 240, 0,
        78, 0, 0, 0, 0, 91, 369, 0, 0, 0, 25, 0, 21, 0, 380, 0,
        458, 3, 0, 0, 347, 0, 0, 0, 0, 16, 0, 0, 0, 0, 255, 592,
        0, 0, 0, 242, 0, 0, 0, 315, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 65, 560, 0, 0, 0, 184, 481, 0, 0, 129, 0, 115, 0,
        0, 0, 0, 0, 0, 42, 391, 152, 494, 0, 0, 0, 0, 0, 0, 0,
        410, 0, 0, 0, 450, 0, 0, 136, 0, 0, 0, 0, 248, 0, 0, 0,
        0, 0, 449, 183, 0, 0, 0, 0, 0, 534, 0, 207, 419, 0, 155, 0,
        0, 333, 351, 500, 0, 0, 278, 0, 0, 160, 52, 316, 0, 0, 72, 0,
        0, 14, 0, 0, 0, 0, 39, 0, 325, 0, 0, 0, 0, 0, 4, 343,
        0, 0, 400, 178, 290, 0, 0, 0, 0, 305, 575, 381, 463, 379, 62, 0,
        0, 0, 0, 0, 571, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 530,
        0, 0, 0, 195, 0, 173, 307, 0, 527, 0, 397, 0, 0, 482, 81, 597,
        0, 0, 0, 0, 0, 133, 162, 405, 488, 0, 418, 179, 299, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 312, 0, 104, 128, 445, 233, 0, 0, 6,
        0, 166, 102, 0, 513, 564, 66, 0, 0, 0, 0, 0, 218, 0, 339, 0,
        0, 197, 493, 0, 0, 0, 0, 0, 512, 126, 0, 191, 0, 227, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29, 0, 0, 0, 0, 0,
        0, 601, 542, 0, 336, 557, 0, 269, 0, 0, 0, 0, 0, 469, 0, 0,
        34, 283, 0, 0, 0, 0, 0, 0, 358, 0, 0, 0, 0, 0, 0, 0,
        0, 192, 281, 0, 43, 47, 277, 213, 466, 532, 0, 0, 444, 9, 63, 519,
        120, 508, 574, 0, 0, 230, 499, 0, 231, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 393, 516,
        0, 348, 0, 359, 0, 211, 0, 0, 531, 543, 0, 0, 116, 438, 491, 60,
        586, 0, 0, 0, 487, 0, 0, 0, 468, 411, 130, 229, 555, 573, 0, 0,
        75, 311, 318, 538, 0, 599, 451, 0, 551, 0, 0, 0, 0, 431, 118, 511,
        298, 206, 0, 273, 0, 210, 434, 562, 0, 0, 0, 0, 19, 0, 485, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        448, 0, 0, 0, 31, 189, 0, 0, 0, 40, 0, 0, 0, 0, 377, 370,
        276, 0, 0, 0, 314, 0, 0, 382, 0, 185, 0, 0, 0, 0, 581, 117,
        141, 288, 0, 0, 0, 145, 0, 0, 0, 0, 0, 0, 496, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 237, 0, 0, 108,
        202, 0, 0, 0, 0, 260, 0, 0, 0, 0, 480, 0, 236, 549, 0, 0,
        0, 0, 330, 517, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 261, 0, 0, 0, 0, 0, 0, 429, 0, 0, 0, 0, 101, 389, 0,
        0, 0, 0, 0, 0, 0, 219, 0, 0, 439, 0, 0, 0, 0, 328, 0,
        0, 0, 0, 0, 363, 0, 0, 167, 404, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 335, 0, 0, 371, 0, 0, 489, 0, 320, 0, 0, 0, 0,
        0, 235, 479, 2, 580, 0, 0, 0, 170, 0, 0, 0, 224, 23, 0, 0,
        0, 0, 0, 0, 125, 252, 249, 416, 158, 507, 146, 0, 0, 69, 0, 440,
        151, 0, 164, 0, 0, 263, 401, 0, 0, 0, 0, 0, 587, 0, 0, 356,
        0, 0, 0, 181, 0, 0, 0, 0, 119, 0, 0, 0, 375, 0, 0, 0,
        354, 0, 584, 30, 0, 13, 301, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 583, 254, 0, 0, 0, 7, 0, 0, 0, 355, 595, 0, 0,
        0, 0, 0, 591, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 504, 0, 0, 0, 225, 0, 0, 0, 0, 0, 0,
        0, 149, 0, 0, 0, 0, 0, 0, 0, 268, 0, 578, 0, 0, 0, 0,
        0, 0, 502, 0, 0, 0, 0, 0, 552, 0, 0, 0, 0, 0, 0, 83,
        135, 0, 147, 0, 0, 0, 0, 172, 452, 0, 0, 300, 0, 0, 0, 169,
        265, 0, 566, 0, 0, 0, 121, 0, 0, 0, 0, 0, 582, 0, 0, 0,
        199, 0, 0, 0, 471, 577, 600, 0, 0, 122, 0, 0, 0, 402, 0, 0,
        73, 0, 0, 0, 0, 0, 0, 321, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 509, 0, 0, 0, 0, 0, 186, 226, 372, 490, 533, 0, 0, 0, 0,
        0, 0, 0, 0, 245, 0, 18, 0, 35, 95, 203, 588, 0, 385, 0, 0,
        0, 515, 0, 0, 536, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 365, 0, 0, 0, 0, 140, 0, 0, 0, 0, 0, 545, 0, 0, 0,
        0, 0, 0, 0, 109, 87, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 64, 0, 204, 0, 0, 0, 0, 150, 68, 0, 82, 0, 266, 0, 0,
        0, 0, 0, 0, 0, 492, 0, 54, 435, 0, 0, 0, 0, 132, 0, 234,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "ethcomm.Ethernet_Communication_BroadcastSendPacket", 50u },
        { "ethcomm.Ethernet_Communication_CloseCommunication", 49u },
        { "ethcomm.Ethernet_Communication_GetActiveDevice", 46u },
        { "ethcomm.Ethernet_Communication_GetDeviceCount", 45u },
        { "ethcomm.Ethernet_Communication_GetDevices", 41u },
        { "ethcomm.Ethernet_Communication_InitCommunication", 48u },
        { "ethcomm.Ethernet_Communication_InitCommunicationEthernet", 56u },
        { "ethcomm.Ethernet_Communication_InitDataStructures", 49u },
        { "ethcomm.Ethernet_Communication_OpenRS485_Activate", 49u },
        { "ethcomm.Ethernet_Communication_OpenRS485_Read", 45u },
        { "ethcomm.Ethernet_Communication_OpenRS485_Write", 46u },
        { "ethcomm.Ethernet_Communication_ScanForNewDevice", 47u },
        { "ethcomm.Ethernet_Communication_SendPacket", 41u },
        { "ethcomm.Ethernet_Communication_SendPacketList", 45u },
        { "ethcomm.Ethernet_Communication_SetActiveDevice", 46u },
        { "ethcommand.Ethernet_ActivateCollisionAutomaticAvoidance", 55u },
        { "ethcommand.Ethernet_ActivateExtraProtectionPinchingWrist", 56u },
        { "ethcommand.Ethernet_ActivateSingularityAutomaticAvoidance", 57u },
        { "ethcommand.Ethernet_ClearErrorLog", 33u },
        { "ethcommand.Ethernet_CloseAPI", 28u },
        { "ethcommand.Ethernet_EraseAllProtectionZones", 43u },
        { "ethcommand.Ethernet_EraseAllTrajectories", 40u },
        { "ethcommand.Ethernet_GetAPIVersion", 33u },
        { "ethcommand.Ethernet_GetActualTrajectoryInfo", 43u },
        { "ethcommand.Ethernet_GetActuatorAcceleration", 43u },
        { "ethcommand.Ethernet_GetActuatorsPosition", 40u },
        { "ethcommand.Ethernet_GetAllRobotIdentity", 39u },
        { "ethcommand.Ethernet_GetAngularCommand", 37u },
        { "ethcommand.Ethernet_GetAngularCurrent", 37u },
        { "ethcommand.Ethernet_GetAngularCurrentMotor", 42u },
        { "ethcommand.Ethernet_GetAngularForce", 35u },
        { "ethcommand.Ethernet_GetAngularForceGravityFree", 46u },
        { "ethcommand.Ethernet_GetAngularPosition", 38u },
        { "ethcommand.Ethernet_GetAngularTorqueCommand", 43u },
        { "ethcommand.Ethernet_GetAngularTorqueGravityEstimation", 53u },
        { "ethcommand.Ethernet_GetAngularVelocity", 38u },
        { "ethcommand.Ethernet_GetCartesianCommand", 39u },
        { "ethcommand.Ethernet_GetCartesianForce", 37u },
        { "ethcommand.Ethernet_GetCartesianPosition", 40u },
        { "ethcommand.Ethernet_GetClientConfigurations", 43u },
        { "ethcommand.Ethernet_GetCodeVersion", 34u },
        { "ethcommand.Ethernet_GetCommandVelocity", 38u },
        { "ethcommand.Ethernet_GetControlMapping", 37u },
        { "ethcommand.Ethernet_GetControlType", 34u },
        { "ethcommand.Ethernet_GetDevValue", 31u },
        { "ethcommand.Ethernet_GetDevices", 30u },
        { "ethcommand.Ethernet_GetEndEffectorOffset", 40u },
        { "ethcommand.Ethernet_GetEthernetConfiguration", 44u },
        { "ethcommand.Ethernet_GetForcesInfo", 33u },
        { "ethcommand.Ethernet_GetGeneralInformations", 42u },
        { "ethcommand.Ethernet_GetGlobalTrajectoryInfo", 43u },
        { "ethcommand.Ethernet_GetGripperStatus", 36u },
        { "ethcommand.Ethernet_GetJoystickValue", 36u },
        { "ethcommand.Ethernet_GetPeripheralInventory", 42u },
        { "ethcommand.Ethernet_GetPositionCurrentActuators", 47u },
        { "ethcommand.Ethernet_GetProtectionZone", 37u },
        { "ethcommand.Ethernet_GetQuickStatus", 34u },
        { "ethcommand.Ethernet_GetRobotIdentity", 36u },
        { "ethcommand.Ethernet_GetSensorsInfo", 34u },
        { "ethcommand.Ethernet_GetSingularityVector", 40u },
        { "ethcommand.Ethernet_GetSpasmFilterValues", 40u },
        { "ethcommand.Ethernet_GetSystemError", 34u },
        { "ethcommand.Ethernet_GetSystemErrorCount", 39u },
        { "ethcommand.Ethernet_GetTrajectoryTorqueMode", 43u },
        { "ethcommand.Ethernet_InitAPI", 27u },
        { "ethcommand.Ethernet_InitEthernetAPI", 35u },
        { "ethcommand.Ethernet_InitFingers", 31u },
        { "ethcommand.Ethernet_MoveHome", 28u },
        { "ethcommand.Ethernet_ProgramFlash", 32u },
        { "ethcommand.Ethernet_RefresDevicesList", 37u },
        { "ethcommand.Ethernet_RestoreFactoryDefault", 41u },
        { "ethcommand.Ethernet_RunGravityZEstimationSequence", 49u },
        { "ethcommand.Ethernet_RunGravityZEstimationSequence7DOF", 53u },
        { "ethcommand.Ethernet_SendAdvanceTrajectory", 41u },
        { "ethcommand.Ethernet_SendAngularTorqueCommand", 44u },
        { "ethcommand.Ethernet_SendBasicTrajectory", 39u },
        { "ethcommand.Ethernet_SendCartesianForceCommand", 45u },
        { "ethcommand.Ethernet_SendJoystickCommand", 39u },
        { "ethcommand.Ethernet_SetActiveDevice", 35u },
        { "ethcommand.Ethernet_SetActiveDeviceEthernet", 43u },
        { "ethcommand.Ethernet_SetActuatorAddress", 38u },
        { "ethcommand.Ethernet_SetActuatorMaxVelocity", 42u },
        { "ethcommand.Ethernet_SetActuatorPID", 34u },
        { "ethcommand.Ethernet_SetActuatorPIDFilter", 40u },
        { "ethcommand.Ethernet_SetAngularControl", 37u },
        { "ethcommand.Ethernet_SetAngularInertiaDamping", 44u },
        { "ethcommand.Ethernet_SetAngularTorqueMinMax", 42u },
        { "ethcommand.Ethernet_SetCartesianControl", 39u },
        { "ethcommand.Ethernet_SetCartesianForceMinMax", 43u },
        { "ethcommand.Ethernet_SetCartesianInertiaDamping", 46u },
        { "ethcommand.Ethernet_SetClientConfigurations", 43u },
        { "ethcommand.Ethernet_SetControlMapping", 37u },
        { "ethcommand.Ethernet_SetDefaultGravityParam", 42u },
        { "ethcommand.Ethernet_SetDevValue", 31u },
        { "ethcommand.Ethernet_SetEndEffectorOffset", 40u },
        { "ethcommand.Ethernet_SetEthernetConfiguration", 44u },
        { "ethcommand.Ethernet_SetFrameType", 32u },
        { "ethcommand.Ethernet_SetGravityManualInputParam", 46u },
        { "ethcommand.Ethernet_SetGravityOptimalZParam", 43u },
        { "ethcommand.Ethernet_SetGravityPayload", 37u },
        { "ethcommand.Ethernet_SetGravityType", 34u },
        { "ethcommand.Ethernet_SetGravityVector", 36u },
        { "ethcommand.Ethernet_SetJointZero", 32u },
        { "ethcommand.Ethernet_SetLocalMACAddress", 38u },
        { "ethcommand.Ethernet_SetModel", 28u },
        { "ethcommand.Ethernet_SetPositionLimitDistance", 44u },
        { "ethcommand.Ethernet_SetProtectionZone", 37u },
        { "ethcommand.Ethernet_SetRobotConfiguration", 41u },
        { "ethcommand.Ethernet_SetSerialNumber", 35u },
        { "ethcommand.Ethernet_SetSpasmFilterValues", 40u },
        { "ethcommand.Ethernet_SetSwitchThreshold", 38u },
        { "ethcommand.Ethernet_SetTorqueActuatorDamping", 44u },
        { "ethcommand.Ethernet_SetTorqueActuatorGain", 41u },
        { "ethcommand.Ethernet_SetTorqueBrake", 34u },
        { "ethcommand.Ethernet_SetTorqueCommandMax", 39u },
        { "ethcommand.Ethernet_SetTorqueControlType", 40u },
        { "ethcommand.Ethernet_SetTorqueDampingMax", 39u },
        { "ethcommand.Ethernet_SetTorqueErrorDeadband", 42u },
        { "ethcommand.Ethernet_SetTorqueErrorResend", 40u },
        { "ethcommand.Ethernet_SetTorqueFeedCurrent", 40u },
        { "ethcommand.Ethernet_SetTorqueFeedCurrentVoltage", 47u },
        { "ethcommand.Ethernet_SetTorqueFeedFilter", 39u },
        { "ethcommand.Ethernet_SetTorqueFeedVelocity", 41u },
        { "ethcommand.Ethernet_SetTorqueFeedVelocityUnderGain", 50u },
        { "ethcommand.Ethernet_SetTorqueFilterControlEffort", 48u },
        { "ethcommand.Ethernet_SetTorqueFilterError", 40u },
        { "ethcommand.Ethernet_SetTorqueFilterMeasuredTorque", 49u },
        { "ethcommand.Ethernet_SetTorqueFilterVelocity", 43u },
        { "ethcommand.Ethernet_SetTorqueGain", 33u },
        { "ethcommand.Ethernet_SetTorqueGainMax", 36u },
        { "ethcommand.Ethernet_SetTorqueInactivityTimeActuator", 51u },
        { "ethcommand.Ethernet_SetTorqueInactivityTimeMainController", 57u },
        { "ethcommand.Ethernet_SetTorqueInactivityType", 43u },
        { "ethcommand.Ethernet_SetTorquePositionLimitDampingGain", 53u },
        { "ethcommand.Ethernet_SetTorquePositionLimitDampingMax", 52u },
        { "ethcommand.Ethernet_SetTorquePositionLimitRepulsGain", 52u },
        { "ethcommand.Ethernet_SetTorquePositionLimitRepulsMax", 51u },
        { "ethcommand.Ethernet_SetTorqueRateLimiter", 40u },
        { "ethcommand.Ethernet_SetTorqueRobotProtection", 44u },
        { "ethcommand.Ethernet_SetTorqueSafetyFactor", 41u },
        { "ethcommand.Ethernet_SetTorqueStaticFriction", 43u },
        { "ethcommand.Ethernet_SetTorqueStaticFrictionMax", 46u },
        { "ethcommand.Ethernet_SetTorqueVelocityLimitFilter", 48u },
        { "ethcommand.Ethernet_SetTorqueVibrationController", 48u },
        { "ethcommand.Ethernet_SetTorqueZero", 33u },
        { "ethcommand.Ethernet_StartControlAPI", 35u },
        { "ethcommand.Ethernet_StartCurrentLimitation", 42u },
        { "ethcommand.Ethernet_StartForceControl", 37u },
        { "ethcommand.Ethernet_StartRedundantJointNullSpaceMotion", 54u },
        { "ethcommand.Ethernet_StopControlAPI", 34u },
        { "ethcommand.Ethernet_StopCurrentLimitation", 41u },
        { "ethcommand.Ethernet_StopForceControl", 36u },
        { "ethcommand.Ethernet_StopRedundantJointNullSpaceMotion", 53u },
        { "ethcommand.Ethernet_SwitchTrajectoryTorque", 42u },
        { "usbcomm.BroadcastSendPacket", 27u },
        { "usbcomm.CloseCommunication", 26u },
        { "usbcomm.GetActiveDevice", 23u },
        { "usbcomm.GetDeviceCount", 22u },
        { "usbcomm.GetDevices", 18u },
        { "usbcomm.InitCommunication", 25u },
        { "usbcomm.InitCommunicationEthernet", 33u },
        { "usbcomm.InitDataStructures", 26u },
        { "usbcomm.OpenRS485_Activate", 26u },
        { "usbcomm.OpenRS485_Read", 22u },
        { "usbcomm.OpenRS485_Write", 23u },
        { "usbcomm.ScanForNewDevice", 24u },
        { "usbcomm.SendPacket", 18u },
        { "usbcomm.SendPacketList", 22u },
        { "usbcomm.SetActiveDevice", 23u },
        { "usbcommand.ActivateCollisionAutomaticAvoidance", 46u },
        { "usbcommand.ActivateExtraProtectionPinchingWrist", 47u },
        { "usbcommand.ActivateSingularityAutomaticAvoidance", 48u },
        { "usbcommand.ClearErrorLog", 24u },
        { "usbcommand.CloseAPI", 19u },
        { "usbcommand.EraseAllProtectionZones", 34u },
        { "usbcommand.EraseAllTrajectories", 31u },
        { "usbcommand.GetAPIVersion", 24u },
        { "usbcommand.GetActualTrajectoryInfo", 34u },
        { "usbcommand.GetActuatorAcceleration", 34u },
        { "usbcommand.GetActuatorsPosition", 31u },
        { "usbcommand.GetAllRobotIdentity", 30u },
        { "usbcommand.GetAngularCommand", 28u },
        { "usbcommand.GetAngularCurrent", 28u },
        { "usbcommand.GetAngularCurrentMotor", 33u },
        { "usbcommand.GetAngularForce", 26u },
        { "usbcommand.GetAngularForceGravityFree", 37u },
        { "usbcommand.GetAngularPosition", 29u },
        { "usbcommand.GetAngularTorqueCommand", 34u },
        { "usbcommand.GetAngularTorqueGravityEstimation", 44u },
        { "usbcommand.GetAngularVelocity", 29u },
        { "usbcommand.GetCartesianCommand", 30u },
        { "usbcommand.GetCartesianForce", 28u },
        { "usbcommand.GetCartesianPosition", 31u },
        { "usbcommand.GetClientConfigurations", 34u },
        { "usbcommand.GetCodeVersion", 25u },
        { "usbcommand.GetCommandVelocity", 29u },
        { "usbcommand.GetControlMapping", 28u },
        { "usbcommand.GetControlType", 25u },
        { "usbcommand.GetDevValue", 22u },
        { "usbcommand.GetDevices", 21u },
        { "usbcommand.GetEndEffectorOffset", 31u },
        { "usbcommand.GetEthernetConfiguration", 35u },
        { "usbcommand.GetForcesInfo", 24u },
        { "usbcommand.GetGeneralInformations", 33u },
        { "usbcommand.GetGlobalTrajectoryInfo", 34u },
        { "usbcommand.GetGripperStatus", 27u },
        { "usbcommand.GetJoystickValue", 27u },
        { "usbcommand.GetPeripheralInventory", 33u },
        { "usbcommand.GetPositionCurrentActuators", 38u },
        { "usbcommand.GetProtectionZone", 28u },
        { "usbcommand.GetQuickStatus", 25u },
        { "usbcommand.GetRobotIdentity", 27u },
        { "usbcommand.GetSensorsInfo", 25u },
        { "usbcommand.GetSingularityVector", 31u },
        { "usbcommand.GetSpasmFilterValues", 31u },
        { "usbcommand.GetSystemError", 25u },
        { "usbcommand.GetSystemErrorCount", 30u },
        { "usbcommand.GetTrajectoryTorqueMode", 34u },
        { "usbcommand.InitAPI", 18u },
        { "usbcommand.InitEthernetAPI", 26u },
        { "usbcommand.InitFingers", 22u },
        { "usbcommand.MoveHome", 19u },
        { "usbcommand.ProgramFlash", 23u },
        { "usbcommand.RefresDevicesList", 28u },
        { "usbcommand.RestoreFactoryDefault", 32u },
        { "usbcommand.RunGravityZEstimationSequence", 40u },
        { "usbcommand.RunGravityZEstimationSequence7DOF", 44u },
        { "usbcommand.SendAdvanceTrajectory", 32u },
        { "usbcommand.SendAngularTorqueCommand", 35u },
        { "usbcommand.SendBasicTrajectory", 30u },
        { "usbcommand.SendCartesianForceCommand", 36u },
        { "usbcommand.SendJoystickCommand", 30u },
        { "usbcommand.SetActiveDevice", 26u },
        { "usbcommand.SetActiveDeviceEthernet", 34u },
        { "usbcommand.SetActuatorAddress", 29u },
        { "usbcommand.SetActuatorMaxVelocity", 33u },
        { "usbcommand.SetActuatorPID", 25u },
        { "usbcommand.SetActuatorPIDFilter", 31u },
        { "usbcommand.SetAngularControl", 28u },
        { "usbcommand.SetAngularInertiaDamping", 35u },
        { "usbcommand.SetAngularTorqueMinMax", 33u },
        { "usbcommand.SetCartesianControl", 30u },
        { "usbcommand.SetCartesianForceMinMax", 34u },
        { "usbcommand.SetCartesianInertiaDamping", 37u },
        { "usbcommand.SetClientConfigurations", 34u },
        { "usbcommand.SetControlMapping", 28u },
        { "usbcommand.SetDefaultGravityParam", 33u },
        { "usbcommand.SetDevValue", 22u },
        { "usbcommand.SetEndEffectorOffset", 31u },
        { "usbcommand.SetEthernetConfiguration", 35u },
        { "usbcommand.SetFrameType", 23u },
        { "usbcommand.SetGravityManualInputParam", 37u },
        { "usbcommand.SetGravityOptimalZParam", 34u },
        { "usbcommand.SetGravityPayload", 28u },
        { "usbcommand.SetGravityType", 25u },
        { "usbcommand.SetGravityVector", 27u },
        { "usbcommand.SetJointZero", 23u },
        { "usbcommand.SetLocalMACAddress", 29u },
        { "usbcommand.SetModel", 19u },
        { "usbcommand.SetPositionLimitDistance", 35u },
        { "usbcommand.SetProtectionZone", 28u },
        { "usbcommand.SetRobotConfiguration", 32u },
        { "usbcommand.SetSerialNumber", 26u },
        { "usbcommand.SetSpasmFilterValues", 31u },
        { "usbcommand.SetSwitchThreshold", 29u },
        { "usbcommand.SetTorqueActuatorDamping", 35u },
        { "usbcommand.SetTorqueActuatorGain", 32u },
        { "usbcommand.SetTorqueBrake", 25u },
        { "usbcommand.SetTorqueCommandMax", 30u },
        { "usbcommand.SetTorqueControlType", 31u },
        { "usbcommand.SetTorqueDampingMax", 30u },
        { "usbcommand.SetTorqueErrorDeadband", 33u },
        { "usbcommand.SetTorqueErrorResend", 31u },
        { "usbcommand.SetTorqueFeedCurrent", 31u },
        { "usbcommand.SetTorqueFeedCurrentVoltage", 38u },
        { "usbcommand.SetTorqueFeedFilter", 30u },
        { "usbcommand.SetTorqueFeedVelocity", 32u },
        { "usbcommand.SetTorqueFeedVelocityUnderGain", 41u },
        { "usbcommand.SetTorqueFilterControlEffort", 39u },
        { "usbcommand.SetTorqueFilterError", 31u },
        { "usbcommand.SetTorqueFilterMeasuredTorque", 40u },
        { "usbcommand.SetTorqueFilterVelocity", 34u },
        { "usbcommand.SetTorqueGain", 24u },
        { "usbcommand.SetTorqueGainMax", 27u },
        { "usbcommand.SetTorqueInactivityTimeActuator", 42u },
        { "usbcommand.SetTorqueInactivityTimeMainController", 48u },
        { "usbcommand.SetTorqueInactivityType", 34u },
        { "usbcommand.SetTorquePositionLimitDampingGain", 44u },
        { "usbcommand.SetTorquePositionLimitDampingMax", 43u },
        { "usbcommand.SetTorquePositionLimitRepulsGain", 43u },
        { "usbcommand.SetTorquePositionLimitRepulsMax", 42u },
        { "usbcommand.SetTorqueRateLimiter", 31u },
        { "usbcommand.SetTorqueRobotProtection", 35u },
        { "usbcommand.SetTorqueSafetyFactor", 32u },
        { "usbcommand.SetTorqueStaticFriction", 34u },
        { "usbcommand.SetTorqueStaticFrictionMax", 37u },
        { "usbcommand.SetTorqueVelocityLimitFilter", 39u },
        { "usbcommand.SetTorqueVibrationController", 39u },
        { "usbcommand.SetTorqueZero", 24u },
        { "usbcommand.StartControlAPI", 26u },
        { "usbcommand.StartCurrentLimitation", 33u },
        { "usbcommand.StartForceControl", 28u },
        { "usbcommand.StartRedundantJointNullSpaceMotion", 45u },
        { "usbcommand.StopControlAPI", 25u },
        { "usbcommand.StopCurrentLimitation", 32u },
        { "usbcommand.StopForceControl", 27u },
        { "usbcommand.StopRedundantJointNullSpaceMotion", 44u },
        { "usbcommand.SwitchTrajectoryTorque", 33u },
        { "Base/ActivateRobot", 18u },
        { "Base/ApplyQuickStop", 19u },
        { "Base/ChangePassword", 19u },
        { "Base/ClearFaults", 16u },
        { "Base/ComputeForwardKinematics", 29u },
        { "Base/ComputeInverseKinematics", 29u },
        { "Base/CreateUserProfile", 22u },
        { "Base/DeactivateRobot", 20u },
        { "Base/DeleteUserProfile", 22u },
        { "Base/ExecuteAction", 18u },
        { "Base/ExecuteWaypointTrajectory", 30u },
        { "Base/ExitRecoveryState", 22u },
        { "Base/FileRead", 13u },
        { "Base/FileSystemList", 19u },
        { "Base/FileWrite", 14u },
        { "Base/GetActuatorCount", 21u },
        { "Base/GetArmState", 16u },
        { "Base/GetCurrentOperatingMode", 28u },
        { "Base/GetFirmwareBundleVersions", 30u },
        { "Base/GetHandGuidingMode", 23u },
        { "Base/GetIPv4Configuration", 25u },
        { "Base/GetIPv4Information", 23u },
        { "Base/GetLastRecordedJointAngles", 31u },
        { "Base/GetMeasuredCartesianPose", 29u },
        { "Base/GetMeasuredJointAngles", 27u },
        { "Base/GetProductConfiguration", 28u },
        { "Base/GetServoingMode", 20u },
        { "Base/GetStorageList", 19u },
        { "Base/GetTrajectoryErrorReport", 29u },
        { "Base/GetUpdatingMode", 20u },
        { "Base/OnNotificationAcknowledgeActionTopic", 41u },
        { "Base/OnNotificationActionTopic", 30u },
        { "Base/OnNotificationArmStateTopic", 32u },
        { "Base/OnNotificationConfigurationChangeTopic", 43u },
        { "Base/OnNotificationControllerTopic", 34u },
        { "Base/OnNotificationEnablingDeviceTopic", 38u },
        { "Base/OnNotificationHandGuidingModeTopic", 39u },
        { "Base/OnNotificationMotionTopic", 30u },
        { "Base/OnNotificationOperatingModeTopic", 37u },
        { "Base/OnNotificationProgramRequestTopic", 38u },
        { "Base/OnNotificationRobotEventTopic", 34u },
        { "Base/OnNotificationServoingModeTopic", 36u },
        { "Base/OnNotificationUpdatingModeTopic", 36u },
        { "Base/PauseAction", 16u },
        { "Base/ReadAllUserProfiles", 24u },
        { "Base/ReadAllUserRoles", 21u },
        { "Base/ReadAllUsers", 17u },
        { "Base/ReadUserProfile", 20u },
        { "Base/Reboot", 11u },
        { "Base/ResumeAction", 17u },
        { "Base/SelectOperatingMode", 24u },
        { "Base/SendJointSpeedsCommand", 27u },
        { "Base/SendJointSpeedsJoystickCommand", 35u },
        { "Base/SendSelectedJointSpeedCommand", 34u },
        { "Base/SendSelectedJointSpeedJoystickCommand", 42u },
        { "Base/SendTwistCommand", 21u },
        { "Base/SendTwistJoystickCommand", 29u },
        { "Base/SetHandGuidingMode", 23u },
        { "Base/SetServoingMode", 20u },
        { "Base/SetUpdatingMode", 20u },
        { "Base/Stop", 9u },
        { "Base/StopAction", 15u },
        { "Base/Unsubscribe", 16u },
        { "Base/UpdateUserProfile", 22u },
        { "Base/ValidateWaypointList", 25u },
        { "BaseCyclic/Refresh", 18u },
        { "BaseCyclic/RefreshFeedback", 26u },
        { "ControlConfig/GetAllCollisionDetectionLimits", 44u },
        { "ControlConfig/GetAllEnergyLimits", 32u },
        { "ControlConfig/GetArmSpeedFactor", 31u },
        { "ControlConfig/GetCartesianReferenceFrame", 40u },
        { "ControlConfig/GetCollisionDetectionRangesList", 45u },
        { "ControlConfig/GetControlMode", 28u },
        { "ControlConfig/GetDesiredSpeeds", 30u },
        { "ControlConfig/GetEnergyLimitsRangesList", 39u },
        { "ControlConfig/GetGravityVector", 30u },
        { "ControlConfig/GetKinematicHardLimits", 36u },
        { "ControlConfig/GetLockedCartesianAxes", 36u },
        { "ControlConfig/GetPayloadInformation", 35u },
        { "ControlConfig/GetTcpTranslationSpeedSaturation", 46u },
        { "ControlConfig/GetToolConfiguration", 34u },
        { "ControlConfig/OnNotificationArmSpeedFactorTopic", 47u },
        { "ControlConfig/OnNotificationControlConfigurationTopic", 53u },
        { "ControlConfig/OnNotificationControlModeTopic", 44u },
        { "ControlConfig/ResetExternalWrenchFromFTSensor", 45u },
        { "ControlConfig/ResetGravityVector", 32u },
        { "ControlConfig/ResetPayloadInformation", 37u },
        { "ControlConfig/SetAllCollisionDetectionLimits", 44u },
        { "ControlConfig/SetAllEnergyLimits", 32u },
        { "ControlConfig/SetArmSpeedFactor", 31u },
        { "ControlConfig/SetCartesianReferenceFrame", 40u },
        { "ControlConfig/SetDesiredAngularTwist", 36u },
        { "ControlConfig/SetDesiredJointSpeeds", 35u },
        { "ControlConfig/SetDesiredLinearTwist", 35u },
        { "ControlConfig/SetGravityVector", 30u },
        { "ControlConfig/SetLockedCartesianAxes", 36u },
        { "ControlConfig/SetPayloadInformation", 35u },
        { "ControlConfig/Unsubscribe", 25u },
        { "ControlConfig/ZeroExternalWrenchFromFTSensor", 44u },
        { "ControllerDevices/Unsubscribe", 29u },
        { "DeviceConfig/GetBootloaderVersion", 33u },
        { "DeviceConfig/GetDeviceType", 26u },
        { "DeviceConfig/GetFirmwareVersion", 31u },
        { "DeviceConfig/GetMACAddress", 26u },
        { "DeviceConfig/GetModelNumber", 27u },
        { "DeviceConfig/GetPartNumber", 26u },
        { "DeviceConfig/GetPartNumberRevision", 34u },
        { "DeviceConfig/GetSerialNumber", 28u },
        { "DeviceManager/ReadAllDevices", 28u },
        { "EditingContext/SetEditingContext", 32u },
        { "EditingContext/UnsetEditingContext", 34u },
        { "EventBroker/ClearAllEvents", 26u },
        { "EventBroker/ClearEvent", 22u },
        { "EventBroker/GetEvents", 21u },
        { "EventBroker/LogEvent", 20u },
        { "EventBroker/LogEvents", 21u },
        { "EventBroker/OnNotificationEventTopic", 36u },
        { "EventBroker/Unsubscribe", 23u },
        { "IndustrialIO/ClearFaults", 24u },
        { "IndustrialIO/GetAllAnalogIOInfo", 31u },
        { "IndustrialIO/GetAllDigitalInputInfo", 35u },
        { "IndustrialIO/GetAllDigitalOutputInfo", 36u },
        { "IndustrialIO/GetAnalogIOConfiguration", 37u },
        { "IndustrialIO/GetAnalogIOInfo", 28u },
        { "IndustrialIO/GetDigitalInputConfiguration", 41u },
        { "IndustrialIO/GetDigitalInputInfo", 32u },
        { "IndustrialIO/GetDigitalOutputConfiguration", 42u },
        { "IndustrialIO/GetDigitalOutputInfo", 33u },
        { "IndustrialIO/OnNotificationAnalogIOChangeTopic", 46u },
        { "IndustrialIO/OnNotificationDigitalInputChangeTopic", 50u },
        { "IndustrialIO/OnNotificationDigitalOutputChangeTopic", 51u },
        { "IndustrialIO/OnNotificationWristAnalogIOChangeTopic", 51u },
        { "IndustrialIO/SetAnalogIOConfiguration", 37u },
        { "IndustrialIO/SetAnalogValue", 27u },
        { "IndustrialIO/SetDigitalInputConfiguration", 41u },
        { "IndustrialIO/SetDigitalOutputConfiguration", 42u },
        { "IndustrialIO/SetDigitalOutputHighState", 38u },
        { "IndustrialIO/SetDigitalOutputLowState", 37u },
        { "IndustrialIO/Unsubscribe", 24u },
        { "Modbus/CloseConnection", 22u },
        { "Modbus/InitConnection", 21u },
        { "Modbus/ReadCoils", 16u },
        { "Modbus/ReadDiscreteInputs", 25u },
        { "Modbus/ReadHoldingRegisters", 27u },
        { "Modbus/ReadInputRegisters", 25u },
        { "Modbus/WriteMultipleCoils", 25u },
        { "Modbus/WriteMultipleHoldRegisters", 33u },
        { "Modbus/WriteSingleCoil", 22u },
        { "Modbus/WriteSingleHoldRegister", 30u },
        { "Plugin/GetActionTypes", 21u },
        { "Plugin/GetConfiguration", 23u },
        { "Plugin/GetConfigurationSchema", 29u },
        { "Plugin/GetFeedback", 18u },
        { "Plugin/GetFeedbackSchema", 24u },
        { "Plugin/GetMetaData", 18u },
        { "Plugin/GetStatus", 16u },
        { "Plugin/GetVisualizers", 21u },
        { "Plugin/OnNotificationActionTopic", 32u },
        { "Plugin/OnNotificationConfigurationChangeTopic", 45u },
        { "Plugin/OnNotificationInfoChangeTopic", 36u },
        { "Plugin/OnNotificationStateTopic", 31u },
        { "Plugin/PauseAction", 18u },
        { "Plugin/ResetConfiguration", 25u },
        { "Plugin/ResumeAction", 19u },
        { "Plugin/SetConfiguration", 23u },
        { "Plugin/StartAction", 18u },
        { "Plugin/StopAction", 17u },
        { "Plugin/Unsubscribe", 18u },
        { "PluginManager/GetPluginInfo", 27u },
        { "PluginManager/GetPluginsList", 28u },
        { "PluginManager/LaunchPlugin", 26u },
        { "PluginManager/OnNotificationPluginInstallationTopic", 51u },
        { "PluginManager/OnNotificationPluginUpdatedTopic", 46u },
        { "PluginManager/ShutDownAllPlugins", 32u },
        { "PluginManager/ShutDownPlugin", 28u },
        { "PluginManager/Unsubscribe", 25u },
        { "ProgramRunner/CreateProgram", 27u },
        { "ProgramRunner/DeleteProgram", 27u },
        { "ProgramRunner/ExportProgram", 27u },
        { "ProgramRunner/GetStatus", 23u },
        { "ProgramRunner/ImportProgram", 27u },
        { "ProgramRunner/MigrateAllPrograms", 32u },
        { "ProgramRunner/MigrateProgram", 28u },
        { "ProgramRunner/OnNotificationConfigurationChangeTopic", 52u },
        { "ProgramRunner/OnNotificationExecutionEventTopic", 47u },
        { "ProgramRunner/OnNotificationStateChangeTopic", 44u },
        { "ProgramRunner/OnNotificationStatusChangeTopic", 45u },
        { "ProgramRunner/Pause", 19u },
        { "ProgramRunner/ReadAllPrograms", 29u },
        { "ProgramRunner/ReadProgram", 25u },
        { "ProgramRunner/Resume", 20u },
        { "ProgramRunner/Start", 19u },
        { "ProgramRunner/StartActions", 26u },
        { "ProgramRunner/Stop", 18u },
        { "ProgramRunner/Unsubscribe", 25u },
        { "ProgramRunner/UpdateProgram", 27u },
        { "ProgramRunner/ValidateProgram", 29u },
        { "ProtectionZone/CreateProtectionZone", 35u },
        { "ProtectionZone/DeleteProtectionZone", 35u },
        { "ProtectionZone/GetToolSphere", 28u },
        { "ProtectionZone/OnNotificationProtectionZoneChangeTopic", 54u },
        { "ProtectionZone/OnNotificationToolSphereChangeTopic", 50u },
        { "ProtectionZone/ReadAllProtectionZones", 37u },
        { "ProtectionZone/ReadProtectionZone", 33u },
        { "ProtectionZone/SetToolSphere", 28u },
        { "ProtectionZone/Unsubscribe", 26u },
        { "ProtectionZone/UpdateProtectionZone", 35u },
        { "SafetyControlUnitConfig/Unsubscribe", 35u },
        { "SafetyFunctions/GetAllElbowSpeedLimit", 37u },
        { "SafetyFunctions/GetAllJointPositionLimits", 41u },
        { "SafetyFunctions/GetAllJointSpeedLimit", 37u },
        { "SafetyFunctions/GetAllTcpSpeedLimits", 36u },
        { "SafetyFunctions/GetElbowSpeedLimit", 34u },
        { "SafetyFunctions/GetJointPositionLimits", 38u },
        { "SafetyFunctions/GetJointSpeedLimit", 34u },
        { "SafetyFunctions/GetProtectiveStopStatus", 39u },
        { "SafetyFunctions/GetSafetyFunctionsLimits", 40u },
        { "SafetyFunctions/GetSafetyFunctionsLimitsRange", 45u },
        { "SafetyFunctions/GetSafetyFunctionsStatus", 40u },
        { "SafetyFunctions/GetSafetySystemMode", 35u },
        { "SafetyFunctions/GetTcpSpeedLimits", 33u },
        { "SafetyFunctions/OnNotificationProtectiveStopChangeTopic", 55u },
        { "SafetyFunctions/OnNotificationSafetyFunctionChangeTopic", 55u },
        { "SafetyFunctions/OnNotificationSafetyModeChangeTopic", 51u },
        { "SafetyFunctions/SetAllElbowSpeedLimit", 37u },
        { "SafetyFunctions/SetAllJointPositionLimits", 41u },
        { "SafetyFunctions/SetAllJointSpeedLimit", 37u },
        { "SafetyFunctions/SetAllTcpSpeedLimits", 36u },
        { "SafetyFunctions/SetElbowSpeedLimit", 34u },
        { "SafetyFunctions/SetJointPositionLimits", 38u },
        { "SafetyFunctions/SetJointSpeedLimit", 34u },
        { "SafetyFunctions/SetSafetySystemMode", 35u },
        { "SafetyFunctions/SetTcpSpeedLimits", 33u },
        { "SafetyFunctions/Unsubscribe", 27u },
        { "SafetyIO/GetAllSafetyIOConfiguration", 36u },
        { "SafetyIO/GetSafetyIOConfiguration", 33u },
        { "SafetyIO/GetSafetyIOStatus", 26u },
        { "SafetyIO/OnNotificationSafetyIOChangeTopic", 42u },
        { "SafetyIO/SetAllSafetyIOConfiguration", 36u },
        { "SafetyIO/SetSafetyIOConfiguration", 33u },
        { "SafetyIO/Unsubscribe", 20u },
        { "Session/AddTemporaryUserRole", 28u },
        { "Session/CloseSession", 20u },
        { "Session/CreateSession", 21u },
        { "Session/GetConnections", 22u },
        { "Session/KeepAlive", 17u },
        { "Session/RemoveTemporaryUserRole", 31u },
        { "ToolManager/CreateCustomTool", 28u },
        { "ToolManager/DeleteCustomTool", 28u },
        { "ToolManager/GetActiveToolInformationList", 40u },
        { "ToolManager/GetAllToolsInformation", 34u },
        { "ToolManager/GetToolInformation", 30u },
        { "ToolManager/OnNotificationActiveToolInformationChangedTopic", 59u },
        { "ToolManager/OnNotificationToolInformationTopic", 46u },
        { "ToolManager/SelectActiveToolList", 32u },
        { "ToolManager/Unsubscribe", 23u },
        { "ToolManager/UpdateToolInformation", 33u },
        { "ToolPlugin/GetToolFeedback", 26u },
        { "ToolPlugin/GetToolInformation", 29u },
        { "ToolPlugin/GetToolsInformation", 30u },
        { "ToolPlugin/Jog", 14u },
        { "ToolPlugin/MoveRelative", 23u },
        { "ToolPlugin/OnNotificationToolInformationTopic", 45u },
        { "ToolPlugin/Unsubscribe", 22u },
        { "VariableManager/CreateNamespace", 31u },
        { "VariableManager/DeleteNamespace", 31u },
        { "VariableManager/DeleteVariable", 30u },
        { "VariableManager/GetAllNamespaces", 32u },
        { "VariableManager/GetAllVariableJsonSchemas", 41u },
        { "VariableManager/GetAllVariables", 31u },
        { "VariableManager/GetVariable", 27u },
        { "VariableManager/Interpolate", 27u },
        { "VariableManager/OnNotificationVariableChangeTopic", 49u },
        { "VariableManager/OnNotificationVariableJsonSchemasChangedTopic", 61u },
        { "VariableManager/SetVariable", 27u },
        { "VariableManager/Unsubscribe", 27u },
        { "WristConfigC61/ClearFaults", 26u },
        { "WristConfigC61/GetAllAnalogIOInfo", 33u },
        { "WristConfigC61/GetAllDigitalIOInfo", 34u },
        { "WristConfigC61/GetAnalogIOConfiguration", 39u },
        { "WristConfigC61/GetAnalogIOInfo", 30u },
        { "WristConfigC61/GetArmSerialNumber", 33u },
        { "WristConfigC61/GetDigitalIOConfiguration", 40u },
        { "WristConfigC61/GetDigitalIOInfo", 31u },
        { "WristConfigC61/GetPowerSupply24VState", 37u },
        { "WristConfigC61/GetRS485Configuration", 36u },
        { "WristConfigC61/SetAnalogIOConfiguration", 39u },
        { "WristConfigC61/SetAnalogValue", 29u },
        { "WristConfigC61/SetDigitalIOConfiguration", 40u },
        { "WristConfigC61/SetDigitalOutputHighState", 40u },
        { "WristConfigC61/SetDigitalOutputLowState", 39u },
        { "WristConfigC61/SetPowerSupply24VState", 37u },
        { "WristConfigC61/SetRS485Configuration", 36u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 6u; ++i) {
        const uint16_t slot = slots[(h + i) & 2047u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_kinova_has_native_method(const char *name) {
    return name && uwrosv2_kinova_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_kinova_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",kinova_classic,kinova_cyclic,vendor_native,"
    };
    return uwrosv2_kinova_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_kinova_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_kinova_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_kinova_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_kinova_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_kinova_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_kinova_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_kinova_put_u64_le(out, seq);
    uwrosv2_kinova_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_kinova_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_kinova_put_u64_le(out + 256u, abits);
    uwrosv2_kinova_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_kinova_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_kinova_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_kinova_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_kinova_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
