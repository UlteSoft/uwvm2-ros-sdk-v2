/** Public flexiv Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_FLEXIV_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.flexiv.v1"
#define UWROSV2_FLEXIV_DEFAULT_VERSION UINT32_C(131328)
#define UWROSV2_FLEXIV_DEFAULT_PROFILE_ID UINT32_C(4005340290)
#define UWROSV2_FLEXIV_HAS_PROFILE 1
#define UWROSV2_FLEXIV_HAS_RT 0
#define UWROSV2_FLEXIV_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_FLEXIV_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_FLEXIV_WIRE_TYPE_COUNT 80u
#define UWROSV2_FLEXIV_PROFILE_COUNT 38u
#define UWROSV2_FLEXIV_OFFICIAL_RECORD_COUNT 80u
#define UWROSV2_FLEXIV_OFFICIAL_CONSTANT_COUNT 34u
#define UWROSV2_FLEXIV_ROUTE_COUNT 4915u
#define UWROSV2_FLEXIV_ROUTE_SAMPLE_COUNT 16u
#define UWROSV2_FLEXIV_FEEDBACK_ROUTE_COUNT 977u
#define UWROSV2_FLEXIV_COMMAND_ROUTE_COUNT 3938u
#define UWROSV2_FLEXIV_RT_OP_COUNT 0u
#define UWROSV2_FLEXIV_NATIVE_METHOD_COUNT 55u
#define UWROSV2_FLEXIV_AGP_HEADER_LEN 24u
#define UWROSV2_FLEXIV_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_FLEXIV_PROFILE_FOXY_HEAD_0_9_0 UINT32_C(1266375369)
#define UWROSV2_FLEXIV_PROFILE_FOXY_0_6_0 UINT32_C(1190304571)
#define UWROSV2_FLEXIV_PROFILE_FOXY_0_6_1 UINT32_C(1173526952)
#define UWROSV2_FLEXIV_PROFILE_FOXY_0_7_0 UINT32_C(1612016852)
#define UWROSV2_FLEXIV_PROFILE_FOXY_0_8_0 UINT32_C(3464912213)
#define UWROSV2_FLEXIV_PROFILE_FOXY_0_9_0 UINT32_C(3886624494)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_V1_HEAD_1_9_4 UINT32_C(1920793017)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_0_10_0 UINT32_C(2516920271)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_0_8_0 UINT32_C(1324895238)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_0_9_1 UINT32_C(3570721210)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_4_0 UINT32_C(1633839325)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_5_0 UINT32_C(1508325206)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_5_1 UINT32_C(1525102825)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_6_0 UINT32_C(3066256519)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_7_0 UINT32_C(2956307872)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_8_0 UINT32_C(353748297)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_9_0 UINT32_C(775460578)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_9_1 UINT32_C(792238197)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_9_3 UINT32_C(758682959)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_1_9_4 UINT32_C(708350102)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_2_0_0 UINT32_C(3154917560)
#define UWROSV2_FLEXIV_PROFILE_HUMBLE_2_1_0 UINT32_C(585670047)
#define UWROSV2_FLEXIV_PROFILE_JAZZY_V1_HEAD_1_9_4 UINT32_C(2661580080)
#define UWROSV2_FLEXIV_PROFILE_JAZZY_1_8_0 UINT32_C(3577699592)
#define UWROSV2_FLEXIV_PROFILE_JAZZY_1_9_0 UINT32_C(998109487)
#define UWROSV2_FLEXIV_PROFILE_JAZZY_1_9_1 UINT32_C(981331868)
#define UWROSV2_FLEXIV_PROFILE_JAZZY_1_9_3 UINT32_C(1014887106)
#define UWROSV2_FLEXIV_PROFILE_JAZZY_1_9_4 UINT32_C(930999011)
#define UWROSV2_FLEXIV_PROFILE_JAZZY_2_0_0 UINT32_C(1436092777)
#define UWROSV2_FLEXIV_PROFILE_JAZZY_2_1_0 UINT32_C(4005340290)
#define UWROSV2_FLEXIV_PROFILE_LYRICAL_V1_HEAD_1_9_4 UINT32_C(84290)
#define UWROSV2_FLEXIV_PROFILE_LYRICAL_1_9_4 UINT32_C(373838385)
#define UWROSV2_FLEXIV_PROFILE_MAIN_HEAD_0_10_0 UINT32_C(284276998)
#define UWROSV2_FLEXIV_PROFILE_NOETIC_0_10_0 UINT32_C(3574946932)
#define UWROSV2_FLEXIV_PROFILE_NOETIC_0_6_1 UINT32_C(1762553342)
#define UWROSV2_FLEXIV_PROFILE_NOETIC_0_7_0 UINT32_C(53611178)
#define UWROSV2_FLEXIV_PROFILE_NOETIC_0_8_0 UINT32_C(2634148287)
#define UWROSV2_FLEXIV_PROFILE_NOETIC_0_9_0 UINT32_C(3055860568)
#define UWROSV2_FLEXIV_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS UINT32_C(120001644)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT UINT32_C(190631043)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE UINT32_C(197772519)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE UINT32_C(233314272)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE UINT32_C(278190254)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 UINT32_C(330273489)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND UINT32_C(386927652)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED UINT32_C(400168000)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL UINT32_C(406361709)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE UINT32_C(444847766)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE UINT32_C(504552599)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST UINT32_C(584285883)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST UINT32_C(619031929)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE UINT32_C(674125851)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE UINT32_C(856739846)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT UINT32_C(946705105)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST UINT32_C(953873090)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND UINT32_C(962767339)
#define UWROSV2_FLEXIV_WIRE_TYPE_STD_MSGS_MSG_HEADER UINT32_C(1051438685)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST UINT32_C(1082430533)
#define UWROSV2_FLEXIV_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE UINT32_C(1127843338)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE UINT32_C(1358283133)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE UINT32_C(1385888647)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE UINT32_C(1403995258)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES UINT32_C(1457557399)
#define UWROSV2_FLEXIV_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY UINT32_C(1468727807)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT UINT32_C(1571244019)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND UINT32_C(1733319775)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE UINT32_C(1788634425)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST UINT32_C(1797818901)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS UINT32_C(1860562381)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT UINT32_C(1896446479)
#define UWROSV2_FLEXIV_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT UINT32_C(2062206021)
#define UWROSV2_FLEXIV_WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION UINT32_C(2076999440)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST UINT32_C(2078656193)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT UINT32_C(2159287147)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES UINT32_C(2162092298)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST UINT32_C(2164356777)
#define UWROSV2_FLEXIV_WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY UINT32_C(2170580265)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_MSG_MODE UINT32_C(2190926896)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH UINT32_C(2294980202)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE UINT32_C(2338475580)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK UINT32_C(2443909577)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND UINT32_C(2454548332)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST UINT32_C(2478991880)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST UINT32_C(2481692989)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE UINT32_C(2612483939)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL UINT32_C(2709551861)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE UINT32_C(2710083051)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST UINT32_C(2728878210)
#define UWROSV2_FLEXIV_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME UINT32_C(2749373673)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE UINT32_C(2792403301)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE UINT32_C(2793640100)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL UINT32_C(2814043129)
#define UWROSV2_FLEXIV_WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE UINT32_C(2818941008)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED UINT32_C(2848275800)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED UINT32_C(2868157576)
#define UWROSV2_FLEXIV_WIRE_TYPE_STD_MSGS_MSG_BOOL UINT32_C(2889004680)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK UINT32_C(2896592893)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL UINT32_C(2917857312)
#define UWROSV2_FLEXIV_WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST UINT32_C(2975255862)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL UINT32_C(3018271517)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE UINT32_C(3423280686)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS UINT32_C(3481344324)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE UINT32_C(3490289368)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL UINT32_C(3495628699)
#define UWROSV2_FLEXIV_WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE UINT32_C(3505427558)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION UINT32_C(3542516987)
#define UWROSV2_FLEXIV_WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO UINT32_C(3610239674)
#define UWROSV2_FLEXIV_WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM UINT32_C(3634546013)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE UINT32_C(3637406015)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES UINT32_C(3644633318)
#define UWROSV2_FLEXIV_WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY UINT32_C(3690838273)
#define UWROSV2_FLEXIV_WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT UINT32_C(3732943991)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS UINT32_C(3998284360)
#define UWROSV2_FLEXIV_WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID UINT32_C(4013926049)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK UINT32_C(4103074159)
#define UWROSV2_FLEXIV_WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK UINT32_C(4103457345)
#define UWROSV2_FLEXIV_WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST UINT32_C(4120596831)
#define UWROSV2_FLEXIV_WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST UINT32_C(4123542794)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED INT32_C(6)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED INT32_C(1)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED INT32_C(5)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING INT32_C(3)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING INT32_C(2)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED INT32_C(4)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN INT32_C(0)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED INT32_C(3)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE INT32_C(0)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED INT32_C(1)
#define UWROSV2_FLEXIV_CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID INT32_C(2)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED INT32_C(-5)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL INT32_C(-1)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS INT32_C(-2)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP INT32_C(-3)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED INT32_C(-4)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL INT32_C(0)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION INT32_C(5)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION INT32_C(4)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS INT32_C(1)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS INT32_C(2)
#define UWROSV2_FLEXIV_CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS INT32_C(3)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE INT32_C(0)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE INT32_C(9)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE INT32_C(3)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION INT32_C(5)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION INT32_C(6)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION INT32_C(7)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE INT32_C(10)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE INT32_C(8)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE INT32_C(2)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION INT32_C(4)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE INT32_C(1)
#define UWROSV2_FLEXIV_CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN INT32_C(-1)

#if defined(__wasm__)
# define U2ROS_FLEXIV_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.flexiv.v1"), import_name(name)))
#else
# define U2ROS_FLEXIV_IMPORT(name)
#endif
U2ROS_FLEXIV_IMPORT("version") uint32_t u2ros_flexiv_version(void);
U2ROS_FLEXIV_IMPORT("profile") uint32_t u2ros_flexiv_profile(void);
U2ROS_FLEXIV_IMPORT("wire.decode") uint32_t u2ros_flexiv_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_FLEXIV_IMPORT("wire.encode") uint32_t u2ros_flexiv_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_FLEXIV_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_FLEXIV_IO(name, symbol) U2ROS_FLEXIV_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_FLEXIV_IO("feedback.submit", u2ros_flexiv_feedback_submit);
U2ROS_FLEXIV_IO("feedback.take", u2ros_flexiv_feedback_take);
U2ROS_FLEXIV_IO("command.submit", u2ros_flexiv_command_submit);
U2ROS_FLEXIV_IO("command.result", u2ros_flexiv_command_result);
#undef U2ROS_FLEXIV_IO
#undef U2ROS_FLEXIV_IMPORT

static const uint8_t uwrosv2_flexiv_observation_template[6] = {
    0x00, 0x01, 0x00, 0x00, 0x06, 0x01
};

typedef struct {
    uint8_t pin;
    uint8_t state;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[9];
    size_t wire_size;
    size_t wire_positions[2];
} uwrosv2_flexiv_observation_t;

static inline void uwrosv2_flexiv_observation_init(uwrosv2_flexiv_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->pin = 6;
    rec->state = 1u;
}
static inline uwrosv2_flexiv_observation_t uwrosv2_flexiv_observation_sample(void) {
    uwrosv2_flexiv_observation_t rec;
    uwrosv2_flexiv_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_flexiv_observation_decode(const uint8_t *data, size_t size, uwrosv2_flexiv_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[2];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)1u, (size_t)0u },
    };
    uint64_t bits[2];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_flexiv_observation_layout, sizeof uwrosv2_flexiv_observation_layout / sizeof uwrosv2_flexiv_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->pin = (uint8_t)bits[0];
    out->state = (bits[1] != 0u) ? 1u : 0u;
    return 1;
}

static inline size_t uwrosv2_flexiv_observation_encode(const uwrosv2_flexiv_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_flexiv_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 1u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 5u;
    if (at1 > n || 1u > n - at1) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_flexiv_observation_template, n);
    {
        out[at0] = (uint8_t)(rec->pin);
    }
    {
        out[at1] = (uint8_t)(rec->state);
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_flexiv_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_flexiv_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_flexiv_client_t;

static inline uwrosv2_flexiv_client_t uwrosv2_flexiv_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_flexiv_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_flexiv_client_version(void) { return u2ros_flexiv_version(); }
static inline uint32_t uwrosv2_flexiv_client_profile(void) { return u2ros_flexiv_profile(); }

static inline uint32_t uwrosv2_flexiv_client_encode_wire_at(const uwrosv2_flexiv_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_flexiv_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_flexiv_client_decode_wire_at(const uwrosv2_flexiv_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_flexiv_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_flexiv_client_feedback_submit_at(const uwrosv2_flexiv_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_flexiv_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_flexiv_client_feedback_take_at(const uwrosv2_flexiv_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_flexiv_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_flexiv_client_command_submit_at(const uwrosv2_flexiv_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_flexiv_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_flexiv_client_command_result_at(const uwrosv2_flexiv_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_flexiv_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_flexiv_client_encode_wire(const uwrosv2_flexiv_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_FLEXIV_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_flexiv_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_flexiv_client_decode_wire(const uwrosv2_flexiv_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_FLEXIV_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_flexiv_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_flexiv_client_feedback_submit(const uwrosv2_flexiv_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_flexiv_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_flexiv_client_feedback_take(const uwrosv2_flexiv_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_flexiv_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_flexiv_client_command_submit(const uwrosv2_flexiv_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_flexiv_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_flexiv_client_command_result(const uwrosv2_flexiv_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_flexiv_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_flexiv_client_submit_command_seq(const uwrosv2_flexiv_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_flexiv_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_flexiv_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_flexiv_client_submit_feedback_seq(const uwrosv2_flexiv_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_flexiv_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_flexiv_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_flexiv_client_encode_observation_wire(const uwrosv2_flexiv_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_flexiv_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[9];
    size_t rlen = uwrosv2_flexiv_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_flexiv_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_flexiv_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_flexiv_has_official_record(const char *name) {
    static const char *const chunks[2] = {
        ",action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/msg/GoalStatusArray,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,control_msgs/action/FollowJointTrajectory_Feedback,control_msgs/action/FollowJointTrajectory_FeedbackMessage,control_msgs/action/FollowJointTrajectory_GetResult_Request,control_msgs/action/FollowJointTrajectory_GetResult_Response,control_msgs/action/FollowJointTrajectory_Goal,control_msgs/action/FollowJointTrajectory_Result,control_msgs/action/FollowJointTrajectory_SendGoal_Request,control_msgs/action/FollowJointTrajectory_SendGoal_Response,control_msgs/action/GripperCommand_Feedback,control_msgs/action/GripperCommand_FeedbackMessage,control_msgs/action/GripperCommand_GetResult_Request,control_msgs/action/GripperCommand_GetResult_Response,control_msgs/action/GripperCommand_Goal,control_msgs/action/GripperCommand_Result,control_msgs/action/GripperCommand_SendGoal_Request,control_msgs/action/GripperCommand_SendGoal_Response,control_msgs/msg/GripperCommand,control_msgs/msg/JointComponentTolerance,control_msgs/msg/JointTolerance,control_msgs/msg/JointTrajectoryControllerState,control_msgs/srv/QueryTrajectoryState_Request,control_msgs/srv/QueryTrajectoryState_Response,flexiv_msgs/action/Grasp_Feedback,flexiv_msgs/action/Grasp_FeedbackMessage,flexiv_msgs/action/Grasp_GetResult_Request,flexiv_msgs/action/Grasp_GetResult_Response,flexiv_msgs/action/Grasp_Goal,flexiv_msgs/action/Grasp_Result,flexiv_msgs/action/Grasp_SendGoal_Request,flexiv_msgs/action/Grasp_SendGoal_Response,flexiv_msgs/action/Move_Feedback,flexiv_msgs/action/Move_FeedbackMessage,flexiv_msgs/action/Move_GetResult_Request,flexiv_msgs/action/Move_GetResult_Response,flexiv_msgs/action/Move_Goal,",
        ",flexiv_msgs/action/Move_Result,flexiv_msgs/action/Move_SendGoal_Request,flexiv_msgs/action/Move_SendGoal_Response,flexiv_msgs/msg/Digital,flexiv_msgs/msg/GPIOStates,flexiv_msgs/msg/JointPosVel,flexiv_msgs/msg/Mode,flexiv_msgs/msg/RobotStates,flexiv_rdk/msg/CartesianCommand,flexiv_rdk/msg/CartesianCommands,flexiv_rdk/msg/JointPositionCommand,flexiv_rdk/msg/JointPositionCommands,flexiv_rdk/msg/JointTorqueCommand,flexiv_rdk/msg/JointTorqueCommands,flexiv_rdk/msg/RobotState,flexiv_rdk/msg/RobotStates,flexiv_rdk/srv/Invoke_Request,flexiv_rdk/srv/Invoke_Response,geometry_msgs/msg/Point,geometry_msgs/msg/Pose,geometry_msgs/msg/PoseStamped,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Transform,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,geometry_msgs/msg/Vector3,geometry_msgs/msg/Wrench,geometry_msgs/msg/WrenchStamped,sensor_msgs/msg/JointState,std_msgs/msg/Bool,std_msgs/msg/Header,std_srvs/srv/Trigger_Request,std_srvs/srv/Trigger_Response,trajectory_msgs/msg/JointTrajectory,trajectory_msgs/msg/JointTrajectoryPoint,trajectory_msgs/msg/MultiDOFJointTrajectory,trajectory_msgs/msg/MultiDOFJointTrajectoryPoint,unique_identifier_msgs/msg/UUID,"
    };
    return uwrosv2_flexiv_chunk_contains(chunks, 2u, name);
}

static inline int uwrosv2_flexiv_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,"
    };
    return uwrosv2_flexiv_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_flexiv_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/dynamic_joint_states,/external_wrench_in_base_broadcaster/external_wrench_in_base,/external_wrench_in_tcp_broadcaster/external_wrench_in_tcp,/force_torque_sensor_broadcaster/wrench,/joint_states,/rdk/getRobotStates,"
    };
    static const char *const cmd_chunks[1] = {
        ",/rizon_arm_controller/follow_joint_trajectory/_action/get_result,/rdk/Gripper/getGripperStates,/rdk/Gripper/grasp,/rdk/Gripper/move,/rdk/Gripper/stop,/rdk/Model/getCoriolisForce,"
    };
    if (uwrosv2_flexiv_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_flexiv_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_flexiv_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_flexiv_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_flexiv_agp_page_t;

static inline size_t uwrosv2_flexiv_agp_encode_page(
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

static inline int uwrosv2_flexiv_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_flexiv_agp_page_t *out) {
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

/* Vendor Domain SDK: Flexiv Rizon RDK C++ / ROS 2 SDK (7 DOF @ 1000 Hz) */
#define UWROSV2_FLEXIV_DOMAIN_DOF 7u
#define UWROSV2_FLEXIV_DOMAIN_CONTROL_HZ 1000u
#define UWROSV2_FLEXIV_FLEXIV_MODE_IDLE INT32_C(0)
#define UWROSV2_FLEXIV_FLEXIV_MODE_RT_JOINT_POSITION INT32_C(1)
#define UWROSV2_FLEXIV_FLEXIV_MODE_RT_JOINT_TORQUE INT32_C(2)
#define UWROSV2_FLEXIV_FLEXIV_MODE_NRT_CARTESIAN INT32_C(4)
#define UWROSV2_FLEXIV_FLEXIV_MODE_NRT_PLAN_EXEC INT32_C(5)
#define UWROSV2_FLEXIV_FLEXIV_GRIPPER_MOVE INT32_C(1)
#define UWROSV2_FLEXIV_FLEXIV_GRIPPER_GRASP INT32_C(2)
#define UWROSV2_FLEXIV_FLEXIV_FAULT_NONE INT32_C(0)

static inline void uwrosv2_flexiv_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_flexiv_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* FlexivOperationalModeCmd: Flexiv RDK SetMode, Enable, and ClearFault command */
typedef struct {
    int32_t rdk_mode_code; /* enum [0..7] */
    int32_t enable_drive_bit; /* bool [0..1] */
    int32_t clear_fault_bit; /* bool [0..1] */
    int32_t plan_index_id; /* id [0..255] */
    int32_t watchdog_ms; /* ms [1..2000] */
} uwrosv2_flexiv_flexiv_operational_mode_cmd_t;
static inline uwrosv2_flexiv_flexiv_operational_mode_cmd_t uwrosv2_flexiv_flexiv_operational_mode_cmd_sample(void) {
    uwrosv2_flexiv_flexiv_operational_mode_cmd_t r = { INT32_C(2), INT32_C(1), INT32_C(1), INT32_C(0), INT32_C(100) };
    return r;
}
static inline int uwrosv2_flexiv_flexiv_operational_mode_cmd_validate(const uwrosv2_flexiv_flexiv_operational_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->rdk_mode_code < INT32_C(0) || r->rdk_mode_code > INT32_C(7)) return 0;
    if (r->enable_drive_bit < INT32_C(0) || r->enable_drive_bit > INT32_C(1)) return 0;
    if (r->clear_fault_bit < INT32_C(0) || r->clear_fault_bit > INT32_C(1)) return 0;
    if (r->plan_index_id < INT32_C(0) || r->plan_index_id > INT32_C(255)) return 0;
    if (r->watchdog_ms < INT32_C(1) || r->watchdog_ms > INT32_C(2000)) return 0;
    return 1;
}
static inline size_t uwrosv2_flexiv_flexiv_operational_mode_cmd_encode(const uwrosv2_flexiv_flexiv_operational_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_flexiv_flexiv_operational_mode_cmd_validate(r)) return 0u;
    uwrosv2_flexiv_put_i32_le(out, INT32_C(1464994817));
    uwrosv2_flexiv_put_i32_le(out + 4u, r->rdk_mode_code);
    uwrosv2_flexiv_put_i32_le(out + 8u, r->enable_drive_bit);
    uwrosv2_flexiv_put_i32_le(out + 12u, r->clear_fault_bit);
    uwrosv2_flexiv_put_i32_le(out + 16u, r->plan_index_id);
    uwrosv2_flexiv_put_i32_le(out + 20u, r->watchdog_ms);
    return 24u;
}
static inline int uwrosv2_flexiv_flexiv_operational_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_flexiv_flexiv_operational_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_flexiv_get_i32_le(data) != INT32_C(1464994817)) return 0;
    out->rdk_mode_code = uwrosv2_flexiv_get_i32_le(data + 4u);
    out->enable_drive_bit = uwrosv2_flexiv_get_i32_le(data + 8u);
    out->clear_fault_bit = uwrosv2_flexiv_get_i32_le(data + 12u);
    out->plan_index_id = uwrosv2_flexiv_get_i32_le(data + 16u);
    out->watchdog_ms = uwrosv2_flexiv_get_i32_le(data + 20u);
    return uwrosv2_flexiv_flexiv_operational_mode_cmd_validate(out);
}

/* FlexivRtJointTorqueCmd: 1kHz Flexiv RDK StreamJointTorque / StreamJointPosition */
typedef struct {
    int32_t control_mode_code; /* enum [1..3] */
    int32_t axis_index; /* joint [0..6] */
    int32_t pos_q_mrad; /* mrad [-3142..3142] */
    int32_t torque_mnm; /* mNm [-120000..120000] */
    int32_t max_vel_mrad_s; /* mrad/s [50..4000] */
} uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t;
static inline uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_sample(void) {
    uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t r = { INT32_C(2), INT32_C(3), INT32_C(400), INT32_C(6500), INT32_C(1500) };
    return r;
}
static inline int uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_validate(const uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t *r) {
    if (!r) return 0;
    if (r->control_mode_code < INT32_C(1) || r->control_mode_code > INT32_C(3)) return 0;
    if (r->axis_index < INT32_C(0) || r->axis_index > INT32_C(6)) return 0;
    if (r->pos_q_mrad < INT32_C(-3142) || r->pos_q_mrad > INT32_C(3142)) return 0;
    if (r->torque_mnm < INT32_C(-120000) || r->torque_mnm > INT32_C(120000)) return 0;
    if (r->max_vel_mrad_s < INT32_C(50) || r->max_vel_mrad_s > INT32_C(4000)) return 0;
    return 1;
}
static inline size_t uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_encode(const uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_validate(r)) return 0u;
    uwrosv2_flexiv_put_i32_le(out, INT32_C(1464994818));
    uwrosv2_flexiv_put_i32_le(out + 4u, r->control_mode_code);
    uwrosv2_flexiv_put_i32_le(out + 8u, r->axis_index);
    uwrosv2_flexiv_put_i32_le(out + 12u, r->pos_q_mrad);
    uwrosv2_flexiv_put_i32_le(out + 16u, r->torque_mnm);
    uwrosv2_flexiv_put_i32_le(out + 20u, r->max_vel_mrad_s);
    return 24u;
}
static inline int uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_decode(const uint8_t *data, size_t len, uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_flexiv_get_i32_le(data) != INT32_C(1464994818)) return 0;
    out->control_mode_code = uwrosv2_flexiv_get_i32_le(data + 4u);
    out->axis_index = uwrosv2_flexiv_get_i32_le(data + 8u);
    out->pos_q_mrad = uwrosv2_flexiv_get_i32_le(data + 12u);
    out->torque_mnm = uwrosv2_flexiv_get_i32_le(data + 16u);
    out->max_vel_mrad_s = uwrosv2_flexiv_get_i32_le(data + 20u);
    return uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_validate(out);
}

/* FlexivCartesianImpedanceCmd: Flexiv RDK Cartesian impedance stiffness and Gripper command */
typedef struct {
    int32_t gripper_op_code; /* enum [0..3] */
    int32_t width_um; /* um [0..100000] */
    int32_t force_limit_mn; /* mN [1000..60000] */
    int32_t trans_stiff_n_m; /* N/m [100..10000] */
    int32_t do_port_mask; /* mask [0..65535] */
} uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t;
static inline uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_sample(void) {
    uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t r = { INT32_C(2), INT32_C(42000), INT32_C(25000), INT32_C(2500), INT32_C(1) };
    return r;
}
static inline int uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_validate(const uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t *r) {
    if (!r) return 0;
    if (r->gripper_op_code < INT32_C(0) || r->gripper_op_code > INT32_C(3)) return 0;
    if (r->width_um < INT32_C(0) || r->width_um > INT32_C(100000)) return 0;
    if (r->force_limit_mn < INT32_C(1000) || r->force_limit_mn > INT32_C(60000)) return 0;
    if (r->trans_stiff_n_m < INT32_C(100) || r->trans_stiff_n_m > INT32_C(10000)) return 0;
    if (r->do_port_mask < INT32_C(0) || r->do_port_mask > INT32_C(65535)) return 0;
    return 1;
}
static inline size_t uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_encode(const uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_validate(r)) return 0u;
    uwrosv2_flexiv_put_i32_le(out, INT32_C(1464994819));
    uwrosv2_flexiv_put_i32_le(out + 4u, r->gripper_op_code);
    uwrosv2_flexiv_put_i32_le(out + 8u, r->width_um);
    uwrosv2_flexiv_put_i32_le(out + 12u, r->force_limit_mn);
    uwrosv2_flexiv_put_i32_le(out + 16u, r->trans_stiff_n_m);
    uwrosv2_flexiv_put_i32_le(out + 20u, r->do_port_mask);
    return 24u;
}
static inline int uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_decode(const uint8_t *data, size_t len, uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_flexiv_get_i32_le(data) != INT32_C(1464994819)) return 0;
    out->gripper_op_code = uwrosv2_flexiv_get_i32_le(data + 4u);
    out->width_um = uwrosv2_flexiv_get_i32_le(data + 8u);
    out->force_limit_mn = uwrosv2_flexiv_get_i32_le(data + 12u);
    out->trans_stiff_n_m = uwrosv2_flexiv_get_i32_le(data + 16u);
    out->do_port_mask = uwrosv2_flexiv_get_i32_le(data + 20u);
    return uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_validate(out);
}

/* FlexivRobotStatesTelemetry: Flexiv RDK RobotStates, digital IO, and external wrench telemetry */
typedef struct {
    int32_t rdk_mode_code; /* enum [0..7] */
    int32_t fault_state_bit; /* bool [0..1] */
    int32_t joint_q_mrad; /* mrad [-3142..3142] */
    int32_t ext_force_mn; /* mN [-200000..200000] */
    int32_t digital_in_mask; /* mask [0..65535] */
} uwrosv2_flexiv_flexiv_robot_states_telemetry_t;
static inline uwrosv2_flexiv_flexiv_robot_states_telemetry_t uwrosv2_flexiv_flexiv_robot_states_telemetry_sample(void) {
    uwrosv2_flexiv_flexiv_robot_states_telemetry_t r = { INT32_C(2), INT32_C(0), INT32_C(398), INT32_C(1250), INT32_C(5) };
    return r;
}
static inline int uwrosv2_flexiv_flexiv_robot_states_telemetry_validate(const uwrosv2_flexiv_flexiv_robot_states_telemetry_t *r) {
    if (!r) return 0;
    if (r->rdk_mode_code < INT32_C(0) || r->rdk_mode_code > INT32_C(7)) return 0;
    if (r->fault_state_bit < INT32_C(0) || r->fault_state_bit > INT32_C(1)) return 0;
    if (r->joint_q_mrad < INT32_C(-3142) || r->joint_q_mrad > INT32_C(3142)) return 0;
    if (r->ext_force_mn < INT32_C(-200000) || r->ext_force_mn > INT32_C(200000)) return 0;
    if (r->digital_in_mask < INT32_C(0) || r->digital_in_mask > INT32_C(65535)) return 0;
    return 1;
}
static inline size_t uwrosv2_flexiv_flexiv_robot_states_telemetry_encode(const uwrosv2_flexiv_flexiv_robot_states_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_flexiv_flexiv_robot_states_telemetry_validate(r)) return 0u;
    uwrosv2_flexiv_put_i32_le(out, INT32_C(1464994820));
    uwrosv2_flexiv_put_i32_le(out + 4u, r->rdk_mode_code);
    uwrosv2_flexiv_put_i32_le(out + 8u, r->fault_state_bit);
    uwrosv2_flexiv_put_i32_le(out + 12u, r->joint_q_mrad);
    uwrosv2_flexiv_put_i32_le(out + 16u, r->ext_force_mn);
    uwrosv2_flexiv_put_i32_le(out + 20u, r->digital_in_mask);
    return 24u;
}
static inline int uwrosv2_flexiv_flexiv_robot_states_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_flexiv_flexiv_robot_states_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_flexiv_get_i32_le(data) != INT32_C(1464994820)) return 0;
    out->rdk_mode_code = uwrosv2_flexiv_get_i32_le(data + 4u);
    out->fault_state_bit = uwrosv2_flexiv_get_i32_le(data + 8u);
    out->joint_q_mrad = uwrosv2_flexiv_get_i32_le(data + 12u);
    out->ext_force_mn = uwrosv2_flexiv_get_i32_le(data + 16u);
    out->digital_in_mask = uwrosv2_flexiv_get_i32_le(data + 20u);
    return uwrosv2_flexiv_flexiv_robot_states_telemetry_validate(out);
}

/* FlexivModeLifecycleClient: Clear Flexiv faults, enable drives, and switch RDK operational mode (flexiv::rdk::Robot::Enable / SetMode / ClearFault) */
typedef struct {
    uwrosv2_flexiv_client_t *client;
    uint64_t next_seq;
} uwrosv2_flexiv_flexiv_mode_lifecycle_client_t;
static inline uwrosv2_flexiv_flexiv_mode_lifecycle_client_t uwrosv2_flexiv_flexiv_mode_lifecycle_client_init(uwrosv2_flexiv_client_t *client) {
    uwrosv2_flexiv_flexiv_mode_lifecycle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_flexiv_flexiv_mode_lifecycle_client_enable_and_set_rdk_mode(uwrosv2_flexiv_flexiv_mode_lifecycle_client_t *s, const uwrosv2_flexiv_flexiv_operational_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_flexiv_flexiv_operational_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_flexiv_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FlexivRtTorqueMotionClient: Stream 1kHz 7-DOF joint torque or position setpoints (flexiv::rdk::Robot::StreamJointTorque) */
typedef struct {
    uwrosv2_flexiv_client_t *client;
    uint64_t next_seq;
} uwrosv2_flexiv_flexiv_rt_torque_motion_client_t;
static inline uwrosv2_flexiv_flexiv_rt_torque_motion_client_t uwrosv2_flexiv_flexiv_rt_torque_motion_client_init(uwrosv2_flexiv_client_t *client) {
    uwrosv2_flexiv_flexiv_rt_torque_motion_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_flexiv_flexiv_rt_torque_motion_client_stream_joint_torque_command(uwrosv2_flexiv_flexiv_rt_torque_motion_client_t *s, const uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_flexiv_flexiv_rt_joint_torque_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_flexiv_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FlexivCartesianGripperClient: Command Cartesian impedance stiffness and Grav/Robotiq gripper (flexiv::rdk::Gripper::Grasp / Robot::SetCartesianImpedance) */
typedef struct {
    uwrosv2_flexiv_client_t *client;
    uint64_t next_seq;
} uwrosv2_flexiv_flexiv_cartesian_gripper_client_t;
static inline uwrosv2_flexiv_flexiv_cartesian_gripper_client_t uwrosv2_flexiv_flexiv_cartesian_gripper_client_init(uwrosv2_flexiv_client_t *client) {
    uwrosv2_flexiv_flexiv_cartesian_gripper_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_flexiv_flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper(uwrosv2_flexiv_flexiv_cartesian_gripper_client_t *s, const uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_flexiv_flexiv_cartesian_impedance_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_flexiv_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* FlexivRobotStatesClient: Monitor RDK joint state, external wrench, and digital IO state (flexiv_msgs::msg::Digital / flexiv::rdk::RobotStates) */
typedef struct {
    uwrosv2_flexiv_client_t *client;
    uint64_t next_seq;
} uwrosv2_flexiv_flexiv_robot_states_client_t;
static inline uwrosv2_flexiv_flexiv_robot_states_client_t uwrosv2_flexiv_flexiv_robot_states_client_init(uwrosv2_flexiv_client_t *client) {
    uwrosv2_flexiv_flexiv_robot_states_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_flexiv_flexiv_robot_states_client_decode_robot_states_and_digital_io(uwrosv2_flexiv_flexiv_robot_states_client_t *s, const uwrosv2_flexiv_flexiv_robot_states_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_flexiv_flexiv_robot_states_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_flexiv_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (55) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_FLEXIV_NATIVE_GROUP_COUNT 1u
#define UWROSV2_FLEXIV_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_FLEXIV_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_FLEXIV_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_FLEXIV_MUJOCO_MODEL "scene.xml"
#define UWROSV2_FLEXIV_MUJOCO_JOINT "joint1"
#define UWROSV2_FLEXIV_MUJOCO_ACTUATOR "joint1"
#define UWROSV2_FLEXIV_MUJOCO_ACTUATION "actuator"
#define UWROSV2_FLEXIV_MUJOCO_NQ 7u
#define UWROSV2_FLEXIV_MUJOCO_NV 7u
#define UWROSV2_FLEXIV_MUJOCO_NU 7u
#define UWROSV2_FLEXIV_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_FLEXIV_MUJOCO_DIRECT_POS_URAD INT64_C(144024)

static inline int uwrosv2_flexiv_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 30u) return 0;
    static const uint16_t slots[] = {
        0, 31, 21, 3, 45, 54, 0, 1, 38, 0, 0, 27, 0, 22, 0, 0,
        0, 0, 0, 0, 32, 42, 0, 0, 0, 35, 20, 18, 25, 0, 4, 47,
        23, 0, 0, 0, 0, 0, 0, 51, 0, 15, 0, 49, 0, 17, 0, 0,
        0, 36, 48, 19, 0, 0, 0, 52, 0, 0, 26, 0, 0, 0, 0, 0,
        0, 11, 0, 5, 33, 34, 43, 50, 0, 6, 30, 39, 16, 2, 0, 0,
        0, 29, 0, 0, 40, 0, 0, 14, 24, 28, 0, 0, 0, 37, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 44, 13, 0, 0, 0, 0, 0, 0, 0,
        9, 10, 41, 0, 0, 8, 55, 0, 0, 0, 53, 0, 0, 7, 12, 46,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "Gripper.getGripperStates", 24u },
        { "Gripper.grasp", 13u },
        { "Gripper.move", 12u },
        { "Gripper.stop", 12u },
        { "Model.getCoriolisForce", 22u },
        { "Model.getCoriolisMatrix", 23u },
        { "Model.getGravityForce", 21u },
        { "Model.getJacobian", 17u },
        { "Model.getJacobianDot", 20u },
        { "Model.getMassMatrix", 19u },
        { "Model.reload", 12u },
        { "Model.update", 12u },
        { "Robot.clearFault", 16u },
        { "Robot.connect", 13u },
        { "Robot.disconnect", 16u },
        { "Robot.enable", 12u },
        { "Robot.executePlan", 17u },
        { "Robot.executePrimitive", 22u },
        { "Robot.getGlobalVariables", 24u },
        { "Robot.getMode", 13u },
        { "Robot.getPlanInfo", 17u },
        { "Robot.getPlanNameList", 21u },
        { "Robot.getPrimitiveStates", 24u },
        { "Robot.info", 10u },
        { "Robot.isBusy", 12u },
        { "Robot.isConnected", 17u },
        { "Robot.isEnablingButtonPressed", 29u },
        { "Robot.isEstopReleased", 21u },
        { "Robot.isFault", 13u },
        { "Robot.isOperational", 19u },
        { "Robot.isRecoveryState", 21u },
        { "Robot.isStopped", 15u },
        { "Robot.pausePlan", 15u },
        { "Robot.readDigitalInput", 22u },
        { "Robot.resetCartesianStiffness", 29u },
        { "Robot.resetMaxContactWrench", 27u },
        { "Robot.resetNullSpacePosture", 27u },
        { "Robot.runAutoRecovery", 21u },
        { "Robot.sendCartesianMotionForce", 30u },
        { "Robot.sendJointPosition", 23u },
        { "Robot.setCartesianStiffness", 27u },
        { "Robot.setForceControlAxis", 25u },
        { "Robot.setForceControlFrame", 26u },
        { "Robot.setGlobalVariables", 24u },
        { "Robot.setMaxContactWrench", 25u },
        { "Robot.setMode", 13u },
        { "Robot.setNullSpacePosture", 25u },
        { "Robot.setPassiveForceControl", 28u },
        { "Robot.stop", 10u },
        { "Robot.switchTcp", 15u },
        { "Robot.writeDigitalOutput", 24u },
        { "getRobotStates", 14u },
        { "streamCartesianMotionForce", 26u },
        { "streamJointPosition", 19u },
        { "streamJointTorque", 17u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 3u; ++i) {
        const uint16_t slot = slots[(h + i) & 127u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_flexiv_has_native_method(const char *name) {
    return name && uwrosv2_flexiv_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_flexiv_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",flexiv_rdk,"
    };
    return uwrosv2_flexiv_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_flexiv_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_flexiv_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_flexiv_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_flexiv_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_flexiv_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_flexiv_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_flexiv_put_u64_le(out, seq);
    uwrosv2_flexiv_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_flexiv_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_flexiv_put_u64_le(out + 256u, abits);
    uwrosv2_flexiv_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_flexiv_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_flexiv_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_flexiv_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_flexiv_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
