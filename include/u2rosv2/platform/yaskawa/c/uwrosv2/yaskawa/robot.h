/** Public yaskawa Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_YASKAWA_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.yaskawa.v1"
#define UWROSV2_YASKAWA_DEFAULT_VERSION UINT32_C(512)
#define UWROSV2_YASKAWA_DEFAULT_PROFILE_ID UINT32_C(2733954916)
#define UWROSV2_YASKAWA_HAS_PROFILE 1
#define UWROSV2_YASKAWA_HAS_RT 0
#define UWROSV2_YASKAWA_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_YASKAWA_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_YASKAWA_WIRE_TYPE_COUNT 1u
#define UWROSV2_YASKAWA_PROFILE_COUNT 1u
#define UWROSV2_YASKAWA_OFFICIAL_RECORD_COUNT 19u
#define UWROSV2_YASKAWA_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_YASKAWA_ROUTE_COUNT 3u
#define UWROSV2_YASKAWA_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_YASKAWA_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_YASKAWA_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_YASKAWA_RT_OP_COUNT 0u
#define UWROSV2_YASKAWA_NATIVE_METHOD_COUNT 16u
#define UWROSV2_YASKAWA_AGP_HEADER_LEN 24u
#define UWROSV2_YASKAWA_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_YASKAWA_PROFILE_MOTOROS2_0_2_0 UINT32_C(2733954916)
#define UWROSV2_YASKAWA_WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO UINT32_C(1)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY INT32_C(0)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED INT32_C(1)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM INT32_C(2)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD INT32_C(4)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS INT32_C(0)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY INT32_C(1)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE INT32_C(1027)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK INT32_C(0)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP INT32_C(8)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF INT32_C(16)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA INT32_C(2)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME INT32_C(1028)
#define UWROSV2_YASKAWA_CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY INT32_C(1)

#if defined(__wasm__)
# define U2ROS_YASKAWA_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.yaskawa.v1"), import_name(name)))
#else
# define U2ROS_YASKAWA_IMPORT(name)
#endif
U2ROS_YASKAWA_IMPORT("version") uint32_t u2ros_yaskawa_version(void);
U2ROS_YASKAWA_IMPORT("profile") uint32_t u2ros_yaskawa_profile(void);
U2ROS_YASKAWA_IMPORT("wire.decode") uint32_t u2ros_yaskawa_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_YASKAWA_IMPORT("wire.encode") uint32_t u2ros_yaskawa_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_YASKAWA_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_YASKAWA_IO(name, symbol) U2ROS_YASKAWA_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_YASKAWA_IO("feedback.submit", u2ros_yaskawa_feedback_submit);
U2ROS_YASKAWA_IO("feedback.take", u2ros_yaskawa_feedback_take);
U2ROS_YASKAWA_IO("command.submit", u2ros_yaskawa_command_submit);
U2ROS_YASKAWA_IO("command.result", u2ros_yaskawa_command_result);
#undef U2ROS_YASKAWA_IO
#undef U2ROS_YASKAWA_IMPORT

static const uint8_t uwrosv2_yaskawa_observation_template[32] = {
    0x00, 0x01, 0x00, 0x00, 0x03, 0x04, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xfe, 0xff, 0xff, 0xff,
    0xff, 0xff, 0xff, 0xff, 0xe8, 0x03, 0x00, 0x00
};

typedef struct {
    uint32_t number;
    int32_t sub_code;
    int32_t datetime_sec;
    uint32_t datetime_nanosec;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_yaskawa_observation_t;

static inline void uwrosv2_yaskawa_observation_init(uwrosv2_yaskawa_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->number = 1027u;
    rec->sub_code = -2;
    rec->datetime_sec = -1;
    rec->datetime_nanosec = 1000u;
}
static inline uwrosv2_yaskawa_observation_t uwrosv2_yaskawa_observation_sample(void) {
    uwrosv2_yaskawa_observation_t rec;
    uwrosv2_yaskawa_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_yaskawa_observation_decode(const uint8_t *data, size_t size, uwrosv2_yaskawa_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)2u, (size_t)0u },
        { (size_t)3u, (size_t)0u },
        { (size_t)4u, (size_t)0u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_yaskawa_observation_layout, sizeof uwrosv2_yaskawa_observation_layout / sizeof uwrosv2_yaskawa_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->number = (uint32_t)bits[0];
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->sub_code, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[2]; memcpy(&out->datetime_sec, &w_, sizeof w_); }
    out->datetime_nanosec = (uint32_t)bits[3];
    return 1;
}

static inline size_t uwrosv2_yaskawa_observation_encode(const uwrosv2_yaskawa_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_yaskawa_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 20u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 24u;
    if (at2 > n || 4u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 28u;
    if (at3 > n || 4u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_yaskawa_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint32_t _bits = (uint32_t)(rec->number);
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
        uint32_t _bits = (uint32_t)(rec->sub_code);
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
        uint32_t _bits = (uint32_t)(rec->datetime_sec);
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
        uint32_t _bits = (uint32_t)(rec->datetime_nanosec);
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
static inline size_t uwrosv2_yaskawa_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_yaskawa_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_yaskawa_client_t;

static inline uwrosv2_yaskawa_client_t uwrosv2_yaskawa_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_yaskawa_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_yaskawa_client_version(void) { return u2ros_yaskawa_version(); }
static inline uint32_t uwrosv2_yaskawa_client_profile(void) { return u2ros_yaskawa_profile(); }

static inline uint32_t uwrosv2_yaskawa_client_encode_wire_at(const uwrosv2_yaskawa_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_yaskawa_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_yaskawa_client_decode_wire_at(const uwrosv2_yaskawa_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_yaskawa_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_yaskawa_client_feedback_submit_at(const uwrosv2_yaskawa_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_yaskawa_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_yaskawa_client_feedback_take_at(const uwrosv2_yaskawa_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_yaskawa_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_yaskawa_client_command_submit_at(const uwrosv2_yaskawa_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_yaskawa_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_yaskawa_client_command_result_at(const uwrosv2_yaskawa_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_yaskawa_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_yaskawa_client_encode_wire(const uwrosv2_yaskawa_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_YASKAWA_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_yaskawa_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_yaskawa_client_decode_wire(const uwrosv2_yaskawa_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_YASKAWA_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_yaskawa_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_yaskawa_client_feedback_submit(const uwrosv2_yaskawa_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_yaskawa_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_yaskawa_client_feedback_take(const uwrosv2_yaskawa_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_yaskawa_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_yaskawa_client_command_submit(const uwrosv2_yaskawa_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_yaskawa_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_yaskawa_client_command_result(const uwrosv2_yaskawa_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_yaskawa_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_yaskawa_client_submit_command_seq(const uwrosv2_yaskawa_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_yaskawa_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_yaskawa_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_yaskawa_client_submit_feedback_seq(const uwrosv2_yaskawa_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_yaskawa_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_yaskawa_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_yaskawa_client_encode_observation_wire(const uwrosv2_yaskawa_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_yaskawa_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_yaskawa_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_yaskawa_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_yaskawa_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_yaskawa_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",motoros2_interfaces/ErrorInfo,motoros2_interfaces/msg/ErrorInfo,motoros2_interfaces/msg/MotionReady,motoros2_interfaces/msg/QueueResultEnum,motoros2_interfaces/srv/StartTrajMode_Request,motoros2_interfaces/srv/StartTrajMode_Response,motoros2_interfaces/srv/StopTrajMode_Request,motoros2_interfaces/srv/StopTrajMode_Response,motoros2_interfaces/srv/ReadSingleIO_Request,motoros2_interfaces/srv/ReadSingleIO_Response,motoros2_interfaces/srv/WriteSingleIO_Request,motoros2_interfaces/srv/WriteSingleIO_Response,motoros2_interfaces/srv/ResetError_Request,motoros2_interfaces/srv/ResetError_Response,motoros2_interfaces/msg/LogItem,motoros2_interfaces/srv/StartPointQueueMode_Request,motoros2_interfaces/srv/StartPointQueueMode_Response,motoros2_interfaces/srv/SelectTool_Request,motoros2_interfaces/srv/SelectTool_Response,"
    };
    return uwrosv2_yaskawa_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_yaskawa_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/yaskawa/read,/yaskawa/publish,/yaskawa/call,"
    };
    return uwrosv2_yaskawa_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_yaskawa_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/yaskawa/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/yaskawa/publish,/yaskawa/call,"
    };
    if (uwrosv2_yaskawa_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_yaskawa_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_yaskawa_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_yaskawa_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_yaskawa_agp_page_t;

static inline size_t uwrosv2_yaskawa_agp_encode_page(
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

static inline int uwrosv2_yaskawa_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_yaskawa_agp_page_t *out) {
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

/* Vendor Domain SDK: Yaskawa Motoman MotoROS2 SDK (motoros2_interfaces) (6 DOF @ 250 Hz) */
#define UWROSV2_YASKAWA_DOMAIN_DOF 6u
#define UWROSV2_YASKAWA_DOMAIN_CONTROL_HZ 250u
#define UWROSV2_YASKAWA_MOTOROS2_READY_CODE INT32_C(0)
#define UWROSV2_YASKAWA_MOTOROS2_SERVOS_ON INT32_C(1)
#define UWROSV2_YASKAWA_MOTOROS2_TRAJ_ACTIVE INT32_C(1)
#define UWROSV2_YASKAWA_MOTOROS2_TRAJ_ABORT INT32_C(2)
#define UWROSV2_YASKAWA_MOTOROS2_ERR_NOT_READY INT32_C(1027)
#define UWROSV2_YASKAWA_MOTOROS2_IO_INPUT INT32_C(0)
#define UWROSV2_YASKAWA_MOTOROS2_IO_OUTPUT INT32_C(1)
#define UWROSV2_YASKAWA_MOTOROS2_GROUP_R1 INT32_C(0)

static inline void uwrosv2_yaskawa_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_yaskawa_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* MotoRos2TrajModeCmd: MotoROS2 StartTrajMode, StopTrajMode, and ResetError command */
typedef struct {
    int32_t traj_mode_op; /* enum [0..3] */
    int32_t servo_enable_bit; /* bool [0..1] */
    int32_t motion_group_idx; /* group [0..3] */
    int32_t clear_alarm_bit; /* bool [0..1] */
    int32_t watchdog_ms; /* ms [10..5000] */
} uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t;
static inline uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_sample(void) {
    uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(0), INT32_C(1), INT32_C(100) };
    return r;
}
static inline int uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_validate(const uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->traj_mode_op < INT32_C(0) || r->traj_mode_op > INT32_C(3)) return 0;
    if (r->servo_enable_bit < INT32_C(0) || r->servo_enable_bit > INT32_C(1)) return 0;
    if (r->motion_group_idx < INT32_C(0) || r->motion_group_idx > INT32_C(3)) return 0;
    if (r->clear_alarm_bit < INT32_C(0) || r->clear_alarm_bit > INT32_C(1)) return 0;
    if (r->watchdog_ms < INT32_C(10) || r->watchdog_ms > INT32_C(5000)) return 0;
    return 1;
}
static inline size_t uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_encode(const uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_validate(r)) return 0u;
    uwrosv2_yaskawa_put_i32_le(out, INT32_C(1465000961));
    uwrosv2_yaskawa_put_i32_le(out + 4u, r->traj_mode_op);
    uwrosv2_yaskawa_put_i32_le(out + 8u, r->servo_enable_bit);
    uwrosv2_yaskawa_put_i32_le(out + 12u, r->motion_group_idx);
    uwrosv2_yaskawa_put_i32_le(out + 16u, r->clear_alarm_bit);
    uwrosv2_yaskawa_put_i32_le(out + 20u, r->watchdog_ms);
    return 24u;
}
static inline int uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_yaskawa_get_i32_le(data) != INT32_C(1465000961)) return 0;
    out->traj_mode_op = uwrosv2_yaskawa_get_i32_le(data + 4u);
    out->servo_enable_bit = uwrosv2_yaskawa_get_i32_le(data + 8u);
    out->motion_group_idx = uwrosv2_yaskawa_get_i32_le(data + 12u);
    out->clear_alarm_bit = uwrosv2_yaskawa_get_i32_le(data + 16u);
    out->watchdog_ms = uwrosv2_yaskawa_get_i32_le(data + 20u);
    return uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_validate(out);
}

/* MotoRos2JointTrajPtCmd: 250Hz MotoROS2 FollowJointTrajectory point increment command */
typedef struct {
    int32_t group_idx; /* group [0..3] */
    int32_t joint_idx; /* joint [0..5] */
    int32_t pos_mrad; /* mrad [-3142..3142] */
    int32_t vel_mrad_s; /* mrad/s [-4000..4000] */
    int32_t time_from_start_ms; /* ms [4..30000] */
} uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t;
static inline uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_sample(void) {
    uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t r = { INT32_C(0), INT32_C(2), INT32_C(523), INT32_C(800), INT32_C(40) };
    return r;
}
static inline int uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_validate(const uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t *r) {
    if (!r) return 0;
    if (r->group_idx < INT32_C(0) || r->group_idx > INT32_C(3)) return 0;
    if (r->joint_idx < INT32_C(0) || r->joint_idx > INT32_C(5)) return 0;
    if (r->pos_mrad < INT32_C(-3142) || r->pos_mrad > INT32_C(3142)) return 0;
    if (r->vel_mrad_s < INT32_C(-4000) || r->vel_mrad_s > INT32_C(4000)) return 0;
    if (r->time_from_start_ms < INT32_C(4) || r->time_from_start_ms > INT32_C(30000)) return 0;
    return 1;
}
static inline size_t uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_encode(const uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_validate(r)) return 0u;
    uwrosv2_yaskawa_put_i32_le(out, INT32_C(1465000962));
    uwrosv2_yaskawa_put_i32_le(out + 4u, r->group_idx);
    uwrosv2_yaskawa_put_i32_le(out + 8u, r->joint_idx);
    uwrosv2_yaskawa_put_i32_le(out + 12u, r->pos_mrad);
    uwrosv2_yaskawa_put_i32_le(out + 16u, r->vel_mrad_s);
    uwrosv2_yaskawa_put_i32_le(out + 20u, r->time_from_start_ms);
    return 24u;
}
static inline int uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_decode(const uint8_t *data, size_t len, uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_yaskawa_get_i32_le(data) != INT32_C(1465000962)) return 0;
    out->group_idx = uwrosv2_yaskawa_get_i32_le(data + 4u);
    out->joint_idx = uwrosv2_yaskawa_get_i32_le(data + 8u);
    out->pos_mrad = uwrosv2_yaskawa_get_i32_le(data + 12u);
    out->vel_mrad_s = uwrosv2_yaskawa_get_i32_le(data + 16u);
    out->time_from_start_ms = uwrosv2_yaskawa_get_i32_le(data + 20u);
    return uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_validate(out);
}

/* MotoRos2SingleIoCmd: MotoROS2 ReadSingleIO / WriteSingleIO and Register R/W */
typedef struct {
    int32_t io_write_bit; /* bool [0..1] */
    int32_t io_address; /* addr [1..4096] */
    int32_t io_byte_val; /* u8 [0..255] */
    int32_t group_io_width; /* bits [1..16] */
    int32_t register_val; /* val [0..65535] */
} uwrosv2_yaskawa_moto_ros2_single_io_cmd_t;
static inline uwrosv2_yaskawa_moto_ros2_single_io_cmd_t uwrosv2_yaskawa_moto_ros2_single_io_cmd_sample(void) {
    uwrosv2_yaskawa_moto_ros2_single_io_cmd_t r = { INT32_C(1), INT32_C(1001), INT32_C(1), INT32_C(8), INT32_C(42) };
    return r;
}
static inline int uwrosv2_yaskawa_moto_ros2_single_io_cmd_validate(const uwrosv2_yaskawa_moto_ros2_single_io_cmd_t *r) {
    if (!r) return 0;
    if (r->io_write_bit < INT32_C(0) || r->io_write_bit > INT32_C(1)) return 0;
    if (r->io_address < INT32_C(1) || r->io_address > INT32_C(4096)) return 0;
    if (r->io_byte_val < INT32_C(0) || r->io_byte_val > INT32_C(255)) return 0;
    if (r->group_io_width < INT32_C(1) || r->group_io_width > INT32_C(16)) return 0;
    if (r->register_val < INT32_C(0) || r->register_val > INT32_C(65535)) return 0;
    return 1;
}
static inline size_t uwrosv2_yaskawa_moto_ros2_single_io_cmd_encode(const uwrosv2_yaskawa_moto_ros2_single_io_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_yaskawa_moto_ros2_single_io_cmd_validate(r)) return 0u;
    uwrosv2_yaskawa_put_i32_le(out, INT32_C(1465000963));
    uwrosv2_yaskawa_put_i32_le(out + 4u, r->io_write_bit);
    uwrosv2_yaskawa_put_i32_le(out + 8u, r->io_address);
    uwrosv2_yaskawa_put_i32_le(out + 12u, r->io_byte_val);
    uwrosv2_yaskawa_put_i32_le(out + 16u, r->group_io_width);
    uwrosv2_yaskawa_put_i32_le(out + 20u, r->register_val);
    return 24u;
}
static inline int uwrosv2_yaskawa_moto_ros2_single_io_cmd_decode(const uint8_t *data, size_t len, uwrosv2_yaskawa_moto_ros2_single_io_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_yaskawa_get_i32_le(data) != INT32_C(1465000963)) return 0;
    out->io_write_bit = uwrosv2_yaskawa_get_i32_le(data + 4u);
    out->io_address = uwrosv2_yaskawa_get_i32_le(data + 8u);
    out->io_byte_val = uwrosv2_yaskawa_get_i32_le(data + 12u);
    out->group_io_width = uwrosv2_yaskawa_get_i32_le(data + 16u);
    out->register_val = uwrosv2_yaskawa_get_i32_le(data + 20u);
    return uwrosv2_yaskawa_moto_ros2_single_io_cmd_validate(out);
}

/* MotoRos2ControllerTelemetry: MotoROS2 ErrorInfo code, MotionReady, and servo telemetry */
typedef struct {
    int32_t motion_ready_bit; /* bool [0..1] */
    int32_t error_code; /* err [0..9999] */
    int32_t servos_on_bit; /* bool [0..1] */
    int32_t meas_q_mrad; /* mrad [-3142..3142] */
    int32_t teach_pendant_mode; /* enum [0..2] */
} uwrosv2_yaskawa_moto_ros2_controller_telemetry_t;
static inline uwrosv2_yaskawa_moto_ros2_controller_telemetry_t uwrosv2_yaskawa_moto_ros2_controller_telemetry_sample(void) {
    uwrosv2_yaskawa_moto_ros2_controller_telemetry_t r = { INT32_C(1), INT32_C(1027), INT32_C(1), INT32_C(522), INT32_C(2) };
    return r;
}
static inline int uwrosv2_yaskawa_moto_ros2_controller_telemetry_validate(const uwrosv2_yaskawa_moto_ros2_controller_telemetry_t *r) {
    if (!r) return 0;
    if (r->motion_ready_bit < INT32_C(0) || r->motion_ready_bit > INT32_C(1)) return 0;
    if (r->error_code < INT32_C(0) || r->error_code > INT32_C(9999)) return 0;
    if (r->servos_on_bit < INT32_C(0) || r->servos_on_bit > INT32_C(1)) return 0;
    if (r->meas_q_mrad < INT32_C(-3142) || r->meas_q_mrad > INT32_C(3142)) return 0;
    if (r->teach_pendant_mode < INT32_C(0) || r->teach_pendant_mode > INT32_C(2)) return 0;
    return 1;
}
static inline size_t uwrosv2_yaskawa_moto_ros2_controller_telemetry_encode(const uwrosv2_yaskawa_moto_ros2_controller_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_yaskawa_moto_ros2_controller_telemetry_validate(r)) return 0u;
    uwrosv2_yaskawa_put_i32_le(out, INT32_C(1465000964));
    uwrosv2_yaskawa_put_i32_le(out + 4u, r->motion_ready_bit);
    uwrosv2_yaskawa_put_i32_le(out + 8u, r->error_code);
    uwrosv2_yaskawa_put_i32_le(out + 12u, r->servos_on_bit);
    uwrosv2_yaskawa_put_i32_le(out + 16u, r->meas_q_mrad);
    uwrosv2_yaskawa_put_i32_le(out + 20u, r->teach_pendant_mode);
    return 24u;
}
static inline int uwrosv2_yaskawa_moto_ros2_controller_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_yaskawa_moto_ros2_controller_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_yaskawa_get_i32_le(data) != INT32_C(1465000964)) return 0;
    out->motion_ready_bit = uwrosv2_yaskawa_get_i32_le(data + 4u);
    out->error_code = uwrosv2_yaskawa_get_i32_le(data + 8u);
    out->servos_on_bit = uwrosv2_yaskawa_get_i32_le(data + 12u);
    out->meas_q_mrad = uwrosv2_yaskawa_get_i32_le(data + 16u);
    out->teach_pendant_mode = uwrosv2_yaskawa_get_i32_le(data + 20u);
    return uwrosv2_yaskawa_moto_ros2_controller_telemetry_validate(out);
}

/* MotoRos2ServoModeClient: Arm Motoman YRC1000/DX200 servos and enter MotoROS2 trajectory mode (motoros2_interfaces::srv::StartTrajMode / StopTrajMode) */
typedef struct {
    uwrosv2_yaskawa_client_t *client;
    uint64_t next_seq;
} uwrosv2_yaskawa_moto_ros2_servo_mode_client_t;
static inline uwrosv2_yaskawa_moto_ros2_servo_mode_client_t uwrosv2_yaskawa_moto_ros2_servo_mode_client_init(uwrosv2_yaskawa_client_t *client) {
    uwrosv2_yaskawa_moto_ros2_servo_mode_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_yaskawa_moto_ros2_servo_mode_client_start_trajectory_mode(uwrosv2_yaskawa_moto_ros2_servo_mode_client_t *s, const uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_yaskawa_moto_ros2_traj_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_yaskawa_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* MotoRos2TrajQueueClient: Queue time-parameterized 250Hz Motoman joint trajectory points (control_msgs::action::FollowJointTrajectory) */
typedef struct {
    uwrosv2_yaskawa_client_t *client;
    uint64_t next_seq;
} uwrosv2_yaskawa_moto_ros2_traj_queue_client_t;
static inline uwrosv2_yaskawa_moto_ros2_traj_queue_client_t uwrosv2_yaskawa_moto_ros2_traj_queue_client_init(uwrosv2_yaskawa_client_t *client) {
    uwrosv2_yaskawa_moto_ros2_traj_queue_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_yaskawa_moto_ros2_traj_queue_client_send_joint_trajectory_point(uwrosv2_yaskawa_moto_ros2_traj_queue_client_t *s, const uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_yaskawa_moto_ros2_joint_traj_pt_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_yaskawa_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* MotoRos2IoRegisterClient: Read and write Yaskawa Universal IO addresses and M-registers (motoros2_interfaces::srv::WriteSingleIO / WriteMRegister) */
typedef struct {
    uwrosv2_yaskawa_client_t *client;
    uint64_t next_seq;
} uwrosv2_yaskawa_moto_ros2_io_register_client_t;
static inline uwrosv2_yaskawa_moto_ros2_io_register_client_t uwrosv2_yaskawa_moto_ros2_io_register_client_init(uwrosv2_yaskawa_client_t *client) {
    uwrosv2_yaskawa_moto_ros2_io_register_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_yaskawa_moto_ros2_io_register_client_write_single_io_address(uwrosv2_yaskawa_moto_ros2_io_register_client_t *s, const uwrosv2_yaskawa_moto_ros2_single_io_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_yaskawa_moto_ros2_single_io_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_yaskawa_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* MotoRos2StatusTelemetryClient: Decode MotoROS2 ErrorInfo, MotionReady flags, and servo status (motoros2_interfaces::msg::ErrorInfo / MotionReady) */
typedef struct {
    uwrosv2_yaskawa_client_t *client;
    uint64_t next_seq;
} uwrosv2_yaskawa_moto_ros2_status_telemetry_client_t;
static inline uwrosv2_yaskawa_moto_ros2_status_telemetry_client_t uwrosv2_yaskawa_moto_ros2_status_telemetry_client_init(uwrosv2_yaskawa_client_t *client) {
    uwrosv2_yaskawa_moto_ros2_status_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_yaskawa_moto_ros2_status_telemetry_client_decode_error_info_and_status(uwrosv2_yaskawa_moto_ros2_status_telemetry_client_t *s, const uwrosv2_yaskawa_moto_ros2_controller_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_yaskawa_moto_ros2_controller_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_yaskawa_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_YASKAWA_NATIVE_GROUP_COUNT 2u
#define UWROSV2_YASKAWA_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_YASKAWA_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_YASKAWA_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_YASKAWA_MUJOCO_MODEL "urdf/sia10d.urdf"
#define UWROSV2_YASKAWA_MUJOCO_JOINT "joint_s"
#define UWROSV2_YASKAWA_MUJOCO_ACTUATOR ""
#define UWROSV2_YASKAWA_MUJOCO_ACTUATION "urdf-joint-effort"
#define UWROSV2_YASKAWA_MUJOCO_NQ 7u
#define UWROSV2_YASKAWA_MUJOCO_NV 7u
#define UWROSV2_YASKAWA_MUJOCO_NU 0u
#define UWROSV2_YASKAWA_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_YASKAWA_MUJOCO_DIRECT_POS_URAD INT64_C(-1)

static inline int uwrosv2_yaskawa_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 29u) return 0;
    static const uint16_t slots[] = {
        16, 0, 0, 0, 1, 0, 0, 0, 5, 0, 0, 0, 11, 0, 7, 0,
        3, 14, 15, 0, 0, 4, 6, 12, 2, 8, 13, 0, 10, 9, 0, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "MotoRos2::Init", 14u },
        { "MotoRos2::StartTrajMode", 23u },
        { "MotoRos2::StopTrajMode", 22u },
        { "MotoRos2::ResetError", 20u },
        { "MotoRos2::StartPointQueueMode", 29u },
        { "MotoRos2::QueueTrajPoint", 24u },
        { "MotoRos2::ReadSingleIO", 22u },
        { "MotoRos2::WriteSingleIO", 23u },
        { "MotoRos2::ReadGroupIO", 21u },
        { "MotoRos2::WriteGroupIO", 22u },
        { "MotoRos2::ReadMRegister", 23u },
        { "MotoRos2::WriteMRegister", 24u },
        { "MotoRos2::GetMotionReady", 24u },
        { "MotoRos2::GetErrorInfo", 22u },
        { "MotoRos2::SelectTool", 20u },
        { "MotoRos2::StopPointQueueMode", 28u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 4u; ++i) {
        const uint16_t slot = slots[(h + i) & 31u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_yaskawa_has_native_method(const char *name) {
    return name && uwrosv2_yaskawa_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_yaskawa_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",motoros2_interfaces,motoros2_client_interface,"
    };
    return uwrosv2_yaskawa_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_yaskawa_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_yaskawa_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_yaskawa_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_yaskawa_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_yaskawa_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_yaskawa_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_yaskawa_put_u64_le(out, seq);
    uwrosv2_yaskawa_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_yaskawa_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_yaskawa_put_u64_le(out + 256u, abits);
    uwrosv2_yaskawa_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_yaskawa_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_yaskawa_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_yaskawa_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_yaskawa_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
