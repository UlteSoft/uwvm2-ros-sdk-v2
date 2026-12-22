/** Public nvidia-isaac-ros Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_NVIDIA_ISAAC_ROS_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"
#define UWROSV2_NVIDIA_ISAAC_ROS_DEFAULT_VERSION UINT32_C(196864)
#define UWROSV2_NVIDIA_ISAAC_ROS_DEFAULT_PROFILE_ID UINT32_C(3259767355)
#define UWROSV2_NVIDIA_ISAAC_ROS_HAS_PROFILE 1
#define UWROSV2_NVIDIA_ISAAC_ROS_HAS_RT 0
#define UWROSV2_NVIDIA_ISAAC_ROS_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_NVIDIA_ISAAC_ROS_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_NVIDIA_ISAAC_ROS_WIRE_TYPE_COUNT 1u
#define UWROSV2_NVIDIA_ISAAC_ROS_PROFILE_COUNT 1u
#define UWROSV2_NVIDIA_ISAAC_ROS_OFFICIAL_RECORD_COUNT 18u
#define UWROSV2_NVIDIA_ISAAC_ROS_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_NVIDIA_ISAAC_ROS_ROUTE_COUNT 3u
#define UWROSV2_NVIDIA_ISAAC_ROS_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_NVIDIA_ISAAC_ROS_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_NVIDIA_ISAAC_ROS_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_NVIDIA_ISAAC_ROS_RT_OP_COUNT 0u
#define UWROSV2_NVIDIA_ISAAC_ROS_NATIVE_METHOD_COUNT 16u
#define UWROSV2_NVIDIA_ISAAC_ROS_AGP_HEADER_LEN 24u
#define UWROSV2_NVIDIA_ISAAC_ROS_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_NVIDIA_ISAAC_ROS_PROFILE_ISAAC_ROS_3_1_0 UINT32_C(3259767355)
#define UWROSV2_NVIDIA_ISAAC_ROS_WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE UINT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN INT32_C(0)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED INT32_C(2)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32 INT32_C(9)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8 INT32_C(2)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST INT32_C(1000)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT INT32_C(2)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST INT32_C(3)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64 INT32_C(10)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32 INT32_C(5)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED INT32_C(0)
#define UWROSV2_NVIDIA_ISAAC_ROS_CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST INT32_C(0)

#if defined(__wasm__)
# define U2ROS_NVIDIA_ISAAC_ROS_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1"), import_name(name)))
#else
# define U2ROS_NVIDIA_ISAAC_ROS_IMPORT(name)
#endif
U2ROS_NVIDIA_ISAAC_ROS_IMPORT("version") uint32_t u2ros_nvidia_isaac_ros_version(void);
U2ROS_NVIDIA_ISAAC_ROS_IMPORT("profile") uint32_t u2ros_nvidia_isaac_ros_profile(void);
U2ROS_NVIDIA_ISAAC_ROS_IMPORT("wire.decode") uint32_t u2ros_nvidia_isaac_ros_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_NVIDIA_ISAAC_ROS_IMPORT("wire.encode") uint32_t u2ros_nvidia_isaac_ros_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_NVIDIA_ISAAC_ROS_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_NVIDIA_ISAAC_ROS_IO(name, symbol) U2ROS_NVIDIA_ISAAC_ROS_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_NVIDIA_ISAAC_ROS_IO("feedback.submit", u2ros_nvidia_isaac_ros_feedback_submit);
U2ROS_NVIDIA_ISAAC_ROS_IO("feedback.take", u2ros_nvidia_isaac_ros_feedback_take);
U2ROS_NVIDIA_ISAAC_ROS_IO("command.submit", u2ros_nvidia_isaac_ros_command_submit);
U2ROS_NVIDIA_ISAAC_ROS_IO("command.result", u2ros_nvidia_isaac_ros_command_result);
#undef U2ROS_NVIDIA_ISAAC_ROS_IO
#undef U2ROS_NVIDIA_ISAAC_ROS_IMPORT

static const uint8_t uwrosv2_nvidia_isaac_ros_observation_template[20] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x80, 0x02, 0x00, 0x00
};

typedef struct {
    uint8_t rank;
    uint32_t dims;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[2];
} uwrosv2_nvidia_isaac_ros_observation_t;

static inline void uwrosv2_nvidia_isaac_ros_observation_init(uwrosv2_nvidia_isaac_ros_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->rank = 2;
    rec->dims = 640u;
}
static inline uwrosv2_nvidia_isaac_ros_observation_t uwrosv2_nvidia_isaac_ros_observation_sample(void) {
    uwrosv2_nvidia_isaac_ros_observation_t rec;
    uwrosv2_nvidia_isaac_ros_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_nvidia_isaac_ros_observation_decode(const uint8_t *data, size_t size, uwrosv2_nvidia_isaac_ros_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[2];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)1u, (size_t)1u },
    };
    uint64_t bits[2];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_nvidia_isaac_ros_observation_layout, sizeof uwrosv2_nvidia_isaac_ros_observation_layout / sizeof uwrosv2_nvidia_isaac_ros_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->rank = (uint8_t)bits[0];
    out->dims = (uint32_t)bits[1];
    return 1;
}

static inline size_t uwrosv2_nvidia_isaac_ros_observation_encode(const uwrosv2_nvidia_isaac_ros_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_nvidia_isaac_ros_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 1u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 16u;
    if (at1 > n || 4u > n - at1) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_nvidia_isaac_ros_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        out[at0] = (uint8_t)(rec->rank);
    }
    {
        uint32_t _bits = (uint32_t)(rec->dims);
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
static inline size_t uwrosv2_nvidia_isaac_ros_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_nvidia_isaac_ros_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_nvidia_isaac_ros_client_t;

static inline uwrosv2_nvidia_isaac_ros_client_t uwrosv2_nvidia_isaac_ros_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_nvidia_isaac_ros_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_version(void) { return u2ros_nvidia_isaac_ros_version(); }
static inline uint32_t uwrosv2_nvidia_isaac_ros_client_profile(void) { return u2ros_nvidia_isaac_ros_profile(); }

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_encode_wire_at(const uwrosv2_nvidia_isaac_ros_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_decode_wire_at(const uwrosv2_nvidia_isaac_ros_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_feedback_submit_at(const uwrosv2_nvidia_isaac_ros_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_feedback_take_at(const uwrosv2_nvidia_isaac_ros_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_command_submit_at(const uwrosv2_nvidia_isaac_ros_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_command_result_at(const uwrosv2_nvidia_isaac_ros_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_encode_wire(const uwrosv2_nvidia_isaac_ros_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_NVIDIA_ISAAC_ROS_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_decode_wire(const uwrosv2_nvidia_isaac_ros_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_NVIDIA_ISAAC_ROS_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_feedback_submit(const uwrosv2_nvidia_isaac_ros_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_feedback_take(const uwrosv2_nvidia_isaac_ros_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_command_submit(const uwrosv2_nvidia_isaac_ros_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_command_result(const uwrosv2_nvidia_isaac_ros_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_ros_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_submit_command_seq(const uwrosv2_nvidia_isaac_ros_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_nvidia_isaac_ros_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_nvidia_isaac_ros_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_submit_feedback_seq(const uwrosv2_nvidia_isaac_ros_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_nvidia_isaac_ros_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_nvidia_isaac_ros_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_nvidia_isaac_ros_client_encode_observation_wire(const uwrosv2_nvidia_isaac_ros_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_nvidia_isaac_ros_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_nvidia_isaac_ros_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_nvidia_isaac_ros_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_nvidia_isaac_ros_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_nvidia_isaac_ros_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",isaac_ros_tensor_list_interfaces/TensorShape,isaac_ros_tensor_list_interfaces/msg/TensorShape,isaac_ros_tensor_list_interfaces/msg/Tensor,isaac_ros_tensor_list_interfaces/msg/TensorList,isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus,isaac_ros_visual_slam_interfaces/srv/Reset_Request,isaac_ros_visual_slam_interfaces/srv/Reset_Response,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response,isaac_ros_apriltag_interfaces/msg/AprilTagDetection,isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray,nvblox_msgs/msg/DistanceMapSlice,nvblox_msgs/msg/Mesh,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response,nvblox_msgs/srv/FilePath_Request,nvblox_msgs/srv/FilePath_Response,isaac_ros_apriltag_interfaces/msg/AprilTagInfo,"
    };
    return uwrosv2_nvidia_isaac_ros_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_nvidia_isaac_ros_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/nvidia_isaac_ros/read,/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,"
    };
    return uwrosv2_nvidia_isaac_ros_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_nvidia_isaac_ros_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/nvidia_isaac_ros/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,"
    };
    if (uwrosv2_nvidia_isaac_ros_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_nvidia_isaac_ros_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_nvidia_isaac_ros_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_nvidia_isaac_ros_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_nvidia_isaac_ros_agp_page_t;

static inline size_t uwrosv2_nvidia_isaac_ros_agp_encode_page(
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

static inline int uwrosv2_nvidia_isaac_ros_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_nvidia_isaac_ros_agp_page_t *out) {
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

/* Vendor Domain SDK: NVIDIA Isaac ROS NITROS + VisualSLAM + Nvblox SDK (8 DOF @ 120 Hz) */
#define UWROSV2_NVIDIA_ISAAC_ROS_DOMAIN_DOF 8u
#define UWROSV2_NVIDIA_ISAAC_ROS_DOMAIN_CONTROL_HZ 120u
#define UWROSV2_NVIDIA_ISAAC_ROS_NITROS_GRAPH_UNCONFIGURED INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_ROS_NITROS_GRAPH_ACTIVE INT32_C(3)
#define UWROSV2_NVIDIA_ISAAC_ROS_NITROS_GPU_ZERO_COPY INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_ROS_VSLAM_TRACKING_OK INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_ROS_VSLAM_TRACKING_LOST INT32_C(2)
#define UWROSV2_NVIDIA_ISAAC_ROS_NVBLOX_ESDF_READY INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_ROS_APRILTAG_DETECTOR_ON INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_ROS_ISAAC_ROS_SUCCESS INT32_C(0)

static inline void uwrosv2_nvidia_isaac_ros_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_nvidia_isaac_ros_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* NitrosGraphConfigCmd: Isaac ROS NITROS GXF graph node configuration command */
typedef struct {
    int32_t graph_state_req; /* enum [1..4] */
    int32_t zero_copy_gpu_bit; /* bool [0..1] */
    int32_t pool_slots_cnt; /* slots [4..128] */
    int32_t cuda_device_idx; /* gpu [0..7] */
    int32_t fps_target_hz; /* Hz [10..240] */
} uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t;
static inline uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_sample(void) {
    uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t r = { INT32_C(3), INT32_C(1), INT32_C(32), INT32_C(0), INT32_C(60) };
    return r;
}
static inline int uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_validate(const uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t *r) {
    if (!r) return 0;
    if (r->graph_state_req < INT32_C(1) || r->graph_state_req > INT32_C(4)) return 0;
    if (r->zero_copy_gpu_bit < INT32_C(0) || r->zero_copy_gpu_bit > INT32_C(1)) return 0;
    if (r->pool_slots_cnt < INT32_C(4) || r->pool_slots_cnt > INT32_C(128)) return 0;
    if (r->cuda_device_idx < INT32_C(0) || r->cuda_device_idx > INT32_C(7)) return 0;
    if (r->fps_target_hz < INT32_C(10) || r->fps_target_hz > INT32_C(240)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_encode(const uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_isaac_ros_put_i32_le(out, INT32_C(1464997377));
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 4u, r->graph_state_req);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 8u, r->zero_copy_gpu_bit);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 12u, r->pool_slots_cnt);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 16u, r->cuda_device_idx);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 20u, r->fps_target_hz);
    return 24u;
}
static inline int uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_isaac_ros_get_i32_le(data) != INT32_C(1464997377)) return 0;
    out->graph_state_req = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 4u);
    out->zero_copy_gpu_bit = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 8u);
    out->pool_slots_cnt = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 12u);
    out->cuda_device_idx = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 16u);
    out->fps_target_hz = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 20u);
    return uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_validate(out);
}

/* VisualSlamPoseQueryCmd: Isaac ROS cuVSLAM stereo tracking & odometry reset command */
typedef struct {
    int32_t tracking_op_code; /* enum [0..4] */
    int32_t imu_fusion_bit; /* bool [0..1] */
    int32_t init_x_mm; /* mm [-100000..100000] */
    int32_t init_y_mm; /* mm [-100000..100000] */
    int32_t init_yaw_mrad; /* mrad [-3142..3142] */
} uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t;
static inline uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_sample(void) {
    uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(0), INT32_C(0), INT32_C(0) };
    return r;
}
static inline int uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_validate(const uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t *r) {
    if (!r) return 0;
    if (r->tracking_op_code < INT32_C(0) || r->tracking_op_code > INT32_C(4)) return 0;
    if (r->imu_fusion_bit < INT32_C(0) || r->imu_fusion_bit > INT32_C(1)) return 0;
    if (r->init_x_mm < INT32_C(-100000) || r->init_x_mm > INT32_C(100000)) return 0;
    if (r->init_y_mm < INT32_C(-100000) || r->init_y_mm > INT32_C(100000)) return 0;
    if (r->init_yaw_mrad < INT32_C(-3142) || r->init_yaw_mrad > INT32_C(3142)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_encode(const uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_isaac_ros_put_i32_le(out, INT32_C(1464997378));
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 4u, r->tracking_op_code);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 8u, r->imu_fusion_bit);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 12u, r->init_x_mm);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 16u, r->init_y_mm);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 20u, r->init_yaw_mrad);
    return 24u;
}
static inline int uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_isaac_ros_get_i32_le(data) != INT32_C(1464997378)) return 0;
    out->tracking_op_code = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 4u);
    out->imu_fusion_bit = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 8u);
    out->init_x_mm = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 12u);
    out->init_y_mm = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 16u);
    out->init_yaw_mrad = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 20u);
    return uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_validate(out);
}

/* NvbloxMeshSliceCmd: Isaac ROS nvblox 3D TSDF/ESDF slice update command */
typedef struct {
    int32_t esdf_slice_enable; /* bool [0..1] */
    int32_t voxel_size_mm; /* mm [10..500] */
    int32_t slice_height_mm; /* mm [-500..3000] */
    int32_t clear_radius_mm; /* mm [500..50000] */
    int32_t mesh_rate_hz; /* Hz [1..60] */
} uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t;
static inline uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_sample(void) {
    uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t r = { INT32_C(1), INT32_C(50), INT32_C(450), INT32_C(8000), INT32_C(10) };
    return r;
}
static inline int uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_validate(const uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t *r) {
    if (!r) return 0;
    if (r->esdf_slice_enable < INT32_C(0) || r->esdf_slice_enable > INT32_C(1)) return 0;
    if (r->voxel_size_mm < INT32_C(10) || r->voxel_size_mm > INT32_C(500)) return 0;
    if (r->slice_height_mm < INT32_C(-500) || r->slice_height_mm > INT32_C(3000)) return 0;
    if (r->clear_radius_mm < INT32_C(500) || r->clear_radius_mm > INT32_C(50000)) return 0;
    if (r->mesh_rate_hz < INT32_C(1) || r->mesh_rate_hz > INT32_C(60)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_encode(const uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_isaac_ros_put_i32_le(out, INT32_C(1464997379));
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 4u, r->esdf_slice_enable);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 8u, r->voxel_size_mm);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 12u, r->slice_height_mm);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 16u, r->clear_radius_mm);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 20u, r->mesh_rate_hz);
    return 24u;
}
static inline int uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_isaac_ros_get_i32_le(data) != INT32_C(1464997379)) return 0;
    out->esdf_slice_enable = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 4u);
    out->voxel_size_mm = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 8u);
    out->slice_height_mm = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 12u);
    out->clear_radius_mm = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 16u);
    out->mesh_rate_hz = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 20u);
    return uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_validate(out);
}

/* NitrosPerfTelemetry: Isaac ROS TensorShape, VSLAM tracking state, and ESDF telemetry */
typedef struct {
    int32_t vslam_state_code; /* enum [0..4] */
    int32_t tracked_features; /* cnt [0..8192] */
    int32_t tensor_height_px; /* px [64..4096] */
    int32_t tensor_width_px; /* px [64..4096] */
    int32_t pipeline_lat_us; /* us [100..100000] */
} uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t;
static inline uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_sample(void) {
    uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t r = { INT32_C(1), INT32_C(420), INT32_C(480), INT32_C(640), INT32_C(4800) };
    return r;
}
static inline int uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_validate(const uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t *r) {
    if (!r) return 0;
    if (r->vslam_state_code < INT32_C(0) || r->vslam_state_code > INT32_C(4)) return 0;
    if (r->tracked_features < INT32_C(0) || r->tracked_features > INT32_C(8192)) return 0;
    if (r->tensor_height_px < INT32_C(64) || r->tensor_height_px > INT32_C(4096)) return 0;
    if (r->tensor_width_px < INT32_C(64) || r->tensor_width_px > INT32_C(4096)) return 0;
    if (r->pipeline_lat_us < INT32_C(100) || r->pipeline_lat_us > INT32_C(100000)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_encode(const uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_validate(r)) return 0u;
    uwrosv2_nvidia_isaac_ros_put_i32_le(out, INT32_C(1464997380));
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 4u, r->vslam_state_code);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 8u, r->tracked_features);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 12u, r->tensor_height_px);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 16u, r->tensor_width_px);
    uwrosv2_nvidia_isaac_ros_put_i32_le(out + 20u, r->pipeline_lat_us);
    return 24u;
}
static inline int uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_isaac_ros_get_i32_le(data) != INT32_C(1464997380)) return 0;
    out->vslam_state_code = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 4u);
    out->tracked_features = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 8u);
    out->tensor_height_px = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 12u);
    out->tensor_width_px = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 16u);
    out->pipeline_lat_us = uwrosv2_nvidia_isaac_ros_get_i32_le(data + 20u);
    return uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_validate(out);
}

/* NitrosGraphLifecycleClient: Configure and activate zero-copy NITROS GPU memory graphs (nvidia::isaac_ros::nitros::NitrosNode) */
typedef struct {
    uwrosv2_nvidia_isaac_ros_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_isaac_ros_nitros_graph_lifecycle_client_t;
static inline uwrosv2_nvidia_isaac_ros_nitros_graph_lifecycle_client_t uwrosv2_nvidia_isaac_ros_nitros_graph_lifecycle_client_init(uwrosv2_nvidia_isaac_ros_client_t *client) {
    uwrosv2_nvidia_isaac_ros_nitros_graph_lifecycle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_isaac_ros_nitros_graph_lifecycle_client_activate_nitros_pipeline(uwrosv2_nvidia_isaac_ros_nitros_graph_lifecycle_client_t *s, const uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_isaac_ros_nitros_graph_config_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_isaac_ros_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* VisualSlamTrackingClient: Reset/query cuVSLAM stereo-inertial pose estimation (isaac_ros_visual_slam::VisualSlamNode) */
typedef struct {
    uwrosv2_nvidia_isaac_ros_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_isaac_ros_visual_slam_tracking_client_t;
static inline uwrosv2_nvidia_isaac_ros_visual_slam_tracking_client_t uwrosv2_nvidia_isaac_ros_visual_slam_tracking_client_init(uwrosv2_nvidia_isaac_ros_client_t *client) {
    uwrosv2_nvidia_isaac_ros_visual_slam_tracking_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_isaac_ros_visual_slam_tracking_client_run_visual_slam_reset(uwrosv2_nvidia_isaac_ros_visual_slam_tracking_client_t *s, const uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_isaac_ros_visual_slam_pose_query_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_isaac_ros_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* NvbloxReconstructionClient: Update GPU 3D TSDF voxel grid and 2D ESDF navigation slice (nvblox::NvbloxNode) */
typedef struct {
    uwrosv2_nvidia_isaac_ros_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_isaac_ros_nvblox_reconstruction_client_t;
static inline uwrosv2_nvidia_isaac_ros_nvblox_reconstruction_client_t uwrosv2_nvidia_isaac_ros_nvblox_reconstruction_client_init(uwrosv2_nvidia_isaac_ros_client_t *client) {
    uwrosv2_nvidia_isaac_ros_nvblox_reconstruction_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_isaac_ros_nvblox_reconstruction_client_update_nvblox_esdf_slice(uwrosv2_nvidia_isaac_ros_nvblox_reconstruction_client_t *s, const uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_isaac_ros_nvblox_mesh_slice_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_isaac_ros_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* NitrosPerfTelemetryClient: Decode NITROS TensorShape dimensions and cuVSLAM feature telemetry (isaac_ros_tensor_list_interfaces::msg::TensorShape) */
typedef struct {
    uwrosv2_nvidia_isaac_ros_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_client_t;
static inline uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_client_t uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_client_init(uwrosv2_nvidia_isaac_ros_client_t *client) {
    uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_client_decode_tensor_and_slam_metrics(uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_client_t *s, const uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_isaac_ros_nitros_perf_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_isaac_ros_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_NVIDIA_ISAAC_ROS_NATIVE_GROUP_COUNT 4u
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_MODEL "scene.xml"
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_JOINT "fr3_joint1"
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_ACTUATOR "fr3_joint1"
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_ACTUATION "actuator"
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_NQ 7u
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_NV 7u
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_NU 7u
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_NVIDIA_ISAAC_ROS_MUJOCO_DIRECT_POS_URAD INT64_C(64023)

static inline int uwrosv2_nvidia_isaac_ros_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 34u) return 0;
    static const uint16_t slots[] = {
        0, 0, 10, 1, 8, 15, 0, 6, 0, 3, 5, 7, 11, 12, 0, 16,
        0, 9, 0, 0, 0, 0, 4, 0, 2, 0, 0, 13, 0, 0, 0, 14,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "NitrosNode::onConfigure", 23u },
        { "NitrosNode::onActivate", 22u },
        { "NitrosNode::registerSupportedType", 33u },
        { "VisualSlamNode::RegisterImu", 27u },
        { "VisualSlamNode::SetOdometryPose", 31u },
        { "VisualSlamNode::CallbackStereoPair", 34u },
        { "VisualSlamNode::ResetTracker", 28u },
        { "NvbloxNode::ProcessDepthImage", 29u },
        { "NvbloxNode::PublishEsdfSlice", 28u },
        { "NvbloxNode::SavePlyMap", 22u },
        { "AprilTagNode::DetectTags", 24u },
        { "TensorRtNode::Infer", 19u },
        { "NitrosNode::onDeactivate", 24u },
        { "VisualSlamNode::GetAllPoses", 27u },
        { "NvbloxNode::ClearMap", 20u },
        { "AprilTagNode::GetDetections", 27u },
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
static inline int uwrosv2_nvidia_isaac_ros_has_native_method(const char *name) {
    return name && uwrosv2_nvidia_isaac_ros_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_nvidia_isaac_ros_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces,"
    };
    return uwrosv2_nvidia_isaac_ros_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_nvidia_isaac_ros_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_nvidia_isaac_ros_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_nvidia_isaac_ros_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_nvidia_isaac_ros_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_nvidia_isaac_ros_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_nvidia_isaac_ros_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_nvidia_isaac_ros_put_u64_le(out, seq);
    uwrosv2_nvidia_isaac_ros_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_nvidia_isaac_ros_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_nvidia_isaac_ros_put_u64_le(out + 256u, abits);
    uwrosv2_nvidia_isaac_ros_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_nvidia_isaac_ros_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_nvidia_isaac_ros_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_nvidia_isaac_ros_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_nvidia_isaac_ros_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
