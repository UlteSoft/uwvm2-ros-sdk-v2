/** Public unitree Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_UNITREE_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.unitree.v1"
#define UWROSV2_UNITREE_DEFAULT_VERSION UINT32_C(131072)
#define UWROSV2_UNITREE_DEFAULT_PROFILE_ID UINT32_C(3146355910)
#define UWROSV2_UNITREE_HAS_PROFILE 1
#define UWROSV2_UNITREE_HAS_RT 0
#define UWROSV2_UNITREE_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_UNITREE_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_UNITREE_WIRE_TYPE_COUNT 3u
#define UWROSV2_UNITREE_PROFILE_COUNT 1u
#define UWROSV2_UNITREE_OFFICIAL_RECORD_COUNT 43u
#define UWROSV2_UNITREE_OFFICIAL_CONSTANT_COUNT 12u
#define UWROSV2_UNITREE_ROUTE_COUNT 3u
#define UWROSV2_UNITREE_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_UNITREE_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_UNITREE_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_UNITREE_RT_OP_COUNT 0u
#define UWROSV2_UNITREE_NATIVE_METHOD_COUNT 16u
#define UWROSV2_UNITREE_AGP_HEADER_LEN 24u
#define UWROSV2_UNITREE_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_UNITREE_PROFILE_UNITREE_ROS2_2_0_0 UINT32_C(3146355910)
#define UWROSV2_UNITREE_WIRE_TYPE_UNITREE_GO_BMSSTATE UINT32_C(1)
#define UWROSV2_UNITREE_WIRE_TYPE_UNITREE_GO_IMUSTATE UINT32_C(2)
#define UWROSV2_UNITREE_WIRE_TYPE_UNITREE_GO_AUXFLOAT32 UINT32_C(3)
#define UWROSV2_UNITREE_CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES INT32_C(1054)
#define UWROSV2_UNITREE_CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES INT32_C(44)
#define UWROSV2_UNITREE_CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT INT32_C(20)
#define UWROSV2_UNITREE_CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES INT32_C(1987)
#define UWROSV2_UNITREE_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP INT32_C(1001)
#define UWROSV2_UNITREE_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND INT32_C(1002)
#define UWROSV2_UNITREE_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP INT32_C(1004)
#define UWROSV2_UNITREE_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN INT32_C(1005)
#define UWROSV2_UNITREE_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE INT32_C(1008)
#define UWROSV2_UNITREE_CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT INT32_C(1009)
#define UWROSV2_UNITREE_CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT INT32_C(20)
#define UWROSV2_UNITREE_CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT INT32_C(8)

#if defined(__wasm__)
# define U2ROS_UNITREE_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.unitree.v1"), import_name(name)))
#else
# define U2ROS_UNITREE_IMPORT(name)
#endif
U2ROS_UNITREE_IMPORT("version") uint32_t u2ros_unitree_version(void);
U2ROS_UNITREE_IMPORT("profile") uint32_t u2ros_unitree_profile(void);
U2ROS_UNITREE_IMPORT("wire.decode") uint32_t u2ros_unitree_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_UNITREE_IMPORT("wire.encode") uint32_t u2ros_unitree_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_UNITREE_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_UNITREE_IO(name, symbol) U2ROS_UNITREE_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_UNITREE_IO("feedback.submit", u2ros_unitree_feedback_submit);
U2ROS_UNITREE_IO("feedback.take", u2ros_unitree_feedback_take);
U2ROS_UNITREE_IO("command.submit", u2ros_unitree_command_submit);
U2ROS_UNITREE_IO("command.result", u2ros_unitree_command_result);
#undef U2ROS_UNITREE_IO
#undef U2ROS_UNITREE_IMPORT

static const uint8_t uwrosv2_unitree_observation_template[48] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0x1e, 0xfb, 0xff, 0xff,
    0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x8c, 0x0f, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

typedef struct {
    uint8_t soc;
    int32_t current;
    uint16_t cycle;
    uint16_t cell_vol;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[51];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_unitree_observation_t;

static inline void uwrosv2_unitree_observation_init(uwrosv2_unitree_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->soc = 85;
    rec->current = -1250;
    rec->cycle = 42;
    rec->cell_vol = 3980;
}
static inline uwrosv2_unitree_observation_t uwrosv2_unitree_observation_sample(void) {
    uwrosv2_unitree_observation_t rec;
    uwrosv2_unitree_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_unitree_observation_decode(const uint8_t *data, size_t size, uwrosv2_unitree_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)3u, (size_t)0u },
        { (size_t)4u, (size_t)0u },
        { (size_t)5u, (size_t)0u },
        { (size_t)8u, (size_t)1u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_unitree_observation_layout, sizeof uwrosv2_unitree_observation_layout / sizeof uwrosv2_unitree_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->soc = (uint8_t)bits[0];
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->current, &w_, sizeof w_); }
    out->cycle = (uint16_t)bits[2];
    out->cell_vol = (uint16_t)bits[3];
    return 1;
}

static inline size_t uwrosv2_unitree_observation_encode(const uwrosv2_unitree_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_unitree_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 7u;
    if (at0 > n || 1u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 8u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 12u;
    if (at2 > n || 2u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 20u;
    if (at3 > n || 2u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_unitree_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        out[at0] = (uint8_t)(rec->soc);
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
        if (flip) for (size_t j = 0; j < 2u; ++j) {
            uint8_t t = out[at1 + j];
            out[at1 + j] = out[at1 + 3u - j];
            out[at1 + 3u - j] = t;
        }
    }
    {
        uint16_t _bits = (uint16_t)(rec->cycle);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at2]), &_bits, 2u);
        #else
        (&(out[at2]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at2]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 1u; ++j) {
            uint8_t t = out[at2 + j];
            out[at2 + j] = out[at2 + 1u - j];
            out[at2 + 1u - j] = t;
        }
    }
    {
        uint16_t _bits = (uint16_t)(rec->cell_vol);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at3]), &_bits, 2u);
        #else
        (&(out[at3]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at3]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 1u; ++j) {
            uint8_t t = out[at3 + j];
            out[at3 + j] = out[at3 + 1u - j];
            out[at3 + 1u - j] = t;
        }
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_unitree_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_unitree_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_unitree_client_t;

static inline uwrosv2_unitree_client_t uwrosv2_unitree_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_unitree_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_unitree_client_version(void) { return u2ros_unitree_version(); }
static inline uint32_t uwrosv2_unitree_client_profile(void) { return u2ros_unitree_profile(); }

static inline uint32_t uwrosv2_unitree_client_encode_wire_at(const uwrosv2_unitree_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_unitree_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_unitree_client_decode_wire_at(const uwrosv2_unitree_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_unitree_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_unitree_client_feedback_submit_at(const uwrosv2_unitree_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_unitree_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_unitree_client_feedback_take_at(const uwrosv2_unitree_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_unitree_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_unitree_client_command_submit_at(const uwrosv2_unitree_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_unitree_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_unitree_client_command_result_at(const uwrosv2_unitree_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_unitree_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_unitree_client_encode_wire(const uwrosv2_unitree_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_UNITREE_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_unitree_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_unitree_client_decode_wire(const uwrosv2_unitree_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_UNITREE_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_unitree_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_unitree_client_feedback_submit(const uwrosv2_unitree_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_unitree_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_unitree_client_feedback_take(const uwrosv2_unitree_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_unitree_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_unitree_client_command_submit(const uwrosv2_unitree_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_unitree_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_unitree_client_command_result(const uwrosv2_unitree_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_unitree_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_unitree_client_submit_command_seq(const uwrosv2_unitree_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_unitree_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_unitree_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_unitree_client_submit_feedback_seq(const uwrosv2_unitree_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_unitree_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_unitree_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_unitree_client_encode_observation_wire(const uwrosv2_unitree_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_unitree_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[51];
    size_t rlen = uwrosv2_unitree_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_unitree_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_unitree_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_unitree_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",unitree_api/msg/Request,unitree_api/msg/RequestHeader,unitree_api/msg/RequestIdentity,unitree_api/msg/RequestLease,unitree_api/msg/RequestPolicy,unitree_api/msg/Response,unitree_api/msg/ResponseHeader,unitree_api/msg/ResponseStatus,unitree_go/msg/AudioData,unitree_go/msg/BmsCmd,unitree_go/msg/BmsState,unitree_go/msg/Error,unitree_go/msg/Go2FrontVideoData,unitree_go/msg/HeightMap,unitree_go/msg/IMUState,unitree_go/msg/InterfaceConfig,unitree_go/msg/LidarState,unitree_go/msg/LowCmd,unitree_go/msg/LowState,unitree_go/msg/MotorCmd,unitree_go/msg/MotorCmds,unitree_go/msg/MotorState,unitree_go/msg/MotorStates,unitree_go/msg/PathPoint,unitree_go/msg/Req,unitree_go/msg/Res,unitree_go/msg/SportModeCmd,unitree_go/msg/SportModeState,unitree_go/msg/TimeSpec,unitree_go/msg/UwbState,unitree_go/msg/UwbSwitch,unitree_go/msg/WirelessController,unitree_hg/msg/BmsCmd,unitree_hg/msg/BmsState,unitree_hg/msg/HandCmd,unitree_hg/msg/HandState,unitree_hg/msg/IMUState,unitree_hg/msg/LowCmd,unitree_hg/msg/LowState,unitree_hg/msg/MainBoardState,unitree_hg/msg/MotorCmd,unitree_hg/msg/MotorState,unitree_hg/msg/PressSensorState,"
    };
    return uwrosv2_unitree_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_unitree_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/unitree/read,/unitree/call,/unitree/publish,"
    };
    return uwrosv2_unitree_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_unitree_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/unitree/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/unitree/call,/unitree/publish,"
    };
    if (uwrosv2_unitree_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_unitree_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_unitree_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_unitree_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_unitree_agp_page_t;

static inline size_t uwrosv2_unitree_agp_encode_page(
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

static inline int uwrosv2_unitree_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_unitree_agp_page_t *out) {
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

/* Vendor Domain SDK: Unitree Robotics unitree_sdk2 + unitree_ros2 (Go2 / B2 / H1 / G1) (20 DOF @ 1000 Hz) */
#define UWROSV2_UNITREE_DOMAIN_DOF 20u
#define UWROSV2_UNITREE_DOMAIN_CONTROL_HZ 1000u
#define UWROSV2_UNITREE_UNITREE_SPORT_DAMP INT32_C(1001)
#define UWROSV2_UNITREE_UNITREE_SPORT_BALANCE_STAND INT32_C(1002)
#define UWROSV2_UNITREE_UNITREE_SPORT_STAND_UP INT32_C(1004)
#define UWROSV2_UNITREE_UNITREE_SPORT_SIT INT32_C(1009)
#define UWROSV2_UNITREE_UNITREE_SPORT_SPEED_LEVEL INT32_C(1015)
#define UWROSV2_UNITREE_UNITREE_MOTOR_POS_STOP INT32_C(21460000)
#define UWROSV2_UNITREE_UNITREE_VUI_GREEN INT32_C(2)
#define UWROSV2_UNITREE_UNITREE_BMS_ACTIVE INT32_C(1)

static inline void uwrosv2_unitree_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_unitree_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* UnitreeSportModeCmd: Unitree SportClient RPC API command (StandUp, BalanceStand, Move) */
typedef struct {
    int32_t sport_api_id; /* api_id [1001..1050] */
    int32_t speed_level; /* lvl [-1..1] */
    int32_t vx_mm_s; /* mm/s [-2500..3500] */
    int32_t vy_mm_s; /* mm/s [-1500..1500] */
    int32_t vyaw_mrad_s; /* mrad/s [-4000..4000] */
} uwrosv2_unitree_unitree_sport_mode_cmd_t;
static inline uwrosv2_unitree_unitree_sport_mode_cmd_t uwrosv2_unitree_unitree_sport_mode_cmd_sample(void) {
    uwrosv2_unitree_unitree_sport_mode_cmd_t r = { INT32_C(1004), INT32_C(1), INT32_C(800), INT32_C(0), INT32_C(500) };
    return r;
}
static inline int uwrosv2_unitree_unitree_sport_mode_cmd_validate(const uwrosv2_unitree_unitree_sport_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->sport_api_id < INT32_C(1001) || r->sport_api_id > INT32_C(1050)) return 0;
    if (r->speed_level < INT32_C(-1) || r->speed_level > INT32_C(1)) return 0;
    if (r->vx_mm_s < INT32_C(-2500) || r->vx_mm_s > INT32_C(3500)) return 0;
    if (r->vy_mm_s < INT32_C(-1500) || r->vy_mm_s > INT32_C(1500)) return 0;
    if (r->vyaw_mrad_s < INT32_C(-4000) || r->vyaw_mrad_s > INT32_C(4000)) return 0;
    return 1;
}
static inline size_t uwrosv2_unitree_unitree_sport_mode_cmd_encode(const uwrosv2_unitree_unitree_sport_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_unitree_unitree_sport_mode_cmd_validate(r)) return 0u;
    uwrosv2_unitree_put_i32_le(out, INT32_C(1465000193));
    uwrosv2_unitree_put_i32_le(out + 4u, r->sport_api_id);
    uwrosv2_unitree_put_i32_le(out + 8u, r->speed_level);
    uwrosv2_unitree_put_i32_le(out + 12u, r->vx_mm_s);
    uwrosv2_unitree_put_i32_le(out + 16u, r->vy_mm_s);
    uwrosv2_unitree_put_i32_le(out + 20u, r->vyaw_mrad_s);
    return 24u;
}
static inline int uwrosv2_unitree_unitree_sport_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_unitree_unitree_sport_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_unitree_get_i32_le(data) != INT32_C(1465000193)) return 0;
    out->sport_api_id = uwrosv2_unitree_get_i32_le(data + 4u);
    out->speed_level = uwrosv2_unitree_get_i32_le(data + 8u);
    out->vx_mm_s = uwrosv2_unitree_get_i32_le(data + 12u);
    out->vy_mm_s = uwrosv2_unitree_get_i32_le(data + 16u);
    out->vyaw_mrad_s = uwrosv2_unitree_get_i32_le(data + 20u);
    return uwrosv2_unitree_unitree_sport_mode_cmd_validate(out);
}

/* UnitreeLowMotorCmd: 1kHz unitree_go/MotorCmd joint q, dq, tau, kp, kd frame */
typedef struct {
    int32_t motor_index; /* joint [0..19] */
    int32_t q_mrad; /* mrad [-3142..3142] */
    int32_t dq_mrad_s; /* mrad/s [-12000..12000] */
    int32_t tau_mnm; /* mNm [-45000..45000] */
    int32_t kp_milli; /* mNm/rad [0..200000] */
} uwrosv2_unitree_unitree_low_motor_cmd_t;
static inline uwrosv2_unitree_unitree_low_motor_cmd_t uwrosv2_unitree_unitree_low_motor_cmd_sample(void) {
    uwrosv2_unitree_unitree_low_motor_cmd_t r = { INT32_C(0), INT32_C(125), INT32_C(600), INT32_C(3200), INT32_C(20000) };
    return r;
}
static inline int uwrosv2_unitree_unitree_low_motor_cmd_validate(const uwrosv2_unitree_unitree_low_motor_cmd_t *r) {
    if (!r) return 0;
    if (r->motor_index < INT32_C(0) || r->motor_index > INT32_C(19)) return 0;
    if (r->q_mrad < INT32_C(-3142) || r->q_mrad > INT32_C(3142)) return 0;
    if (r->dq_mrad_s < INT32_C(-12000) || r->dq_mrad_s > INT32_C(12000)) return 0;
    if (r->tau_mnm < INT32_C(-45000) || r->tau_mnm > INT32_C(45000)) return 0;
    if (r->kp_milli < INT32_C(0) || r->kp_milli > INT32_C(200000)) return 0;
    return 1;
}
static inline size_t uwrosv2_unitree_unitree_low_motor_cmd_encode(const uwrosv2_unitree_unitree_low_motor_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_unitree_unitree_low_motor_cmd_validate(r)) return 0u;
    uwrosv2_unitree_put_i32_le(out, INT32_C(1465000194));
    uwrosv2_unitree_put_i32_le(out + 4u, r->motor_index);
    uwrosv2_unitree_put_i32_le(out + 8u, r->q_mrad);
    uwrosv2_unitree_put_i32_le(out + 12u, r->dq_mrad_s);
    uwrosv2_unitree_put_i32_le(out + 16u, r->tau_mnm);
    uwrosv2_unitree_put_i32_le(out + 20u, r->kp_milli);
    return 24u;
}
static inline int uwrosv2_unitree_unitree_low_motor_cmd_decode(const uint8_t *data, size_t len, uwrosv2_unitree_unitree_low_motor_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_unitree_get_i32_le(data) != INT32_C(1465000194)) return 0;
    out->motor_index = uwrosv2_unitree_get_i32_le(data + 4u);
    out->q_mrad = uwrosv2_unitree_get_i32_le(data + 8u);
    out->dq_mrad_s = uwrosv2_unitree_get_i32_le(data + 12u);
    out->tau_mnm = uwrosv2_unitree_get_i32_le(data + 16u);
    out->kp_milli = uwrosv2_unitree_get_i32_le(data + 20u);
    return uwrosv2_unitree_unitree_low_motor_cmd_validate(out);
}

/* UnitreeVuiAvoidCmd: Unitree VUI volume/LED color and obstacle avoidance toggle */
typedef struct {
    int32_t vui_volume_lvl; /* 0..10 [0..10] */
    int32_t led_brightness; /* 0..10 [0..10] */
    int32_t led_color_code; /* enum [0..6] */
    int32_t avoid_enable_bit; /* bool [0..1] */
    int32_t radar_freq_hz; /* Hz [5..30] */
} uwrosv2_unitree_unitree_vui_avoid_cmd_t;
static inline uwrosv2_unitree_unitree_vui_avoid_cmd_t uwrosv2_unitree_unitree_vui_avoid_cmd_sample(void) {
    uwrosv2_unitree_unitree_vui_avoid_cmd_t r = { INT32_C(6), INT32_C(8), INT32_C(2), INT32_C(1), INT32_C(15) };
    return r;
}
static inline int uwrosv2_unitree_unitree_vui_avoid_cmd_validate(const uwrosv2_unitree_unitree_vui_avoid_cmd_t *r) {
    if (!r) return 0;
    if (r->vui_volume_lvl < INT32_C(0) || r->vui_volume_lvl > INT32_C(10)) return 0;
    if (r->led_brightness < INT32_C(0) || r->led_brightness > INT32_C(10)) return 0;
    if (r->led_color_code < INT32_C(0) || r->led_color_code > INT32_C(6)) return 0;
    if (r->avoid_enable_bit < INT32_C(0) || r->avoid_enable_bit > INT32_C(1)) return 0;
    if (r->radar_freq_hz < INT32_C(5) || r->radar_freq_hz > INT32_C(30)) return 0;
    return 1;
}
static inline size_t uwrosv2_unitree_unitree_vui_avoid_cmd_encode(const uwrosv2_unitree_unitree_vui_avoid_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_unitree_unitree_vui_avoid_cmd_validate(r)) return 0u;
    uwrosv2_unitree_put_i32_le(out, INT32_C(1465000195));
    uwrosv2_unitree_put_i32_le(out + 4u, r->vui_volume_lvl);
    uwrosv2_unitree_put_i32_le(out + 8u, r->led_brightness);
    uwrosv2_unitree_put_i32_le(out + 12u, r->led_color_code);
    uwrosv2_unitree_put_i32_le(out + 16u, r->avoid_enable_bit);
    uwrosv2_unitree_put_i32_le(out + 20u, r->radar_freq_hz);
    return 24u;
}
static inline int uwrosv2_unitree_unitree_vui_avoid_cmd_decode(const uint8_t *data, size_t len, uwrosv2_unitree_unitree_vui_avoid_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_unitree_get_i32_le(data) != INT32_C(1465000195)) return 0;
    out->vui_volume_lvl = uwrosv2_unitree_get_i32_le(data + 4u);
    out->led_brightness = uwrosv2_unitree_get_i32_le(data + 8u);
    out->led_color_code = uwrosv2_unitree_get_i32_le(data + 12u);
    out->avoid_enable_bit = uwrosv2_unitree_get_i32_le(data + 16u);
    out->radar_freq_hz = uwrosv2_unitree_get_i32_le(data + 20u);
    return uwrosv2_unitree_unitree_vui_avoid_cmd_validate(out);
}

/* UnitreeBmsSportTelemetry: Unitree BmsState SOC, current, cycle count, and IMU telemetry */
typedef struct {
    int32_t bms_soc_pct; /* pct [0..100] */
    int32_t bms_current_ma; /* mA [-60000..60000] */
    int32_t bms_cycle_cnt; /* cycles [0..5000] */
    int32_t cell_temp_c; /* degC [-20..80] */
    int32_t tick_ms; /* ms [0..10000000] */
} uwrosv2_unitree_unitree_bms_sport_telemetry_t;
static inline uwrosv2_unitree_unitree_bms_sport_telemetry_t uwrosv2_unitree_unitree_bms_sport_telemetry_sample(void) {
    uwrosv2_unitree_unitree_bms_sport_telemetry_t r = { INT32_C(92), INT32_C(-4200), INT32_C(38), INT32_C(29), INT32_C(41347) };
    return r;
}
static inline int uwrosv2_unitree_unitree_bms_sport_telemetry_validate(const uwrosv2_unitree_unitree_bms_sport_telemetry_t *r) {
    if (!r) return 0;
    if (r->bms_soc_pct < INT32_C(0) || r->bms_soc_pct > INT32_C(100)) return 0;
    if (r->bms_current_ma < INT32_C(-60000) || r->bms_current_ma > INT32_C(60000)) return 0;
    if (r->bms_cycle_cnt < INT32_C(0) || r->bms_cycle_cnt > INT32_C(5000)) return 0;
    if (r->cell_temp_c < INT32_C(-20) || r->cell_temp_c > INT32_C(80)) return 0;
    if (r->tick_ms < INT32_C(0) || r->tick_ms > INT32_C(10000000)) return 0;
    return 1;
}
static inline size_t uwrosv2_unitree_unitree_bms_sport_telemetry_encode(const uwrosv2_unitree_unitree_bms_sport_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_unitree_unitree_bms_sport_telemetry_validate(r)) return 0u;
    uwrosv2_unitree_put_i32_le(out, INT32_C(1465000196));
    uwrosv2_unitree_put_i32_le(out + 4u, r->bms_soc_pct);
    uwrosv2_unitree_put_i32_le(out + 8u, r->bms_current_ma);
    uwrosv2_unitree_put_i32_le(out + 12u, r->bms_cycle_cnt);
    uwrosv2_unitree_put_i32_le(out + 16u, r->cell_temp_c);
    uwrosv2_unitree_put_i32_le(out + 20u, r->tick_ms);
    return 24u;
}
static inline int uwrosv2_unitree_unitree_bms_sport_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_unitree_unitree_bms_sport_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_unitree_get_i32_le(data) != INT32_C(1465000196)) return 0;
    out->bms_soc_pct = uwrosv2_unitree_get_i32_le(data + 4u);
    out->bms_current_ma = uwrosv2_unitree_get_i32_le(data + 8u);
    out->bms_cycle_cnt = uwrosv2_unitree_get_i32_le(data + 12u);
    out->cell_temp_c = uwrosv2_unitree_get_i32_le(data + 16u);
    out->tick_ms = uwrosv2_unitree_get_i32_le(data + 20u);
    return uwrosv2_unitree_unitree_bms_sport_telemetry_validate(out);
}

/* UnitreeSportClient: Invoke Go2/B2 SportClient high-level gait, posture, and velocity RPCs (unitree::robot::go2::SportClient / SportModeCmd) */
typedef struct {
    uwrosv2_unitree_client_t *client;
    uint64_t next_seq;
} uwrosv2_unitree_unitree_sport_client_t;
static inline uwrosv2_unitree_unitree_sport_client_t uwrosv2_unitree_unitree_sport_client_init(uwrosv2_unitree_client_t *client) {
    uwrosv2_unitree_unitree_sport_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_unitree_unitree_sport_client_call_sport_api_command(uwrosv2_unitree_unitree_sport_client_t *s, const uwrosv2_unitree_unitree_sport_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_unitree_unitree_sport_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_unitree_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* UnitreeLowLevelMotorClient: Command 1kHz 20-motor q/dq/tau/kp/kd joint targets (unitree_go::msg::dds_::LowCmd_ / MotorCmd_) */
typedef struct {
    uwrosv2_unitree_client_t *client;
    uint64_t next_seq;
} uwrosv2_unitree_unitree_low_level_motor_client_t;
static inline uwrosv2_unitree_unitree_low_level_motor_client_t uwrosv2_unitree_unitree_low_level_motor_client_init(uwrosv2_unitree_client_t *client) {
    uwrosv2_unitree_unitree_low_level_motor_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_unitree_unitree_low_level_motor_client_publish_low_cmd_motor(uwrosv2_unitree_unitree_low_level_motor_client_t *s, const uwrosv2_unitree_unitree_low_motor_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_unitree_unitree_low_motor_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_unitree_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* UnitreeVuiObstacleClient: Configure Unitree VUI LED/volume and radar obstacle avoidance (unitree::robot::go2::VuiClient / ObstaclesAvoidClient) */
typedef struct {
    uwrosv2_unitree_client_t *client;
    uint64_t next_seq;
} uwrosv2_unitree_unitree_vui_obstacle_client_t;
static inline uwrosv2_unitree_unitree_vui_obstacle_client_t uwrosv2_unitree_unitree_vui_obstacle_client_init(uwrosv2_unitree_client_t *client) {
    uwrosv2_unitree_unitree_vui_obstacle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_unitree_unitree_vui_obstacle_client_configure_vui_and_avoidance(uwrosv2_unitree_unitree_vui_obstacle_client_t *s, const uwrosv2_unitree_unitree_vui_avoid_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_unitree_unitree_vui_avoid_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_unitree_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* UnitreeBmsTelemetryClient: Decode BmsState SOC/current/cycle counts and SportModeState (unitree_go::msg::BmsState / SportModeState) */
typedef struct {
    uwrosv2_unitree_client_t *client;
    uint64_t next_seq;
} uwrosv2_unitree_unitree_bms_telemetry_client_t;
static inline uwrosv2_unitree_unitree_bms_telemetry_client_t uwrosv2_unitree_unitree_bms_telemetry_client_init(uwrosv2_unitree_client_t *client) {
    uwrosv2_unitree_unitree_bms_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_unitree_unitree_bms_telemetry_client_decode_bms_and_sport_state(uwrosv2_unitree_unitree_bms_telemetry_client_t *s, const uwrosv2_unitree_unitree_bms_sport_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_unitree_unitree_bms_sport_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_unitree_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_UNITREE_NATIVE_GROUP_COUNT 3u
#define UWROSV2_UNITREE_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_UNITREE_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_UNITREE_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_UNITREE_MUJOCO_MODEL "scene.xml"
#define UWROSV2_UNITREE_MUJOCO_JOINT "FR_hip_joint"
#define UWROSV2_UNITREE_MUJOCO_ACTUATOR "FR_hip"
#define UWROSV2_UNITREE_MUJOCO_ACTUATION "actuator"
#define UWROSV2_UNITREE_MUJOCO_NQ 19u
#define UWROSV2_UNITREE_MUJOCO_NV 18u
#define UWROSV2_UNITREE_MUJOCO_NU 12u
#define UWROSV2_UNITREE_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_UNITREE_MUJOCO_DIRECT_POS_URAD INT64_C(-62561)

static inline int uwrosv2_unitree_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 31u) return 0;
    static const uint16_t slots[] = {
        0, 0, 0, 4, 10, 9, 14, 13, 0, 0, 0, 0, 0, 0, 11, 0,
        1, 0, 3, 8, 15, 0, 5, 6, 7, 16, 0, 0, 2, 0, 0, 12,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "SportClient::Init", 17u },
        { "SportClient::Damp", 17u },
        { "SportClient::BalanceStand", 25u },
        { "SportClient::StandUp", 20u },
        { "SportClient::StandDown", 22u },
        { "SportClient::Move", 17u },
        { "SportClient::Sit", 16u },
        { "SportClient::RecoveryStand", 26u },
        { "SportClient::SpeedLevel", 23u },
        { "VuiClient::SetBrightness", 24u },
        { "VuiClient::SetVolume", 20u },
        { "ObstaclesAvoidClient::SwitchSet", 31u },
        { "LowClient::PublishLowCmd", 24u },
        { "LowStateSubscriber::Read", 24u },
        { "BmsStateSubscriber::Read", 24u },
        { "ImuStateSubscriber::Read", 24u },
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
static inline int uwrosv2_unitree_has_native_method(const char *name) {
    return name && uwrosv2_unitree_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_unitree_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",unitree_api,unitree_go,unitree_hg,"
    };
    return uwrosv2_unitree_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_unitree_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_unitree_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_unitree_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_unitree_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_unitree_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_unitree_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_unitree_put_u64_le(out, seq);
    uwrosv2_unitree_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_unitree_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_unitree_put_u64_le(out + 256u, abits);
    uwrosv2_unitree_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_unitree_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_unitree_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_unitree_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_unitree_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
