/** Public leju Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_LEJU_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.leju.v1"
#define UWROSV2_LEJU_DEFAULT_VERSION UINT32_C(65536)
#define UWROSV2_LEJU_DEFAULT_PROFILE_ID UINT32_C(1738202912)
#define UWROSV2_LEJU_HAS_PROFILE 1
#define UWROSV2_LEJU_HAS_RT 0
#define UWROSV2_LEJU_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_LEJU_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_LEJU_WIRE_TYPE_COUNT 1u
#define UWROSV2_LEJU_PROFILE_COUNT 2u
#define UWROSV2_LEJU_OFFICIAL_RECORD_COUNT 17u
#define UWROSV2_LEJU_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_LEJU_ROUTE_COUNT 6u
#define UWROSV2_LEJU_ROUTE_SAMPLE_COUNT 6u
#define UWROSV2_LEJU_FEEDBACK_ROUTE_COUNT 2u
#define UWROSV2_LEJU_COMMAND_ROUTE_COUNT 4u
#define UWROSV2_LEJU_RT_OP_COUNT 0u
#define UWROSV2_LEJU_NATIVE_METHOD_COUNT 16u
#define UWROSV2_LEJU_AGP_HEADER_LEN 24u
#define UWROSV2_LEJU_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_LEJU_PROFILE_KUAVO_ROS2_1_0_0 UINT32_C(3019308907)
#define UWROSV2_LEJU_PROFILE_KUAVO_1_0_0 UINT32_C(1738202912)
#define UWROSV2_LEJU_WIRE_TYPE_KUAVO_MSGS_BATTERYINFO UINT32_C(1)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP INT32_C(0)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO INT32_C(1)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN INT32_C(2)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING INT32_C(0)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING INT32_C(1)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT INT32_C(0)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT INT32_C(1)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT INT32_C(2)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE INT32_C(0)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK INT32_C(1)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ INT32_C(500)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL INT32_C(3)
#define UWROSV2_LEJU_CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK INT32_C(0)

#if defined(__wasm__)
# define U2ROS_LEJU_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.leju.v1"), import_name(name)))
#else
# define U2ROS_LEJU_IMPORT(name)
#endif
U2ROS_LEJU_IMPORT("version") uint32_t u2ros_leju_version(void);
U2ROS_LEJU_IMPORT("profile") uint32_t u2ros_leju_profile(void);
U2ROS_LEJU_IMPORT("wire.decode") uint32_t u2ros_leju_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_LEJU_IMPORT("wire.encode") uint32_t u2ros_leju_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_LEJU_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_LEJU_IO(name, symbol) U2ROS_LEJU_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_LEJU_IO("feedback.submit", u2ros_leju_feedback_submit);
U2ROS_LEJU_IO("feedback.take", u2ros_leju_feedback_take);
U2ROS_LEJU_IO("command.submit", u2ros_leju_command_submit);
U2ROS_LEJU_IO("command.result", u2ros_leju_command_result);
#undef U2ROS_LEJU_IO
#undef U2ROS_LEJU_IMPORT

static const uint8_t uwrosv2_leju_observation_template[44] = {
    0x00, 0x6e, 0xbe, 0x00, 0x00, 0xcc, 0xf7, 0xff, 0xff, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0xfd, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

typedef struct {
    uint32_t voltage;
    int32_t current;
    uint8_t percentage;
    int16_t temperatures;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[44];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_leju_observation_t;

static inline void uwrosv2_leju_observation_init(uwrosv2_leju_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->voltage = 48750u;
    rec->current = -2100;
    rec->percentage = 65;
    rec->temperatures = -3;
}
static inline uwrosv2_leju_observation_t uwrosv2_leju_observation_sample(void) {
    uwrosv2_leju_observation_t rec;
    uwrosv2_leju_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_leju_observation_decode(const uint8_t *data, size_t size, uwrosv2_leju_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)1u, (size_t)0u },
        { (size_t)2u, (size_t)0u },
        { (size_t)5u, (size_t)0u },
        { (size_t)8u, (size_t)1u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 0u, uwrosv2_leju_observation_layout, sizeof uwrosv2_leju_observation_layout / sizeof uwrosv2_leju_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->voltage = (uint32_t)bits[0];
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->current, &w_, sizeof w_); }
    out->percentage = (uint8_t)bits[2];
    { const uint16_t w_ = (uint16_t)bits[3]; memcpy(&out->temperatures, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_leju_observation_encode(const uwrosv2_leju_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_leju_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 1u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 5u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 17u;
    if (at2 > n || 1u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 26u;
    if (at3 > n || 2u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_leju_observation_template, n);
    {
        uint32_t _bits = (uint32_t)(rec->voltage);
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
        uint32_t _bits = (uint32_t)(rec->current);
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
        out[at2] = (uint8_t)(rec->percentage);
    }
    {
        uint16_t _bits = (uint16_t)(rec->temperatures);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at3]), &_bits, 2u);
        #else
        (&(out[at3]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at3]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        #endif
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_leju_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_leju_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_leju_client_t;

static inline uwrosv2_leju_client_t uwrosv2_leju_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_leju_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_leju_client_version(void) { return u2ros_leju_version(); }
static inline uint32_t uwrosv2_leju_client_profile(void) { return u2ros_leju_profile(); }

static inline uint32_t uwrosv2_leju_client_encode_wire_at(const uwrosv2_leju_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_leju_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_leju_client_decode_wire_at(const uwrosv2_leju_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_leju_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_leju_client_feedback_submit_at(const uwrosv2_leju_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_leju_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_leju_client_feedback_take_at(const uwrosv2_leju_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_leju_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_leju_client_command_submit_at(const uwrosv2_leju_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_leju_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_leju_client_command_result_at(const uwrosv2_leju_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_leju_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_leju_client_encode_wire(const uwrosv2_leju_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_LEJU_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_leju_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_leju_client_decode_wire(const uwrosv2_leju_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_LEJU_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_leju_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_leju_client_feedback_submit(const uwrosv2_leju_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_leju_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_leju_client_feedback_take(const uwrosv2_leju_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_leju_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_leju_client_command_submit(const uwrosv2_leju_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_leju_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_leju_client_command_result(const uwrosv2_leju_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_leju_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_leju_client_submit_command_seq(const uwrosv2_leju_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_leju_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_leju_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_leju_client_submit_feedback_seq(const uwrosv2_leju_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_leju_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_leju_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_leju_client_encode_observation_wire(const uwrosv2_leju_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_leju_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[44];
    size_t rlen = uwrosv2_leju_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_leju_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_leju_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_leju_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",kuavo_msgs/BatteryInfo,kuavo_msgs/msg/BatteryInfo,kuavo_msgs/msg/sensorsData,kuavo_msgs/msg/jointCmd,kuavo_msgs/msg/jointData,kuavo_msgs/msg/imuData,kuavo_msgs/msg/endEffectorData,kuavo_msgs/msg/robotHandPosition,kuavo_msgs/msg/robotHeadMotionData,kuavo_msgs/msg/gaitTimeName,kuavo_msgs/msg/footPose,kuavo_msgs/srv/changeArmCtrlMode_Request,kuavo_msgs/srv/changeArmCtrlMode_Response,kuavo_msgs/srv/changeTorsoCtrlMode_Request,kuavo_msgs/srv/changeTorsoCtrlMode_Response,kuavo_msgs/srv/fkSrv_Request,kuavo_msgs/srv/fkSrv_Response,"
    };
    return uwrosv2_leju_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_leju_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/leju/read,/leju/read,/leju/publish,/leju/call,/leju/call,/leju/publish,"
    };
    return uwrosv2_leju_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_leju_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/leju/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/leju/publish,/leju/call,"
    };
    if (uwrosv2_leju_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_leju_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_leju_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_leju_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_leju_agp_page_t;

static inline size_t uwrosv2_leju_agp_encode_page(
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

static inline int uwrosv2_leju_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_leju_agp_page_t *out) {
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

/* Vendor Domain SDK: Leju Robotics Kuavo Humanoid SDK (kuavo-ros2 / kuavo) (28 DOF @ 500 Hz) */
#define UWROSV2_LEJU_DOMAIN_DOF 28u
#define UWROSV2_LEJU_DOMAIN_CONTROL_HZ 500u
#define UWROSV2_LEJU_KUAVO_PHASE_PASSIVE INT32_C(0)
#define UWROSV2_LEJU_KUAVO_PHASE_STAND INT32_C(1)
#define UWROSV2_LEJU_KUAVO_PHASE_TROT_WALK INT32_C(2)
#define UWROSV2_LEJU_KUAVO_PHASE_ARM_TRAJ INT32_C(3)
#define UWROSV2_LEJU_KUAVO_ARM_MODE_AUTO INT32_C(2)
#define UWROSV2_LEJU_KUAVO_HAND_SIDE_LEFT INT32_C(0)
#define UWROSV2_LEJU_KUAVO_HAND_SIDE_RIGHT INT32_C(1)
#define UWROSV2_LEJU_KUAVO_BMS_NORMAL INT32_C(1)

static inline void uwrosv2_leju_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_leju_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* KuavoPhaseModeCmd: Kuavo gait phase switch and arm trajectory enable command */
typedef struct {
    int32_t gait_phase_code; /* enum [0..6] */
    int32_t arm_ctrl_mode; /* enum [0..3] */
    int32_t chassis_enable_bit; /* bool [0..1] */
    int32_t calib_zero_bit; /* bool [0..1] */
    int32_t watchdog_ms; /* ms [10..5000] */
} uwrosv2_leju_kuavo_phase_mode_cmd_t;
static inline uwrosv2_leju_kuavo_phase_mode_cmd_t uwrosv2_leju_kuavo_phase_mode_cmd_sample(void) {
    uwrosv2_leju_kuavo_phase_mode_cmd_t r = { INT32_C(2), INT32_C(2), INT32_C(1), INT32_C(0), INT32_C(100) };
    return r;
}
static inline int uwrosv2_leju_kuavo_phase_mode_cmd_validate(const uwrosv2_leju_kuavo_phase_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->gait_phase_code < INT32_C(0) || r->gait_phase_code > INT32_C(6)) return 0;
    if (r->arm_ctrl_mode < INT32_C(0) || r->arm_ctrl_mode > INT32_C(3)) return 0;
    if (r->chassis_enable_bit < INT32_C(0) || r->chassis_enable_bit > INT32_C(1)) return 0;
    if (r->calib_zero_bit < INT32_C(0) || r->calib_zero_bit > INT32_C(1)) return 0;
    if (r->watchdog_ms < INT32_C(10) || r->watchdog_ms > INT32_C(5000)) return 0;
    return 1;
}
static inline size_t uwrosv2_leju_kuavo_phase_mode_cmd_encode(const uwrosv2_leju_kuavo_phase_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_leju_kuavo_phase_mode_cmd_validate(r)) return 0u;
    uwrosv2_leju_put_i32_le(out, INT32_C(1464996353));
    uwrosv2_leju_put_i32_le(out + 4u, r->gait_phase_code);
    uwrosv2_leju_put_i32_le(out + 8u, r->arm_ctrl_mode);
    uwrosv2_leju_put_i32_le(out + 12u, r->chassis_enable_bit);
    uwrosv2_leju_put_i32_le(out + 16u, r->calib_zero_bit);
    uwrosv2_leju_put_i32_le(out + 20u, r->watchdog_ms);
    return 24u;
}
static inline int uwrosv2_leju_kuavo_phase_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_leju_kuavo_phase_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_leju_get_i32_le(data) != INT32_C(1464996353)) return 0;
    out->gait_phase_code = uwrosv2_leju_get_i32_le(data + 4u);
    out->arm_ctrl_mode = uwrosv2_leju_get_i32_le(data + 8u);
    out->chassis_enable_bit = uwrosv2_leju_get_i32_le(data + 12u);
    out->calib_zero_bit = uwrosv2_leju_get_i32_le(data + 16u);
    out->watchdog_ms = uwrosv2_leju_get_i32_le(data + 20u);
    return uwrosv2_leju_kuavo_phase_mode_cmd_validate(out);
}

/* KuavoWholeBodyJointCmd: 500Hz Kuavo bipedal joint and base velocity command */
typedef struct {
    int32_t joint_slot_idx; /* joint [0..27] */
    int32_t q_des_mrad; /* mrad [-3142..3142] */
    int32_t dq_des_mrad_s; /* mrad/s [-8000..8000] */
    int32_t cmd_vx_mm_s; /* mm/s [-1200..1500] */
    int32_t cmd_wz_mrad_s; /* mrad/s [-1200..1200] */
} uwrosv2_leju_kuavo_whole_body_joint_cmd_t;
static inline uwrosv2_leju_kuavo_whole_body_joint_cmd_t uwrosv2_leju_kuavo_whole_body_joint_cmd_sample(void) {
    uwrosv2_leju_kuavo_whole_body_joint_cmd_t r = { INT32_C(4), INT32_C(320), INT32_C(600), INT32_C(450), INT32_C(0) };
    return r;
}
static inline int uwrosv2_leju_kuavo_whole_body_joint_cmd_validate(const uwrosv2_leju_kuavo_whole_body_joint_cmd_t *r) {
    if (!r) return 0;
    if (r->joint_slot_idx < INT32_C(0) || r->joint_slot_idx > INT32_C(27)) return 0;
    if (r->q_des_mrad < INT32_C(-3142) || r->q_des_mrad > INT32_C(3142)) return 0;
    if (r->dq_des_mrad_s < INT32_C(-8000) || r->dq_des_mrad_s > INT32_C(8000)) return 0;
    if (r->cmd_vx_mm_s < INT32_C(-1200) || r->cmd_vx_mm_s > INT32_C(1500)) return 0;
    if (r->cmd_wz_mrad_s < INT32_C(-1200) || r->cmd_wz_mrad_s > INT32_C(1200)) return 0;
    return 1;
}
static inline size_t uwrosv2_leju_kuavo_whole_body_joint_cmd_encode(const uwrosv2_leju_kuavo_whole_body_joint_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_leju_kuavo_whole_body_joint_cmd_validate(r)) return 0u;
    uwrosv2_leju_put_i32_le(out, INT32_C(1464996354));
    uwrosv2_leju_put_i32_le(out + 4u, r->joint_slot_idx);
    uwrosv2_leju_put_i32_le(out + 8u, r->q_des_mrad);
    uwrosv2_leju_put_i32_le(out + 12u, r->dq_des_mrad_s);
    uwrosv2_leju_put_i32_le(out + 16u, r->cmd_vx_mm_s);
    uwrosv2_leju_put_i32_le(out + 20u, r->cmd_wz_mrad_s);
    return 24u;
}
static inline int uwrosv2_leju_kuavo_whole_body_joint_cmd_decode(const uint8_t *data, size_t len, uwrosv2_leju_kuavo_whole_body_joint_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_leju_get_i32_le(data) != INT32_C(1464996354)) return 0;
    out->joint_slot_idx = uwrosv2_leju_get_i32_le(data + 4u);
    out->q_des_mrad = uwrosv2_leju_get_i32_le(data + 8u);
    out->dq_des_mrad_s = uwrosv2_leju_get_i32_le(data + 12u);
    out->cmd_vx_mm_s = uwrosv2_leju_get_i32_le(data + 16u);
    out->cmd_wz_mrad_s = uwrosv2_leju_get_i32_le(data + 20u);
    return uwrosv2_leju_kuavo_whole_body_joint_cmd_validate(out);
}

/* KuavoDexHandHeadCmd: Kuavo dual-hand dexterous grasp and 2-DOF head orientation */
typedef struct {
    int32_t hand_side_code; /* side [0..1] */
    int32_t finger_mask; /* mask [0..63] */
    int32_t grasp_permille; /* 0.1% [0..1000] */
    int32_t head_yaw_mrad; /* mrad [-1200..1200] */
    int32_t head_pitch_mrad; /* mrad [-600..600] */
} uwrosv2_leju_kuavo_dex_hand_head_cmd_t;
static inline uwrosv2_leju_kuavo_dex_hand_head_cmd_t uwrosv2_leju_kuavo_dex_hand_head_cmd_sample(void) {
    uwrosv2_leju_kuavo_dex_hand_head_cmd_t r = { INT32_C(1), INT32_C(31), INT32_C(700), INT32_C(100), INT32_C(-150) };
    return r;
}
static inline int uwrosv2_leju_kuavo_dex_hand_head_cmd_validate(const uwrosv2_leju_kuavo_dex_hand_head_cmd_t *r) {
    if (!r) return 0;
    if (r->hand_side_code < INT32_C(0) || r->hand_side_code > INT32_C(1)) return 0;
    if (r->finger_mask < INT32_C(0) || r->finger_mask > INT32_C(63)) return 0;
    if (r->grasp_permille < INT32_C(0) || r->grasp_permille > INT32_C(1000)) return 0;
    if (r->head_yaw_mrad < INT32_C(-1200) || r->head_yaw_mrad > INT32_C(1200)) return 0;
    if (r->head_pitch_mrad < INT32_C(-600) || r->head_pitch_mrad > INT32_C(600)) return 0;
    return 1;
}
static inline size_t uwrosv2_leju_kuavo_dex_hand_head_cmd_encode(const uwrosv2_leju_kuavo_dex_hand_head_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_leju_kuavo_dex_hand_head_cmd_validate(r)) return 0u;
    uwrosv2_leju_put_i32_le(out, INT32_C(1464996355));
    uwrosv2_leju_put_i32_le(out + 4u, r->hand_side_code);
    uwrosv2_leju_put_i32_le(out + 8u, r->finger_mask);
    uwrosv2_leju_put_i32_le(out + 12u, r->grasp_permille);
    uwrosv2_leju_put_i32_le(out + 16u, r->head_yaw_mrad);
    uwrosv2_leju_put_i32_le(out + 20u, r->head_pitch_mrad);
    return 24u;
}
static inline int uwrosv2_leju_kuavo_dex_hand_head_cmd_decode(const uint8_t *data, size_t len, uwrosv2_leju_kuavo_dex_hand_head_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_leju_get_i32_le(data) != INT32_C(1464996355)) return 0;
    out->hand_side_code = uwrosv2_leju_get_i32_le(data + 4u);
    out->finger_mask = uwrosv2_leju_get_i32_le(data + 8u);
    out->grasp_permille = uwrosv2_leju_get_i32_le(data + 12u);
    out->head_yaw_mrad = uwrosv2_leju_get_i32_le(data + 16u);
    out->head_pitch_mrad = uwrosv2_leju_get_i32_le(data + 20u);
    return uwrosv2_leju_kuavo_dex_hand_head_cmd_validate(out);
}

/* KuavoHumanoidTelemetry: Kuavo BatteryInfo, IMU state, and whole-body joint telemetry */
typedef struct {
    int32_t gait_phase_code; /* enum [0..6] */
    int32_t pack_voltage_mv; /* mV [38000..58800] */
    int32_t batt_soc_pct; /* pct [0..100] */
    int32_t joint_q_mrad; /* mrad [-3142..3142] */
    int32_t temp_max_mc; /* mdegC [-10000..90000] */
} uwrosv2_leju_kuavo_humanoid_telemetry_t;
static inline uwrosv2_leju_kuavo_humanoid_telemetry_t uwrosv2_leju_kuavo_humanoid_telemetry_sample(void) {
    uwrosv2_leju_kuavo_humanoid_telemetry_t r = { INT32_C(2), INT32_C(51200), INT32_C(86), INT32_C(318), INT32_C(38500) };
    return r;
}
static inline int uwrosv2_leju_kuavo_humanoid_telemetry_validate(const uwrosv2_leju_kuavo_humanoid_telemetry_t *r) {
    if (!r) return 0;
    if (r->gait_phase_code < INT32_C(0) || r->gait_phase_code > INT32_C(6)) return 0;
    if (r->pack_voltage_mv < INT32_C(38000) || r->pack_voltage_mv > INT32_C(58800)) return 0;
    if (r->batt_soc_pct < INT32_C(0) || r->batt_soc_pct > INT32_C(100)) return 0;
    if (r->joint_q_mrad < INT32_C(-3142) || r->joint_q_mrad > INT32_C(3142)) return 0;
    if (r->temp_max_mc < INT32_C(-10000) || r->temp_max_mc > INT32_C(90000)) return 0;
    return 1;
}
static inline size_t uwrosv2_leju_kuavo_humanoid_telemetry_encode(const uwrosv2_leju_kuavo_humanoid_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_leju_kuavo_humanoid_telemetry_validate(r)) return 0u;
    uwrosv2_leju_put_i32_le(out, INT32_C(1464996356));
    uwrosv2_leju_put_i32_le(out + 4u, r->gait_phase_code);
    uwrosv2_leju_put_i32_le(out + 8u, r->pack_voltage_mv);
    uwrosv2_leju_put_i32_le(out + 12u, r->batt_soc_pct);
    uwrosv2_leju_put_i32_le(out + 16u, r->joint_q_mrad);
    uwrosv2_leju_put_i32_le(out + 20u, r->temp_max_mc);
    return 24u;
}
static inline int uwrosv2_leju_kuavo_humanoid_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_leju_kuavo_humanoid_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_leju_get_i32_le(data) != INT32_C(1464996356)) return 0;
    out->gait_phase_code = uwrosv2_leju_get_i32_le(data + 4u);
    out->pack_voltage_mv = uwrosv2_leju_get_i32_le(data + 8u);
    out->batt_soc_pct = uwrosv2_leju_get_i32_le(data + 12u);
    out->joint_q_mrad = uwrosv2_leju_get_i32_le(data + 16u);
    out->temp_max_mc = uwrosv2_leju_get_i32_le(data + 20u);
    return uwrosv2_leju_kuavo_humanoid_telemetry_validate(out);
}

/* KuavoPhaseLifecycleClient: Switch Kuavo bipedal phase and arm control mode (kuavo_msgs::srv::changeArmCtrlMode / GaitPhaseSwitch) */
typedef struct {
    uwrosv2_leju_client_t *client;
    uint64_t next_seq;
} uwrosv2_leju_kuavo_phase_lifecycle_client_t;
static inline uwrosv2_leju_kuavo_phase_lifecycle_client_t uwrosv2_leju_kuavo_phase_lifecycle_client_init(uwrosv2_leju_client_t *client) {
    uwrosv2_leju_kuavo_phase_lifecycle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_leju_kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode(uwrosv2_leju_kuavo_phase_lifecycle_client_t *s, const uwrosv2_leju_kuavo_phase_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_leju_kuavo_phase_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_leju_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KuavoWholeBodyMotionClient: Command 28-DOF humanoid joint trajectories and walking velocity (kuavo_msgs::msg::jointCmd / sensorsData) */
typedef struct {
    uwrosv2_leju_client_t *client;
    uint64_t next_seq;
} uwrosv2_leju_kuavo_whole_body_motion_client_t;
static inline uwrosv2_leju_kuavo_whole_body_motion_client_t uwrosv2_leju_kuavo_whole_body_motion_client_init(uwrosv2_leju_client_t *client) {
    uwrosv2_leju_kuavo_whole_body_motion_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_leju_kuavo_whole_body_motion_client_publish_whole_body_cmd(uwrosv2_leju_kuavo_whole_body_motion_client_t *s, const uwrosv2_leju_kuavo_whole_body_joint_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_leju_kuavo_whole_body_joint_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_leju_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KuavoDexHandHeadClient: Actuate Leju 6-DOF dexterous hands and head pan-tilt (kuavo_msgs::msg::robotHandPosition / headMotion) */
typedef struct {
    uwrosv2_leju_client_t *client;
    uint64_t next_seq;
} uwrosv2_leju_kuavo_dex_hand_head_client_t;
static inline uwrosv2_leju_kuavo_dex_hand_head_client_t uwrosv2_leju_kuavo_dex_hand_head_client_init(uwrosv2_leju_client_t *client) {
    uwrosv2_leju_kuavo_dex_hand_head_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_leju_kuavo_dex_hand_head_client_control_dex_hand_and_head(uwrosv2_leju_kuavo_dex_hand_head_client_t *s, const uwrosv2_leju_kuavo_dex_hand_head_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_leju_kuavo_dex_hand_head_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_leju_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* KuavoHumanoidTelemetryClient: Monitor Kuavo BatteryInfo, IMU, and joint encoder feedback (kuavo_msgs::msg::BatteryInfo / sensorsData) */
typedef struct {
    uwrosv2_leju_client_t *client;
    uint64_t next_seq;
} uwrosv2_leju_kuavo_humanoid_telemetry_client_t;
static inline uwrosv2_leju_kuavo_humanoid_telemetry_client_t uwrosv2_leju_kuavo_humanoid_telemetry_client_init(uwrosv2_leju_client_t *client) {
    uwrosv2_leju_kuavo_humanoid_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_leju_kuavo_humanoid_telemetry_client_read_battery_and_sensors(uwrosv2_leju_kuavo_humanoid_telemetry_client_t *s, const uwrosv2_leju_kuavo_humanoid_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_leju_kuavo_humanoid_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_leju_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_LEJU_NATIVE_GROUP_COUNT 2u
#define UWROSV2_LEJU_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_LEJU_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_LEJU_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_LEJU_MUJOCO_MODEL "kuavo_solver/robot-descriptions/waists/biped_waist_7gen/mjcf/biped_waist.xml"
#define UWROSV2_LEJU_MUJOCO_JOINT "waist_yaw_joint"
#define UWROSV2_LEJU_MUJOCO_ACTUATOR "waist_yaw_motor"
#define UWROSV2_LEJU_MUJOCO_ACTUATION "actuator"
#define UWROSV2_LEJU_MUJOCO_NQ 15u
#define UWROSV2_LEJU_MUJOCO_NV 13u
#define UWROSV2_LEJU_MUJOCO_NU 3u
#define UWROSV2_LEJU_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_LEJU_MUJOCO_DIRECT_POS_URAD INT64_C(965)

static inline int uwrosv2_leju_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 31u) return 0;
    static const uint16_t slots[] = {
        0, 0, 0, 8, 0, 0, 9, 0, 0, 0, 10, 0, 2, 0, 0, 1,
        0, 0, 0, 0, 4, 7, 11, 13, 14, 6, 16, 0, 5, 12, 15, 3,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "KuavoRobot::init", 16u },
        { "KuavoRobot::controlArm", 22u },
        { "KuavoRobot::controlHand", 23u },
        { "KuavoRobot::controlHead", 23u },
        { "KuavoRobot::walk", 16u },
        { "KuavoRobot::stance", 18u },
        { "KuavoRobot::trot", 16u },
        { "KuavoRobot::changeArmCtrlMode", 29u },
        { "KuavoRobot::changeTorsoCtrlMode", 31u },
        { "KuavoRobot::getRobotState", 25u },
        { "KuavoRobot::getBatteryInfo", 26u },
        { "KuavoRobot::getImuData", 22u },
        { "KuavoRobot::solveFK", 19u },
        { "KuavoRobot::solveIK", 19u },
        { "KuavoRobot::emergencyStop", 25u },
        { "KuavoRobot::resetFault", 22u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 5u; ++i) {
        const uint16_t slot = slots[(h + i) & 31u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_leju_has_native_method(const char *name) {
    return name && uwrosv2_leju_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_leju_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",kuavo_msgs,kuavo_sdk,"
    };
    return uwrosv2_leju_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_leju_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_leju_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_leju_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_leju_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_leju_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_leju_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_leju_put_u64_le(out, seq);
    uwrosv2_leju_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_leju_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_leju_put_u64_le(out + 256u, abits);
    uwrosv2_leju_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_leju_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_leju_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_leju_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_leju_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
