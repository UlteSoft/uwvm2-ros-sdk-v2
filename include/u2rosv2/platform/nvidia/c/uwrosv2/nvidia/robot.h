/** Public nvidia Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_NVIDIA_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.nvidia.v1"
#define UWROSV2_NVIDIA_DEFAULT_VERSION UINT32_C(196864)
#define UWROSV2_NVIDIA_DEFAULT_PROFILE_ID UINT32_C(4155559655)
#define UWROSV2_NVIDIA_HAS_PROFILE 1
#define UWROSV2_NVIDIA_HAS_RT 0
#define UWROSV2_NVIDIA_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_NVIDIA_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_NVIDIA_WIRE_TYPE_COUNT 1u
#define UWROSV2_NVIDIA_PROFILE_COUNT 1u
#define UWROSV2_NVIDIA_OFFICIAL_RECORD_COUNT 19u
#define UWROSV2_NVIDIA_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_NVIDIA_ROUTE_COUNT 3u
#define UWROSV2_NVIDIA_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_NVIDIA_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_NVIDIA_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_NVIDIA_RT_OP_COUNT 0u
#define UWROSV2_NVIDIA_NATIVE_METHOD_COUNT 16u
#define UWROSV2_NVIDIA_AGP_HEADER_LEN 24u
#define UWROSV2_NVIDIA_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_NVIDIA_PROFILE_ISAAC_NOVA_3_1_0 UINT32_C(4155559655)
#define UWROSV2_NVIDIA_WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS UINT32_C(1)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED INT32_C(1)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY INT32_C(2)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT INT32_C(0)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT INT32_C(1)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL INT32_C(0)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN INT32_C(1)
#define UWROSV2_NVIDIA_CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS INT32_C(2)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS INT32_C(1)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT INT32_C(2)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER INT32_C(3)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS INT32_C(0)
#define UWROSV2_NVIDIA_CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP INT32_C(1)
#define UWROSV2_NVIDIA_CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF INT32_C(2)

#if defined(__wasm__)
# define U2ROS_NVIDIA_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia.v1"), import_name(name)))
#else
# define U2ROS_NVIDIA_IMPORT(name)
#endif
U2ROS_NVIDIA_IMPORT("version") uint32_t u2ros_nvidia_version(void);
U2ROS_NVIDIA_IMPORT("profile") uint32_t u2ros_nvidia_profile(void);
U2ROS_NVIDIA_IMPORT("wire.decode") uint32_t u2ros_nvidia_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_NVIDIA_IMPORT("wire.encode") uint32_t u2ros_nvidia_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_NVIDIA_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_NVIDIA_IO(name, symbol) U2ROS_NVIDIA_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_NVIDIA_IO("feedback.submit", u2ros_nvidia_feedback_submit);
U2ROS_NVIDIA_IO("feedback.take", u2ros_nvidia_feedback_take);
U2ROS_NVIDIA_IO("command.submit", u2ros_nvidia_command_submit);
U2ROS_NVIDIA_IO("command.result", u2ros_nvidia_command_result);
#undef U2ROS_NVIDIA_IO
#undef U2ROS_NVIDIA_IMPORT

static const uint8_t uwrosv2_nvidia_observation_template[44] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x78, 0x56, 0x34, 0x12, 0xb1, 0xcb, 0x74, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00
};

typedef struct {
    uint32_t left_ticks;
    uint32_t right_ticks;
    uint64_t encoder_timestamp;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[3];
} uwrosv2_nvidia_observation_t;

static inline void uwrosv2_nvidia_observation_init(uwrosv2_nvidia_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->left_ticks = 305419896u;
    rec->right_ticks = 7654321u;
    rec->encoder_timestamp = UINT64_C(4294967301);
}
static inline uwrosv2_nvidia_observation_t uwrosv2_nvidia_observation_sample(void) {
    uwrosv2_nvidia_observation_t rec;
    uwrosv2_nvidia_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_nvidia_observation_decode(const uint8_t *data, size_t size, uwrosv2_nvidia_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[3];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)3u, (size_t)0u },
        { (size_t)4u, (size_t)0u },
        { (size_t)5u, (size_t)0u },
    };
    uint64_t bits[3];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_nvidia_observation_layout, sizeof uwrosv2_nvidia_observation_layout / sizeof uwrosv2_nvidia_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->left_ticks = (uint32_t)bits[0];
    out->right_ticks = (uint32_t)bits[1];
    out->encoder_timestamp = (uint64_t)bits[2];
    return 1;
}

static inline size_t uwrosv2_nvidia_observation_encode(const uwrosv2_nvidia_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_nvidia_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 24u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 28u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 36u;
    if (at2 > n || 8u > n - at2) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_nvidia_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint32_t _bits = (uint32_t)(rec->left_ticks);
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
        uint32_t _bits = (uint32_t)(rec->right_ticks);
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
        uint64_t _bits = (uint64_t)(rec->encoder_timestamp);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at2]), &_bits, 8u);
        #else
        (&(out[at2]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at2]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at2]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at2]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        (&(out[at2]))[4] = (uint8_t)((_bits >> 32) & 0xffu);
        (&(out[at2]))[5] = (uint8_t)((_bits >> 40) & 0xffu);
        (&(out[at2]))[6] = (uint8_t)((_bits >> 48) & 0xffu);
        (&(out[at2]))[7] = (uint8_t)((_bits >> 56) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 4u; ++j) {
            uint8_t t = out[at2 + j];
            out[at2 + j] = out[at2 + 7u - j];
            out[at2 + 7u - j] = t;
        }
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_nvidia_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_nvidia_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_nvidia_client_t;

static inline uwrosv2_nvidia_client_t uwrosv2_nvidia_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_nvidia_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_nvidia_client_version(void) { return u2ros_nvidia_version(); }
static inline uint32_t uwrosv2_nvidia_client_profile(void) { return u2ros_nvidia_profile(); }

static inline uint32_t uwrosv2_nvidia_client_encode_wire_at(const uwrosv2_nvidia_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_client_decode_wire_at(const uwrosv2_nvidia_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_client_feedback_submit_at(const uwrosv2_nvidia_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_client_feedback_take_at(const uwrosv2_nvidia_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_client_command_submit_at(const uwrosv2_nvidia_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_client_command_result_at(const uwrosv2_nvidia_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_client_encode_wire(const uwrosv2_nvidia_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_NVIDIA_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_client_decode_wire(const uwrosv2_nvidia_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_NVIDIA_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_client_feedback_submit(const uwrosv2_nvidia_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_client_feedback_take(const uwrosv2_nvidia_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_client_command_submit(const uwrosv2_nvidia_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_client_command_result(const uwrosv2_nvidia_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_client_submit_command_seq(const uwrosv2_nvidia_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_nvidia_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_nvidia_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_nvidia_client_submit_feedback_seq(const uwrosv2_nvidia_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_nvidia_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_nvidia_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_nvidia_client_encode_observation_wire(const uwrosv2_nvidia_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_nvidia_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_nvidia_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_nvidia_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_nvidia_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_nvidia_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",isaac_ros_nova_interfaces/EncoderTicks,isaac_ros_nova_interfaces/msg/EncoderTicks,isaac_ros_nova_interfaces/msg/CorrelatedTimestamp,isaac_ros_nova_interfaces/msg/NovaDiagnostics,sensor_msgs/msg/JointState,sensor_msgs/msg/Imu,sensor_msgs/msg/BatteryState,nav_msgs/msg/Odometry,geometry_msgs/msg/Twist,geometry_msgs/msg/TwistStamped,diagnostic_msgs/msg/DiagnosticArray,std_srvs/srv/SetBool_Request,std_srvs/srv/SetBool_Response,isaac_ros_nova_interfaces/msg/NovaStatus,isaac_ros_segway_rmp/msg/SegwayStatus,isaac_ros_segway_rmp/srv/ResetIntegrator_Request,isaac_ros_segway_rmp/srv/ResetIntegrator_Response,sensor_msgs/msg/LaserScan,nav_msgs/msg/Path,"
    };
    return uwrosv2_nvidia_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_nvidia_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/nvidia/read,/nvidia/call,/nvidia/publish,"
    };
    return uwrosv2_nvidia_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_nvidia_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/nvidia/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/nvidia/call,/nvidia/publish,"
    };
    if (uwrosv2_nvidia_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_nvidia_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_nvidia_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_nvidia_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_nvidia_agp_page_t;

static inline size_t uwrosv2_nvidia_agp_encode_page(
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

static inline int uwrosv2_nvidia_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_nvidia_agp_page_t *out) {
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

/* Vendor Domain SDK: NVIDIA Nova Isaac Platform SDK (Carter / Nova Orin) (4 DOF @ 100 Hz) */
#define UWROSV2_NVIDIA_DOMAIN_DOF 4u
#define UWROSV2_NVIDIA_DOMAIN_CONTROL_HZ 100u
#define UWROSV2_NVIDIA_NOVA_STATE_UNCONFIGURED INT32_C(1)
#define UWROSV2_NVIDIA_NOVA_STATE_ACTIVE INT32_C(3)
#define UWROSV2_NVIDIA_NOVA_NAV_TELEOP INT32_C(1)
#define UWROSV2_NVIDIA_NOVA_NAV_AUTONOMOUS INT32_C(2)
#define UWROSV2_NVIDIA_NOVA_HAWK_SYNC_ON INT32_C(1)
#define UWROSV2_NVIDIA_NOVA_LIDAR_XT32 INT32_C(2)
#define UWROSV2_NVIDIA_NOVA_CORRELATE_OK INT32_C(0)
#define UWROSV2_NVIDIA_NOVA_FAULT_NONE INT32_C(0)

static inline void uwrosv2_nvidia_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_nvidia_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* NovaLifecycleModeCmd: Nova Orin platform lifecycle & Segway RMP power enable */
typedef struct {
    int32_t lifecycle_req_code; /* enum [1..4] */
    int32_t nav_mode_code; /* enum [0..3] */
    int32_t rmp_drive_enable; /* bool [0..1] */
    int32_t sensor_rig_mask; /* mask [0..63] */
    int32_t watchdog_ms; /* ms [20..5000] */
} uwrosv2_nvidia_nova_lifecycle_mode_cmd_t;
static inline uwrosv2_nvidia_nova_lifecycle_mode_cmd_t uwrosv2_nvidia_nova_lifecycle_mode_cmd_sample(void) {
    uwrosv2_nvidia_nova_lifecycle_mode_cmd_t r = { INT32_C(3), INT32_C(2), INT32_C(1), INT32_C(15), INT32_C(200) };
    return r;
}
static inline int uwrosv2_nvidia_nova_lifecycle_mode_cmd_validate(const uwrosv2_nvidia_nova_lifecycle_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->lifecycle_req_code < INT32_C(1) || r->lifecycle_req_code > INT32_C(4)) return 0;
    if (r->nav_mode_code < INT32_C(0) || r->nav_mode_code > INT32_C(3)) return 0;
    if (r->rmp_drive_enable < INT32_C(0) || r->rmp_drive_enable > INT32_C(1)) return 0;
    if (r->sensor_rig_mask < INT32_C(0) || r->sensor_rig_mask > INT32_C(63)) return 0;
    if (r->watchdog_ms < INT32_C(20) || r->watchdog_ms > INT32_C(5000)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_nova_lifecycle_mode_cmd_encode(const uwrosv2_nvidia_nova_lifecycle_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_nova_lifecycle_mode_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_put_i32_le(out, INT32_C(1464996865));
    uwrosv2_nvidia_put_i32_le(out + 4u, r->lifecycle_req_code);
    uwrosv2_nvidia_put_i32_le(out + 8u, r->nav_mode_code);
    uwrosv2_nvidia_put_i32_le(out + 12u, r->rmp_drive_enable);
    uwrosv2_nvidia_put_i32_le(out + 16u, r->sensor_rig_mask);
    uwrosv2_nvidia_put_i32_le(out + 20u, r->watchdog_ms);
    return 24u;
}
static inline int uwrosv2_nvidia_nova_lifecycle_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_nova_lifecycle_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_get_i32_le(data) != INT32_C(1464996865)) return 0;
    out->lifecycle_req_code = uwrosv2_nvidia_get_i32_le(data + 4u);
    out->nav_mode_code = uwrosv2_nvidia_get_i32_le(data + 8u);
    out->rmp_drive_enable = uwrosv2_nvidia_get_i32_le(data + 12u);
    out->sensor_rig_mask = uwrosv2_nvidia_get_i32_le(data + 16u);
    out->watchdog_ms = uwrosv2_nvidia_get_i32_le(data + 20u);
    return uwrosv2_nvidia_nova_lifecycle_mode_cmd_validate(out);
}

/* NovaChassisNavCmd: Nova Carter SE2 navigation velocity command */
typedef struct {
    int32_t cmd_priority_code; /* enum [0..4] */
    int32_t vx_mm_s; /* mm/s [-2000..2000] */
    int32_t vy_mm_s; /* mm/s [-500..500] */
    int32_t wz_mrad_s; /* mrad/s [-2500..2500] */
    int32_t wheel_limit_rpm; /* rpm [10..400] */
} uwrosv2_nvidia_nova_chassis_nav_cmd_t;
static inline uwrosv2_nvidia_nova_chassis_nav_cmd_t uwrosv2_nvidia_nova_chassis_nav_cmd_sample(void) {
    uwrosv2_nvidia_nova_chassis_nav_cmd_t r = { INT32_C(2), INT32_C(1100), INT32_C(0), INT32_C(350), INT32_C(180) };
    return r;
}
static inline int uwrosv2_nvidia_nova_chassis_nav_cmd_validate(const uwrosv2_nvidia_nova_chassis_nav_cmd_t *r) {
    if (!r) return 0;
    if (r->cmd_priority_code < INT32_C(0) || r->cmd_priority_code > INT32_C(4)) return 0;
    if (r->vx_mm_s < INT32_C(-2000) || r->vx_mm_s > INT32_C(2000)) return 0;
    if (r->vy_mm_s < INT32_C(-500) || r->vy_mm_s > INT32_C(500)) return 0;
    if (r->wz_mrad_s < INT32_C(-2500) || r->wz_mrad_s > INT32_C(2500)) return 0;
    if (r->wheel_limit_rpm < INT32_C(10) || r->wheel_limit_rpm > INT32_C(400)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_nova_chassis_nav_cmd_encode(const uwrosv2_nvidia_nova_chassis_nav_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_nova_chassis_nav_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_put_i32_le(out, INT32_C(1464996866));
    uwrosv2_nvidia_put_i32_le(out + 4u, r->cmd_priority_code);
    uwrosv2_nvidia_put_i32_le(out + 8u, r->vx_mm_s);
    uwrosv2_nvidia_put_i32_le(out + 12u, r->vy_mm_s);
    uwrosv2_nvidia_put_i32_le(out + 16u, r->wz_mrad_s);
    uwrosv2_nvidia_put_i32_le(out + 20u, r->wheel_limit_rpm);
    return 24u;
}
static inline int uwrosv2_nvidia_nova_chassis_nav_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_nova_chassis_nav_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_get_i32_le(data) != INT32_C(1464996866)) return 0;
    out->cmd_priority_code = uwrosv2_nvidia_get_i32_le(data + 4u);
    out->vx_mm_s = uwrosv2_nvidia_get_i32_le(data + 8u);
    out->vy_mm_s = uwrosv2_nvidia_get_i32_le(data + 12u);
    out->wz_mrad_s = uwrosv2_nvidia_get_i32_le(data + 16u);
    out->wheel_limit_rpm = uwrosv2_nvidia_get_i32_le(data + 20u);
    return uwrosv2_nvidia_nova_chassis_nav_cmd_validate(out);
}

/* NovaSensorSyncCmd: Nova Hawk stereo camera / Hesai LiDAR PTP trigger configuration */
typedef struct {
    int32_t sync_enable_bit; /* bool [0..1] */
    int32_t hawk_fps_hz; /* Hz [10..60] */
    int32_t lidar_hz; /* Hz [5..20] */
    int32_t ptp_offset_us; /* us [-1000..1000] */
    int32_t exposure_us; /* us [100..30000] */
} uwrosv2_nvidia_nova_sensor_sync_cmd_t;
static inline uwrosv2_nvidia_nova_sensor_sync_cmd_t uwrosv2_nvidia_nova_sensor_sync_cmd_sample(void) {
    uwrosv2_nvidia_nova_sensor_sync_cmd_t r = { INT32_C(1), INT32_C(30), INT32_C(10), INT32_C(12), INT32_C(8500) };
    return r;
}
static inline int uwrosv2_nvidia_nova_sensor_sync_cmd_validate(const uwrosv2_nvidia_nova_sensor_sync_cmd_t *r) {
    if (!r) return 0;
    if (r->sync_enable_bit < INT32_C(0) || r->sync_enable_bit > INT32_C(1)) return 0;
    if (r->hawk_fps_hz < INT32_C(10) || r->hawk_fps_hz > INT32_C(60)) return 0;
    if (r->lidar_hz < INT32_C(5) || r->lidar_hz > INT32_C(20)) return 0;
    if (r->ptp_offset_us < INT32_C(-1000) || r->ptp_offset_us > INT32_C(1000)) return 0;
    if (r->exposure_us < INT32_C(100) || r->exposure_us > INT32_C(30000)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_nova_sensor_sync_cmd_encode(const uwrosv2_nvidia_nova_sensor_sync_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_nova_sensor_sync_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_put_i32_le(out, INT32_C(1464996867));
    uwrosv2_nvidia_put_i32_le(out + 4u, r->sync_enable_bit);
    uwrosv2_nvidia_put_i32_le(out + 8u, r->hawk_fps_hz);
    uwrosv2_nvidia_put_i32_le(out + 12u, r->lidar_hz);
    uwrosv2_nvidia_put_i32_le(out + 16u, r->ptp_offset_us);
    uwrosv2_nvidia_put_i32_le(out + 20u, r->exposure_us);
    return 24u;
}
static inline int uwrosv2_nvidia_nova_sensor_sync_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_nova_sensor_sync_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_get_i32_le(data) != INT32_C(1464996867)) return 0;
    out->sync_enable_bit = uwrosv2_nvidia_get_i32_le(data + 4u);
    out->hawk_fps_hz = uwrosv2_nvidia_get_i32_le(data + 8u);
    out->lidar_hz = uwrosv2_nvidia_get_i32_le(data + 12u);
    out->ptp_offset_us = uwrosv2_nvidia_get_i32_le(data + 16u);
    out->exposure_us = uwrosv2_nvidia_get_i32_le(data + 20u);
    return uwrosv2_nvidia_nova_sensor_sync_cmd_validate(out);
}

/* NovaHealthTelemetry: Nova EncoderTicks, correlated timestamp, and Orin thermal health */
typedef struct {
    int32_t platform_state_code; /* enum [1..4] */
    int32_t left_ticks_delta; /* ticks [-100000..100000] */
    int32_t right_ticks_delta; /* ticks [-100000..100000] */
    int32_t correlate_err_us; /* us [0..5000] */
    int32_t orin_temp_mc; /* mdegC [0..95000] */
} uwrosv2_nvidia_nova_health_telemetry_t;
static inline uwrosv2_nvidia_nova_health_telemetry_t uwrosv2_nvidia_nova_health_telemetry_sample(void) {
    uwrosv2_nvidia_nova_health_telemetry_t r = { INT32_C(3), INT32_C(2048), INT32_C(2052), INT32_C(45), INT32_C(54200) };
    return r;
}
static inline int uwrosv2_nvidia_nova_health_telemetry_validate(const uwrosv2_nvidia_nova_health_telemetry_t *r) {
    if (!r) return 0;
    if (r->platform_state_code < INT32_C(1) || r->platform_state_code > INT32_C(4)) return 0;
    if (r->left_ticks_delta < INT32_C(-100000) || r->left_ticks_delta > INT32_C(100000)) return 0;
    if (r->right_ticks_delta < INT32_C(-100000) || r->right_ticks_delta > INT32_C(100000)) return 0;
    if (r->correlate_err_us < INT32_C(0) || r->correlate_err_us > INT32_C(5000)) return 0;
    if (r->orin_temp_mc < INT32_C(0) || r->orin_temp_mc > INT32_C(95000)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_nova_health_telemetry_encode(const uwrosv2_nvidia_nova_health_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_nova_health_telemetry_validate(r)) return 0u;
    uwrosv2_nvidia_put_i32_le(out, INT32_C(1464996868));
    uwrosv2_nvidia_put_i32_le(out + 4u, r->platform_state_code);
    uwrosv2_nvidia_put_i32_le(out + 8u, r->left_ticks_delta);
    uwrosv2_nvidia_put_i32_le(out + 12u, r->right_ticks_delta);
    uwrosv2_nvidia_put_i32_le(out + 16u, r->correlate_err_us);
    uwrosv2_nvidia_put_i32_le(out + 20u, r->orin_temp_mc);
    return 24u;
}
static inline int uwrosv2_nvidia_nova_health_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_nova_health_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_get_i32_le(data) != INT32_C(1464996868)) return 0;
    out->platform_state_code = uwrosv2_nvidia_get_i32_le(data + 4u);
    out->left_ticks_delta = uwrosv2_nvidia_get_i32_le(data + 8u);
    out->right_ticks_delta = uwrosv2_nvidia_get_i32_le(data + 12u);
    out->correlate_err_us = uwrosv2_nvidia_get_i32_le(data + 16u);
    out->orin_temp_mc = uwrosv2_nvidia_get_i32_le(data + 20u);
    return uwrosv2_nvidia_nova_health_telemetry_validate(out);
}

/* NovaSystemLifecycleClient: Transition Nova Orin sensor manager and Carter drive controller (nova_preflight_checker / isaac_ros_nova) */
typedef struct {
    uwrosv2_nvidia_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_nova_system_lifecycle_client_t;
static inline uwrosv2_nvidia_nova_system_lifecycle_client_t uwrosv2_nvidia_nova_system_lifecycle_client_init(uwrosv2_nvidia_client_t *client) {
    uwrosv2_nvidia_nova_system_lifecycle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_nova_system_lifecycle_client_activate_nova_manager(uwrosv2_nvidia_nova_system_lifecycle_client_t *s, const uwrosv2_nvidia_nova_lifecycle_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_nova_lifecycle_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* NovaOdometryNavClient: Dispatch bounded linear/angular Twist navigation velocity (isaac_ros_segway_rmp / nav2_controller) */
typedef struct {
    uwrosv2_nvidia_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_nova_odometry_nav_client_t;
static inline uwrosv2_nvidia_nova_odometry_nav_client_t uwrosv2_nvidia_nova_odometry_nav_client_init(uwrosv2_nvidia_client_t *client) {
    uwrosv2_nvidia_nova_odometry_nav_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_nova_odometry_nav_client_send_carter_twist_command(uwrosv2_nvidia_nova_odometry_nav_client_t *s, const uwrosv2_nvidia_nova_chassis_nav_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_nova_chassis_nav_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* NovaHawkSensorSyncClient: Configure correlated hardware trigger rates for Hawk cameras & LiDAR (isaac_ros_nova::CorrelatedTimestampDriver) */
typedef struct {
    uwrosv2_nvidia_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_nova_hawk_sensor_sync_client_t;
static inline uwrosv2_nvidia_nova_hawk_sensor_sync_client_t uwrosv2_nvidia_nova_hawk_sensor_sync_client_init(uwrosv2_nvidia_client_t *client) {
    uwrosv2_nvidia_nova_hawk_sensor_sync_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_nova_hawk_sensor_sync_client_configure_hawk_ptp_sync(uwrosv2_nvidia_nova_hawk_sensor_sync_client_t *s, const uwrosv2_nvidia_nova_sensor_sync_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_nova_sensor_sync_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* NovaHealthTelemetryClient: Decode correlated EncoderTicks, odometry, and Orin thermal health (isaac_ros_nova_interfaces::msg::EncoderTicks) */
typedef struct {
    uwrosv2_nvidia_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_nova_health_telemetry_client_t;
static inline uwrosv2_nvidia_nova_health_telemetry_client_t uwrosv2_nvidia_nova_health_telemetry_client_init(uwrosv2_nvidia_client_t *client) {
    uwrosv2_nvidia_nova_health_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_nova_health_telemetry_client_decode_encoder_ticks(uwrosv2_nvidia_nova_health_telemetry_client_t *s, const uwrosv2_nvidia_nova_health_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_nova_health_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_NVIDIA_NATIVE_GROUP_COUNT 3u
#define UWROSV2_NVIDIA_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_NVIDIA_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_NVIDIA_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_NVIDIA_MUJOCO_MODEL "nv_ant.xml"
#define UWROSV2_NVIDIA_MUJOCO_JOINT "hip_4"
#define UWROSV2_NVIDIA_MUJOCO_ACTUATOR ""
#define UWROSV2_NVIDIA_MUJOCO_ACTUATION "actuator"
#define UWROSV2_NVIDIA_MUJOCO_NQ 15u
#define UWROSV2_NVIDIA_MUJOCO_NV 14u
#define UWROSV2_NVIDIA_MUJOCO_NU 8u
#define UWROSV2_NVIDIA_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_NVIDIA_MUJOCO_DIRECT_POS_URAD INT64_C(264915)

static inline int uwrosv2_nvidia_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 34u) return 0;
    static const uint16_t slots[] = {
        0, 0, 1, 15, 14, 16, 0, 0, 4, 6, 11, 13, 0, 0, 0, 12,
        0, 0, 5, 3, 9, 10, 0, 0, 0, 7, 0, 2, 0, 0, 0, 8,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "NovaNode::OnConfigure", 21u },
        { "NovaNode::OnActivate", 20u },
        { "CorrelatedTimestampDriver::Publish", 34u },
        { "EncoderTicksNode::PublishTicks", 30u },
        { "HawkDriverNode::StartStream", 27u },
        { "LidarDriverNode::StartScan", 26u },
        { "SegwayRmpNode::SendCmdVel", 25u },
        { "SegwayRmpNode::GetOdometry", 26u },
        { "SegwayRmpNode::GetBatteryState", 30u },
        { "NovaPreflightChecker::RunAll", 28u },
        { "NovaDiagAggregator::Collect", 27u },
        { "PtpClockSync::CheckOffset", 25u },
        { "NovaNode::OnDeactivate", 22u },
        { "SegwayRmpNode::ResetOdometry", 28u },
        { "CorrelatedTimestampDriver::Sync", 31u },
        { "PtpClockSync::GetClockState", 27u },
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
static inline int uwrosv2_nvidia_has_native_method(const char *name) {
    return name && uwrosv2_nvidia_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_nvidia_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",isaac_ros_nova_interfaces,isaac_ros_nova,isaac_ros_segway_rmp,"
    };
    return uwrosv2_nvidia_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_nvidia_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_nvidia_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_nvidia_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_nvidia_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_nvidia_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_nvidia_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_nvidia_put_u64_le(out, seq);
    uwrosv2_nvidia_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_nvidia_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_nvidia_put_u64_le(out + 256u, abits);
    uwrosv2_nvidia_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_nvidia_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_nvidia_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_nvidia_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_nvidia_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
