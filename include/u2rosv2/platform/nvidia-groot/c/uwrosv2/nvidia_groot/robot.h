/** Public nvidia-groot Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_NVIDIA_GROOT_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.nvidia-groot.v1"
#define UWROSV2_NVIDIA_GROOT_DEFAULT_VERSION UINT32_C(65536)
#define UWROSV2_NVIDIA_GROOT_DEFAULT_PROFILE_ID UINT32_C(3366076661)
#define UWROSV2_NVIDIA_GROOT_HAS_PROFILE 1
#define UWROSV2_NVIDIA_GROOT_HAS_RT 0
#define UWROSV2_NVIDIA_GROOT_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_NVIDIA_GROOT_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_NVIDIA_GROOT_WIRE_TYPE_COUNT 1u
#define UWROSV2_NVIDIA_GROOT_PROFILE_COUNT 1u
#define UWROSV2_NVIDIA_GROOT_OFFICIAL_RECORD_COUNT 18u
#define UWROSV2_NVIDIA_GROOT_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_NVIDIA_GROOT_ROUTE_COUNT 3u
#define UWROSV2_NVIDIA_GROOT_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_NVIDIA_GROOT_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_NVIDIA_GROOT_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_NVIDIA_GROOT_RT_OP_COUNT 0u
#define UWROSV2_NVIDIA_GROOT_NATIVE_METHOD_COUNT 16u
#define UWROSV2_NVIDIA_GROOT_AGP_HEADER_LEN 24u
#define UWROSV2_NVIDIA_GROOT_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_NVIDIA_GROOT_PROFILE_GROOT_1_0_0 UINT32_C(3366076661)
#define UWROSV2_NVIDIA_GROOT_WIRE_TYPE_DROID_OBSERVATION_STATE UINT32_C(1)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_EMBODIMENTTAG_GR1 INT32_C(1)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_EMBODIMENTTAG_OXE_DROID INT32_C(2)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT INT32_C(31)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON INT32_C(16)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST INT32_C(4)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES INT32_C(68)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE INT32_C(1)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_ACTIONCHUNK_MAX_DOF INT32_C(32)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID INT32_C(24)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 INT32_C(28)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS INT32_C(16)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_POLICYMETADATA_INFERENCE_HZ INT32_C(50)
#define UWROSV2_NVIDIA_GROOT_CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE INT32_C(0)

#if defined(__wasm__)
# define U2ROS_NVIDIA_GROOT_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-groot.v1"), import_name(name)))
#else
# define U2ROS_NVIDIA_GROOT_IMPORT(name)
#endif
U2ROS_NVIDIA_GROOT_IMPORT("version") uint32_t u2ros_nvidia_groot_version(void);
U2ROS_NVIDIA_GROOT_IMPORT("profile") uint32_t u2ros_nvidia_groot_profile(void);
U2ROS_NVIDIA_GROOT_IMPORT("wire.decode") uint32_t u2ros_nvidia_groot_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_NVIDIA_GROOT_IMPORT("wire.encode") uint32_t u2ros_nvidia_groot_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_NVIDIA_GROOT_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_NVIDIA_GROOT_IO(name, symbol) U2ROS_NVIDIA_GROOT_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_NVIDIA_GROOT_IO("feedback.submit", u2ros_nvidia_groot_feedback_submit);
U2ROS_NVIDIA_GROOT_IO("feedback.take", u2ros_nvidia_groot_feedback_take);
U2ROS_NVIDIA_GROOT_IO("command.submit", u2ros_nvidia_groot_command_submit);
U2ROS_NVIDIA_GROOT_IO("command.result", u2ros_nvidia_groot_command_result);
#undef U2ROS_NVIDIA_GROOT_IO
#undef U2ROS_NVIDIA_GROOT_IMPORT

static const uint8_t uwrosv2_nvidia_groot_observation_template[68] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x40, 0x3f, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0xbe,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};

typedef struct {
    float eef_9d;
    float gripper_position;
    float joint_position;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[68];
    size_t wire_size;
    size_t wire_positions[3];
} uwrosv2_nvidia_groot_observation_t;

static inline void uwrosv2_nvidia_groot_observation_init(uwrosv2_nvidia_groot_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->eef_9d = 0.125f;
    rec->gripper_position = 0.75f;
    rec->joint_position = -0.25f;
}
static inline uwrosv2_nvidia_groot_observation_t uwrosv2_nvidia_groot_observation_sample(void) {
    uwrosv2_nvidia_groot_observation_t rec;
    uwrosv2_nvidia_groot_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_nvidia_groot_observation_decode(const uint8_t *data, size_t size, uwrosv2_nvidia_groot_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[3];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)1u },
        { (size_t)1u, (size_t)0u },
        { (size_t)2u, (size_t)1u },
    };
    uint64_t bits[3];
    if (!uwrosv2_obs_project_batch_at(data, size, 0u, uwrosv2_nvidia_groot_observation_layout, sizeof uwrosv2_nvidia_groot_observation_layout / sizeof uwrosv2_nvidia_groot_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->eef_9d, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->gripper_position, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[2]; memcpy(&out->joint_position, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_nvidia_groot_observation_encode(const uwrosv2_nvidia_groot_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_nvidia_groot_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 36u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 44u;
    if (at2 > n || 4u > n - at2) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_nvidia_groot_observation_template, n);
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->eef_9d), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->gripper_position), 4);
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
        uint32_t _bits = 0; memcpy(&_bits, &(rec->joint_position), 4);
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
static inline size_t uwrosv2_nvidia_groot_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_nvidia_groot_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_nvidia_groot_client_t;

static inline uwrosv2_nvidia_groot_client_t uwrosv2_nvidia_groot_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_nvidia_groot_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_nvidia_groot_client_version(void) { return u2ros_nvidia_groot_version(); }
static inline uint32_t uwrosv2_nvidia_groot_client_profile(void) { return u2ros_nvidia_groot_profile(); }

static inline uint32_t uwrosv2_nvidia_groot_client_encode_wire_at(const uwrosv2_nvidia_groot_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_groot_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_groot_client_decode_wire_at(const uwrosv2_nvidia_groot_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_groot_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_groot_client_feedback_submit_at(const uwrosv2_nvidia_groot_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_groot_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_groot_client_feedback_take_at(const uwrosv2_nvidia_groot_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_groot_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_groot_client_command_submit_at(const uwrosv2_nvidia_groot_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_groot_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_groot_client_command_result_at(const uwrosv2_nvidia_groot_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_groot_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_groot_client_encode_wire(const uwrosv2_nvidia_groot_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_NVIDIA_GROOT_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_groot_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_groot_client_decode_wire(const uwrosv2_nvidia_groot_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_NVIDIA_GROOT_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_groot_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_groot_client_feedback_submit(const uwrosv2_nvidia_groot_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_groot_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_groot_client_feedback_take(const uwrosv2_nvidia_groot_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_groot_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_groot_client_command_submit(const uwrosv2_nvidia_groot_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_groot_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_groot_client_command_result(const uwrosv2_nvidia_groot_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_groot_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_groot_client_submit_command_seq(const uwrosv2_nvidia_groot_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_nvidia_groot_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_nvidia_groot_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_nvidia_groot_client_submit_feedback_seq(const uwrosv2_nvidia_groot_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_nvidia_groot_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_nvidia_groot_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_nvidia_groot_client_encode_observation_wire(const uwrosv2_nvidia_groot_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_nvidia_groot_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[68];
    size_t rlen = uwrosv2_nvidia_groot_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_nvidia_groot_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_nvidia_groot_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_nvidia_groot_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",DROID observation.state,gr00t/ObservationBatch,gr00t/ActionChunk,gr00t/PolicyMetadata,gr00t/EmbodimentTag,gr00t/VideoFrameToken,gr00t/LanguageInstruction,gr00t/ProprioState32,gr00t/ActionHorizon16,gr00t/SafetyActionClamp,gr00t/GetActionRequest,gr00t/GetActionResponse,gr00t/EmbodimentStats,gr00t/ModalityConfig,gr00t/JointStateFrame,gr00t/DenoisingSchedule,gr00t/ResetPolicyRequest,gr00t/ResetPolicyResponse,"
    };
    return uwrosv2_nvidia_groot_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_nvidia_groot_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/nvidia_groot/read,/nvidia_groot/publish,/nvidia_groot/call,"
    };
    return uwrosv2_nvidia_groot_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_nvidia_groot_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/nvidia_groot/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/nvidia_groot/publish,/nvidia_groot/call,"
    };
    if (uwrosv2_nvidia_groot_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_nvidia_groot_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_nvidia_groot_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_nvidia_groot_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_nvidia_groot_agp_page_t;

static inline size_t uwrosv2_nvidia_groot_agp_encode_page(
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

static inline int uwrosv2_nvidia_groot_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_nvidia_groot_agp_page_t *out) {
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

/* Vendor Domain SDK: NVIDIA Isaac GR00T N1 Foundation VLA Policy SDK (16 DOF @ 100 Hz) */
#define UWROSV2_NVIDIA_GROOT_DOMAIN_DOF 16u
#define UWROSV2_NVIDIA_GROOT_DOMAIN_CONTROL_HZ 100u
#define UWROSV2_NVIDIA_GROOT_GROOT_POLICY_IDLE INT32_C(0)
#define UWROSV2_NVIDIA_GROOT_GROOT_POLICY_WARMUP INT32_C(1)
#define UWROSV2_NVIDIA_GROOT_GROOT_POLICY_INFER INT32_C(2)
#define UWROSV2_NVIDIA_GROOT_GROOT_EMBODIMENT_GR1 INT32_C(1)
#define UWROSV2_NVIDIA_GROOT_GROOT_EMBODIMENT_FRANKA INT32_C(2)
#define UWROSV2_NVIDIA_GROOT_GROOT_DIFFUSION_STEPS_4 INT32_C(4)
#define UWROSV2_NVIDIA_GROOT_GROOT_CHUNK_READY INT32_C(1)
#define UWROSV2_NVIDIA_GROOT_GROOT_SAFETY_CLAMP_ON INT32_C(1)

static inline void uwrosv2_nvidia_groot_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_nvidia_groot_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* GrootPolicyConfigCmd: GR00T embodiment, diffusion denoising step, and horizon setup */
typedef struct {
    int32_t policy_mode_code; /* enum [0..3] */
    int32_t embodiment_id; /* enum [1..16] */
    int32_t denoising_steps; /* steps [1..16] */
    int32_t action_horizon; /* steps [1..32] */
    int32_t safety_clamp_bit; /* bool [0..1] */
} uwrosv2_nvidia_groot_groot_policy_config_cmd_t;
static inline uwrosv2_nvidia_groot_groot_policy_config_cmd_t uwrosv2_nvidia_groot_groot_policy_config_cmd_sample(void) {
    uwrosv2_nvidia_groot_groot_policy_config_cmd_t r = { INT32_C(2), INT32_C(1), INT32_C(4), INT32_C(16), INT32_C(1) };
    return r;
}
static inline int uwrosv2_nvidia_groot_groot_policy_config_cmd_validate(const uwrosv2_nvidia_groot_groot_policy_config_cmd_t *r) {
    if (!r) return 0;
    if (r->policy_mode_code < INT32_C(0) || r->policy_mode_code > INT32_C(3)) return 0;
    if (r->embodiment_id < INT32_C(1) || r->embodiment_id > INT32_C(16)) return 0;
    if (r->denoising_steps < INT32_C(1) || r->denoising_steps > INT32_C(16)) return 0;
    if (r->action_horizon < INT32_C(1) || r->action_horizon > INT32_C(32)) return 0;
    if (r->safety_clamp_bit < INT32_C(0) || r->safety_clamp_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_groot_groot_policy_config_cmd_encode(const uwrosv2_nvidia_groot_groot_policy_config_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_groot_groot_policy_config_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_groot_put_i32_le(out, INT32_C(1464997121));
    uwrosv2_nvidia_groot_put_i32_le(out + 4u, r->policy_mode_code);
    uwrosv2_nvidia_groot_put_i32_le(out + 8u, r->embodiment_id);
    uwrosv2_nvidia_groot_put_i32_le(out + 12u, r->denoising_steps);
    uwrosv2_nvidia_groot_put_i32_le(out + 16u, r->action_horizon);
    uwrosv2_nvidia_groot_put_i32_le(out + 20u, r->safety_clamp_bit);
    return 24u;
}
static inline int uwrosv2_nvidia_groot_groot_policy_config_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_groot_groot_policy_config_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_groot_get_i32_le(data) != INT32_C(1464997121)) return 0;
    out->policy_mode_code = uwrosv2_nvidia_groot_get_i32_le(data + 4u);
    out->embodiment_id = uwrosv2_nvidia_groot_get_i32_le(data + 8u);
    out->denoising_steps = uwrosv2_nvidia_groot_get_i32_le(data + 12u);
    out->action_horizon = uwrosv2_nvidia_groot_get_i32_le(data + 16u);
    out->safety_clamp_bit = uwrosv2_nvidia_groot_get_i32_le(data + 20u);
    return uwrosv2_nvidia_groot_groot_policy_config_cmd_validate(out);
}

/* GrootActionChunkCmd: GR00T predicted 16-DOF bimanual/arm action chunk delta */
typedef struct {
    int32_t horizon_step_idx; /* step [0..15] */
    int32_t dof_channel_idx; /* dof [0..15] */
    int32_t delta_q_mrad; /* mrad [-500..500] */
    int32_t eef_vel_mm_s; /* mm/s [-800..800] */
    int32_t confidence_permille; /* 0.1% [100..1000] */
} uwrosv2_nvidia_groot_groot_action_chunk_cmd_t;
static inline uwrosv2_nvidia_groot_groot_action_chunk_cmd_t uwrosv2_nvidia_groot_groot_action_chunk_cmd_sample(void) {
    uwrosv2_nvidia_groot_groot_action_chunk_cmd_t r = { INT32_C(0), INT32_C(2), INT32_C(85), INT32_C(220), INT32_C(940) };
    return r;
}
static inline int uwrosv2_nvidia_groot_groot_action_chunk_cmd_validate(const uwrosv2_nvidia_groot_groot_action_chunk_cmd_t *r) {
    if (!r) return 0;
    if (r->horizon_step_idx < INT32_C(0) || r->horizon_step_idx > INT32_C(15)) return 0;
    if (r->dof_channel_idx < INT32_C(0) || r->dof_channel_idx > INT32_C(15)) return 0;
    if (r->delta_q_mrad < INT32_C(-500) || r->delta_q_mrad > INT32_C(500)) return 0;
    if (r->eef_vel_mm_s < INT32_C(-800) || r->eef_vel_mm_s > INT32_C(800)) return 0;
    if (r->confidence_permille < INT32_C(100) || r->confidence_permille > INT32_C(1000)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_groot_groot_action_chunk_cmd_encode(const uwrosv2_nvidia_groot_groot_action_chunk_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_groot_groot_action_chunk_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_groot_put_i32_le(out, INT32_C(1464997122));
    uwrosv2_nvidia_groot_put_i32_le(out + 4u, r->horizon_step_idx);
    uwrosv2_nvidia_groot_put_i32_le(out + 8u, r->dof_channel_idx);
    uwrosv2_nvidia_groot_put_i32_le(out + 12u, r->delta_q_mrad);
    uwrosv2_nvidia_groot_put_i32_le(out + 16u, r->eef_vel_mm_s);
    uwrosv2_nvidia_groot_put_i32_le(out + 20u, r->confidence_permille);
    return 24u;
}
static inline int uwrosv2_nvidia_groot_groot_action_chunk_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_groot_groot_action_chunk_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_groot_get_i32_le(data) != INT32_C(1464997122)) return 0;
    out->horizon_step_idx = uwrosv2_nvidia_groot_get_i32_le(data + 4u);
    out->dof_channel_idx = uwrosv2_nvidia_groot_get_i32_le(data + 8u);
    out->delta_q_mrad = uwrosv2_nvidia_groot_get_i32_le(data + 12u);
    out->eef_vel_mm_s = uwrosv2_nvidia_groot_get_i32_le(data + 16u);
    out->confidence_permille = uwrosv2_nvidia_groot_get_i32_le(data + 20u);
    return uwrosv2_nvidia_groot_groot_action_chunk_cmd_validate(out);
}

/* GrootObservationTokenCmd: GR00T multi-view camera + proprioceptive observation packet */
typedef struct {
    int32_t camera_rig_mask; /* mask [1..15] */
    int32_t img_width_px; /* px [64..1280] */
    int32_t img_height_px; /* px [64..720] */
    int32_t proprio_dim; /* dims [7..64] */
    int32_t prompt_hash_id; /* id [1..999999] */
} uwrosv2_nvidia_groot_groot_observation_token_cmd_t;
static inline uwrosv2_nvidia_groot_groot_observation_token_cmd_t uwrosv2_nvidia_groot_groot_observation_token_cmd_sample(void) {
    uwrosv2_nvidia_groot_groot_observation_token_cmd_t r = { INT32_C(3), INT32_C(224), INT32_C(224), INT32_C(17), INT32_C(4201) };
    return r;
}
static inline int uwrosv2_nvidia_groot_groot_observation_token_cmd_validate(const uwrosv2_nvidia_groot_groot_observation_token_cmd_t *r) {
    if (!r) return 0;
    if (r->camera_rig_mask < INT32_C(1) || r->camera_rig_mask > INT32_C(15)) return 0;
    if (r->img_width_px < INT32_C(64) || r->img_width_px > INT32_C(1280)) return 0;
    if (r->img_height_px < INT32_C(64) || r->img_height_px > INT32_C(720)) return 0;
    if (r->proprio_dim < INT32_C(7) || r->proprio_dim > INT32_C(64)) return 0;
    if (r->prompt_hash_id < INT32_C(1) || r->prompt_hash_id > INT32_C(999999)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_groot_groot_observation_token_cmd_encode(const uwrosv2_nvidia_groot_groot_observation_token_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_groot_groot_observation_token_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_groot_put_i32_le(out, INT32_C(1464997123));
    uwrosv2_nvidia_groot_put_i32_le(out + 4u, r->camera_rig_mask);
    uwrosv2_nvidia_groot_put_i32_le(out + 8u, r->img_width_px);
    uwrosv2_nvidia_groot_put_i32_le(out + 12u, r->img_height_px);
    uwrosv2_nvidia_groot_put_i32_le(out + 16u, r->proprio_dim);
    uwrosv2_nvidia_groot_put_i32_le(out + 20u, r->prompt_hash_id);
    return 24u;
}
static inline int uwrosv2_nvidia_groot_groot_observation_token_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_groot_groot_observation_token_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_groot_get_i32_le(data) != INT32_C(1464997123)) return 0;
    out->camera_rig_mask = uwrosv2_nvidia_groot_get_i32_le(data + 4u);
    out->img_width_px = uwrosv2_nvidia_groot_get_i32_le(data + 8u);
    out->img_height_px = uwrosv2_nvidia_groot_get_i32_le(data + 12u);
    out->proprio_dim = uwrosv2_nvidia_groot_get_i32_le(data + 16u);
    out->prompt_hash_id = uwrosv2_nvidia_groot_get_i32_le(data + 20u);
    return uwrosv2_nvidia_groot_groot_observation_token_cmd_validate(out);
}

/* GrootInferenceTelemetry: GR00T TensorRT inference latency, denoising, and action chunk status */
typedef struct {
    int32_t policy_state_code; /* enum [0..3] */
    int32_t infer_latency_us; /* us [100..100000] */
    int32_t active_horizon_len; /* steps [1..32] */
    int32_t proprio_q_mrad; /* mrad [-3142..3142] */
    int32_t clamp_triggered_bit; /* bool [0..1] */
} uwrosv2_nvidia_groot_groot_inference_telemetry_t;
static inline uwrosv2_nvidia_groot_groot_inference_telemetry_t uwrosv2_nvidia_groot_groot_inference_telemetry_sample(void) {
    uwrosv2_nvidia_groot_groot_inference_telemetry_t r = { INT32_C(2), INT32_C(14500), INT32_C(16), INT32_C(410), INT32_C(0) };
    return r;
}
static inline int uwrosv2_nvidia_groot_groot_inference_telemetry_validate(const uwrosv2_nvidia_groot_groot_inference_telemetry_t *r) {
    if (!r) return 0;
    if (r->policy_state_code < INT32_C(0) || r->policy_state_code > INT32_C(3)) return 0;
    if (r->infer_latency_us < INT32_C(100) || r->infer_latency_us > INT32_C(100000)) return 0;
    if (r->active_horizon_len < INT32_C(1) || r->active_horizon_len > INT32_C(32)) return 0;
    if (r->proprio_q_mrad < INT32_C(-3142) || r->proprio_q_mrad > INT32_C(3142)) return 0;
    if (r->clamp_triggered_bit < INT32_C(0) || r->clamp_triggered_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_groot_groot_inference_telemetry_encode(const uwrosv2_nvidia_groot_groot_inference_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_groot_groot_inference_telemetry_validate(r)) return 0u;
    uwrosv2_nvidia_groot_put_i32_le(out, INT32_C(1464997124));
    uwrosv2_nvidia_groot_put_i32_le(out + 4u, r->policy_state_code);
    uwrosv2_nvidia_groot_put_i32_le(out + 8u, r->infer_latency_us);
    uwrosv2_nvidia_groot_put_i32_le(out + 12u, r->active_horizon_len);
    uwrosv2_nvidia_groot_put_i32_le(out + 16u, r->proprio_q_mrad);
    uwrosv2_nvidia_groot_put_i32_le(out + 20u, r->clamp_triggered_bit);
    return 24u;
}
static inline int uwrosv2_nvidia_groot_groot_inference_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_groot_groot_inference_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_groot_get_i32_le(data) != INT32_C(1464997124)) return 0;
    out->policy_state_code = uwrosv2_nvidia_groot_get_i32_le(data + 4u);
    out->infer_latency_us = uwrosv2_nvidia_groot_get_i32_le(data + 8u);
    out->active_horizon_len = uwrosv2_nvidia_groot_get_i32_le(data + 12u);
    out->proprio_q_mrad = uwrosv2_nvidia_groot_get_i32_le(data + 16u);
    out->clamp_triggered_bit = uwrosv2_nvidia_groot_get_i32_le(data + 20u);
    return uwrosv2_nvidia_groot_groot_inference_telemetry_validate(out);
}

/* GrootPolicyLifecycleClient: Configure GR00T embodiment tag, diffusion steps, and action horizon (gr00t.model.policy.Gr00tPolicy) */
typedef struct {
    uwrosv2_nvidia_groot_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_groot_groot_policy_lifecycle_client_t;
static inline uwrosv2_nvidia_groot_groot_policy_lifecycle_client_t uwrosv2_nvidia_groot_groot_policy_lifecycle_client_init(uwrosv2_nvidia_groot_client_t *client) {
    uwrosv2_nvidia_groot_groot_policy_lifecycle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_groot_groot_policy_lifecycle_client_load_and_warmup_policy(uwrosv2_nvidia_groot_groot_policy_lifecycle_client_t *s, const uwrosv2_nvidia_groot_groot_policy_config_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_groot_groot_policy_config_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_groot_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* GrootActionChunkClient: Clamp and dispatch predicted VLA action-chunk joint deltas (gr00t.model.policy.Gr00tPolicy.get_action) */
typedef struct {
    uwrosv2_nvidia_groot_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_groot_groot_action_chunk_client_t;
static inline uwrosv2_nvidia_groot_groot_action_chunk_client_t uwrosv2_nvidia_groot_groot_action_chunk_client_init(uwrosv2_nvidia_groot_client_t *client) {
    uwrosv2_nvidia_groot_groot_action_chunk_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_groot_groot_action_chunk_client_validate_and_dispatch_action_chunk(uwrosv2_nvidia_groot_groot_action_chunk_client_t *s, const uwrosv2_nvidia_groot_groot_action_chunk_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_groot_groot_action_chunk_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_groot_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* GrootObservationTokenClient: Pack RGB vision and 68-byte DROID proprioceptive state tensors (gr00t.data.embodiment_tags / observation.state) */
typedef struct {
    uwrosv2_nvidia_groot_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_groot_groot_observation_token_client_t;
static inline uwrosv2_nvidia_groot_groot_observation_token_client_t uwrosv2_nvidia_groot_groot_observation_token_client_init(uwrosv2_nvidia_groot_client_t *client) {
    uwrosv2_nvidia_groot_groot_observation_token_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_groot_groot_observation_token_client_encode_multi_modal_observation(uwrosv2_nvidia_groot_groot_observation_token_client_t *s, const uwrosv2_nvidia_groot_groot_observation_token_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_groot_groot_observation_token_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_groot_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* GrootInferenceTelemetryClient: Monitor inference microseconds, horizon queue depth, and clamp alarms (gr00t.eval.service.RobotInferenceClient) */
typedef struct {
    uwrosv2_nvidia_groot_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_groot_groot_inference_telemetry_client_t;
static inline uwrosv2_nvidia_groot_groot_inference_telemetry_client_t uwrosv2_nvidia_groot_groot_inference_telemetry_client_init(uwrosv2_nvidia_groot_client_t *client) {
    uwrosv2_nvidia_groot_groot_inference_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_groot_groot_inference_telemetry_client_monitor_policy_latency(uwrosv2_nvidia_groot_groot_inference_telemetry_client_t *s, const uwrosv2_nvidia_groot_groot_inference_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_groot_groot_inference_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_groot_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_NVIDIA_GROOT_NATIVE_GROUP_COUNT 3u
#define UWROSV2_NVIDIA_GROOT_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_NVIDIA_GROOT_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_NVIDIA_GROOT_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_NVIDIA_GROOT_MUJOCO_MODEL "scene.xml"
#define UWROSV2_NVIDIA_GROOT_MUJOCO_JOINT "left_hip_pitch_joint"
#define UWROSV2_NVIDIA_GROOT_MUJOCO_ACTUATOR "left_hip_pitch_joint"
#define UWROSV2_NVIDIA_GROOT_MUJOCO_ACTUATION "actuator"
#define UWROSV2_NVIDIA_GROOT_MUJOCO_NQ 36u
#define UWROSV2_NVIDIA_GROOT_MUJOCO_NV 35u
#define UWROSV2_NVIDIA_GROOT_MUJOCO_NU 29u
#define UWROSV2_NVIDIA_GROOT_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_NVIDIA_GROOT_MUJOCO_DIRECT_POS_URAD INT64_C(-7201)

static inline int uwrosv2_nvidia_groot_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 35u) return 0;
    static const uint16_t slots[] = {
        0, 0, 16, 10, 9, 0, 0, 0, 0, 15, 6, 0, 0, 2, 0, 12,
        0, 14, 0, 0, 1, 7, 0, 0, 11, 3, 0, 4, 5, 8, 0, 13,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "Gr00tPolicy::load_from_pretrained", 33u },
        { "Gr00tPolicy::get_action", 23u },
        { "Gr00tPolicy::reset", 18u },
        { "Gr00tPolicy::get_modality_config", 32u },
        { "RobotInferenceServer::start", 27u },
        { "RobotInferenceClient::get_action", 32u },
        { "ObservationEncoder::encode_video", 32u },
        { "ObservationEncoder::encode_state", 32u },
        { "ObservationEncoder::encode_language", 35u },
        { "ActionHead::denoise_step", 24u },
        { "ActionHead::unnormalize_action", 30u },
        { "SafetyFilter::clamp_joint_deltas", 32u },
        { "Gr00tPolicy::eval_action", 24u },
        { "RobotInferenceClient::ping", 26u },
        { "RobotInferenceServer::stop", 26u },
        { "ActionHead::sample_action", 25u },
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
static inline int uwrosv2_nvidia_groot_has_native_method(const char *name) {
    return name && uwrosv2_nvidia_groot_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_nvidia_groot_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",gr00t.model.policy,gr00t.eval.service,DROID,"
    };
    return uwrosv2_nvidia_groot_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_nvidia_groot_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_nvidia_groot_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_nvidia_groot_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_nvidia_groot_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_nvidia_groot_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_nvidia_groot_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_nvidia_groot_put_u64_le(out, seq);
    uwrosv2_nvidia_groot_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_nvidia_groot_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_nvidia_groot_put_u64_le(out + 256u, abits);
    uwrosv2_nvidia_groot_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_nvidia_groot_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_nvidia_groot_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_nvidia_groot_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_nvidia_groot_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
