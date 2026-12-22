/** Public ros2 Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_ROS2_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.ros2.v1"
#define UWROSV2_ROS2_DEFAULT_VERSION UINT32_C(131072)
#define UWROSV2_ROS2_DEFAULT_PROFILE_ID UINT32_C(1436092777)
#define UWROSV2_ROS2_HAS_PROFILE 1
#define UWROSV2_ROS2_HAS_RT 0
#define UWROSV2_ROS2_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_ROS2_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_ROS2_WIRE_TYPE_COUNT 6u
#define UWROSV2_ROS2_PROFILE_COUNT 4u
#define UWROSV2_ROS2_OFFICIAL_RECORD_COUNT 21u
#define UWROSV2_ROS2_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_ROS2_ROUTE_COUNT 17u
#define UWROSV2_ROS2_ROUTE_SAMPLE_COUNT 12u
#define UWROSV2_ROS2_FEEDBACK_ROUTE_COUNT 13u
#define UWROSV2_ROS2_COMMAND_ROUTE_COUNT 4u
#define UWROSV2_ROS2_RT_OP_COUNT 0u
#define UWROSV2_ROS2_NATIVE_METHOD_COUNT 16u
#define UWROSV2_ROS2_AGP_HEADER_LEN 24u
#define UWROSV2_ROS2_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_ROS2_PROFILE_HUMBLE_2_0_0 UINT32_C(3154917560)
#define UWROSV2_ROS2_PROFILE_JAZZY_2_0_0 UINT32_C(1436092777)
#define UWROSV2_ROS2_PROFILE_KHI_ROS2_1_0_0 UINT32_C(2383469745)
#define UWROSV2_ROS2_PROFILE_MELFA_ROS2_1_0_0 UINT32_C(1090713434)
#define UWROSV2_ROS2_WIRE_TYPE_BUILTIN_INTERFACES_DURATION UINT32_C(1)
#define UWROSV2_ROS2_WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT UINT32_C(391925530)
#define UWROSV2_ROS2_WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO UINT32_C(1673698667)
#define UWROSV2_ROS2_WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE UINT32_C(3875915072)
#define UWROSV2_ROS2_WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE UINT32_C(3450438218)
#define UWROSV2_ROS2_WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE UINT32_C(1865653082)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED INT32_C(1)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE INT32_C(2)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE INT32_C(3)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED INT32_C(4)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE INT32_C(1)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE INT32_C(3)
#define UWROSV2_ROS2_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING INT32_C(2)
#define UWROSV2_ROS2_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED INT32_C(4)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE INT32_C(4)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP INT32_C(2)
#define UWROSV2_ROS2_CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN INT32_C(5)
#define UWROSV2_ROS2_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN INT32_C(0)
#define UWROSV2_ROS2_CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED INT32_C(6)

#if defined(__wasm__)
# define U2ROS_ROS2_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.ros2.v1"), import_name(name)))
#else
# define U2ROS_ROS2_IMPORT(name)
#endif
U2ROS_ROS2_IMPORT("version") uint32_t u2ros_ros2_version(void);
U2ROS_ROS2_IMPORT("profile") uint32_t u2ros_ros2_profile(void);
U2ROS_ROS2_IMPORT("wire.decode") uint32_t u2ros_ros2_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_ROS2_IMPORT("wire.encode") uint32_t u2ros_ros2_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_ROS2_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_ROS2_IO(name, symbol) U2ROS_ROS2_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_ROS2_IO("feedback.submit", u2ros_ros2_feedback_submit);
U2ROS_ROS2_IO("feedback.take", u2ros_ros2_feedback_take);
U2ROS_ROS2_IO("command.submit", u2ros_ros2_command_submit);
U2ROS_ROS2_IO("command.result", u2ros_ros2_command_result);
#undef U2ROS_ROS2_IO
#undef U2ROS_ROS2_IMPORT

static const uint8_t uwrosv2_ros2_observation_template[12] = {
    0x00, 0x01, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff, 0x00, 0xa3, 0xe1, 0x11
};

typedef struct {
    int32_t sec;
    uint32_t nanosec;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[15];
    size_t wire_size;
    size_t wire_positions[2];
} uwrosv2_ros2_observation_t;

static inline void uwrosv2_ros2_observation_init(uwrosv2_ros2_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->sec = -2;
    rec->nanosec = 300000000u;
}
static inline uwrosv2_ros2_observation_t uwrosv2_ros2_observation_sample(void) {
    uwrosv2_ros2_observation_t rec;
    uwrosv2_ros2_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_ros2_observation_decode(const uint8_t *data, size_t size, uwrosv2_ros2_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[2];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)1u, (size_t)0u },
    };
    uint64_t bits[2];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_ros2_observation_layout, sizeof uwrosv2_ros2_observation_layout / sizeof uwrosv2_ros2_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->sec, &w_, sizeof w_); }
    out->nanosec = (uint32_t)bits[1];
    return 1;
}

static inline size_t uwrosv2_ros2_observation_encode(const uwrosv2_ros2_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_ros2_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 8u;
    if (at1 > n || 4u > n - at1) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_ros2_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint32_t _bits = (uint32_t)(rec->sec);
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
        uint32_t _bits = (uint32_t)(rec->nanosec);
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
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_ros2_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_ros2_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_ros2_client_t;

static inline uwrosv2_ros2_client_t uwrosv2_ros2_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_ros2_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_ros2_client_version(void) { return u2ros_ros2_version(); }
static inline uint32_t uwrosv2_ros2_client_profile(void) { return u2ros_ros2_profile(); }

static inline uint32_t uwrosv2_ros2_client_encode_wire_at(const uwrosv2_ros2_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ros2_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ros2_client_decode_wire_at(const uwrosv2_ros2_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ros2_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ros2_client_feedback_submit_at(const uwrosv2_ros2_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ros2_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ros2_client_feedback_take_at(const uwrosv2_ros2_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ros2_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ros2_client_command_submit_at(const uwrosv2_ros2_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ros2_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ros2_client_command_result_at(const uwrosv2_ros2_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ros2_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ros2_client_encode_wire(const uwrosv2_ros2_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_ROS2_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ros2_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ros2_client_decode_wire(const uwrosv2_ros2_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_ROS2_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ros2_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ros2_client_feedback_submit(const uwrosv2_ros2_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ros2_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ros2_client_feedback_take(const uwrosv2_ros2_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ros2_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ros2_client_command_submit(const uwrosv2_ros2_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ros2_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ros2_client_command_result(const uwrosv2_ros2_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ros2_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ros2_client_submit_command_seq(const uwrosv2_ros2_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_ros2_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_ros2_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_ros2_client_submit_feedback_seq(const uwrosv2_ros2_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_ros2_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_ros2_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_ros2_client_encode_observation_wire(const uwrosv2_ros2_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_ros2_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[15];
    size_t rlen = uwrosv2_ros2_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_ros2_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_ros2_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_ros2_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",builtin_interfaces/Duration,khi_msgs/msg/ActualCurrent,khi_msgs/msg/ErrorInfo,melfa_msgs/msg/ControlMode,melfa_msgs/msg/ControllerType,melfa_msgs/msg/GpioState,builtin_interfaces/msg/Duration,builtin_interfaces/msg/Time,rcl_interfaces/msg/Parameter,rcl_interfaces/msg/ParameterValue,rcl_interfaces/srv/SetParameters_Request,rcl_interfaces/srv/SetParameters_Response,lifecycle_msgs/msg/State,lifecycle_msgs/msg/Transition,lifecycle_msgs/srv/ChangeState_Request,lifecycle_msgs/srv/ChangeState_Response,action_msgs/msg/GoalInfo,action_msgs/msg/GoalStatus,action_msgs/srv/CancelGoal_Request,action_msgs/srv/CancelGoal_Response,unique_identifier_msgs/msg/UUID,"
    };
    return uwrosv2_ros2_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_ros2_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/ros2/read,/ros2/read,/ros2/publish,/ros2/publish,/ros2/call,/ros2/call,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,"
    };
    return uwrosv2_ros2_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_ros2_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/ros2/read,/khi_controller0/khi_publisher/actual_current,/khi_controller0/khi_publisher/error_info,/gpio_controller/controller_type,/gpio_controller/hand_io_state,/gpio_controller/io_control_mode,/gpio_controller/io_unit_state,"
    };
    static const char *const cmd_chunks[1] = {
        ",/ros2/publish,/ros2/call,"
    };
    if (uwrosv2_ros2_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_ros2_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_ros2_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_ros2_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_ros2_agp_page_t;

static inline size_t uwrosv2_ros2_agp_encode_page(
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

static inline int uwrosv2_ros2_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_ros2_agp_page_t *out) {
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

/* Vendor Domain SDK: ROS 2 Jazzy rclcpp / Lifecycle & QoS SDK (8 DOF @ 500 Hz) */
#define UWROSV2_ROS2_DOMAIN_DOF 8u
#define UWROSV2_ROS2_DOMAIN_CONTROL_HZ 500u
#define UWROSV2_ROS2_ROS2_LC_UNCONFIGURED INT32_C(1)
#define UWROSV2_ROS2_ROS2_LC_INACTIVE INT32_C(2)
#define UWROSV2_ROS2_ROS2_LC_ACTIVE INT32_C(3)
#define UWROSV2_ROS2_ROS2_LC_FINALIZED INT32_C(4)
#define UWROSV2_ROS2_ROS2_QOS_SYSTEM_DEFAULT INT32_C(0)
#define UWROSV2_ROS2_ROS2_QOS_SENSOR_DATA INT32_C(1)
#define UWROSV2_ROS2_ROS2_QOS_RELIABLE INT32_C(1)
#define UWROSV2_ROS2_ROS2_ACTION_EXECUTING INT32_C(2)

static inline void uwrosv2_ros2_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_ros2_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* Ros2LifecycleTransitionCmd: rclcpp_lifecycle::LifecycleNode state & executor transition */
typedef struct {
    int32_t transition_id; /* enum [1..7] */
    int32_t target_state_id; /* enum [1..4] */
    int32_t intra_process_bit; /* bool [0..1] */
    int32_t executor_threads; /* cnt [1..16] */
    int32_t liveliness_ms; /* ms [10..10000] */
} uwrosv2_ros2_ros2_lifecycle_transition_cmd_t;
static inline uwrosv2_ros2_ros2_lifecycle_transition_cmd_t uwrosv2_ros2_ros2_lifecycle_transition_cmd_sample(void) {
    uwrosv2_ros2_ros2_lifecycle_transition_cmd_t r = { INT32_C(3), INT32_C(3), INT32_C(1), INT32_C(1), INT32_C(500) };
    return r;
}
static inline int uwrosv2_ros2_ros2_lifecycle_transition_cmd_validate(const uwrosv2_ros2_ros2_lifecycle_transition_cmd_t *r) {
    if (!r) return 0;
    if (r->transition_id < INT32_C(1) || r->transition_id > INT32_C(7)) return 0;
    if (r->target_state_id < INT32_C(1) || r->target_state_id > INT32_C(4)) return 0;
    if (r->intra_process_bit < INT32_C(0) || r->intra_process_bit > INT32_C(1)) return 0;
    if (r->executor_threads < INT32_C(1) || r->executor_threads > INT32_C(16)) return 0;
    if (r->liveliness_ms < INT32_C(10) || r->liveliness_ms > INT32_C(10000)) return 0;
    return 1;
}
static inline size_t uwrosv2_ros2_ros2_lifecycle_transition_cmd_encode(const uwrosv2_ros2_ros2_lifecycle_transition_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_ros2_ros2_lifecycle_transition_cmd_validate(r)) return 0u;
    uwrosv2_ros2_put_i32_le(out, INT32_C(1464999169));
    uwrosv2_ros2_put_i32_le(out + 4u, r->transition_id);
    uwrosv2_ros2_put_i32_le(out + 8u, r->target_state_id);
    uwrosv2_ros2_put_i32_le(out + 12u, r->intra_process_bit);
    uwrosv2_ros2_put_i32_le(out + 16u, r->executor_threads);
    uwrosv2_ros2_put_i32_le(out + 20u, r->liveliness_ms);
    return 24u;
}
static inline int uwrosv2_ros2_ros2_lifecycle_transition_cmd_decode(const uint8_t *data, size_t len, uwrosv2_ros2_ros2_lifecycle_transition_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_ros2_get_i32_le(data) != INT32_C(1464999169)) return 0;
    out->transition_id = uwrosv2_ros2_get_i32_le(data + 4u);
    out->target_state_id = uwrosv2_ros2_get_i32_le(data + 8u);
    out->intra_process_bit = uwrosv2_ros2_get_i32_le(data + 12u);
    out->executor_threads = uwrosv2_ros2_get_i32_le(data + 16u);
    out->liveliness_ms = uwrosv2_ros2_get_i32_le(data + 20u);
    return uwrosv2_ros2_ros2_lifecycle_transition_cmd_validate(out);
}

/* Ros2QosPublishCmd: ROS 2 QoS reliability/durability/deadline publish frame */
typedef struct {
    int32_t reliability_code; /* enum [0..2] */
    int32_t durability_code; /* enum [0..2] */
    int32_t history_depth; /* msgs [1..1024] */
    int32_t deadline_ms; /* ms [1..10000] */
    int32_t duration_sec; /* sec [0..86400] */
} uwrosv2_ros2_ros2_qos_publish_cmd_t;
static inline uwrosv2_ros2_ros2_qos_publish_cmd_t uwrosv2_ros2_ros2_qos_publish_cmd_sample(void) {
    uwrosv2_ros2_ros2_qos_publish_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(10), INT32_C(20), INT32_C(2) };
    return r;
}
static inline int uwrosv2_ros2_ros2_qos_publish_cmd_validate(const uwrosv2_ros2_ros2_qos_publish_cmd_t *r) {
    if (!r) return 0;
    if (r->reliability_code < INT32_C(0) || r->reliability_code > INT32_C(2)) return 0;
    if (r->durability_code < INT32_C(0) || r->durability_code > INT32_C(2)) return 0;
    if (r->history_depth < INT32_C(1) || r->history_depth > INT32_C(1024)) return 0;
    if (r->deadline_ms < INT32_C(1) || r->deadline_ms > INT32_C(10000)) return 0;
    if (r->duration_sec < INT32_C(0) || r->duration_sec > INT32_C(86400)) return 0;
    return 1;
}
static inline size_t uwrosv2_ros2_ros2_qos_publish_cmd_encode(const uwrosv2_ros2_ros2_qos_publish_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_ros2_ros2_qos_publish_cmd_validate(r)) return 0u;
    uwrosv2_ros2_put_i32_le(out, INT32_C(1464999170));
    uwrosv2_ros2_put_i32_le(out + 4u, r->reliability_code);
    uwrosv2_ros2_put_i32_le(out + 8u, r->durability_code);
    uwrosv2_ros2_put_i32_le(out + 12u, r->history_depth);
    uwrosv2_ros2_put_i32_le(out + 16u, r->deadline_ms);
    uwrosv2_ros2_put_i32_le(out + 20u, r->duration_sec);
    return 24u;
}
static inline int uwrosv2_ros2_ros2_qos_publish_cmd_decode(const uint8_t *data, size_t len, uwrosv2_ros2_ros2_qos_publish_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_ros2_get_i32_le(data) != INT32_C(1464999170)) return 0;
    out->reliability_code = uwrosv2_ros2_get_i32_le(data + 4u);
    out->durability_code = uwrosv2_ros2_get_i32_le(data + 8u);
    out->history_depth = uwrosv2_ros2_get_i32_le(data + 12u);
    out->deadline_ms = uwrosv2_ros2_get_i32_le(data + 16u);
    out->duration_sec = uwrosv2_ros2_get_i32_le(data + 20u);
    return uwrosv2_ros2_ros2_qos_publish_cmd_validate(out);
}

/* Ros2ActionGoalCmd: ROS 2 rclcpp_action Goal UUID, Cancel, and Service call */
typedef struct {
    int32_t goal_op_code; /* enum [1..4] */
    int32_t uuid_tag_hi; /* id [1..999999] */
    int32_t feedback_rate_hz; /* Hz [1..500] */
    int32_t timeout_ms; /* ms [10..60000] */
    int32_t cancel_all_bit; /* bool [0..1] */
} uwrosv2_ros2_ros2_action_goal_cmd_t;
static inline uwrosv2_ros2_ros2_action_goal_cmd_t uwrosv2_ros2_ros2_action_goal_cmd_sample(void) {
    uwrosv2_ros2_ros2_action_goal_cmd_t r = { INT32_C(1), INT32_C(2048), INT32_C(50), INT32_C(5000), INT32_C(0) };
    return r;
}
static inline int uwrosv2_ros2_ros2_action_goal_cmd_validate(const uwrosv2_ros2_ros2_action_goal_cmd_t *r) {
    if (!r) return 0;
    if (r->goal_op_code < INT32_C(1) || r->goal_op_code > INT32_C(4)) return 0;
    if (r->uuid_tag_hi < INT32_C(1) || r->uuid_tag_hi > INT32_C(999999)) return 0;
    if (r->feedback_rate_hz < INT32_C(1) || r->feedback_rate_hz > INT32_C(500)) return 0;
    if (r->timeout_ms < INT32_C(10) || r->timeout_ms > INT32_C(60000)) return 0;
    if (r->cancel_all_bit < INT32_C(0) || r->cancel_all_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_ros2_ros2_action_goal_cmd_encode(const uwrosv2_ros2_ros2_action_goal_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_ros2_ros2_action_goal_cmd_validate(r)) return 0u;
    uwrosv2_ros2_put_i32_le(out, INT32_C(1464999171));
    uwrosv2_ros2_put_i32_le(out + 4u, r->goal_op_code);
    uwrosv2_ros2_put_i32_le(out + 8u, r->uuid_tag_hi);
    uwrosv2_ros2_put_i32_le(out + 12u, r->feedback_rate_hz);
    uwrosv2_ros2_put_i32_le(out + 16u, r->timeout_ms);
    uwrosv2_ros2_put_i32_le(out + 20u, r->cancel_all_bit);
    return 24u;
}
static inline int uwrosv2_ros2_ros2_action_goal_cmd_decode(const uint8_t *data, size_t len, uwrosv2_ros2_ros2_action_goal_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_ros2_get_i32_le(data) != INT32_C(1464999171)) return 0;
    out->goal_op_code = uwrosv2_ros2_get_i32_le(data + 4u);
    out->uuid_tag_hi = uwrosv2_ros2_get_i32_le(data + 8u);
    out->feedback_rate_hz = uwrosv2_ros2_get_i32_le(data + 12u);
    out->timeout_ms = uwrosv2_ros2_get_i32_le(data + 16u);
    out->cancel_all_bit = uwrosv2_ros2_get_i32_le(data + 20u);
    return uwrosv2_ros2_ros2_action_goal_cmd_validate(out);
}

/* Ros2ExecutorTelemetry: ROS 2 builtin_interfaces/Duration, callback jitter, and QoS stats */
typedef struct {
    int32_t lifecycle_state_id; /* enum [1..4] */
    int32_t dur_sec; /* sec [-1000000..1000000] */
    int32_t dur_subsec_us; /* us [0..999999] */
    int32_t qos_deadline_missed; /* cnt [0..10000] */
    int32_t executor_jitter_us; /* us [0..50000] */
} uwrosv2_ros2_ros2_executor_telemetry_t;
static inline uwrosv2_ros2_ros2_executor_telemetry_t uwrosv2_ros2_ros2_executor_telemetry_sample(void) {
    uwrosv2_ros2_ros2_executor_telemetry_t r = { INT32_C(3), INT32_C(4), INT32_C(50000), INT32_C(0), INT32_C(42) };
    return r;
}
static inline int uwrosv2_ros2_ros2_executor_telemetry_validate(const uwrosv2_ros2_ros2_executor_telemetry_t *r) {
    if (!r) return 0;
    if (r->lifecycle_state_id < INT32_C(1) || r->lifecycle_state_id > INT32_C(4)) return 0;
    if (r->dur_sec < INT32_C(-1000000) || r->dur_sec > INT32_C(1000000)) return 0;
    if (r->dur_subsec_us < INT32_C(0) || r->dur_subsec_us > INT32_C(999999)) return 0;
    if (r->qos_deadline_missed < INT32_C(0) || r->qos_deadline_missed > INT32_C(10000)) return 0;
    if (r->executor_jitter_us < INT32_C(0) || r->executor_jitter_us > INT32_C(50000)) return 0;
    return 1;
}
static inline size_t uwrosv2_ros2_ros2_executor_telemetry_encode(const uwrosv2_ros2_ros2_executor_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_ros2_ros2_executor_telemetry_validate(r)) return 0u;
    uwrosv2_ros2_put_i32_le(out, INT32_C(1464999172));
    uwrosv2_ros2_put_i32_le(out + 4u, r->lifecycle_state_id);
    uwrosv2_ros2_put_i32_le(out + 8u, r->dur_sec);
    uwrosv2_ros2_put_i32_le(out + 12u, r->dur_subsec_us);
    uwrosv2_ros2_put_i32_le(out + 16u, r->qos_deadline_missed);
    uwrosv2_ros2_put_i32_le(out + 20u, r->executor_jitter_us);
    return 24u;
}
static inline int uwrosv2_ros2_ros2_executor_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_ros2_ros2_executor_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_ros2_get_i32_le(data) != INT32_C(1464999172)) return 0;
    out->lifecycle_state_id = uwrosv2_ros2_get_i32_le(data + 4u);
    out->dur_sec = uwrosv2_ros2_get_i32_le(data + 8u);
    out->dur_subsec_us = uwrosv2_ros2_get_i32_le(data + 12u);
    out->qos_deadline_missed = uwrosv2_ros2_get_i32_le(data + 16u);
    out->executor_jitter_us = uwrosv2_ros2_get_i32_le(data + 20u);
    return uwrosv2_ros2_ros2_executor_telemetry_validate(out);
}

/* Ros2LifecycleNodeClient: Drive ROS 2 managed node lifecycle (Configure -> Activate -> Deactivate) (rclcpp_lifecycle::LifecycleNode::trigger_transition) */
typedef struct {
    uwrosv2_ros2_client_t *client;
    uint64_t next_seq;
} uwrosv2_ros2_ros2_lifecycle_node_client_t;
static inline uwrosv2_ros2_ros2_lifecycle_node_client_t uwrosv2_ros2_ros2_lifecycle_node_client_init(uwrosv2_ros2_client_t *client) {
    uwrosv2_ros2_ros2_lifecycle_node_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_ros2_ros2_lifecycle_node_client_trigger_lifecycle_transition(uwrosv2_ros2_ros2_lifecycle_node_client_t *s, const uwrosv2_ros2_ros2_lifecycle_transition_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_ros2_ros2_lifecycle_transition_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_ros2_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Ros2QosPublisherClient: Publish XCDR1 frames enforcing deadline, reliability, and durability (rclcpp::Publisher::publish / rclcpp::QoS) */
typedef struct {
    uwrosv2_ros2_client_t *client;
    uint64_t next_seq;
} uwrosv2_ros2_ros2_qos_publisher_client_t;
static inline uwrosv2_ros2_ros2_qos_publisher_client_t uwrosv2_ros2_ros2_qos_publisher_client_init(uwrosv2_ros2_client_t *client) {
    uwrosv2_ros2_ros2_qos_publisher_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_ros2_ros2_qos_publisher_client_publish_with_qos_profile(uwrosv2_ros2_ros2_qos_publisher_client_t *s, const uwrosv2_ros2_ros2_qos_publish_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_ros2_ros2_qos_publish_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_ros2_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Ros2ActionServiceClient: Submit, track, and cancel ROS 2 goals and services (rclcpp_action::Client::async_send_goal) */
typedef struct {
    uwrosv2_ros2_client_t *client;
    uint64_t next_seq;
} uwrosv2_ros2_ros2_action_service_client_t;
static inline uwrosv2_ros2_ros2_action_service_client_t uwrosv2_ros2_ros2_action_service_client_init(uwrosv2_ros2_client_t *client) {
    uwrosv2_ros2_ros2_action_service_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_ros2_ros2_action_service_client_send_goal_or_cancel_action(uwrosv2_ros2_ros2_action_service_client_t *s, const uwrosv2_ros2_ros2_action_goal_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_ros2_ros2_action_goal_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_ros2_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Ros2ExecutorTelemetryClient: Decode builtin Duration, QoS deadline health, and executor jitter (builtin_interfaces::msg::Duration / rclcpp::Executor) */
typedef struct {
    uwrosv2_ros2_client_t *client;
    uint64_t next_seq;
} uwrosv2_ros2_ros2_executor_telemetry_client_t;
static inline uwrosv2_ros2_ros2_executor_telemetry_client_t uwrosv2_ros2_ros2_executor_telemetry_client_init(uwrosv2_ros2_client_t *client) {
    uwrosv2_ros2_ros2_executor_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_ros2_ros2_executor_telemetry_client_read_duration_and_qos_metrics(uwrosv2_ros2_ros2_executor_telemetry_client_t *s, const uwrosv2_ros2_ros2_executor_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_ros2_ros2_executor_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_ros2_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_ROS2_NATIVE_GROUP_COUNT 4u
#define UWROSV2_ROS2_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_ROS2_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_ROS2_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_ROS2_MUJOCO_MODEL "scene.xml"
#define UWROSV2_ROS2_MUJOCO_JOINT "joint1"
#define UWROSV2_ROS2_MUJOCO_ACTUATOR "act1"
#define UWROSV2_ROS2_MUJOCO_ACTUATION "actuator"
#define UWROSV2_ROS2_MUJOCO_NQ 13u
#define UWROSV2_ROS2_MUJOCO_NV 13u
#define UWROSV2_ROS2_MUJOCO_NU 8u
#define UWROSV2_ROS2_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_ROS2_MUJOCO_DIRECT_POS_URAD INT64_C(4649)

static inline int uwrosv2_ros2_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 40u) return 0;
    static const uint16_t slots[] = {
        0, 7, 0, 3, 0, 12, 0, 4, 0, 9, 8, 14, 1, 13, 0, 0,
        10, 0, 0, 0, 11, 0, 0, 6, 0, 16, 5, 0, 0, 2, 15, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "rclcpp::Node::create_publisher", 30u },
        { "rclcpp::Node::create_subscription", 33u },
        { "rclcpp::Node::create_client", 27u },
        { "rclcpp::Node::create_service", 28u },
        { "rclcpp::Node::create_wall_timer", 31u },
        { "rclcpp::Node::declare_parameter", 31u },
        { "LifecycleNode::on_configure", 27u },
        { "LifecycleNode::on_activate", 26u },
        { "LifecycleNode::trigger_transition", 33u },
        { "rclcpp_action::Client::async_send_goal", 38u },
        { "rclcpp_action::Client::async_cancel_goal", 40u },
        { "SingleThreadedExecutor::spin", 28u },
        { "rclcpp::init", 12u },
        { "rclcpp::shutdown", 16u },
        { "LifecycleNode::on_deactivate", 28u },
        { "LifecycleNode::on_cleanup", 25u },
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
static inline int uwrosv2_ros2_has_native_method(const char *name) {
    return name && uwrosv2_ros2_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_ros2_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",rclcpp,rclcpp_lifecycle,rclcpp_action,builtin_interfaces,"
    };
    return uwrosv2_ros2_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_ros2_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_ros2_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_ros2_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_ros2_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_ros2_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_ros2_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_ros2_put_u64_le(out, seq);
    uwrosv2_ros2_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_ros2_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_ros2_put_u64_le(out + 256u, abits);
    uwrosv2_ros2_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_ros2_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_ros2_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_ros2_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_ros2_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
