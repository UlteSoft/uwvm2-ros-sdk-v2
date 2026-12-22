/** Public abb Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_ABB_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.abb.v1"
#define UWROSV2_ABB_DEFAULT_VERSION UINT32_C(1280)
#define UWROSV2_ABB_DEFAULT_PROFILE_ID UINT32_C(66756009)
#define UWROSV2_ABB_HAS_PROFILE 1
#define UWROSV2_ABB_HAS_RT 0
#define UWROSV2_ABB_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_ABB_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_ABB_WIRE_TYPE_COUNT 3u
#define UWROSV2_ABB_PROFILE_COUNT 2u
#define UWROSV2_ABB_OFFICIAL_RECORD_COUNT 139u
#define UWROSV2_ABB_OFFICIAL_CONSTANT_COUNT 127u
#define UWROSV2_ABB_ROUTE_COUNT 6u
#define UWROSV2_ABB_ROUTE_SAMPLE_COUNT 6u
#define UWROSV2_ABB_FEEDBACK_ROUTE_COUNT 2u
#define UWROSV2_ABB_COMMAND_ROUTE_COUNT 4u
#define UWROSV2_ABB_RT_OP_COUNT 0u
#define UWROSV2_ABB_NATIVE_METHOD_COUNT 286u
#define UWROSV2_ABB_AGP_HEADER_LEN 24u
#define UWROSV2_ABB_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_ABB_PROFILE_ABB_ROBOT_DRIVER_0_5_0 UINT32_C(66756009)
#define UWROSV2_ABB_PROFILE_ABB_ROS2_1_0_0 UINT32_C(1147717684)
#define UWROSV2_ABB_WIRE_TYPE_ABB_RAPID_MSGS_POS UINT32_C(1)
#define UWROSV2_ABB_WIRE_TYPE_ABB_RAPID_MSGS_ORIENT UINT32_C(2)
#define UWROSV2_ABB_WIRE_TYPE_ABB_RAPID_MSGS_POSE UINT32_C(3)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING INT32_C(4)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE INT32_C(4)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE INT32_C(5)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE INT32_C(4)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP INT32_C(5)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM INT32_C(6)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM INT32_C(7)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE INT32_C(4)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO INT32_C(5)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN INT32_C(6)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT INT32_C(7)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1 INT32_C(8)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2 INT32_C(9)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1 INT32_C(10)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2 INT32_C(11)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1 INT32_C(12)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2 INT32_C(13)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1 INT32_C(14)
#define UWROSV2_ABB_CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2 INT32_C(15)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED INT32_C(4)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED INT32_C(5)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS ""
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY "Server is busy"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY INT32_C(1001)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME "Filename is empty"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME INT32_C(2001)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME "Signal name is empty"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME INT32_C(2002)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME "RAPID task name is empty"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME INT32_C(2003)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME "RAPID module name is empty"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME INT32_C(2004)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME "RAPID symbol name is empty"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME INT32_C(2005)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE "Robot controller is not in AUTO mode"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE INT32_C(3001)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF "Motors are off"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF INT32_C(3002)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON "Motors are on"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON INT32_C(3003)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED "RAPID has not been stopped"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED INT32_C(3004)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING "RAPID is not running"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING INT32_C(3005)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING "No runtime states received for any StateMachine Add-In instance"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING INT32_C(4001)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK "RAPID task not found among known StateMachine Add-In instances"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK INT32_C(4002)
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED "StateMachine Add-In instance has not been initialized"
#define UWROSV2_ABB_CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED INT32_C(4003)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE INT32_C(4)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED INT32_C(4)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED INT32_C(5)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION INT32_C(4)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03 INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02 INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0 INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1 INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN INT32_C(2)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL INT32_C(3)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE INT32_C(0)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING INT32_C(1)
#define UWROSV2_ABB_CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED INT32_C(2)

#if defined(__wasm__)
# define U2ROS_ABB_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.abb.v1"), import_name(name)))
#else
# define U2ROS_ABB_IMPORT(name)
#endif
U2ROS_ABB_IMPORT("version") uint32_t u2ros_abb_version(void);
U2ROS_ABB_IMPORT("profile") uint32_t u2ros_abb_profile(void);
U2ROS_ABB_IMPORT("wire.decode") uint32_t u2ros_abb_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_ABB_IMPORT("wire.encode") uint32_t u2ros_abb_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_ABB_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_ABB_IO(name, symbol) U2ROS_ABB_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_ABB_IO("feedback.submit", u2ros_abb_feedback_submit);
U2ROS_ABB_IO("feedback.take", u2ros_abb_feedback_take);
U2ROS_ABB_IO("command.submit", u2ros_abb_command_submit);
U2ROS_ABB_IO("command.result", u2ros_abb_command_result);
#undef U2ROS_ABB_IO
#undef U2ROS_ABB_IMPORT

static const uint8_t uwrosv2_abb_observation_template[12] = {
    0x00, 0x00, 0x48, 0x41, 0x00, 0x00, 0x30, 0xc0, 0x00, 0x00, 0x00, 0x3f
};

typedef struct {
    float x;
    float y;
    float z;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[12];
    size_t wire_size;
    size_t wire_positions[3];
} uwrosv2_abb_observation_t;

static inline void uwrosv2_abb_observation_init(uwrosv2_abb_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->x = 12.5f;
    rec->y = -2.75f;
    rec->z = 0.5f;
}
static inline uwrosv2_abb_observation_t uwrosv2_abb_observation_sample(void) {
    uwrosv2_abb_observation_t rec;
    uwrosv2_abb_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_abb_observation_decode(const uint8_t *data, size_t size, uwrosv2_abb_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[3];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)1u, (size_t)0u },
        { (size_t)2u, (size_t)0u },
    };
    uint64_t bits[3];
    if (!uwrosv2_obs_project_batch_at(data, size, 0u, uwrosv2_abb_observation_layout, sizeof uwrosv2_abb_observation_layout / sizeof uwrosv2_abb_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->x, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->y, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[2]; memcpy(&out->z, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_abb_observation_encode(const uwrosv2_abb_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_abb_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 0u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 4u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 8u;
    if (at2 > n || 4u > n - at2) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_abb_observation_template, n);
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->x), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->y), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->z), 4);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at2]), &_bits, 4u);
        #else
        (&(out[at2]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at2]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at2]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at2]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_abb_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_abb_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_abb_client_t;

static inline uwrosv2_abb_client_t uwrosv2_abb_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_abb_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_abb_client_version(void) { return u2ros_abb_version(); }
static inline uint32_t uwrosv2_abb_client_profile(void) { return u2ros_abb_profile(); }

static inline uint32_t uwrosv2_abb_client_encode_wire_at(const uwrosv2_abb_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_abb_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_abb_client_decode_wire_at(const uwrosv2_abb_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_abb_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_abb_client_feedback_submit_at(const uwrosv2_abb_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_abb_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_abb_client_feedback_take_at(const uwrosv2_abb_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_abb_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_abb_client_command_submit_at(const uwrosv2_abb_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_abb_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_abb_client_command_result_at(const uwrosv2_abb_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_abb_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_abb_client_encode_wire(const uwrosv2_abb_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_ABB_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_abb_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_abb_client_decode_wire(const uwrosv2_abb_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_ABB_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_abb_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_abb_client_feedback_submit(const uwrosv2_abb_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_abb_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_abb_client_feedback_take(const uwrosv2_abb_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_abb_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_abb_client_command_submit(const uwrosv2_abb_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_abb_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_abb_client_command_result(const uwrosv2_abb_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_abb_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_abb_client_submit_command_seq(const uwrosv2_abb_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_abb_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_abb_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_abb_client_submit_feedback_seq(const uwrosv2_abb_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_abb_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_abb_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_abb_client_encode_observation_wire(const uwrosv2_abb_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_abb_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[12];
    size_t rlen = uwrosv2_abb_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_abb_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_abb_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_abb_has_official_record(const char *name) {
    static const char *const chunks[3] = {
        ",std_msgs/Header,abb_egm_msgs/EGMChannelState,abb_egm_msgs/EGMState,abb_rapid_msgs/ConfData,abb_rapid_msgs/ExtJoint,abb_rapid_msgs/RobJoint,abb_rapid_msgs/JointTarget,abb_rapid_msgs/Pos,abb_rapid_msgs/Orient,abb_rapid_msgs/LoadData,abb_rapid_msgs/Pose,abb_rapid_msgs/RobTarget,abb_rapid_msgs/ToolData,abb_rapid_msgs/WObjData,abb_rapid_sm_addin_msgs/EGMActivateSettings,abb_rapid_sm_addin_msgs/EGMRunSettings,abb_rapid_sm_addin_msgs/EGMSetupSettings,abb_rapid_sm_addin_msgs/EGMStopSettings,abb_rapid_sm_addin_msgs/EGMSettings,abb_rapid_sm_addin_msgs/StateMachineState,abb_rapid_sm_addin_msgs/RuntimeState,abb_rapid_sm_addin_msgs/GetEGMSettingsRequest,abb_rapid_sm_addin_msgs/GetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetEGMSettingsRequest,abb_rapid_sm_addin_msgs/SetEGMSettingsResponse,abb_rapid_sm_addin_msgs/SetRAPIDRoutineRequest,abb_rapid_sm_addin_msgs/SetRAPIDRoutineResponse,abb_rapid_sm_addin_msgs/SetSGCommandRequest,abb_rapid_sm_addin_msgs/SetSGCommandResponse,abb_robot_msgs/MechanicalUnitState,abb_robot_msgs/RAPIDSymbolPath,abb_robot_msgs/RAPIDTaskState,abb_robot_msgs/ServiceResponses,abb_robot_msgs/SystemState,abb_robot_msgs/GetFileContentsRequest,abb_robot_msgs/GetFileContentsResponse,abb_robot_msgs/GetIOSignalRequest,abb_robot_msgs/GetIOSignalResponse,abb_robot_msgs/GetRAPIDBoolRequest,abb_robot_msgs/GetRAPIDBoolResponse,abb_robot_msgs/GetRAPIDDnumRequest,abb_robot_msgs/GetRAPIDDnumResponse,abb_robot_msgs/GetRAPIDNumRequest,abb_robot_msgs/GetRAPIDNumResponse,abb_robot_msgs/GetRAPIDStringRequest,abb_robot_msgs/GetRAPIDStringResponse,abb_robot_msgs/GetRAPIDSymbolRequest,abb_robot_msgs/GetRAPIDSymbolResponse,abb_robot_msgs/GetRobotControllerDescriptionRequest,abb_robot_msgs/GetRobotControllerDescriptionResponse,abb_robot_msgs/GetSpeedRatioRequest,",
        ",abb_robot_msgs/GetSpeedRatioResponse,abb_robot_msgs/SetFileContentsRequest,abb_robot_msgs/SetFileContentsResponse,abb_robot_msgs/SetIOSignalRequest,abb_robot_msgs/SetIOSignalResponse,abb_robot_msgs/SetRAPIDBoolRequest,abb_robot_msgs/SetRAPIDBoolResponse,abb_robot_msgs/SetRAPIDDnumRequest,abb_robot_msgs/SetRAPIDDnumResponse,abb_robot_msgs/SetRAPIDNumRequest,abb_robot_msgs/SetRAPIDNumResponse,abb_robot_msgs/SetRAPIDStringRequest,abb_robot_msgs/SetRAPIDStringResponse,abb_robot_msgs/SetRAPIDSymbolRequest,abb_robot_msgs/SetRAPIDSymbolResponse,abb_robot_msgs/SetSpeedRatioRequest,abb_robot_msgs/SetSpeedRatioResponse,abb_robot_msgs/TriggerWithResultCodeRequest,abb_robot_msgs/TriggerWithResultCodeResponse,abb_proto/abb.robot.Header,abb_proto/abb.robot.RobotControllerDescription,abb_proto/abb.robot.RobotWareVersion,abb_proto/abb.robot.Cartesian,abb_proto/abb.robot.Quaternion,abb_proto/abb.robot.Pose,abb_proto/abb.robot.RobotIndicators,abb_proto/abb.robot.OptionIndicators,abb_proto/abb.robot.AddInIndicators,abb_proto/abb.robot.SystemIndicators,abb_proto/abb.robot.Transmission,abb_proto/abb.robot.Arm,abb_proto/abb.robot.Joint,abb_proto/abb.robot.StandardizedJoint,abb_proto/abb.robot.Single,abb_proto/abb.robot.Robot,abb_proto/abb.robot.MechanicalUnit,abb_proto/abb.robot.MechanicalUnitGroup,abb_proto/abb.robot.RAPIDModule,abb_proto/abb.robot.RAPIDTask,abb_proto/abb.egm.EgmHeader,abb_proto/abb.egm.EgmCartesian,abb_proto/abb.egm.EgmQuaternion,abb_proto/abb.egm.EgmEuler,abb_proto/abb.egm.EgmClock,abb_proto/abb.egm.EgmPose,abb_proto/abb.egm.EgmCartesianSpeed,abb_proto/abb.egm.EgmJoints,abb_proto/abb.egm.EgmExternalJoints,abb_proto/abb.egm.EgmPlanned,abb_proto/abb.egm.EgmSpeedRef,abb_proto/abb.egm.EgmPathCorr,abb_proto/abb.egm.EgmFeedBack,abb_proto/abb.egm.EgmMotorState,",
        ",abb_proto/abb.egm.EgmMCIState,abb_proto/abb.egm.EgmRapidCtrlExecState,abb_proto/abb.egm.EgmTestSignals,abb_proto/abb.egm.EgmMeasuredForce,abb_proto/abb.egm.EgmRobot,abb_proto/abb.egm.EgmSensor,abb_proto/abb.egm.EgmSensorPathCorr,abb_proto/abb.egm.wrapper.Header,abb_proto/abb.egm.wrapper.Status,abb_proto/abb.egm.wrapper.Clock,abb_proto/abb.egm.wrapper.Joints,abb_proto/abb.egm.wrapper.JointSpace,abb_proto/abb.egm.wrapper.Cartesian,abb_proto/abb.egm.wrapper.Euler,abb_proto/abb.egm.wrapper.Quaternion,abb_proto/abb.egm.wrapper.CartesianPose,abb_proto/abb.egm.wrapper.CartesianVelocity,abb_proto/abb.egm.wrapper.CartesianSpace,abb_proto/abb.egm.wrapper.Robot,abb_proto/abb.egm.wrapper.External,abb_proto/abb.egm.wrapper.Feedback,abb_proto/abb.egm.wrapper.Planned,abb_proto/abb.egm.wrapper.Input,abb_proto/abb.egm.wrapper.Output,abb_proto/abb.egm.wrapper.trajectory.JointGoal,abb_proto/abb.egm.wrapper.trajectory.CartesianGoal,abb_proto/abb.egm.wrapper.trajectory.RobotGoal,abb_proto/abb.egm.wrapper.trajectory.ExternalGoal,abb_proto/abb.egm.wrapper.trajectory.PointGoal,abb_proto/abb.egm.wrapper.trajectory.RobotPositionGoal,abb_proto/abb.egm.wrapper.trajectory.RobotVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.TrajectoryGoal,abb_proto/abb.egm.wrapper.trajectory.StaticPositionGoal,abb_proto/abb.egm.wrapper.trajectory.StaticVelocityGoal,abb_proto/abb.egm.wrapper.trajectory.ExecutionProgress,"
    };
    return uwrosv2_abb_chunk_contains(chunks, 3u, name);
}

static inline int uwrosv2_abb_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/abb/read,/abb/read,/abb/publish,/abb/call,/abb/call,/abb/publish,"
    };
    return uwrosv2_abb_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_abb_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/abb/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/abb/publish,/abb/call,"
    };
    if (uwrosv2_abb_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_abb_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_abb_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_abb_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_abb_agp_page_t;

static inline size_t uwrosv2_abb_agp_encode_page(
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

static inline int uwrosv2_abb_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_abb_agp_page_t *out) {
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

/* Vendor Domain SDK: ABB RobotWare abb_libegm + abb_librws (6 DOF @ 250 Hz) */
#define UWROSV2_ABB_DOMAIN_DOF 6u
#define UWROSV2_ABB_DOMAIN_CONTROL_HZ 250u
#define UWROSV2_ABB_ABB_RWS_OPMODE_INIT INT32_C(0)
#define UWROSV2_ABB_ABB_RWS_OPMODE_AUTO INT32_C(1)
#define UWROSV2_ABB_ABB_RWS_OPMODE_MANUAL_REDUCED INT32_C(2)
#define UWROSV2_ABB_ABB_EGM_STATE_STOPPED INT32_C(0)
#define UWROSV2_ABB_ABB_EGM_STATE_RUNNING INT32_C(2)
#define UWROSV2_ABB_ABB_MOTORS_OFF INT32_C(0)
#define UWROSV2_ABB_ABB_MOTORS_ON INT32_C(1)
#define UWROSV2_ABB_ABB_RAPID_EXEC_RUNNING INT32_C(1)

static inline void uwrosv2_abb_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_abb_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* AbbRwsStateCmd: RWS state machine and motor power transition command */
typedef struct {
    int32_t op_mode_code; /* enum [0..4] */
    int32_t motors_state; /* enum [0..2] */
    int32_t rapid_exec_flag; /* bool [0..1] */
    int32_t sm_addin_state; /* enum [0..8] */
    int32_t mech_unit_idx; /* unit [0..7] */
} uwrosv2_abb_abb_rws_state_cmd_t;
static inline uwrosv2_abb_abb_rws_state_cmd_t uwrosv2_abb_abb_rws_state_cmd_sample(void) {
    uwrosv2_abb_abb_rws_state_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(1), INT32_C(2), INT32_C(0) };
    return r;
}
static inline int uwrosv2_abb_abb_rws_state_cmd_validate(const uwrosv2_abb_abb_rws_state_cmd_t *r) {
    if (!r) return 0;
    if (r->op_mode_code < INT32_C(0) || r->op_mode_code > INT32_C(4)) return 0;
    if (r->motors_state < INT32_C(0) || r->motors_state > INT32_C(2)) return 0;
    if (r->rapid_exec_flag < INT32_C(0) || r->rapid_exec_flag > INT32_C(1)) return 0;
    if (r->sm_addin_state < INT32_C(0) || r->sm_addin_state > INT32_C(8)) return 0;
    if (r->mech_unit_idx < INT32_C(0) || r->mech_unit_idx > INT32_C(7)) return 0;
    return 1;
}
static inline size_t uwrosv2_abb_abb_rws_state_cmd_encode(const uwrosv2_abb_abb_rws_state_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_abb_abb_rws_state_cmd_validate(r)) return 0u;
    uwrosv2_abb_put_i32_le(out, INT32_C(1464992001));
    uwrosv2_abb_put_i32_le(out + 4u, r->op_mode_code);
    uwrosv2_abb_put_i32_le(out + 8u, r->motors_state);
    uwrosv2_abb_put_i32_le(out + 12u, r->rapid_exec_flag);
    uwrosv2_abb_put_i32_le(out + 16u, r->sm_addin_state);
    uwrosv2_abb_put_i32_le(out + 20u, r->mech_unit_idx);
    return 24u;
}
static inline int uwrosv2_abb_abb_rws_state_cmd_decode(const uint8_t *data, size_t len, uwrosv2_abb_abb_rws_state_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_abb_get_i32_le(data) != INT32_C(1464992001)) return 0;
    out->op_mode_code = uwrosv2_abb_get_i32_le(data + 4u);
    out->motors_state = uwrosv2_abb_get_i32_le(data + 8u);
    out->rapid_exec_flag = uwrosv2_abb_get_i32_le(data + 12u);
    out->sm_addin_state = uwrosv2_abb_get_i32_le(data + 16u);
    out->mech_unit_idx = uwrosv2_abb_get_i32_le(data + 20u);
    return uwrosv2_abb_abb_rws_state_cmd_validate(out);
}

/* AbbEgmJointCmd: 250Hz EGM joint position and speed reference */
typedef struct {
    int32_t egm_channel_idx; /* chan [0..3] */
    int32_t axis_index; /* joint [0..5] */
    int32_t joint_target_mdeg; /* mdeg [-180000..180000] */
    int32_t speed_ref_mdeg_s; /* mdeg/s [-120000..120000] */
    int32_t cond_min_ms; /* ms [1..5000] */
} uwrosv2_abb_abb_egm_joint_cmd_t;
static inline uwrosv2_abb_abb_egm_joint_cmd_t uwrosv2_abb_abb_egm_joint_cmd_sample(void) {
    uwrosv2_abb_abb_egm_joint_cmd_t r = { INT32_C(0), INT32_C(2), INT32_C(45000), INT32_C(25000), INT32_C(200) };
    return r;
}
static inline int uwrosv2_abb_abb_egm_joint_cmd_validate(const uwrosv2_abb_abb_egm_joint_cmd_t *r) {
    if (!r) return 0;
    if (r->egm_channel_idx < INT32_C(0) || r->egm_channel_idx > INT32_C(3)) return 0;
    if (r->axis_index < INT32_C(0) || r->axis_index > INT32_C(5)) return 0;
    if (r->joint_target_mdeg < INT32_C(-180000) || r->joint_target_mdeg > INT32_C(180000)) return 0;
    if (r->speed_ref_mdeg_s < INT32_C(-120000) || r->speed_ref_mdeg_s > INT32_C(120000)) return 0;
    if (r->cond_min_ms < INT32_C(1) || r->cond_min_ms > INT32_C(5000)) return 0;
    return 1;
}
static inline size_t uwrosv2_abb_abb_egm_joint_cmd_encode(const uwrosv2_abb_abb_egm_joint_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_abb_abb_egm_joint_cmd_validate(r)) return 0u;
    uwrosv2_abb_put_i32_le(out, INT32_C(1464992002));
    uwrosv2_abb_put_i32_le(out + 4u, r->egm_channel_idx);
    uwrosv2_abb_put_i32_le(out + 8u, r->axis_index);
    uwrosv2_abb_put_i32_le(out + 12u, r->joint_target_mdeg);
    uwrosv2_abb_put_i32_le(out + 16u, r->speed_ref_mdeg_s);
    uwrosv2_abb_put_i32_le(out + 20u, r->cond_min_ms);
    return 24u;
}
static inline int uwrosv2_abb_abb_egm_joint_cmd_decode(const uint8_t *data, size_t len, uwrosv2_abb_abb_egm_joint_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_abb_get_i32_le(data) != INT32_C(1464992002)) return 0;
    out->egm_channel_idx = uwrosv2_abb_get_i32_le(data + 4u);
    out->axis_index = uwrosv2_abb_get_i32_le(data + 8u);
    out->joint_target_mdeg = uwrosv2_abb_get_i32_le(data + 12u);
    out->speed_ref_mdeg_s = uwrosv2_abb_get_i32_le(data + 16u);
    out->cond_min_ms = uwrosv2_abb_get_i32_le(data + 20u);
    return uwrosv2_abb_abb_egm_joint_cmd_validate(out);
}

/* AbbRapidIoCmd: RAPID symbol write and digital/analog signal command */
typedef struct {
    int32_t signal_port_idx; /* port [0..63] */
    int32_t digital_out_val; /* bit [0..1] */
    int32_t analog_mv_out; /* mV [-10000..10000] */
    int32_t rapid_task_idx; /* task [0..7] */
    int32_t symbol_tag_id; /* id [1..99999] */
} uwrosv2_abb_abb_rapid_io_cmd_t;
static inline uwrosv2_abb_abb_rapid_io_cmd_t uwrosv2_abb_abb_rapid_io_cmd_sample(void) {
    uwrosv2_abb_abb_rapid_io_cmd_t r = { INT32_C(4), INT32_C(1), INT32_C(5000), INT32_C(0), INT32_C(101) };
    return r;
}
static inline int uwrosv2_abb_abb_rapid_io_cmd_validate(const uwrosv2_abb_abb_rapid_io_cmd_t *r) {
    if (!r) return 0;
    if (r->signal_port_idx < INT32_C(0) || r->signal_port_idx > INT32_C(63)) return 0;
    if (r->digital_out_val < INT32_C(0) || r->digital_out_val > INT32_C(1)) return 0;
    if (r->analog_mv_out < INT32_C(-10000) || r->analog_mv_out > INT32_C(10000)) return 0;
    if (r->rapid_task_idx < INT32_C(0) || r->rapid_task_idx > INT32_C(7)) return 0;
    if (r->symbol_tag_id < INT32_C(1) || r->symbol_tag_id > INT32_C(99999)) return 0;
    return 1;
}
static inline size_t uwrosv2_abb_abb_rapid_io_cmd_encode(const uwrosv2_abb_abb_rapid_io_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_abb_abb_rapid_io_cmd_validate(r)) return 0u;
    uwrosv2_abb_put_i32_le(out, INT32_C(1464992003));
    uwrosv2_abb_put_i32_le(out + 4u, r->signal_port_idx);
    uwrosv2_abb_put_i32_le(out + 8u, r->digital_out_val);
    uwrosv2_abb_put_i32_le(out + 12u, r->analog_mv_out);
    uwrosv2_abb_put_i32_le(out + 16u, r->rapid_task_idx);
    uwrosv2_abb_put_i32_le(out + 20u, r->symbol_tag_id);
    return 24u;
}
static inline int uwrosv2_abb_abb_rapid_io_cmd_decode(const uint8_t *data, size_t len, uwrosv2_abb_abb_rapid_io_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_abb_get_i32_le(data) != INT32_C(1464992003)) return 0;
    out->signal_port_idx = uwrosv2_abb_get_i32_le(data + 4u);
    out->digital_out_val = uwrosv2_abb_get_i32_le(data + 8u);
    out->analog_mv_out = uwrosv2_abb_get_i32_le(data + 12u);
    out->rapid_task_idx = uwrosv2_abb_get_i32_le(data + 16u);
    out->symbol_tag_id = uwrosv2_abb_get_i32_le(data + 20u);
    return uwrosv2_abb_abb_rapid_io_cmd_validate(out);
}

/* AbbEgmControllerTelemetry: ABB controller EGM utilization and RWS motor telemetry */
typedef struct {
    int32_t ctrl_mode_code; /* enum [0..4] */
    int32_t egm_util_pct; /* pct [0..100] */
    int32_t axis_pos_mdeg; /* mdeg [-180000..180000] */
    int32_t axis_vel_mdeg_s; /* mdeg/s [-120000..120000] */
    int32_t motors_on_bit; /* bool [0..1] */
} uwrosv2_abb_abb_egm_controller_telemetry_t;
static inline uwrosv2_abb_abb_egm_controller_telemetry_t uwrosv2_abb_abb_egm_controller_telemetry_sample(void) {
    uwrosv2_abb_abb_egm_controller_telemetry_t r = { INT32_C(1), INT32_C(73), INT32_C(44950), INT32_C(12000), INT32_C(1) };
    return r;
}
static inline int uwrosv2_abb_abb_egm_controller_telemetry_validate(const uwrosv2_abb_abb_egm_controller_telemetry_t *r) {
    if (!r) return 0;
    if (r->ctrl_mode_code < INT32_C(0) || r->ctrl_mode_code > INT32_C(4)) return 0;
    if (r->egm_util_pct < INT32_C(0) || r->egm_util_pct > INT32_C(100)) return 0;
    if (r->axis_pos_mdeg < INT32_C(-180000) || r->axis_pos_mdeg > INT32_C(180000)) return 0;
    if (r->axis_vel_mdeg_s < INT32_C(-120000) || r->axis_vel_mdeg_s > INT32_C(120000)) return 0;
    if (r->motors_on_bit < INT32_C(0) || r->motors_on_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_abb_abb_egm_controller_telemetry_encode(const uwrosv2_abb_abb_egm_controller_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_abb_abb_egm_controller_telemetry_validate(r)) return 0u;
    uwrosv2_abb_put_i32_le(out, INT32_C(1464992004));
    uwrosv2_abb_put_i32_le(out + 4u, r->ctrl_mode_code);
    uwrosv2_abb_put_i32_le(out + 8u, r->egm_util_pct);
    uwrosv2_abb_put_i32_le(out + 12u, r->axis_pos_mdeg);
    uwrosv2_abb_put_i32_le(out + 16u, r->axis_vel_mdeg_s);
    uwrosv2_abb_put_i32_le(out + 20u, r->motors_on_bit);
    return 24u;
}
static inline int uwrosv2_abb_abb_egm_controller_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_abb_abb_egm_controller_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_abb_get_i32_le(data) != INT32_C(1464992004)) return 0;
    out->ctrl_mode_code = uwrosv2_abb_get_i32_le(data + 4u);
    out->egm_util_pct = uwrosv2_abb_get_i32_le(data + 8u);
    out->axis_pos_mdeg = uwrosv2_abb_get_i32_le(data + 12u);
    out->axis_vel_mdeg_s = uwrosv2_abb_get_i32_le(data + 16u);
    out->motors_on_bit = uwrosv2_abb_get_i32_le(data + 20u);
    return uwrosv2_abb_abb_egm_controller_telemetry_validate(out);
}

/* AbbRwsStateMachineClient: Manage RWS motors on/off, auto mode, and RAPID execution (abb::rws::RWSStateMachineInterface::services) */
typedef struct {
    uwrosv2_abb_client_t *client;
    uint64_t next_seq;
} uwrosv2_abb_abb_rws_state_machine_client_t;
static inline uwrosv2_abb_abb_rws_state_machine_client_t uwrosv2_abb_abb_rws_state_machine_client_init(uwrosv2_abb_client_t *client) {
    uwrosv2_abb_abb_rws_state_machine_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_abb_abb_rws_state_machine_client_set_auto_motors_and_rapid(uwrosv2_abb_abb_rws_state_machine_client_t *s, const uwrosv2_abb_abb_rws_state_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_abb_abb_rws_state_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_abb_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* AbbEgmGuidanceClient: Stream 250Hz EGM joint position and speed references (abb::egm::EGMControllerInterface::write) */
typedef struct {
    uwrosv2_abb_client_t *client;
    uint64_t next_seq;
} uwrosv2_abb_abb_egm_guidance_client_t;
static inline uwrosv2_abb_abb_egm_guidance_client_t uwrosv2_abb_abb_egm_guidance_client_init(uwrosv2_abb_client_t *client) {
    uwrosv2_abb_abb_egm_guidance_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_abb_abb_egm_guidance_client_send_egm_joint_reference(uwrosv2_abb_abb_egm_guidance_client_t *s, const uwrosv2_abb_abb_egm_joint_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_abb_abb_egm_joint_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_abb_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* AbbRapidIoClient: Write ABB IRC5/OmniCore IO signals and RAPID symbols (abb::rws::RWSInterface::setIOSignal) */
typedef struct {
    uwrosv2_abb_client_t *client;
    uint64_t next_seq;
} uwrosv2_abb_abb_rapid_io_client_t;
static inline uwrosv2_abb_abb_rapid_io_client_t uwrosv2_abb_abb_rapid_io_client_init(uwrosv2_abb_client_t *client) {
    uwrosv2_abb_abb_rapid_io_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_abb_abb_rapid_io_client_write_signal_and_symbol(uwrosv2_abb_abb_rapid_io_client_t *s, const uwrosv2_abb_abb_rapid_io_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_abb_abb_rapid_io_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_abb_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* AbbControllerMonitorClient: Decode EGM utilization, joint feedback, and RWS status (abb::egm::EGMControllerInterface::read) */
typedef struct {
    uwrosv2_abb_client_t *client;
    uint64_t next_seq;
} uwrosv2_abb_abb_controller_monitor_client_t;
static inline uwrosv2_abb_abb_controller_monitor_client_t uwrosv2_abb_abb_controller_monitor_client_init(uwrosv2_abb_client_t *client) {
    uwrosv2_abb_abb_controller_monitor_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_abb_abb_controller_monitor_client_monitor_controller_state(uwrosv2_abb_abb_controller_monitor_client_t *s, const uwrosv2_abb_abb_egm_controller_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_abb_abb_egm_controller_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_abb_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (286) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_ABB_NATIVE_GROUP_COUNT 9u
#define UWROSV2_ABB_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_ABB_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_ABB_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_ABB_MUJOCO_MODEL "abb_irb1200_support/urdf/irb1200_5_90.xacro"
#define UWROSV2_ABB_MUJOCO_JOINT "joint_3"
#define UWROSV2_ABB_MUJOCO_ACTUATOR ""
#define UWROSV2_ABB_MUJOCO_ACTUATION "urdf-joint-effort"
#define UWROSV2_ABB_MUJOCO_NQ 6u
#define UWROSV2_ABB_MUJOCO_NV 6u
#define UWROSV2_ABB_MUJOCO_NU 0u
#define UWROSV2_ABB_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_ABB_MUJOCO_DIRECT_POS_URAD INT64_C(341476)

static inline int uwrosv2_abb_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 49u) return 0;
    static const uint16_t slots[] = {
        0, 0, 0, 0, 251, 127, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 177, 138, 0, 0, 0, 0, 0, 0, 0, 91, 0, 0, 168, 0, 200,
        0, 0, 23, 0, 122, 187, 178, 0, 0, 96, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92, 0, 0,
        219, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 157, 193, 0, 0, 247,
        0, 105, 0, 0, 0, 0, 0, 37, 0, 217, 0, 4, 206, 134, 284, 208,
        0, 0, 102, 0, 0, 0, 0, 78, 0, 216, 0, 34, 131, 0, 155, 0,
        0, 0, 21, 161, 53, 0, 0, 0, 210, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 88, 0, 0, 0, 0, 0, 225, 0, 80, 0, 245, 0, 0, 0,
        0, 0, 0, 8, 0, 0, 81, 0, 0, 256, 152, 248, 211, 0, 0, 0,
        228, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 99, 0, 239, 0, 202, 0, 0, 0, 0, 0, 0, 0,
        153, 135, 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 236, 0, 0, 242,
        63, 255, 86, 0, 0, 0, 147, 87, 9, 0, 0, 274, 173, 143, 0, 0,
        0, 0, 0, 0, 146, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        184, 121, 0, 0, 0, 261, 27, 0, 166, 0, 0, 0, 0, 0, 0, 128,
        0, 0, 201, 114, 0, 0, 0, 61, 262, 0, 0, 0, 0, 0, 258, 104,
        136, 0, 100, 0, 264, 0, 0, 0, 191, 283, 133, 0, 0, 164, 0, 0,
        229, 150, 0, 0, 0, 0, 0, 0, 120, 65, 0, 0, 11, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 129, 132, 199,
        0, 110, 212, 0, 0, 0, 271, 0, 0, 0, 0, 125, 0, 0, 0, 0,
        111, 0, 260, 0, 137, 0, 192, 0, 0, 163, 0, 223, 279, 0, 241, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 265, 0, 0, 101, 0, 0, 62, 0,
        0, 47, 165, 273, 98, 0, 0, 158, 0, 0, 0, 0, 0, 0, 58, 130,
        0, 230, 0, 29, 149, 0, 113, 203, 224, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 41, 51, 214, 68, 0, 246,
        69, 72, 0, 0, 0, 0, 0, 194, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 140, 82, 0, 0, 0, 0, 0, 0, 0, 175, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 244, 0, 0, 0, 0, 32, 0, 176, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 112, 0, 0, 0, 0, 0, 56, 74,
        139, 186, 0, 0, 0, 48, 142, 145, 90, 0, 85, 0, 0, 0, 42, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 162, 0, 0, 0, 0, 0, 0, 0,
        26, 0, 0, 0, 0, 151, 54, 234, 276, 0, 0, 55, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 15, 268, 0, 0, 108, 118, 0, 0, 0,
        0, 0, 0, 22, 0, 0, 0, 189, 124, 49, 0, 64, 94, 0, 0, 0,
        0, 0, 0, 0, 0, 171, 0, 0, 0, 0, 0, 266, 0, 0, 254, 0,
        0, 0, 0, 0, 190, 0, 0, 19, 0, 0, 0, 0, 0, 95, 280, 0,
        0, 0, 0, 0, 2, 0, 0, 0, 0, 71, 167, 285, 277, 0, 0, 0,
        66, 6, 0, 1, 0, 45, 0, 0, 0, 0, 0, 180, 0, 0, 107, 0,
        0, 0, 0, 0, 0, 0, 59, 89, 0, 0, 0, 0, 0, 0, 33, 0,
        0, 0, 0, 0, 0, 0, 126, 0, 0, 249, 0, 0, 209, 227, 269, 0,
        0, 0, 0, 0, 30, 0, 0, 0, 0, 0, 0, 0, 0, 253, 0, 0,
        282, 0, 84, 0, 16, 0, 0, 0, 0, 0, 0, 286, 0, 39, 77, 0,
        0, 0, 0, 0, 0, 0, 259, 0, 0, 0, 0, 0, 0, 0, 76, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 169, 179, 226, 0, 0,
        0, 0, 0, 0, 0, 0, 24, 170, 218, 0, 123, 0, 0, 0, 43, 0,
        0, 14, 195, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 57,
        0, 0, 50, 0, 0, 0, 0, 0, 205, 0, 0, 0, 0, 0, 97, 0,
        0, 0, 0, 0, 0, 0, 0, 215, 0, 0, 0, 0, 0, 0, 0, 12,
        79, 117, 156, 0, 0, 0, 60, 18, 25, 0, 267, 0, 0, 0, 172, 0,
        0, 0, 0, 0, 221, 207, 0, 0, 0, 0, 28, 0, 0, 0, 0, 0,
        0, 238, 0, 0, 0, 0, 0, 0, 0, 0, 281, 0, 0, 0, 0, 0,
        0, 188, 0, 0, 0, 0, 0, 181, 222, 0, 160, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 35, 0, 0, 0, 0, 141, 159, 0, 0, 0, 0, 0,
        5, 0, 0, 235, 0, 0, 0, 0, 0, 0, 36, 44, 0, 0, 0, 220,
        0, 257, 0, 0, 0, 0, 183, 0, 115, 119, 0, 0, 116, 13, 231, 237,
        0, 0, 0, 52, 0, 17, 0, 0, 185, 0, 46, 0, 0, 38, 154, 0,
        0, 0, 252, 83, 0, 0, 0, 0, 0, 0, 103, 0, 0, 0, 0, 0,
        0, 0, 272, 0, 270, 0, 0, 0, 240, 0, 0, 67, 0, 0, 0, 0,
        73, 0, 0, 0, 0, 0, 0, 0, 182, 0, 0, 0, 75, 0, 0, 232,
        250, 275, 213, 278, 0, 0, 0, 0, 40, 106, 197, 198, 0, 0, 148, 174,
        0, 0, 0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 0, 204, 0,
        0, 243, 0, 10, 0, 93, 0, 0, 0, 0, 0, 263, 0, 0, 0, 3,
        233, 0, 0, 0, 0, 109, 0, 70, 196, 0, 7, 31, 0, 0, 0, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "Channel::getMechanicalUnitGroupName", 35u },
        { "Channel::read", 13u },
        { "Channel::write", 14u },
        { "Controller::calculate", 21u },
        { "Controller::update", 18u },
        { "ControllerMotion::initialize", 28u },
        { "ControllerMotion::readInputs", 28u },
        { "ControllerMotion::readOutputs", 29u },
        { "ControllerMotion::waitForMessage", 32u },
        { "ControllerMotion::writeInputs", 29u },
        { "ControllerMotion::writeOutputs", 30u },
        { "EGM::getCurrentAction", 21u },
        { "EGM::getSettings", 16u },
        { "EGM::setSettings", 16u },
        { "EGM::signalEGMStartJoint", 24u },
        { "EGM::signalEGMStartPose", 23u },
        { "EGM::signalEGMStartStream", 25u },
        { "EGM::signalEGMStop", 18u },
        { "EGM::signalEGMStopStream", 24u },
        { "EGMBaseInterface::getConfiguration", 34u },
        { "EGMBaseInterface::getStatus", 27u },
        { "EGMBaseInterface::isConnected", 29u },
        { "EGMBaseInterface::isInitialized", 31u },
        { "EGMBaseInterface::setConfiguration", 34u },
        { "EGMControllerInterface::read", 28u },
        { "EGMControllerInterface::waitForMessage", 38u },
        { "EGMControllerInterface::write", 29u },
        { "EGMInterpolator::evaluate", 25u },
        { "EGMInterpolator::getDuration", 28u },
        { "EGMInterpolator::update", 23u },
        { "EGMLogger::add", 14u },
        { "EGMLogger::calculateTimeLogged", 30u },
        { "EGMLogger::flush", 16u },
        { "EGMManager::read", 16u },
        { "EGMManager::waitForMessage", 26u },
        { "EGMManager::write", 17u },
        { "EGMStateController::init", 24u },
        { "EGMStateController::starting", 28u },
        { "EGMStateController::stopping", 28u },
        { "EGMStateController::update", 26u },
        { "EGMTrajectoryInterface::addTrajectory", 37u },
        { "EGMTrajectoryInterface::finishStaticGoal", 40u },
        { "EGMTrajectoryInterface::getConfiguration", 40u },
        { "EGMTrajectoryInterface::resumeTrajectory", 40u },
        { "EGMTrajectoryInterface::retrieveExecutionProgress", 49u },
        { "EGMTrajectoryInterface::setConfiguration", 40u },
        { "EGMTrajectoryInterface::setStaticGoal", 37u },
        { "EGMTrajectoryInterface::startStaticGoal", 39u },
        { "EGMTrajectoryInterface::stopTrajectory", 38u },
        { "EGMTrajectoryInterface::updateDurationFactor", 44u },
        { "InputContainer::current", 23u },
        { "InputContainer::estimatedSampleTime", 35u },
        { "InputContainer::extractParsedInformation", 40u },
        { "InputContainer::initial", 23u },
        { "InputContainer::isFirstMessage", 30u },
        { "InputContainer::parseFromArray", 30u },
        { "InputContainer::previous", 24u },
        { "InputContainer::statesOk", 24u },
        { "InputContainer::updatePrevious", 30u },
        { "Main::getCurrentState", 21u },
        { "Main::isStateIdle", 17u },
        { "Main::isStationary", 18u },
        { "MotionStep::conditionMet", 24u },
        { "MotionStep::evaluateInterpolator", 32u },
        { "MotionStep::interpolationDurationReached", 40u },
        { "MotionStep::prepareNormalGoal", 29u },
        { "MotionStep::prepareRampDownGoal", 31u },
        { "MotionStep::prepareStaticGoal", 29u },
        { "MotionStep::resetMotionStep", 27u },
        { "MotionStep::updateConfigurations", 32u },
        { "MotionStep::updateInterpolator", 30u },
        { "OutputContainer::clearReply", 27u },
        { "OutputContainer::constructReply", 31u },
        { "OutputContainer::generateDemoOutputs", 36u },
        { "OutputContainer::prepareOutputs", 31u },
        { "OutputContainer::previous", 25u },
        { "OutputContainer::reply", 22u },
        { "OutputContainer::sequenceNumber", 31u },
        { "OutputContainer::updatePrevious", 31u },
        { "POCOClient::findSubstringContent", 32u },
        { "POCOClient::httpDelete", 22u },
        { "POCOClient::httpGet", 19u },
        { "POCOClient::httpPost", 20u },
        { "POCOClient::httpPut", 19u },
        { "POCOClient::setHTTPTimeout", 26u },
        { "POCOClient::webSocketConnect", 28u },
        { "POCOClient::webSocketExist", 26u },
        { "POCOClient::webSocketReceiveFrame", 33u },
        { "POCOClient::webSocketShutdown", 29u },
        { "RAPID::runCallByVar", 19u },
        { "RAPID::runModuleLoad", 20u },
        { "RAPID::runModuleUnload", 22u },
        { "RAPID::runMoveAbsJ", 18u },
        { "RAPID::runMoveJ", 15u },
        { "RAPID::runMoveToCalibrationPosition", 35u },
        { "RAPID::setMoveSpeed", 19u },
        { "RAPID::setRoutineName", 21u },
        { "RAPID::signalRunRAPIDRoutine", 28u },
        { "RWSInterface::collectRuntimeInfo", 32u },
        { "RWSInterface::collectStaticInfo", 31u },
        { "RWSInterface::deleteFile", 24u },
        { "RWSInterface::endSubscription", 29u },
        { "RWSInterface::forceCloseSubscription", 36u },
        { "RWSInterface::getCFGArms", 24u },
        { "RWSInterface::getCFGJoints", 26u },
        { "RWSInterface::getCFGMechanicalUnitGroups", 40u },
        { "RWSInterface::getCFGMechanicalUnits", 35u },
        { "RWSInterface::getCFGPresentOptions", 34u },
        { "RWSInterface::getCFGRobots", 26u },
        { "RWSInterface::getCFGSingles", 27u },
        { "RWSInterface::getCFGTransmission", 32u },
        { "RWSInterface::getFile", 21u },
        { "RWSInterface::getIOSignal", 25u },
        { "RWSInterface::getLogText", 24u },
        { "RWSInterface::getLogTextLatestEvent", 35u },
        { "RWSInterface::getMechanicalUnitDynamicInfo", 42u },
        { "RWSInterface::getMechanicalUnitJointTarget", 42u },
        { "RWSInterface::getMechanicalUnitRobTarget", 40u },
        { "RWSInterface::getMechanicalUnitStaticInfo", 41u },
        { "RWSInterface::getPresentRobotWareOptions", 40u },
        { "RWSInterface::getRAPIDModulesInfo", 33u },
        { "RWSInterface::getRAPIDSymbolData", 32u },
        { "RWSInterface::getRAPIDTasks", 27u },
        { "RWSInterface::getSpeedRatio", 27u },
        { "RWSInterface::getSystemInfo", 27u },
        { "RWSInterface::isAutoMode", 24u },
        { "RWSInterface::isMotorsOn", 24u },
        { "RWSInterface::isRAPIDRunning", 28u },
        { "RWSInterface::registerLocalUser", 31u },
        { "RWSInterface::registerRemoteUser", 32u },
        { "RWSInterface::resetRAPIDProgramPointer", 38u },
        { "RWSInterface::setHTTPTimeout", 28u },
        { "RWSInterface::setIOSignal", 25u },
        { "RWSInterface::setMotorsOff", 26u },
        { "RWSInterface::setMotorsOn", 25u },
        { "RWSInterface::setRAPIDSymbolData", 32u },
        { "RWSInterface::setSpeedRatio", 27u },
        { "RWSInterface::startRAPIDExecution", 33u },
        { "RWSInterface::startSubscription", 31u },
        { "RWSInterface::stopRAPIDExecution", 32u },
        { "RWSInterface::uploadFile", 24u },
        { "RWSInterface::waitForSubscriptionEvent", 38u },
        { "RWSManager::collectAndParseSystemData", 37u },
        { "RWSManager::collectAndUpdateRuntimeData", 39u },
        { "RWSManager::debugText", 21u },
        { "RWSManager::isInterfaceReady", 28u },
        { "RWSManager::runPriorityService", 30u },
        { "RWSManager::runService", 22u },
        { "RWSStateMachineInterface::services", 34u },
        { "SG::dualBlow1Off", 16u },
        { "SG::dualBlow1On", 15u },
        { "SG::dualBlow2Off", 16u },
        { "SG::dualBlow2On", 15u },
        { "SG::dualCalibrate", 17u },
        { "SG::dualGetSettings", 19u },
        { "SG::dualGripIn", 14u },
        { "SG::dualGripOut", 15u },
        { "SG::dualInitialize", 18u },
        { "SG::dualMoveTo", 14u },
        { "SG::dualSetSettings", 19u },
        { "SG::dualVacuum1Off", 18u },
        { "SG::dualVacuum1On", 17u },
        { "SG::dualVacuum2Off", 18u },
        { "SG::dualVacuum2On", 17u },
        { "SG::leftBlow1Off", 16u },
        { "SG::leftBlow1On", 15u },
        { "SG::leftBlow2Off", 16u },
        { "SG::leftBlow2On", 15u },
        { "SG::leftCalibrate", 17u },
        { "SG::leftGetSettings", 19u },
        { "SG::leftGripIn", 14u },
        { "SG::leftGripOut", 15u },
        { "SG::leftInitialize", 18u },
        { "SG::leftMoveTo", 14u },
        { "SG::leftSetSettings", 19u },
        { "SG::leftVacuum1Off", 18u },
        { "SG::leftVacuum1On", 17u },
        { "SG::leftVacuum2Off", 18u },
        { "SG::leftVacuum2On", 17u },
        { "SG::rightBlow1Off", 17u },
        { "SG::rightBlow1On", 16u },
        { "SG::rightBlow2Off", 17u },
        { "SG::rightBlow2On", 16u },
        { "SG::rightCalibrate", 18u },
        { "SG::rightGetSettings", 20u },
        { "SG::rightGripIn", 15u },
        { "SG::rightGripOut", 16u },
        { "SG::rightInitialize", 19u },
        { "SG::rightMoveTo", 15u },
        { "SG::rightSetSettings", 20u },
        { "SG::rightVacuum1Off", 19u },
        { "SG::rightVacuum1On", 18u },
        { "SG::rightVacuum2Off", 19u },
        { "SG::rightVacuum2On", 18u },
        { "SG::signalRunSGRoutine", 22u },
        { "Services::egm", 13u },
        { "Services::main", 14u },
        { "Services::rapid", 15u },
        { "Services::sg", 12u },
        { "Services::utility", 17u },
        { "Services::watchdog", 18u },
        { "Slerp::evaluate", 15u },
        { "Slerp::update", 13u },
        { "SoftRamp::evaluate", 18u },
        { "SoftRamp::update", 16u },
        { "SplineConditions::setConditions", 31u },
        { "SplinePolynomial::evaluate", 26u },
        { "SplinePolynomial::update", 24u },
        { "StateManager::activateStateManager", 34u },
        { "StateManager::getState", 22u },
        { "StateManager::getSubState", 25u },
        { "StateManager::mapState", 22u },
        { "StateManager::mapSubState", 25u },
        { "StateManager::resetStateManager", 31u },
        { "StateManager::setPendingState", 29u },
        { "StateManager::updateState", 25u },
        { "StateManager::verifyState", 25u },
        { "SubscriptionResources::add", 26u },
        { "SubscriptionResources::addIOSignal", 34u },
        { "SubscriptionResources::addRAPIDPersistantVariable", 49u },
        { "SubscriptionResources::getResources", 35u },
        { "SystemDataParser::description", 29u },
        { "Trajectory::addTrajectoryPointBack", 34u },
        { "Trajectory::addTrajectoryPointFront", 35u },
        { "Trajectory::copyTo", 18u },
        { "Trajectory::retriveNextTrajectoryPoint", 38u },
        { "Trajectory::size", 16u },
        { "TrajectoryMotion::addTrajectory", 31u },
        { "TrajectoryMotion::finishStaticGoal", 34u },
        { "TrajectoryMotion::generateOutputs", 33u },
        { "TrajectoryMotion::resumeTrajectory", 34u },
        { "TrajectoryMotion::retrieveExecutionProgress", 43u },
        { "TrajectoryMotion::setStaticGoal", 31u },
        { "TrajectoryMotion::startStaticGoal", 33u },
        { "TrajectoryMotion::stopTrajectory", 32u },
        { "TrajectoryMotion::updateConfigurations", 38u },
        { "TrajectoryMotion::updateDurationFactor", 38u },
        { "TriBool::isFalse", 16u },
        { "TriBool::isTrue", 15u },
        { "TriBool::isUnknown", 18u },
        { "TriBool::toString", 17u },
        { "UDPServer::isInitialized", 24u },
        { "Utility::getBaseFrame", 21u },
        { "Utility::getCalibrationTarget", 29u },
        { "Watchdog::isActive", 18u },
        { "Watchdog::isCheckingExternalStatus", 34u },
        { "Watchdog::setExternalStatusSignal", 33u },
        { "Watchdog::signalStopRequest", 27u },
        { "RWSClient::deleteFile", 21u },
        { "RWSClient::endSubscription", 26u },
        { "RWSClient::forceCloseSubscription", 33u },
        { "RWSClient::getConfigurationInstances", 36u },
        { "RWSClient::getContollerService", 30u },
        { "RWSClient::getFile", 18u },
        { "RWSClient::getIOSignal", 22u },
        { "RWSClient::getIOSignals", 23u },
        { "RWSClient::getLogText", 21u },
        { "RWSClient::getLogTextLatestEvent", 32u },
        { "RWSClient::getMechanicalUnitDynamicInfo", 39u },
        { "RWSClient::getMechanicalUnitJointTarget", 39u },
        { "RWSClient::getMechanicalUnitRobTarget", 37u },
        { "RWSClient::getMechanicalUnitStaticInfo", 38u },
        { "RWSClient::getPanelControllerState", 34u },
        { "RWSClient::getPanelOperationMode", 32u },
        { "RWSClient::getRAPIDExecution", 28u },
        { "RWSClient::getRAPIDModulesInfo", 30u },
        { "RWSClient::getRAPIDSymbolData", 29u },
        { "RWSClient::getRAPIDSymbolProperties", 35u },
        { "RWSClient::getRAPIDTasks", 24u },
        { "RWSClient::getRobotWareSystem", 29u },
        { "RWSClient::getSpeedRatio", 24u },
        { "RWSClient::logout", 17u },
        { "RWSClient::parseMessage", 23u },
        { "RWSClient::registerLocalUser", 28u },
        { "RWSClient::registerRemoteUser", 29u },
        { "RWSClient::resetRAPIDProgramPointer", 35u },
        { "RWSClient::setIOSignal", 22u },
        { "RWSClient::setMotorsOff", 23u },
        { "RWSClient::setMotorsOn", 22u },
        { "RWSClient::setRAPIDSymbolData", 29u },
        { "RWSClient::setSpeedRatio", 24u },
        { "RWSClient::startRAPIDExecution", 30u },
        { "RWSClient::startSubscription", 28u },
        { "RWSClient::stopRAPIDExecution", 29u },
        { "RWSClient::uploadFile", 21u },
        { "RWSClient::waitForSubscriptionEvent", 35u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 5u; ++i) {
        const uint16_t slot = slots[(h + i) & 1023u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_abb_has_native_method(const char *name) {
    return name && uwrosv2_abb_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_abb_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",std_msgs,abb_egm_msgs,abb_rapid_msgs,abb_rapid_sm_addin_msgs,abb_robot_msgs,abb_libegm,abb_librws,abb_egm_rws_managers,abb_robot_driver,"
    };
    return uwrosv2_abb_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_abb_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_abb_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_abb_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_abb_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_abb_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_abb_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_abb_put_u64_le(out, seq);
    uwrosv2_abb_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_abb_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_abb_put_u64_le(out + 256u, abits);
    uwrosv2_abb_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_abb_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_abb_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_abb_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_abb_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
