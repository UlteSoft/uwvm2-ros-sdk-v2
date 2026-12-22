/** Public deep_robotics Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_DEEP_ROBOTICS_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.deep_robotics.v1"
#define UWROSV2_DEEP_ROBOTICS_DEFAULT_VERSION UINT32_C(65792)
#define UWROSV2_DEEP_ROBOTICS_DEFAULT_PROFILE_ID UINT32_C(247606524)
#define UWROSV2_DEEP_ROBOTICS_HAS_PROFILE 1
#define UWROSV2_DEEP_ROBOTICS_HAS_RT 0
#define UWROSV2_DEEP_ROBOTICS_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_DEEP_ROBOTICS_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_COUNT 44u
#define UWROSV2_DEEP_ROBOTICS_PROFILE_COUNT 21u
#define UWROSV2_DEEP_ROBOTICS_OFFICIAL_RECORD_COUNT 44u
#define UWROSV2_DEEP_ROBOTICS_OFFICIAL_CONSTANT_COUNT 14u
#define UWROSV2_DEEP_ROBOTICS_ROUTE_COUNT 435u
#define UWROSV2_DEEP_ROBOTICS_ROUTE_SAMPLE_COUNT 16u
#define UWROSV2_DEEP_ROBOTICS_FEEDBACK_ROUTE_COUNT 197u
#define UWROSV2_DEEP_ROBOTICS_COMMAND_ROUTE_COUNT 238u
#define UWROSV2_DEEP_ROBOTICS_RT_OP_COUNT 0u
#define UWROSV2_DEEP_ROBOTICS_NATIVE_METHOD_COUNT 16u
#define UWROSV2_DEEP_ROBOTICS_AGP_HEADER_LEN 24u
#define UWROSV2_DEEP_ROBOTICS_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_DEEP_ROBOTICS_PROFILE_DR02_MONITOR_1_0_0 UINT32_C(1560655757)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_DR02_PRO_SIM_1_2_0 UINT32_C(4030549708)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_DR02_PRO_1_4_0 UINT32_C(2278995488)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_DR02_STD_SIM_1_2_0 UINT32_C(4005795130)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_DR02_STD_1_3_0 UINT32_C(2332643467)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_DRDDS_1_1_0 UINT32_C(247606524)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_LITE3_TRANSFER_0_0_0 UINT32_C(3410881450)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_LITE3_UDP_0_1_0 UINT32_C(2832499959)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_LITE3_1_3_0 UINT32_C(3602970516)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_M20_MONITOR_1_0_0 UINT32_C(2963382702)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_M20_PRO_1_4_1 UINT32_C(2960084068)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_M20_1_4_1 UINT32_C(1139889934)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_M20S_MONITOR_1_0_0 UINT32_C(3213968151)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_M20S_1_4_1 UINT32_C(13283751)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 UINT32_C(749285645)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_S10_MONITOR_1_0_0 UINT32_C(3586260183)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_S10_PIPER_1_0_0 UINT32_C(1476170863)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_S10_1_4_1 UINT32_C(422194407)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_X30_MONITOR_3_0_26 UINT32_C(4011931858)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_X30_ROS1_4_0_0 UINT32_C(3741754872)
#define UWROSV2_DEEP_ROBOTICS_PROFILE_X30_UDP_2_2_90 UINT32_C(83968907)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD UINT32_C(6503542)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE UINT32_C(88451506)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_NAVSAT UINT32_C(320355540)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 UINT32_C(330273489)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE UINT32_C(455343043)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT UINT32_C(500446598)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE UINT32_C(898730677)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_STD_MSGS_MSG_HEADER UINT32_C(1051438685)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY UINT32_C(1169682312)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_STD_MSGS_MSG_STRING UINT32_C(1195749121)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_SENSOR_MSGS_MSG_IMU UINT32_C(1719955074)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_IMUDATA UINT32_C(1833565664)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_MOTIONINFO UINT32_C(2075917733)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_GAITVALUE UINT32_C(2079150903)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_STDMSGINT32 UINT32_C(2207489839)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE UINT32_C(2261145161)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTSCMD UINT32_C(2305776406)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE UINT32_C(2431855057)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTS UINT32_C(2447685958)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_STEERVALUE UINT32_C(2508219293)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTDATACMD UINT32_C(2528055727)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME UINT32_C(2749373673)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTSDATA UINT32_C(2828764262)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_STEER UINT32_C(2889427812)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 UINT32_C(2891988608)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_BATTERYDATA UINT32_C(2960186268)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE UINT32_C(2985065866)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE UINT32_C(3040727479)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_NAVSATVALUE UINT32_C(3047259309)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE UINT32_C(3090543092)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTDATA UINT32_C(3199845825)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_STDSTATUS UINT32_C(3224625190)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTVALUE UINT32_C(3412194622)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_NAVCMD UINT32_C(3535129880)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION UINT32_C(3542516987)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_FAULTEVENT UINT32_C(3551257139)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE UINT32_C(3644397911)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_GAIT UINT32_C(3723199382)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_METATYPE UINT32_C(3852858626)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_MOTIONSTATE UINT32_C(3862930198)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST UINT32_C(3865500445)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE UINT32_C(3920556359)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE UINT32_C(4030343271)
#define UWROSV2_DEEP_ROBOTICS_WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST UINT32_C(4082438254)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT INT32_C(6)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL INT32_C(5)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG INT32_C(0)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG INT32_C(7)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR INT32_C(4)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO INT32_C(1)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE INT32_C(2)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN INT32_C(3)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_TYPE_START INT32_C(1)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP INT32_C(2)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_GAIT_GAIT_TROT INT32_C(1)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_GAIT_GAIT_PRONK INT32_C(2)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND INT32_C(1)
#define UWROSV2_DEEP_ROBOTICS_CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING INT32_C(0)

#if defined(__wasm__)
# define U2ROS_DEEP_ROBOTICS_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.deep_robotics.v1"), import_name(name)))
#else
# define U2ROS_DEEP_ROBOTICS_IMPORT(name)
#endif
U2ROS_DEEP_ROBOTICS_IMPORT("version") uint32_t u2ros_deep_robotics_version(void);
U2ROS_DEEP_ROBOTICS_IMPORT("profile") uint32_t u2ros_deep_robotics_profile(void);
U2ROS_DEEP_ROBOTICS_IMPORT("wire.decode") uint32_t u2ros_deep_robotics_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_DEEP_ROBOTICS_IMPORT("wire.encode") uint32_t u2ros_deep_robotics_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_DEEP_ROBOTICS_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_DEEP_ROBOTICS_IO(name, symbol) U2ROS_DEEP_ROBOTICS_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_DEEP_ROBOTICS_IO("feedback.submit", u2ros_deep_robotics_feedback_submit);
U2ROS_DEEP_ROBOTICS_IO("feedback.take", u2ros_deep_robotics_feedback_take);
U2ROS_DEEP_ROBOTICS_IO("command.submit", u2ros_deep_robotics_command_submit);
U2ROS_DEEP_ROBOTICS_IO("command.result", u2ros_deep_robotics_command_result);
#undef U2ROS_DEEP_ROBOTICS_IO
#undef U2ROS_DEEP_ROBOTICS_IMPORT

static const uint8_t uwrosv2_deep_robotics_observation_template[40] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x80, 0x3e, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x40, 0xbf, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x18, 0x41
};

typedef struct {
    float roll;
    float yaw;
    float omega_z;
    float acc_z;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[43];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_deep_robotics_observation_t;

static inline void uwrosv2_deep_robotics_observation_init(uwrosv2_deep_robotics_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->roll = 0.25f;
    rec->yaw = -0.75f;
    rec->omega_z = 1.5f;
    rec->acc_z = 9.5f;
}
static inline uwrosv2_deep_robotics_observation_t uwrosv2_deep_robotics_observation_sample(void) {
    uwrosv2_deep_robotics_observation_t rec;
    uwrosv2_deep_robotics_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_deep_robotics_observation_decode(const uint8_t *data, size_t size, uwrosv2_deep_robotics_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)2u, (size_t)0u },
        { (size_t)5u, (size_t)0u },
        { (size_t)8u, (size_t)0u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_deep_robotics_observation_layout, sizeof uwrosv2_deep_robotics_observation_layout / sizeof uwrosv2_deep_robotics_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->roll, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->yaw, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[2]; memcpy(&out->omega_z, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[3]; memcpy(&out->acc_z, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_deep_robotics_observation_encode(const uwrosv2_deep_robotics_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_deep_robotics_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 12u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 24u;
    if (at2 > n || 4u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 36u;
    if (at3 > n || 4u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_deep_robotics_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->roll), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->yaw), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->omega_z), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->acc_z), 4);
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
static inline size_t uwrosv2_deep_robotics_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_deep_robotics_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_deep_robotics_client_t;

static inline uwrosv2_deep_robotics_client_t uwrosv2_deep_robotics_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_deep_robotics_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_deep_robotics_client_version(void) { return u2ros_deep_robotics_version(); }
static inline uint32_t uwrosv2_deep_robotics_client_profile(void) { return u2ros_deep_robotics_profile(); }

static inline uint32_t uwrosv2_deep_robotics_client_encode_wire_at(const uwrosv2_deep_robotics_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_deep_robotics_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_deep_robotics_client_decode_wire_at(const uwrosv2_deep_robotics_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_deep_robotics_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_deep_robotics_client_feedback_submit_at(const uwrosv2_deep_robotics_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_deep_robotics_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_deep_robotics_client_feedback_take_at(const uwrosv2_deep_robotics_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_deep_robotics_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_deep_robotics_client_command_submit_at(const uwrosv2_deep_robotics_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_deep_robotics_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_deep_robotics_client_command_result_at(const uwrosv2_deep_robotics_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_deep_robotics_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_deep_robotics_client_encode_wire(const uwrosv2_deep_robotics_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_DEEP_ROBOTICS_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_deep_robotics_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_deep_robotics_client_decode_wire(const uwrosv2_deep_robotics_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_DEEP_ROBOTICS_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_deep_robotics_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_deep_robotics_client_feedback_submit(const uwrosv2_deep_robotics_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_deep_robotics_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_deep_robotics_client_feedback_take(const uwrosv2_deep_robotics_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_deep_robotics_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_deep_robotics_client_command_submit(const uwrosv2_deep_robotics_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_deep_robotics_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_deep_robotics_client_command_result(const uwrosv2_deep_robotics_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_deep_robotics_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_deep_robotics_client_submit_command_seq(const uwrosv2_deep_robotics_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_deep_robotics_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_deep_robotics_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_deep_robotics_client_submit_feedback_seq(const uwrosv2_deep_robotics_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_deep_robotics_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_deep_robotics_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_deep_robotics_client_encode_observation_wire(const uwrosv2_deep_robotics_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_deep_robotics_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[43];
    size_t rlen = uwrosv2_deep_robotics_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_deep_robotics_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_deep_robotics_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_deep_robotics_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",builtin_interfaces/msg/Time,drdds/msg/BatteryData,drdds/msg/BatteryDataValue,drdds/msg/FaultEvent,drdds/msg/FaultEventArray,drdds/msg/Gait,drdds/msg/GaitValue,drdds/msg/ImuData,drdds/msg/ImuDataValue,drdds/msg/JointCmdValue,drdds/msg/JointData,drdds/msg/JointDataCmd,drdds/msg/JointValue,drdds/msg/Joints,drdds/msg/JointsCmd,drdds/msg/JointsData,drdds/msg/JointsDataCmd,drdds/msg/JointsDataCmdValue,drdds/msg/JointsDataValue,drdds/msg/LedStatusLight,drdds/msg/LedStatusLightValue,drdds/msg/MetaType,drdds/msg/MotionInfo,drdds/msg/MotionInfoValue,drdds/msg/MotionState,drdds/msg/MotionStateValue,drdds/msg/NavCmd,drdds/msg/NavCmdValue,drdds/msg/NavSat,drdds/msg/NavSatValue,drdds/msg/StdMsgFloat32,drdds/msg/StdMsgInt32,drdds/msg/StdStatus,drdds/msg/Steer,drdds/msg/SteerValue,drdds/srv/StdSrvInt32_Request,drdds/srv/StdSrvInt32_Response,drdds/srv/StdSrvString_Request,drdds/srv/StdSrvString_Response,geometry_msgs/msg/Quaternion,geometry_msgs/msg/Vector3,sensor_msgs/msg/Imu,std_msgs/msg/Header,std_msgs/msg/String,"
    };
    return uwrosv2_deep_robotics_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_deep_robotics_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
    };
    return uwrosv2_deep_robotics_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_deep_robotics_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/monitor/3145729/15728640,/monitor/3145730/15728640,/monitor/3145828/15728640,/monitor/3145855/15728640,/IMU_DATA_BASE,/IMU_DATA_HEAD,"
    };
    static const char *const cmd_chunks[1] = {
        ",/monitor/3145730/4194305,/DEVELOPER_MODE,/site_bind/drdds/srv/StdSrvInt32,/monitor/3145729/1048578,/monitor/3145729/2097154,/monitor/3145729/3145730,/monitor/3145730/4194306,/monitor/3145828/5,"
    };
    if (uwrosv2_deep_robotics_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_deep_robotics_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_deep_robotics_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_deep_robotics_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_deep_robotics_agp_page_t;

static inline size_t uwrosv2_deep_robotics_agp_encode_page(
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

static inline int uwrosv2_deep_robotics_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_deep_robotics_agp_page_t *out) {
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

/* Vendor Domain SDK: Deep Robotics Lite3 / X30 Quadruped SDK (12 DOF @ 1000 Hz) */
#define UWROSV2_DEEP_ROBOTICS_DOMAIN_DOF 12u
#define UWROSV2_DEEP_ROBOTICS_DOMAIN_CONTROL_HZ 1000u
#define UWROSV2_DEEP_ROBOTICS_DR_MODE_PASSIVE INT32_C(0)
#define UWROSV2_DEEP_ROBOTICS_DR_MODE_STAND_UP INT32_C(1)
#define UWROSV2_DEEP_ROBOTICS_DR_MODE_TROT INT32_C(2)
#define UWROSV2_DEEP_ROBOTICS_DR_MODE_JOINT_RT INT32_C(4)
#define UWROSV2_DEEP_ROBOTICS_DR_GAIT_NORMAL INT32_C(0)
#define UWROSV2_DEEP_ROBOTICS_DR_GAIT_STAIRS INT32_C(1)
#define UWROSV2_DEEP_ROBOTICS_DR_PAYLOAD_POWER_ON INT32_C(1)
#define UWROSV2_DEEP_ROBOTICS_DR_IMU_NOMINAL INT32_C(0)

static inline void uwrosv2_deep_robotics_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_deep_robotics_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* DeepRoboticsGaitModeCmd: Deep Robotics locomotion posture and gait mode command */
typedef struct {
    int32_t robot_mode_code; /* enum [0..6] */
    int32_t gait_type_code; /* enum [0..4] */
    int32_t body_height_mm; /* mm [180..480] */
    int32_t stand_enable_bit; /* bool [0..1] */
    int32_t watchdog_ms; /* ms [10..2000] */
} uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t;
static inline uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_sample(void) {
    uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t r = { INT32_C(2), INT32_C(1), INT32_C(320), INT32_C(1), INT32_C(100) };
    return r;
}
static inline int uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_validate(const uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->robot_mode_code < INT32_C(0) || r->robot_mode_code > INT32_C(6)) return 0;
    if (r->gait_type_code < INT32_C(0) || r->gait_type_code > INT32_C(4)) return 0;
    if (r->body_height_mm < INT32_C(180) || r->body_height_mm > INT32_C(480)) return 0;
    if (r->stand_enable_bit < INT32_C(0) || r->stand_enable_bit > INT32_C(1)) return 0;
    if (r->watchdog_ms < INT32_C(10) || r->watchdog_ms > INT32_C(2000)) return 0;
    return 1;
}
static inline size_t uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_encode(const uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_validate(r)) return 0u;
    uwrosv2_deep_robotics_put_i32_le(out, INT32_C(1464993537));
    uwrosv2_deep_robotics_put_i32_le(out + 4u, r->robot_mode_code);
    uwrosv2_deep_robotics_put_i32_le(out + 8u, r->gait_type_code);
    uwrosv2_deep_robotics_put_i32_le(out + 12u, r->body_height_mm);
    uwrosv2_deep_robotics_put_i32_le(out + 16u, r->stand_enable_bit);
    uwrosv2_deep_robotics_put_i32_le(out + 20u, r->watchdog_ms);
    return 24u;
}
static inline int uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_deep_robotics_get_i32_le(data) != INT32_C(1464993537)) return 0;
    out->robot_mode_code = uwrosv2_deep_robotics_get_i32_le(data + 4u);
    out->gait_type_code = uwrosv2_deep_robotics_get_i32_le(data + 8u);
    out->body_height_mm = uwrosv2_deep_robotics_get_i32_le(data + 12u);
    out->stand_enable_bit = uwrosv2_deep_robotics_get_i32_le(data + 16u);
    out->watchdog_ms = uwrosv2_deep_robotics_get_i32_le(data + 20u);
    return uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_validate(out);
}

/* DeepRoboticsJointTorqueCmd: 1kHz Deep Robotics quadruped 12-DOF leg joint torque setpoint */
typedef struct {
    int32_t leg_index; /* leg [0..3] */
    int32_t joint_index; /* joint [0..11] */
    int32_t pos_q_mrad; /* mrad [-3142..3142] */
    int32_t vel_dq_mrad_s; /* mrad/s [-12000..12000] */
    int32_t torque_ff_mnm; /* mNm [-80000..80000] */
} uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t;
static inline uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_sample(void) {
    uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t r = { INT32_C(0), INT32_C(2), INT32_C(-780), INT32_C(1500), INT32_C(12000) };
    return r;
}
static inline int uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_validate(const uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t *r) {
    if (!r) return 0;
    if (r->leg_index < INT32_C(0) || r->leg_index > INT32_C(3)) return 0;
    if (r->joint_index < INT32_C(0) || r->joint_index > INT32_C(11)) return 0;
    if (r->pos_q_mrad < INT32_C(-3142) || r->pos_q_mrad > INT32_C(3142)) return 0;
    if (r->vel_dq_mrad_s < INT32_C(-12000) || r->vel_dq_mrad_s > INT32_C(12000)) return 0;
    if (r->torque_ff_mnm < INT32_C(-80000) || r->torque_ff_mnm > INT32_C(80000)) return 0;
    return 1;
}
static inline size_t uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_encode(const uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_validate(r)) return 0u;
    uwrosv2_deep_robotics_put_i32_le(out, INT32_C(1464993538));
    uwrosv2_deep_robotics_put_i32_le(out + 4u, r->leg_index);
    uwrosv2_deep_robotics_put_i32_le(out + 8u, r->joint_index);
    uwrosv2_deep_robotics_put_i32_le(out + 12u, r->pos_q_mrad);
    uwrosv2_deep_robotics_put_i32_le(out + 16u, r->vel_dq_mrad_s);
    uwrosv2_deep_robotics_put_i32_le(out + 20u, r->torque_ff_mnm);
    return 24u;
}
static inline int uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_decode(const uint8_t *data, size_t len, uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_deep_robotics_get_i32_le(data) != INT32_C(1464993538)) return 0;
    out->leg_index = uwrosv2_deep_robotics_get_i32_le(data + 4u);
    out->joint_index = uwrosv2_deep_robotics_get_i32_le(data + 8u);
    out->pos_q_mrad = uwrosv2_deep_robotics_get_i32_le(data + 12u);
    out->vel_dq_mrad_s = uwrosv2_deep_robotics_get_i32_le(data + 16u);
    out->torque_ff_mnm = uwrosv2_deep_robotics_get_i32_le(data + 20u);
    return uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_validate(out);
}

/* DeepRoboticsPayloadIoCmd: Deep Robotics payload rail, LiDAR power, and obstacle lighting */
typedef struct {
    int32_t payload_rail_bit; /* bool [0..1] */
    int32_t lidar_power_bit; /* bool [0..1] */
    int32_t headlight_pct; /* pct [0..100] */
    int32_t gait_step_height_mm; /* mm [20..180] */
    int32_t aux_port_idx; /* port [0..7] */
} uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t;
static inline uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_sample(void) {
    uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(75), INT32_C(90), INT32_C(1) };
    return r;
}
static inline int uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_validate(const uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t *r) {
    if (!r) return 0;
    if (r->payload_rail_bit < INT32_C(0) || r->payload_rail_bit > INT32_C(1)) return 0;
    if (r->lidar_power_bit < INT32_C(0) || r->lidar_power_bit > INT32_C(1)) return 0;
    if (r->headlight_pct < INT32_C(0) || r->headlight_pct > INT32_C(100)) return 0;
    if (r->gait_step_height_mm < INT32_C(20) || r->gait_step_height_mm > INT32_C(180)) return 0;
    if (r->aux_port_idx < INT32_C(0) || r->aux_port_idx > INT32_C(7)) return 0;
    return 1;
}
static inline size_t uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_encode(const uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_validate(r)) return 0u;
    uwrosv2_deep_robotics_put_i32_le(out, INT32_C(1464993539));
    uwrosv2_deep_robotics_put_i32_le(out + 4u, r->payload_rail_bit);
    uwrosv2_deep_robotics_put_i32_le(out + 8u, r->lidar_power_bit);
    uwrosv2_deep_robotics_put_i32_le(out + 12u, r->headlight_pct);
    uwrosv2_deep_robotics_put_i32_le(out + 16u, r->gait_step_height_mm);
    uwrosv2_deep_robotics_put_i32_le(out + 20u, r->aux_port_idx);
    return 24u;
}
static inline int uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_decode(const uint8_t *data, size_t len, uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_deep_robotics_get_i32_le(data) != INT32_C(1464993539)) return 0;
    out->payload_rail_bit = uwrosv2_deep_robotics_get_i32_le(data + 4u);
    out->lidar_power_bit = uwrosv2_deep_robotics_get_i32_le(data + 8u);
    out->headlight_pct = uwrosv2_deep_robotics_get_i32_le(data + 12u);
    out->gait_step_height_mm = uwrosv2_deep_robotics_get_i32_le(data + 16u);
    out->aux_port_idx = uwrosv2_deep_robotics_get_i32_le(data + 20u);
    return uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_validate(out);
}

/* DeepRoboticsStateTelemetry: Deep Robotics IMU orientation, contact force, and leg telemetry */
typedef struct {
    int32_t robot_mode_code; /* enum [0..6] */
    int32_t imu_roll_mrad; /* mrad [-1570..1570] */
    int32_t foot_contact_mask; /* mask [0..15] */
    int32_t batt_voltage_mv; /* mV [36000..58800] */
    int32_t joint_temp_mc; /* mdegC [-10000..95000] */
} uwrosv2_deep_robotics_deep_robotics_state_telemetry_t;
static inline uwrosv2_deep_robotics_deep_robotics_state_telemetry_t uwrosv2_deep_robotics_deep_robotics_state_telemetry_sample(void) {
    uwrosv2_deep_robotics_deep_robotics_state_telemetry_t r = { INT32_C(2), INT32_C(8), INT32_C(10), INT32_C(49500), INT32_C(43000) };
    return r;
}
static inline int uwrosv2_deep_robotics_deep_robotics_state_telemetry_validate(const uwrosv2_deep_robotics_deep_robotics_state_telemetry_t *r) {
    if (!r) return 0;
    if (r->robot_mode_code < INT32_C(0) || r->robot_mode_code > INT32_C(6)) return 0;
    if (r->imu_roll_mrad < INT32_C(-1570) || r->imu_roll_mrad > INT32_C(1570)) return 0;
    if (r->foot_contact_mask < INT32_C(0) || r->foot_contact_mask > INT32_C(15)) return 0;
    if (r->batt_voltage_mv < INT32_C(36000) || r->batt_voltage_mv > INT32_C(58800)) return 0;
    if (r->joint_temp_mc < INT32_C(-10000) || r->joint_temp_mc > INT32_C(95000)) return 0;
    return 1;
}
static inline size_t uwrosv2_deep_robotics_deep_robotics_state_telemetry_encode(const uwrosv2_deep_robotics_deep_robotics_state_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_deep_robotics_deep_robotics_state_telemetry_validate(r)) return 0u;
    uwrosv2_deep_robotics_put_i32_le(out, INT32_C(1464993540));
    uwrosv2_deep_robotics_put_i32_le(out + 4u, r->robot_mode_code);
    uwrosv2_deep_robotics_put_i32_le(out + 8u, r->imu_roll_mrad);
    uwrosv2_deep_robotics_put_i32_le(out + 12u, r->foot_contact_mask);
    uwrosv2_deep_robotics_put_i32_le(out + 16u, r->batt_voltage_mv);
    uwrosv2_deep_robotics_put_i32_le(out + 20u, r->joint_temp_mc);
    return 24u;
}
static inline int uwrosv2_deep_robotics_deep_robotics_state_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_deep_robotics_deep_robotics_state_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_deep_robotics_get_i32_le(data) != INT32_C(1464993540)) return 0;
    out->robot_mode_code = uwrosv2_deep_robotics_get_i32_le(data + 4u);
    out->imu_roll_mrad = uwrosv2_deep_robotics_get_i32_le(data + 8u);
    out->foot_contact_mask = uwrosv2_deep_robotics_get_i32_le(data + 12u);
    out->batt_voltage_mv = uwrosv2_deep_robotics_get_i32_le(data + 16u);
    out->joint_temp_mc = uwrosv2_deep_robotics_get_i32_le(data + 20u);
    return uwrosv2_deep_robotics_deep_robotics_state_telemetry_validate(out);
}

/* DeepRoboticsGaitModeClient: Switch Lite3/X30 between passive, stand, trot, and stair gaits (drdds::RobotCommand::SetMode) */
typedef struct {
    uwrosv2_deep_robotics_client_t *client;
    uint64_t next_seq;
} uwrosv2_deep_robotics_deep_robotics_gait_mode_client_t;
static inline uwrosv2_deep_robotics_deep_robotics_gait_mode_client_t uwrosv2_deep_robotics_deep_robotics_gait_mode_client_init(uwrosv2_deep_robotics_client_t *client) {
    uwrosv2_deep_robotics_deep_robotics_gait_mode_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_deep_robotics_deep_robotics_gait_mode_client_set_locomotion_gait(uwrosv2_deep_robotics_deep_robotics_gait_mode_client_t *s, const uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_deep_robotics_deep_robotics_gait_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_deep_robotics_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* DeepRoboticsJointTorqueClient: Stream 1kHz 12-DOF leg joint position/velocity/torque commands (drdds::LowCmd::Publish) */
typedef struct {
    uwrosv2_deep_robotics_client_t *client;
    uint64_t next_seq;
} uwrosv2_deep_robotics_deep_robotics_joint_torque_client_t;
static inline uwrosv2_deep_robotics_deep_robotics_joint_torque_client_t uwrosv2_deep_robotics_deep_robotics_joint_torque_client_init(uwrosv2_deep_robotics_client_t *client) {
    uwrosv2_deep_robotics_deep_robotics_joint_torque_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_deep_robotics_deep_robotics_joint_torque_client_send_leg_joint_command(uwrosv2_deep_robotics_deep_robotics_joint_torque_client_t *s, const uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_deep_robotics_deep_robotics_joint_torque_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_deep_robotics_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* DeepRoboticsPayloadIoClient: Toggle auxiliary payload rails, LiDAR power, and front lights (drdds::AuxControl::SetPayloadPower) */
typedef struct {
    uwrosv2_deep_robotics_client_t *client;
    uint64_t next_seq;
} uwrosv2_deep_robotics_deep_robotics_payload_io_client_t;
static inline uwrosv2_deep_robotics_deep_robotics_payload_io_client_t uwrosv2_deep_robotics_deep_robotics_payload_io_client_init(uwrosv2_deep_robotics_client_t *client) {
    uwrosv2_deep_robotics_deep_robotics_payload_io_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_deep_robotics_deep_robotics_payload_io_client_configure_payload_rails(uwrosv2_deep_robotics_deep_robotics_payload_io_client_t *s, const uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_deep_robotics_deep_robotics_payload_io_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_deep_robotics_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* DeepRoboticsStateTelemetryClient: Decode IMU attitude, foot contact state, and thermal telemetry (drdds::ImuDataValue / RobotState) */
typedef struct {
    uwrosv2_deep_robotics_client_t *client;
    uint64_t next_seq;
} uwrosv2_deep_robotics_deep_robotics_state_telemetry_client_t;
static inline uwrosv2_deep_robotics_deep_robotics_state_telemetry_client_t uwrosv2_deep_robotics_deep_robotics_state_telemetry_client_init(uwrosv2_deep_robotics_client_t *client) {
    uwrosv2_deep_robotics_deep_robotics_state_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_deep_robotics_deep_robotics_state_telemetry_client_decode_imu_and_contact(uwrosv2_deep_robotics_deep_robotics_state_telemetry_client_t *s, const uwrosv2_deep_robotics_deep_robotics_state_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_deep_robotics_deep_robotics_state_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_deep_robotics_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_DEEP_ROBOTICS_NATIVE_GROUP_COUNT 2u
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_MODEL "Lite3.xml"
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_JOINT "FL_HipX_joint"
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_ACTUATOR "FL_HipX_joint_ctrl"
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_ACTUATION "actuator"
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_NQ 19u
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_NV 18u
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_NU 12u
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_DEEP_ROBOTICS_MUJOCO_DIRECT_POS_URAD INT64_C(42705)

static inline int uwrosv2_deep_robotics_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 29u) return 0;
    static const uint16_t slots[] = {
        0, 0, 0, 0, 0, 15, 9, 0, 4, 0, 0, 0, 14, 5, 0, 0,
        3, 0, 0, 0, 12, 16, 8, 11, 13, 2, 7, 10, 6, 0, 1, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "Sender::SendCmd", 15u },
        { "Sender::RobotCtl", 16u },
        { "Sender::AllJointBackZero", 24u },
        { "Receiver::GetRobotData", 22u },
        { "Receiver::GetImuData", 20u },
        { "Receiver::GetJointData", 22u },
        { "ParseCommand::SetGait", 21u },
        { "ParseCommand::SendMove", 22u },
        { "ParseCommand::StandUp", 21u },
        { "ParseCommand::LieDown", 21u },
        { "ParseCommand::TriggerDamping", 28u },
        { "ParseCommand::SetPayloadPower", 29u },
        { "ParseCommand::YawTurn", 21u },
        { "ParseCommand::RollPitch", 23u },
        { "Receiver::GetBatteryData", 24u },
        { "Receiver::GetFaultEvents", 24u },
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
static inline int uwrosv2_deep_robotics_has_native_method(const char *name) {
    return name && uwrosv2_deep_robotics_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_deep_robotics_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",drdds,dr_sdk,"
    };
    return uwrosv2_deep_robotics_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_deep_robotics_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_deep_robotics_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_deep_robotics_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_deep_robotics_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_deep_robotics_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_deep_robotics_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_deep_robotics_put_u64_le(out, seq);
    uwrosv2_deep_robotics_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_deep_robotics_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_deep_robotics_put_u64_le(out + 256u, abits);
    uwrosv2_deep_robotics_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_deep_robotics_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_deep_robotics_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_deep_robotics_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_deep_robotics_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
