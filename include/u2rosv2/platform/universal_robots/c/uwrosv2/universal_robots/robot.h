/** Public universal_robots Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_UNIVERSAL_ROBOTS_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.universal_robots.v1"
#define UWROSV2_UNIVERSAL_ROBOTS_DEFAULT_VERSION UINT32_C(459520)
#define UWROSV2_UNIVERSAL_ROBOTS_DEFAULT_PROFILE_ID UINT32_C(3501097133)
#define UWROSV2_UNIVERSAL_ROBOTS_HAS_PROFILE 1
#define UWROSV2_UNIVERSAL_ROBOTS_HAS_RT 0
#define UWROSV2_UNIVERSAL_ROBOTS_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_UNIVERSAL_ROBOTS_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_UNIVERSAL_ROBOTS_WIRE_TYPE_COUNT 3u
#define UWROSV2_UNIVERSAL_ROBOTS_PROFILE_COUNT 1u
#define UWROSV2_UNIVERSAL_ROBOTS_OFFICIAL_RECORD_COUNT 96u
#define UWROSV2_UNIVERSAL_ROBOTS_OFFICIAL_CONSTANT_COUNT 114u
#define UWROSV2_UNIVERSAL_ROBOTS_ROUTE_COUNT 3u
#define UWROSV2_UNIVERSAL_ROBOTS_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_UNIVERSAL_ROBOTS_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_UNIVERSAL_ROBOTS_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_UNIVERSAL_ROBOTS_RT_OP_COUNT 0u
#define UWROSV2_UNIVERSAL_ROBOTS_NATIVE_METHOD_COUNT 16u
#define UWROSV2_UNIVERSAL_ROBOTS_AGP_HEADER_LEN 24u
#define UWROSV2_UNIVERSAL_ROBOTS_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_UNIVERSAL_ROBOTS_PROFILE_UR_ROS2_7_3_0 UINT32_C(3501097133)
#define UWROSV2_UNIVERSAL_ROBOTS_WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS UINT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE UINT32_C(2)
#define UWROSV2_UNIVERSAL_ROBOTS_WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE UINT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL "MANUAL"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC "AUTOMATIC"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT "DRAFT"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL "FINAL"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED "STOPPED"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING "PLAYING"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED "PAUSED"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER INT32_C(-1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING INT32_C(2)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF INT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON INT32_C(4)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE INT32_C(5)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE INT32_C(6)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING INT32_C(7)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE INT32_C(8)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED INT32_C(2)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP INT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY INT32_C(4)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP INT32_C(5)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP INT32_C(6)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP INT32_C(7)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION INT32_C(8)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT INT32_C(9)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID INT32_C(10)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE INT32_C(11)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP INT32_C(12)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP INT32_C(13)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED INT32_C(2)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP INT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY INT32_C(4)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP INT32_C(5)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP INT32_C(6)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP INT32_C(7)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION INT32_C(8)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT INT32_C(9)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID INT32_C(10)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE INT32_C(11)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP INT32_C(12)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP INT32_C(13)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP INT32_C(14)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP INT32_C(15)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP INT32_C(16)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS INT32_C(17)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP INT32_C(18)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP INT32_C(19)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP INT32_C(20)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP INT32_C(22)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP INT32_C(23)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER "PROGRAMMER"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR "OPERATOR"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE "NONE"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED "LOCKED"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED "RESTRICTED"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER "controller"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE "software"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM "system"
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_MSG_ANALOG_CURRENT INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_MSG_ANALOG_VOLTAGE INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE INT32_C(249)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE INT32_C(253)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE INT32_C(255)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM INT32_C(2)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y INT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 INT32_C(2)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 INT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 INT32_C(4)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 INT32_C(5)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 INT32_C(6)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 INT32_C(7)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 INT32_C(8)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 INT32_C(9)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 INT32_C(10)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 INT32_C(11)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 INT32_C(12)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 INT32_C(13)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 INT32_C(14)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 INT32_C(15)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 INT32_C(16)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 INT32_C(17)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 INT32_C(18)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 INT32_C(19)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 INT32_C(20)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 INT32_C(21)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG INT32_C(2)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT INT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE INT32_C(4)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 INT32_C(5)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V INT32_C(12)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V INT32_C(24)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V INT32_C(48)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL INT32_C(-1)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS INT32_C(-2)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP INT32_C(-3)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED INT32_C(-4)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED INT32_C(-5)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED INT32_C(1)

#if defined(__wasm__)
# define U2ROS_UNIVERSAL_ROBOTS_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.universal_robots.v1"), import_name(name)))
#else
# define U2ROS_UNIVERSAL_ROBOTS_IMPORT(name)
#endif
U2ROS_UNIVERSAL_ROBOTS_IMPORT("version") uint32_t u2ros_universal_robots_version(void);
U2ROS_UNIVERSAL_ROBOTS_IMPORT("profile") uint32_t u2ros_universal_robots_profile(void);
U2ROS_UNIVERSAL_ROBOTS_IMPORT("wire.decode") uint32_t u2ros_universal_robots_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_UNIVERSAL_ROBOTS_IMPORT("wire.encode") uint32_t u2ros_universal_robots_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_UNIVERSAL_ROBOTS_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_UNIVERSAL_ROBOTS_IO(name, symbol) U2ROS_UNIVERSAL_ROBOTS_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_UNIVERSAL_ROBOTS_IO("feedback.submit", u2ros_universal_robots_feedback_submit);
U2ROS_UNIVERSAL_ROBOTS_IO("feedback.take", u2ros_universal_robots_feedback_take);
U2ROS_UNIVERSAL_ROBOTS_IO("command.submit", u2ros_universal_robots_command_submit);
U2ROS_UNIVERSAL_ROBOTS_IO("command.result", u2ros_universal_robots_command_result);
#undef U2ROS_UNIVERSAL_ROBOTS_IO
#undef U2ROS_UNIVERSAL_ROBOTS_IMPORT

static const uint8_t uwrosv2_universal_robots_observation_template[5] = {
    0x00, 0x01, 0x00, 0x00, 0x03
};

typedef struct {
    int8_t status;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[8];
    size_t wire_size;
    size_t wire_positions[1];
} uwrosv2_universal_robots_observation_t;

static inline void uwrosv2_universal_robots_observation_init(uwrosv2_universal_robots_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->status = 3;
}
static inline uwrosv2_universal_robots_observation_t uwrosv2_universal_robots_observation_sample(void) {
    uwrosv2_universal_robots_observation_t rec;
    uwrosv2_universal_robots_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_universal_robots_observation_decode(const uint8_t *data, size_t size, uwrosv2_universal_robots_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[1];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
    };
    uint64_t bits[1];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_universal_robots_observation_layout, sizeof uwrosv2_universal_robots_observation_layout / sizeof uwrosv2_universal_robots_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint8_t w_ = (uint8_t)bits[0]; memcpy(&out->status, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_universal_robots_observation_encode(const uwrosv2_universal_robots_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_universal_robots_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 1u > n - at0) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_universal_robots_observation_template, n);
    {
        out[at0] = (uint8_t)(rec->status);
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_universal_robots_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_universal_robots_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_universal_robots_client_t;

static inline uwrosv2_universal_robots_client_t uwrosv2_universal_robots_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_universal_robots_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_universal_robots_client_version(void) { return u2ros_universal_robots_version(); }
static inline uint32_t uwrosv2_universal_robots_client_profile(void) { return u2ros_universal_robots_profile(); }

static inline uint32_t uwrosv2_universal_robots_client_encode_wire_at(const uwrosv2_universal_robots_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_universal_robots_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_universal_robots_client_decode_wire_at(const uwrosv2_universal_robots_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_universal_robots_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_universal_robots_client_feedback_submit_at(const uwrosv2_universal_robots_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_universal_robots_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_universal_robots_client_feedback_take_at(const uwrosv2_universal_robots_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_universal_robots_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_universal_robots_client_command_submit_at(const uwrosv2_universal_robots_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_universal_robots_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_universal_robots_client_command_result_at(const uwrosv2_universal_robots_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_universal_robots_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_universal_robots_client_encode_wire(const uwrosv2_universal_robots_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_UNIVERSAL_ROBOTS_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_universal_robots_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_universal_robots_client_decode_wire(const uwrosv2_universal_robots_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_UNIVERSAL_ROBOTS_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_universal_robots_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_universal_robots_client_feedback_submit(const uwrosv2_universal_robots_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_universal_robots_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_universal_robots_client_feedback_take(const uwrosv2_universal_robots_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_universal_robots_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_universal_robots_client_command_submit(const uwrosv2_universal_robots_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_universal_robots_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_universal_robots_client_command_result(const uwrosv2_universal_robots_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_universal_robots_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_universal_robots_client_submit_command_seq(const uwrosv2_universal_robots_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_universal_robots_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_universal_robots_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_universal_robots_client_submit_feedback_seq(const uwrosv2_universal_robots_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_universal_robots_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_universal_robots_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_universal_robots_client_encode_observation_wire(const uwrosv2_universal_robots_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_universal_robots_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[8];
    size_t rlen = uwrosv2_universal_robots_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_universal_robots_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_universal_robots_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_universal_robots_has_official_record(const char *name) {
    static const char *const chunks[3] = {
        ",ur_dashboard_msgs/msg/OperationalMode,ur_dashboard_msgs/msg/ProgramInformation,ur_dashboard_msgs/msg/ProgramState,ur_dashboard_msgs/msg/RobotMode,ur_dashboard_msgs/msg/SafetyMode,ur_dashboard_msgs/msg/SafetyStatus,ur_dashboard_msgs/msg/UserRole,ur_dashboard_msgs/msg/VersionInformation,ur_dashboard_msgs/srv/AddToLog_Request,ur_dashboard_msgs/srv/AddToLog_Response,ur_dashboard_msgs/srv/DownloadProgram_Request,ur_dashboard_msgs/srv/DownloadProgram_Response,ur_dashboard_msgs/srv/DownloadSupportFile_Request,ur_dashboard_msgs/srv/DownloadSupportFile_Response,ur_dashboard_msgs/srv/GenerateFlightReport_Request,ur_dashboard_msgs/srv/GenerateFlightReport_Response,ur_dashboard_msgs/srv/GenerateSupportFile_Request,ur_dashboard_msgs/srv/GenerateSupportFile_Response,ur_dashboard_msgs/srv/GetLoadedProgram_Request,ur_dashboard_msgs/srv/GetLoadedProgram_Response,ur_dashboard_msgs/srv/GetOperationalMode_Request,ur_dashboard_msgs/srv/GetOperationalMode_Response,ur_dashboard_msgs/srv/GetPolyScopeVersion_Request,ur_dashboard_msgs/srv/GetPolyScopeVersion_Response,ur_dashboard_msgs/srv/GetProgramState_Request,ur_dashboard_msgs/srv/GetProgramState_Response,ur_dashboard_msgs/srv/GetPrograms_Request,ur_dashboard_msgs/srv/GetPrograms_Response,ur_dashboard_msgs/srv/GetRobotMode_Request,ur_dashboard_msgs/srv/GetRobotMode_Response,ur_dashboard_msgs/srv/GetRobotModel_Request,ur_dashboard_msgs/srv/GetRobotModel_Response,ur_dashboard_msgs/srv/GetSafetyMode_Request,ur_dashboard_msgs/srv/GetSafetyMode_Response,ur_dashboard_msgs/srv/GetSafetyStatus_Request,ur_dashboard_msgs/srv/GetSafetyStatus_Response,ur_dashboard_msgs/srv/GetSerialNumber_Request,ur_dashboard_msgs/srv/GetSerialNumber_Response,ur_dashboard_msgs/srv/GetUserRole_Request,ur_dashboard_msgs/srv/GetUserRole_Response,",
        ",ur_dashboard_msgs/srv/IsInRemoteControl_Request,ur_dashboard_msgs/srv/IsInRemoteControl_Response,ur_dashboard_msgs/srv/IsProgramRunning_Request,ur_dashboard_msgs/srv/IsProgramRunning_Response,ur_dashboard_msgs/srv/IsProgramSaved_Request,ur_dashboard_msgs/srv/IsProgramSaved_Response,ur_dashboard_msgs/srv/Load_Request,ur_dashboard_msgs/srv/Load_Response,ur_dashboard_msgs/srv/Popup_Request,ur_dashboard_msgs/srv/Popup_Response,ur_dashboard_msgs/srv/RawRequest_Request,ur_dashboard_msgs/srv/RawRequest_Response,ur_dashboard_msgs/srv/SetOperationalMode_Request,ur_dashboard_msgs/srv/SetOperationalMode_Response,ur_dashboard_msgs/srv/SetUserRole_Request,ur_dashboard_msgs/srv/SetUserRole_Response,ur_dashboard_msgs/srv/UploadProgram_Request,ur_dashboard_msgs/srv/UploadProgram_Response,ur_dashboard_msgs/action/SetMode_Goal,ur_dashboard_msgs/action/SetMode_Result,ur_dashboard_msgs/action/SetMode_Feedback,ur_msgs/msg/Analog,ur_msgs/msg/Digital,ur_msgs/msg/FrictionModelParameters,ur_msgs/msg/IOStates,ur_msgs/msg/MasterboardDataMsg,ur_msgs/msg/RobotModeDataMsg,ur_msgs/msg/RobotStateRTMsg,ur_msgs/msg/ToolDataMsg,ur_msgs/msg/ToolDataT1Msg,ur_msgs/msg/ToolDataT2Msg,ur_msgs/srv/GetRobotSoftwareVersion_Request,ur_msgs/srv/GetRobotSoftwareVersion_Response,ur_msgs/srv/SetAnalogOutput_Request,ur_msgs/srv/SetAnalogOutput_Response,ur_msgs/srv/SetForceMode_Request,ur_msgs/srv/SetForceMode_Response,ur_msgs/srv/SetFrictionModelParameters_Request,ur_msgs/srv/SetFrictionModelParameters_Response,ur_msgs/srv/SetGravity_Request,ur_msgs/srv/SetGravity_Response,ur_msgs/srv/SetIO_Request,ur_msgs/srv/SetIO_Response,ur_msgs/srv/SetPayload_Request,ur_msgs/srv/SetPayload_Response,ur_msgs/srv/SetSpeedSliderFraction_Request,ur_msgs/srv/SetSpeedSliderFraction_Response,",
        ",ur_msgs/action/FollowJointTrajectoryUntil_Goal,ur_msgs/action/FollowJointTrajectoryUntil_Result,ur_msgs/action/FollowJointTrajectoryUntil_Feedback,ur_msgs/action/SendScript_Goal,ur_msgs/action/SendScript_Result,ur_msgs/action/SendScript_Feedback,ur_msgs/action/ToolContact_Goal,ur_msgs/action/ToolContact_Result,ur_msgs/action/ToolContact_Feedback,"
    };
    return uwrosv2_universal_robots_chunk_contains(chunks, 3u, name);
}

static inline int uwrosv2_universal_robots_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/universal_robots/read,/universal_robots/call,/universal_robots/publish,"
    };
    return uwrosv2_universal_robots_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_universal_robots_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/universal_robots/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/universal_robots/call,/universal_robots/publish,"
    };
    if (uwrosv2_universal_robots_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_universal_robots_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_universal_robots_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_universal_robots_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_universal_robots_agp_page_t;

static inline size_t uwrosv2_universal_robots_agp_encode_page(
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

static inline int uwrosv2_universal_robots_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_universal_robots_agp_page_t *out) {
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

/* Vendor Domain SDK: Universal Robots ur_rtde + ur_robot_driver SDK (6 DOF @ 500 Hz) */
#define UWROSV2_UNIVERSAL_ROBOTS_DOMAIN_DOF 6u
#define UWROSV2_UNIVERSAL_ROBOTS_DOMAIN_CONTROL_HZ 500u
#define UWROSV2_UNIVERSAL_ROBOTS_UR_MODE_POWER_OFF INT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_UR_MODE_IDLE INT32_C(5)
#define UWROSV2_UNIVERSAL_ROBOTS_UR_MODE_RUNNING INT32_C(7)
#define UWROSV2_UNIVERSAL_ROBOTS_UR_SAFETY_NORMAL INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_UR_SAFETY_PROTECTIVE_STOP INT32_C(3)
#define UWROSV2_UNIVERSAL_ROBOTS_UR_PROG_STOPPED INT32_C(0)
#define UWROSV2_UNIVERSAL_ROBOTS_UR_PROG_PLAYING INT32_C(1)
#define UWROSV2_UNIVERSAL_ROBOTS_UR_TOOL_VOLTAGE_24V INT32_C(24)

static inline void uwrosv2_universal_robots_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_universal_robots_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* UrDashboardModeCmd: UR Dashboard PowerOn, BrakeRelease, LoadProgram, and Play command */
typedef struct {
    int32_t dashboard_op_code; /* enum [0..8] */
    int32_t robot_mode_target; /* enum [0..8] */
    int32_t safety_reset_bit; /* bool [0..1] */
    int32_t program_slot_id; /* id [0..1024] */
    int32_t speed_slider_pct; /* pct [1..100] */
} uwrosv2_universal_robots_ur_dashboard_mode_cmd_t;
static inline uwrosv2_universal_robots_ur_dashboard_mode_cmd_t uwrosv2_universal_robots_ur_dashboard_mode_cmd_sample(void) {
    uwrosv2_universal_robots_ur_dashboard_mode_cmd_t r = { INT32_C(1), INT32_C(7), INT32_C(1), INT32_C(12), INT32_C(80) };
    return r;
}
static inline int uwrosv2_universal_robots_ur_dashboard_mode_cmd_validate(const uwrosv2_universal_robots_ur_dashboard_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->dashboard_op_code < INT32_C(0) || r->dashboard_op_code > INT32_C(8)) return 0;
    if (r->robot_mode_target < INT32_C(0) || r->robot_mode_target > INT32_C(8)) return 0;
    if (r->safety_reset_bit < INT32_C(0) || r->safety_reset_bit > INT32_C(1)) return 0;
    if (r->program_slot_id < INT32_C(0) || r->program_slot_id > INT32_C(1024)) return 0;
    if (r->speed_slider_pct < INT32_C(1) || r->speed_slider_pct > INT32_C(100)) return 0;
    return 1;
}
static inline size_t uwrosv2_universal_robots_ur_dashboard_mode_cmd_encode(const uwrosv2_universal_robots_ur_dashboard_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_universal_robots_ur_dashboard_mode_cmd_validate(r)) return 0u;
    uwrosv2_universal_robots_put_i32_le(out, INT32_C(1465000449));
    uwrosv2_universal_robots_put_i32_le(out + 4u, r->dashboard_op_code);
    uwrosv2_universal_robots_put_i32_le(out + 8u, r->robot_mode_target);
    uwrosv2_universal_robots_put_i32_le(out + 12u, r->safety_reset_bit);
    uwrosv2_universal_robots_put_i32_le(out + 16u, r->program_slot_id);
    uwrosv2_universal_robots_put_i32_le(out + 20u, r->speed_slider_pct);
    return 24u;
}
static inline int uwrosv2_universal_robots_ur_dashboard_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_universal_robots_ur_dashboard_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_universal_robots_get_i32_le(data) != INT32_C(1465000449)) return 0;
    out->dashboard_op_code = uwrosv2_universal_robots_get_i32_le(data + 4u);
    out->robot_mode_target = uwrosv2_universal_robots_get_i32_le(data + 8u);
    out->safety_reset_bit = uwrosv2_universal_robots_get_i32_le(data + 12u);
    out->program_slot_id = uwrosv2_universal_robots_get_i32_le(data + 16u);
    out->speed_slider_pct = uwrosv2_universal_robots_get_i32_le(data + 20u);
    return uwrosv2_universal_robots_ur_dashboard_mode_cmd_validate(out);
}

/* UrRtdeServoJCmd: 500Hz UR RTDE servoJ joint angle, velocity, and lookahead frame */
typedef struct {
    int32_t axis_index; /* joint [0..5] */
    int32_t q_des_mrad; /* mrad [-6283..6283] */
    int32_t dq_des_mrad_s; /* mrad/s [-3300..3300] */
    int32_t lookahead_ms; /* ms [30..200] */
    int32_t gain_p; /* gain [100..2000] */
} uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t;
static inline uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t uwrosv2_universal_robots_ur_rtde_servo_j_cmd_sample(void) {
    uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t r = { INT32_C(2), INT32_C(1570), INT32_C(900), INT32_C(100), INT32_C(300) };
    return r;
}
static inline int uwrosv2_universal_robots_ur_rtde_servo_j_cmd_validate(const uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t *r) {
    if (!r) return 0;
    if (r->axis_index < INT32_C(0) || r->axis_index > INT32_C(5)) return 0;
    if (r->q_des_mrad < INT32_C(-6283) || r->q_des_mrad > INT32_C(6283)) return 0;
    if (r->dq_des_mrad_s < INT32_C(-3300) || r->dq_des_mrad_s > INT32_C(3300)) return 0;
    if (r->lookahead_ms < INT32_C(30) || r->lookahead_ms > INT32_C(200)) return 0;
    if (r->gain_p < INT32_C(100) || r->gain_p > INT32_C(2000)) return 0;
    return 1;
}
static inline size_t uwrosv2_universal_robots_ur_rtde_servo_j_cmd_encode(const uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_universal_robots_ur_rtde_servo_j_cmd_validate(r)) return 0u;
    uwrosv2_universal_robots_put_i32_le(out, INT32_C(1465000450));
    uwrosv2_universal_robots_put_i32_le(out + 4u, r->axis_index);
    uwrosv2_universal_robots_put_i32_le(out + 8u, r->q_des_mrad);
    uwrosv2_universal_robots_put_i32_le(out + 12u, r->dq_des_mrad_s);
    uwrosv2_universal_robots_put_i32_le(out + 16u, r->lookahead_ms);
    uwrosv2_universal_robots_put_i32_le(out + 20u, r->gain_p);
    return 24u;
}
static inline int uwrosv2_universal_robots_ur_rtde_servo_j_cmd_decode(const uint8_t *data, size_t len, uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_universal_robots_get_i32_le(data) != INT32_C(1465000450)) return 0;
    out->axis_index = uwrosv2_universal_robots_get_i32_le(data + 4u);
    out->q_des_mrad = uwrosv2_universal_robots_get_i32_le(data + 8u);
    out->dq_des_mrad_s = uwrosv2_universal_robots_get_i32_le(data + 12u);
    out->lookahead_ms = uwrosv2_universal_robots_get_i32_le(data + 16u);
    out->gain_p = uwrosv2_universal_robots_get_i32_le(data + 20u);
    return uwrosv2_universal_robots_ur_rtde_servo_j_cmd_validate(out);
}

/* UrToolIoPayloadCmd: UR tool 24V power, digital/analog outputs, and payload mass */
typedef struct {
    int32_t tool_voltage_v; /* V [0..24] */
    int32_t dout_pin_idx; /* pin [0..17] */
    int32_t dout_level_bit; /* bool [0..1] */
    int32_t payload_mass_g; /* gram [0..20000] */
    int32_t aout_permille; /* 0.1% [0..1000] */
} uwrosv2_universal_robots_ur_tool_io_payload_cmd_t;
static inline uwrosv2_universal_robots_ur_tool_io_payload_cmd_t uwrosv2_universal_robots_ur_tool_io_payload_cmd_sample(void) {
    uwrosv2_universal_robots_ur_tool_io_payload_cmd_t r = { INT32_C(24), INT32_C(2), INT32_C(1), INT32_C(1250), INT32_C(500) };
    return r;
}
static inline int uwrosv2_universal_robots_ur_tool_io_payload_cmd_validate(const uwrosv2_universal_robots_ur_tool_io_payload_cmd_t *r) {
    if (!r) return 0;
    if (r->tool_voltage_v < INT32_C(0) || r->tool_voltage_v > INT32_C(24)) return 0;
    if (r->dout_pin_idx < INT32_C(0) || r->dout_pin_idx > INT32_C(17)) return 0;
    if (r->dout_level_bit < INT32_C(0) || r->dout_level_bit > INT32_C(1)) return 0;
    if (r->payload_mass_g < INT32_C(0) || r->payload_mass_g > INT32_C(20000)) return 0;
    if (r->aout_permille < INT32_C(0) || r->aout_permille > INT32_C(1000)) return 0;
    return 1;
}
static inline size_t uwrosv2_universal_robots_ur_tool_io_payload_cmd_encode(const uwrosv2_universal_robots_ur_tool_io_payload_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_universal_robots_ur_tool_io_payload_cmd_validate(r)) return 0u;
    uwrosv2_universal_robots_put_i32_le(out, INT32_C(1465000451));
    uwrosv2_universal_robots_put_i32_le(out + 4u, r->tool_voltage_v);
    uwrosv2_universal_robots_put_i32_le(out + 8u, r->dout_pin_idx);
    uwrosv2_universal_robots_put_i32_le(out + 12u, r->dout_level_bit);
    uwrosv2_universal_robots_put_i32_le(out + 16u, r->payload_mass_g);
    uwrosv2_universal_robots_put_i32_le(out + 20u, r->aout_permille);
    return 24u;
}
static inline int uwrosv2_universal_robots_ur_tool_io_payload_cmd_decode(const uint8_t *data, size_t len, uwrosv2_universal_robots_ur_tool_io_payload_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_universal_robots_get_i32_le(data) != INT32_C(1465000451)) return 0;
    out->tool_voltage_v = uwrosv2_universal_robots_get_i32_le(data + 4u);
    out->dout_pin_idx = uwrosv2_universal_robots_get_i32_le(data + 8u);
    out->dout_level_bit = uwrosv2_universal_robots_get_i32_le(data + 12u);
    out->payload_mass_g = uwrosv2_universal_robots_get_i32_le(data + 16u);
    out->aout_permille = uwrosv2_universal_robots_get_i32_le(data + 20u);
    return uwrosv2_universal_robots_ur_tool_io_payload_cmd_validate(out);
}

/* UrRtdeReceiveTelemetry: UR Dashboard SafetyStatus, RobotMode, and actual RTDE q telemetry */
typedef struct {
    int32_t robot_mode_code; /* enum [0..8] */
    int32_t safety_mode_code; /* enum [1..11] */
    int32_t program_running; /* bool [0..1] */
    int32_t actual_q_mrad; /* mrad [-6283..6283] */
    int32_t speed_scaling_pct; /* pct [0..100] */
} uwrosv2_universal_robots_ur_rtde_receive_telemetry_t;
static inline uwrosv2_universal_robots_ur_rtde_receive_telemetry_t uwrosv2_universal_robots_ur_rtde_receive_telemetry_sample(void) {
    uwrosv2_universal_robots_ur_rtde_receive_telemetry_t r = { INT32_C(7), INT32_C(1), INT32_C(1), INT32_C(1569), INT32_C(80) };
    return r;
}
static inline int uwrosv2_universal_robots_ur_rtde_receive_telemetry_validate(const uwrosv2_universal_robots_ur_rtde_receive_telemetry_t *r) {
    if (!r) return 0;
    if (r->robot_mode_code < INT32_C(0) || r->robot_mode_code > INT32_C(8)) return 0;
    if (r->safety_mode_code < INT32_C(1) || r->safety_mode_code > INT32_C(11)) return 0;
    if (r->program_running < INT32_C(0) || r->program_running > INT32_C(1)) return 0;
    if (r->actual_q_mrad < INT32_C(-6283) || r->actual_q_mrad > INT32_C(6283)) return 0;
    if (r->speed_scaling_pct < INT32_C(0) || r->speed_scaling_pct > INT32_C(100)) return 0;
    return 1;
}
static inline size_t uwrosv2_universal_robots_ur_rtde_receive_telemetry_encode(const uwrosv2_universal_robots_ur_rtde_receive_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_universal_robots_ur_rtde_receive_telemetry_validate(r)) return 0u;
    uwrosv2_universal_robots_put_i32_le(out, INT32_C(1465000452));
    uwrosv2_universal_robots_put_i32_le(out + 4u, r->robot_mode_code);
    uwrosv2_universal_robots_put_i32_le(out + 8u, r->safety_mode_code);
    uwrosv2_universal_robots_put_i32_le(out + 12u, r->program_running);
    uwrosv2_universal_robots_put_i32_le(out + 16u, r->actual_q_mrad);
    uwrosv2_universal_robots_put_i32_le(out + 20u, r->speed_scaling_pct);
    return 24u;
}
static inline int uwrosv2_universal_robots_ur_rtde_receive_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_universal_robots_ur_rtde_receive_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_universal_robots_get_i32_le(data) != INT32_C(1465000452)) return 0;
    out->robot_mode_code = uwrosv2_universal_robots_get_i32_le(data + 4u);
    out->safety_mode_code = uwrosv2_universal_robots_get_i32_le(data + 8u);
    out->program_running = uwrosv2_universal_robots_get_i32_le(data + 12u);
    out->actual_q_mrad = uwrosv2_universal_robots_get_i32_le(data + 16u);
    out->speed_scaling_pct = uwrosv2_universal_robots_get_i32_le(data + 20u);
    return uwrosv2_universal_robots_ur_rtde_receive_telemetry_validate(out);
}

/* UrDashboardClient: Power on UR PolyScope arm, release brakes, and start/stop programs (ur_dashboard_msgs::srv::RawRequest / Load / Play) */
typedef struct {
    uwrosv2_universal_robots_client_t *client;
    uint64_t next_seq;
} uwrosv2_universal_robots_ur_dashboard_client_t;
static inline uwrosv2_universal_robots_ur_dashboard_client_t uwrosv2_universal_robots_ur_dashboard_client_init(uwrosv2_universal_robots_client_t *client) {
    uwrosv2_universal_robots_ur_dashboard_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_universal_robots_ur_dashboard_client_power_on_and_release_brakes(uwrosv2_universal_robots_ur_dashboard_client_t *s, const uwrosv2_universal_robots_ur_dashboard_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_universal_robots_ur_dashboard_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_universal_robots_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* UrRtdeControlClient: Stream 500Hz servoJ setpoints with bounded lookahead & gain (ur_rtde::RTDEControlInterface::servoJ / moveJ) */
typedef struct {
    uwrosv2_universal_robots_client_t *client;
    uint64_t next_seq;
} uwrosv2_universal_robots_ur_rtde_control_client_t;
static inline uwrosv2_universal_robots_ur_rtde_control_client_t uwrosv2_universal_robots_ur_rtde_control_client_init(uwrosv2_universal_robots_client_t *client) {
    uwrosv2_universal_robots_ur_rtde_control_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_universal_robots_ur_rtde_control_client_send_rtde_servo_j(uwrosv2_universal_robots_ur_rtde_control_client_t *s, const uwrosv2_universal_robots_ur_rtde_servo_j_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_universal_robots_ur_rtde_servo_j_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_universal_robots_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* UrToolIoClient: Set UR tool voltage (0/12/24V), controller IO, and payload CoG (ur_msgs::srv::SetIO / SetPayload) */
typedef struct {
    uwrosv2_universal_robots_client_t *client;
    uint64_t next_seq;
} uwrosv2_universal_robots_ur_tool_io_client_t;
static inline uwrosv2_universal_robots_ur_tool_io_client_t uwrosv2_universal_robots_ur_tool_io_client_init(uwrosv2_universal_robots_client_t *client) {
    uwrosv2_universal_robots_ur_tool_io_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_universal_robots_ur_tool_io_client_set_tool_voltage_and_payload(uwrosv2_universal_robots_ur_tool_io_client_t *s, const uwrosv2_universal_robots_ur_tool_io_payload_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_universal_robots_ur_tool_io_payload_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_universal_robots_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* UrRtdeReceiveClient: Decode SafetyStatus, RobotMode, ProgramInformation, and actual q (ur_dashboard_msgs::msg::SafetyStatus / RTDE) */
typedef struct {
    uwrosv2_universal_robots_client_t *client;
    uint64_t next_seq;
} uwrosv2_universal_robots_ur_rtde_receive_client_t;
static inline uwrosv2_universal_robots_ur_rtde_receive_client_t uwrosv2_universal_robots_ur_rtde_receive_client_init(uwrosv2_universal_robots_client_t *client) {
    uwrosv2_universal_robots_ur_rtde_receive_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_universal_robots_ur_rtde_receive_client_read_rtde_and_safety_status(uwrosv2_universal_robots_ur_rtde_receive_client_t *s, const uwrosv2_universal_robots_ur_rtde_receive_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_universal_robots_ur_rtde_receive_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_universal_robots_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_UNIVERSAL_ROBOTS_NATIVE_GROUP_COUNT 2u
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_MODEL "scene.xml"
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_JOINT "shoulder_pan_joint"
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_ACTUATOR "shoulder_pan"
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_ACTUATION "actuator"
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_NQ 6u
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_NV 6u
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_NU 6u
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_UNIVERSAL_ROBOTS_MUJOCO_DIRECT_POS_URAD INT64_C(10815)

static inline int uwrosv2_universal_robots_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 38u) return 0;
    static const uint16_t slots[] = {
        14, 0, 6, 0, 0, 0, 0, 4, 0, 0, 7, 9, 16, 10, 0, 0,
        0, 0, 0, 0, 0, 8, 0, 15, 12, 1, 5, 13, 11, 3, 0, 2,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "RTDEControlInterface::moveJ", 27u },
        { "RTDEControlInterface::moveL", 27u },
        { "RTDEControlInterface::servoJ", 28u },
        { "RTDEControlInterface::speedJ", 28u },
        { "RTDEControlInterface::stopJ", 27u },
        { "RTDEControlInterface::setPayload", 32u },
        { "RTDEControlInterface::zeroFtSensor", 34u },
        { "RTDEReceiveInterface::getActualQ", 32u },
        { "RTDEReceiveInterface::getRobotMode", 34u },
        { "RTDEReceiveInterface::getSafetyMode", 35u },
        { "DashboardClient::powerOn", 24u },
        { "DashboardClient::brakeRelease", 29u },
        { "DashboardClient::play", 21u },
        { "DashboardClient::stop", 21u },
        { "DashboardClient::unlockProtectiveStop", 37u },
        { "RTDEIOInterface::setStandardDigitalOut", 38u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 2u; ++i) {
        const uint16_t slot = slots[(h + i) & 31u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_universal_robots_has_native_method(const char *name) {
    return name && uwrosv2_universal_robots_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_universal_robots_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",ur_dashboard_msgs,ur_msgs,"
    };
    return uwrosv2_universal_robots_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_universal_robots_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_universal_robots_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_universal_robots_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_universal_robots_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_universal_robots_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_universal_robots_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_universal_robots_put_u64_le(out, seq);
    uwrosv2_universal_robots_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_universal_robots_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_universal_robots_put_u64_le(out + 256u, abits);
    uwrosv2_universal_robots_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_universal_robots_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_universal_robots_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_universal_robots_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_universal_robots_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
