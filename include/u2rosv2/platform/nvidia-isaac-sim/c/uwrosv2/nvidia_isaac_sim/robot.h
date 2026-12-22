/** Public nvidia-isaac-sim Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_NVIDIA_ISAAC_SIM_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"
#define UWROSV2_NVIDIA_ISAAC_SIM_DEFAULT_VERSION UINT32_C(262656)
#define UWROSV2_NVIDIA_ISAAC_SIM_DEFAULT_PROFILE_ID UINT32_C(3884460128)
#define UWROSV2_NVIDIA_ISAAC_SIM_HAS_PROFILE 1
#define UWROSV2_NVIDIA_ISAAC_SIM_HAS_RT 0
#define UWROSV2_NVIDIA_ISAAC_SIM_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_NVIDIA_ISAAC_SIM_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_NVIDIA_ISAAC_SIM_WIRE_TYPE_COUNT 1u
#define UWROSV2_NVIDIA_ISAAC_SIM_PROFILE_COUNT 1u
#define UWROSV2_NVIDIA_ISAAC_SIM_OFFICIAL_RECORD_COUNT 19u
#define UWROSV2_NVIDIA_ISAAC_SIM_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_NVIDIA_ISAAC_SIM_ROUTE_COUNT 3u
#define UWROSV2_NVIDIA_ISAAC_SIM_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_NVIDIA_ISAAC_SIM_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_NVIDIA_ISAAC_SIM_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_NVIDIA_ISAAC_SIM_RT_OP_COUNT 0u
#define UWROSV2_NVIDIA_ISAAC_SIM_NATIVE_METHOD_COUNT 16u
#define UWROSV2_NVIDIA_ISAAC_SIM_AGP_HEADER_LEN 24u
#define UWROSV2_NVIDIA_ISAAC_SIM_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_NVIDIA_ISAAC_SIM_PROFILE_ISAAC_SIM_4_2_0 UINT32_C(3884460128)
#define UWROSV2_NVIDIA_ISAAC_SIM_WIRE_TYPE_ROSGRAPH_MSGS_CLOCK UINT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED INT32_C(0)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED INT32_C(2)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING INT32_C(3)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ INT32_C(240)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH INT32_C(4)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING INT32_C(4)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ INT32_C(60)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF INT32_C(21)
#define UWROSV2_NVIDIA_ISAAC_SIM_CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH INT32_C(4)

#if defined(__wasm__)
# define U2ROS_NVIDIA_ISAAC_SIM_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1"), import_name(name)))
#else
# define U2ROS_NVIDIA_ISAAC_SIM_IMPORT(name)
#endif
U2ROS_NVIDIA_ISAAC_SIM_IMPORT("version") uint32_t u2ros_nvidia_isaac_sim_version(void);
U2ROS_NVIDIA_ISAAC_SIM_IMPORT("profile") uint32_t u2ros_nvidia_isaac_sim_profile(void);
U2ROS_NVIDIA_ISAAC_SIM_IMPORT("wire.decode") uint32_t u2ros_nvidia_isaac_sim_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_NVIDIA_ISAAC_SIM_IMPORT("wire.encode") uint32_t u2ros_nvidia_isaac_sim_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_NVIDIA_ISAAC_SIM_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_NVIDIA_ISAAC_SIM_IO(name, symbol) U2ROS_NVIDIA_ISAAC_SIM_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_NVIDIA_ISAAC_SIM_IO("feedback.submit", u2ros_nvidia_isaac_sim_feedback_submit);
U2ROS_NVIDIA_ISAAC_SIM_IO("feedback.take", u2ros_nvidia_isaac_sim_feedback_take);
U2ROS_NVIDIA_ISAAC_SIM_IO("command.submit", u2ros_nvidia_isaac_sim_command_submit);
U2ROS_NVIDIA_ISAAC_SIM_IO("command.result", u2ros_nvidia_isaac_sim_command_result);
#undef U2ROS_NVIDIA_ISAAC_SIM_IO
#undef U2ROS_NVIDIA_ISAAC_SIM_IMPORT

static const uint8_t uwrosv2_nvidia_isaac_sim_observation_template[12] = {
    0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x00, 0x00, 0xa0, 0xac, 0xb9, 0x03
};

typedef struct {
    int32_t clock_sec;
    uint32_t clock_nanosec;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[15];
    size_t wire_size;
    size_t wire_positions[2];
} uwrosv2_nvidia_isaac_sim_observation_t;

static inline void uwrosv2_nvidia_isaac_sim_observation_init(uwrosv2_nvidia_isaac_sim_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->clock_sec = 5;
    rec->clock_nanosec = 62500000u;
}
static inline uwrosv2_nvidia_isaac_sim_observation_t uwrosv2_nvidia_isaac_sim_observation_sample(void) {
    uwrosv2_nvidia_isaac_sim_observation_t rec;
    uwrosv2_nvidia_isaac_sim_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_nvidia_isaac_sim_observation_decode(const uint8_t *data, size_t size, uwrosv2_nvidia_isaac_sim_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[2];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)0u },
        { (size_t)1u, (size_t)0u },
    };
    uint64_t bits[2];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_nvidia_isaac_sim_observation_layout, sizeof uwrosv2_nvidia_isaac_sim_observation_layout / sizeof uwrosv2_nvidia_isaac_sim_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->clock_sec, &w_, sizeof w_); }
    out->clock_nanosec = (uint32_t)bits[1];
    return 1;
}

static inline size_t uwrosv2_nvidia_isaac_sim_observation_encode(const uwrosv2_nvidia_isaac_sim_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_nvidia_isaac_sim_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 4u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 8u;
    if (at1 > n || 4u > n - at1) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_nvidia_isaac_sim_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint32_t _bits = (uint32_t)(rec->clock_sec);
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
        uint32_t _bits = (uint32_t)(rec->clock_nanosec);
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
static inline size_t uwrosv2_nvidia_isaac_sim_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_nvidia_isaac_sim_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_nvidia_isaac_sim_client_t;

static inline uwrosv2_nvidia_isaac_sim_client_t uwrosv2_nvidia_isaac_sim_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_nvidia_isaac_sim_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_version(void) { return u2ros_nvidia_isaac_sim_version(); }
static inline uint32_t uwrosv2_nvidia_isaac_sim_client_profile(void) { return u2ros_nvidia_isaac_sim_profile(); }

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_encode_wire_at(const uwrosv2_nvidia_isaac_sim_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_decode_wire_at(const uwrosv2_nvidia_isaac_sim_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_feedback_submit_at(const uwrosv2_nvidia_isaac_sim_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_feedback_take_at(const uwrosv2_nvidia_isaac_sim_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_command_submit_at(const uwrosv2_nvidia_isaac_sim_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_command_result_at(const uwrosv2_nvidia_isaac_sim_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_encode_wire(const uwrosv2_nvidia_isaac_sim_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_NVIDIA_ISAAC_SIM_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_decode_wire(const uwrosv2_nvidia_isaac_sim_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_NVIDIA_ISAAC_SIM_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_feedback_submit(const uwrosv2_nvidia_isaac_sim_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_feedback_take(const uwrosv2_nvidia_isaac_sim_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_command_submit(const uwrosv2_nvidia_isaac_sim_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_command_result(const uwrosv2_nvidia_isaac_sim_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_nvidia_isaac_sim_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_submit_command_seq(const uwrosv2_nvidia_isaac_sim_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_nvidia_isaac_sim_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_nvidia_isaac_sim_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_submit_feedback_seq(const uwrosv2_nvidia_isaac_sim_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_nvidia_isaac_sim_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_nvidia_isaac_sim_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_nvidia_isaac_sim_client_encode_observation_wire(const uwrosv2_nvidia_isaac_sim_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_nvidia_isaac_sim_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[15];
    size_t rlen = uwrosv2_nvidia_isaac_sim_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_nvidia_isaac_sim_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_nvidia_isaac_sim_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_nvidia_isaac_sim_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",rosgraph_msgs/Clock,Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock,rosgraph_msgs/msg/Clock,builtin_interfaces/msg/Time,simulation_interfaces/msg/SimulationState,simulation_interfaces/srv/SetSimulationState_Request,simulation_interfaces/srv/SetSimulationState_Response,simulation_interfaces/srv/StepSimulation_Request,simulation_interfaces/srv/StepSimulation_Response,simulation_interfaces/srv/GetEntityState_Request,simulation_interfaces/srv/GetEntityState_Response,sensor_msgs/msg/JointState,sensor_msgs/msg/Image,sensor_msgs/msg/PointCloud2,simulation_interfaces/srv/GetSimulationState_Request,simulation_interfaces/srv/GetSimulationState_Response,simulation_interfaces/srv/ResetSimulation_Request,simulation_interfaces/srv/ResetSimulation_Response,rosgraph_msgs/msg/TopicStatistics,"
    };
    return uwrosv2_nvidia_isaac_sim_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_nvidia_isaac_sim_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/nvidia_isaac_sim/read,/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,"
    };
    return uwrosv2_nvidia_isaac_sim_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_nvidia_isaac_sim_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/nvidia_isaac_sim/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/nvidia_isaac_sim/call,/nvidia_isaac_sim/publish,"
    };
    if (uwrosv2_nvidia_isaac_sim_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_nvidia_isaac_sim_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_nvidia_isaac_sim_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_nvidia_isaac_sim_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_nvidia_isaac_sim_agp_page_t;

static inline size_t uwrosv2_nvidia_isaac_sim_agp_encode_page(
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

static inline int uwrosv2_nvidia_isaac_sim_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_nvidia_isaac_sim_agp_page_t *out) {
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

/* Vendor Domain SDK: NVIDIA Isaac Sim OmniGraph ROS2 Bridge SDK (8 DOF @ 240 Hz) */
#define UWROSV2_NVIDIA_ISAAC_SIM_DOMAIN_DOF 8u
#define UWROSV2_NVIDIA_ISAAC_SIM_DOMAIN_CONTROL_HZ 240u
#define UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_TIMELINE_STOP INT32_C(0)
#define UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_TIMELINE_PLAY INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_TIMELINE_PAUSE INT32_C(2)
#define UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_CTRL_POSITION INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_CTRL_VELOCITY INT32_C(2)
#define UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_SENSOR_RGBD INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_PHYSX_GPU INT32_C(1)
#define UWROSV2_NVIDIA_ISAAC_SIM_ISAAC_SIM_STEP_OK INT32_C(0)

static inline void uwrosv2_nvidia_isaac_sim_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_nvidia_isaac_sim_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* IsaacSimStepModeCmd: Isaac Sim simulation timeline Play/Pause/Step command */
typedef struct {
    int32_t timeline_state_code; /* enum [0..3] */
    int32_t physx_gpu_bit; /* bool [0..1] */
    int32_t physics_dt_us; /* us [1000..50000] */
    int32_t substeps_cnt; /* steps [1..32] */
    int32_t step_frames_cnt; /* frames [0..1000] */
} uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t;
static inline uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_sample(void) {
    uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(4166), INT32_C(2), INT32_C(1) };
    return r;
}
static inline int uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_validate(const uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->timeline_state_code < INT32_C(0) || r->timeline_state_code > INT32_C(3)) return 0;
    if (r->physx_gpu_bit < INT32_C(0) || r->physx_gpu_bit > INT32_C(1)) return 0;
    if (r->physics_dt_us < INT32_C(1000) || r->physics_dt_us > INT32_C(50000)) return 0;
    if (r->substeps_cnt < INT32_C(1) || r->substeps_cnt > INT32_C(32)) return 0;
    if (r->step_frames_cnt < INT32_C(0) || r->step_frames_cnt > INT32_C(1000)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_encode(const uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_isaac_sim_put_i32_le(out, INT32_C(1464997633));
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 4u, r->timeline_state_code);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 8u, r->physx_gpu_bit);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 12u, r->physics_dt_us);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 16u, r->substeps_cnt);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 20u, r->step_frames_cnt);
    return 24u;
}
static inline int uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_isaac_sim_get_i32_le(data) != INT32_C(1464997633)) return 0;
    out->timeline_state_code = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 4u);
    out->physx_gpu_bit = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 8u);
    out->physics_dt_us = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 12u);
    out->substeps_cnt = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 16u);
    out->step_frames_cnt = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 20u);
    return uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_validate(out);
}

/* IsaacSimArticulationCmd: Isaac Sim ArticulationRoot joint position/velocity command */
typedef struct {
    int32_t drive_mode_code; /* enum [1..3] */
    int32_t joint_index; /* joint [0..31] */
    int32_t target_pos_mrad; /* mrad [-3142..3142] */
    int32_t target_vel_mrad_s; /* mrad/s [-8000..8000] */
    int32_t max_effort_mnm; /* mNm [0..200000] */
} uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t;
static inline uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_sample(void) {
    uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t r = { INT32_C(1), INT32_C(3), INT32_C(785), INT32_C(1200), INT32_C(25000) };
    return r;
}
static inline int uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_validate(const uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t *r) {
    if (!r) return 0;
    if (r->drive_mode_code < INT32_C(1) || r->drive_mode_code > INT32_C(3)) return 0;
    if (r->joint_index < INT32_C(0) || r->joint_index > INT32_C(31)) return 0;
    if (r->target_pos_mrad < INT32_C(-3142) || r->target_pos_mrad > INT32_C(3142)) return 0;
    if (r->target_vel_mrad_s < INT32_C(-8000) || r->target_vel_mrad_s > INT32_C(8000)) return 0;
    if (r->max_effort_mnm < INT32_C(0) || r->max_effort_mnm > INT32_C(200000)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_encode(const uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_isaac_sim_put_i32_le(out, INT32_C(1464997634));
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 4u, r->drive_mode_code);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 8u, r->joint_index);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 12u, r->target_pos_mrad);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 16u, r->target_vel_mrad_s);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 20u, r->max_effort_mnm);
    return 24u;
}
static inline int uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_isaac_sim_get_i32_le(data) != INT32_C(1464997634)) return 0;
    out->drive_mode_code = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 4u);
    out->joint_index = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 8u);
    out->target_pos_mrad = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 12u);
    out->target_vel_mrad_s = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 16u);
    out->max_effort_mnm = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 20u);
    return uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_validate(out);
}

/* IsaacSimSensorRigCmd: Isaac Sim RTX LiDAR, depth camera, and contact sensor toggle */
typedef struct {
    int32_t rtx_lidar_enable; /* bool [0..1] */
    int32_t rgbd_camera_enable; /* bool [0..1] */
    int32_t render_width_px; /* px [64..1920] */
    int32_t render_height_px; /* px [64..1080] */
    int32_t publish_fps_hz; /* Hz [5..120] */
} uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t;
static inline uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_sample(void) {
    uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(640), INT32_C(480), INT32_C(30) };
    return r;
}
static inline int uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_validate(const uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t *r) {
    if (!r) return 0;
    if (r->rtx_lidar_enable < INT32_C(0) || r->rtx_lidar_enable > INT32_C(1)) return 0;
    if (r->rgbd_camera_enable < INT32_C(0) || r->rgbd_camera_enable > INT32_C(1)) return 0;
    if (r->render_width_px < INT32_C(64) || r->render_width_px > INT32_C(1920)) return 0;
    if (r->render_height_px < INT32_C(64) || r->render_height_px > INT32_C(1080)) return 0;
    if (r->publish_fps_hz < INT32_C(5) || r->publish_fps_hz > INT32_C(120)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_encode(const uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_validate(r)) return 0u;
    uwrosv2_nvidia_isaac_sim_put_i32_le(out, INT32_C(1464997635));
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 4u, r->rtx_lidar_enable);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 8u, r->rgbd_camera_enable);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 12u, r->render_width_px);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 16u, r->render_height_px);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 20u, r->publish_fps_hz);
    return 24u;
}
static inline int uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_isaac_sim_get_i32_le(data) != INT32_C(1464997635)) return 0;
    out->rtx_lidar_enable = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 4u);
    out->rgbd_camera_enable = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 8u);
    out->render_width_px = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 12u);
    out->render_height_px = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 16u);
    out->publish_fps_hz = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 20u);
    return uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_validate(out);
}

/* IsaacSimPhysicsTelemetry: Isaac Sim rosgraph/Clock time and PhysX contact telemetry */
typedef struct {
    int32_t timeline_state_code; /* enum [0..3] */
    int32_t sim_sec; /* sec [0..8640000] */
    int32_t sim_subsec_us; /* us [0..999999] */
    int32_t physx_step_us; /* us [10..50000] */
    int32_t active_contacts; /* cnt [0..10000] */
} uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t;
static inline uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_sample(void) {
    uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t r = { INT32_C(1), INT32_C(42), INT32_C(50000), INT32_C(1250), INT32_C(4) };
    return r;
}
static inline int uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_validate(const uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t *r) {
    if (!r) return 0;
    if (r->timeline_state_code < INT32_C(0) || r->timeline_state_code > INT32_C(3)) return 0;
    if (r->sim_sec < INT32_C(0) || r->sim_sec > INT32_C(8640000)) return 0;
    if (r->sim_subsec_us < INT32_C(0) || r->sim_subsec_us > INT32_C(999999)) return 0;
    if (r->physx_step_us < INT32_C(10) || r->physx_step_us > INT32_C(50000)) return 0;
    if (r->active_contacts < INT32_C(0) || r->active_contacts > INT32_C(10000)) return 0;
    return 1;
}
static inline size_t uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_encode(const uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_validate(r)) return 0u;
    uwrosv2_nvidia_isaac_sim_put_i32_le(out, INT32_C(1464997636));
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 4u, r->timeline_state_code);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 8u, r->sim_sec);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 12u, r->sim_subsec_us);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 16u, r->physx_step_us);
    uwrosv2_nvidia_isaac_sim_put_i32_le(out + 20u, r->active_contacts);
    return 24u;
}
static inline int uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_nvidia_isaac_sim_get_i32_le(data) != INT32_C(1464997636)) return 0;
    out->timeline_state_code = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 4u);
    out->sim_sec = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 8u);
    out->sim_subsec_us = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 12u);
    out->physx_step_us = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 16u);
    out->active_contacts = uwrosv2_nvidia_isaac_sim_get_i32_le(data + 20u);
    return uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_validate(out);
}

/* IsaacSimTimelineClient: Play, pause, or step Isaac Sim PhysX simulation timelines (simulation_interfaces::srv::SetSimulationState / StepSimulation) */
typedef struct {
    uwrosv2_nvidia_isaac_sim_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_t;
static inline uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_t uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_init(uwrosv2_nvidia_isaac_sim_client_t *client) {
    uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_set_simulation_timeline(uwrosv2_nvidia_isaac_sim_isaac_sim_timeline_client_t *s, const uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_isaac_sim_isaac_sim_step_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_isaac_sim_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* IsaacSimArticulationClient: Drive USD ArticulationRoot joint setpoints in PhysX (omni.isaac.ros2_bridge / JointStateCmd) */
typedef struct {
    uwrosv2_nvidia_isaac_sim_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_t;
static inline uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_t uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_init(uwrosv2_nvidia_isaac_sim_client_t *client) {
    uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_command_articulation_joints(uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_client_t *s, const uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_isaac_sim_isaac_sim_articulation_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_isaac_sim_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* IsaacSimSensorCaptureClient: Enable simulated RTX LiDAR, depth RGB-D, and OmniGraph publishers (omni.isaac.sensor.RtxLidar / Camera) */
typedef struct {
    uwrosv2_nvidia_isaac_sim_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_t;
static inline uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_t uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_init(uwrosv2_nvidia_isaac_sim_client_t *client) {
    uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_configure_rtx_sensor_rig(uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_capture_client_t *s, const uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_isaac_sim_isaac_sim_sensor_rig_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_isaac_sim_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* IsaacSimPhysicsTelemetryClient: Decode simulation /clock timestamps and PhysX step metrics (rosgraph_msgs::msg::Clock) */
typedef struct {
    uwrosv2_nvidia_isaac_sim_client_t *client;
    uint64_t next_seq;
} uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_t;
static inline uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_t uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_init(uwrosv2_nvidia_isaac_sim_client_t *client) {
    uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry(uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_client_t *s, const uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_nvidia_isaac_sim_isaac_sim_physics_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_nvidia_isaac_sim_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_NVIDIA_ISAAC_SIM_NATIVE_GROUP_COUNT 3u
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_MODEL "nv_humanoid.xml"
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_JOINT "left_elbow"
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_ACTUATOR "left_elbow"
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_ACTUATION "actuator"
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_NQ 28u
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_NV 27u
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_NU 21u
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_NVIDIA_ISAAC_SIM_MUJOCO_DIRECT_POS_URAD INT64_C(42488)

static inline int uwrosv2_nvidia_isaac_sim_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 36u) return 0;
    static const uint16_t slots[] = {
        0, 13, 0, 0, 0, 0, 0, 7, 10, 11, 15, 3, 4, 0, 14, 9,
        0, 2, 0, 16, 0, 0, 0, 1, 8, 12, 0, 5, 6, 0, 0, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "SimulationContext::play", 23u },
        { "SimulationContext::pause", 24u },
        { "SimulationContext::step", 23u },
        { "SimulationContext::reset", 24u },
        { "Articulation::apply_action", 26u },
        { "Articulation::get_joint_positions", 33u },
        { "Articulation::get_joint_velocities", 34u },
        { "Articulation::set_joint_gains", 29u },
        { "RtxLidar::initialize", 20u },
        { "RtxLidar::attach_ros2_publisher", 31u },
        { "Camera::initialize", 18u },
        { "OmniGraphRos2Clock::publish_sim_time", 36u },
        { "SimulationContext::stop", 23u },
        { "Articulation::get_applied_actions", 33u },
        { "Articulation::set_joint_positions", 33u },
        { "OmniGraphRos2Clock::reset", 25u },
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
static inline int uwrosv2_nvidia_isaac_sim_has_native_method(const char *name) {
    return name && uwrosv2_nvidia_isaac_sim_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_nvidia_isaac_sim_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",simulation_interfaces,rosgraph_msgs,omni.isaac.ros2_bridge,"
    };
    return uwrosv2_nvidia_isaac_sim_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_nvidia_isaac_sim_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_nvidia_isaac_sim_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_nvidia_isaac_sim_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_nvidia_isaac_sim_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_nvidia_isaac_sim_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_nvidia_isaac_sim_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_nvidia_isaac_sim_put_u64_le(out, seq);
    uwrosv2_nvidia_isaac_sim_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_nvidia_isaac_sim_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_nvidia_isaac_sim_put_u64_le(out + 256u, abits);
    uwrosv2_nvidia_isaac_sim_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_nvidia_isaac_sim_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_nvidia_isaac_sim_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_nvidia_isaac_sim_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_nvidia_isaac_sim_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
