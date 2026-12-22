/** Public ubtech Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_UBTECH_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.ubtech.v1"
#define UWROSV2_UBTECH_DEFAULT_VERSION UINT32_C(65536)
#define UWROSV2_UBTECH_DEFAULT_PROFILE_ID UINT32_C(4288009472)
#define UWROSV2_UBTECH_HAS_PROFILE 1
#define UWROSV2_UBTECH_HAS_RT 0
#define UWROSV2_UBTECH_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_UBTECH_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_UBTECH_WIRE_TYPE_COUNT 1u
#define UWROSV2_UBTECH_PROFILE_COUNT 1u
#define UWROSV2_UBTECH_OFFICIAL_RECORD_COUNT 18u
#define UWROSV2_UBTECH_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_UBTECH_ROUTE_COUNT 3u
#define UWROSV2_UBTECH_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_UBTECH_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_UBTECH_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_UBTECH_RT_OP_COUNT 0u
#define UWROSV2_UBTECH_NATIVE_METHOD_COUNT 16u
#define UWROSV2_UBTECH_AGP_HEADER_LEN 24u
#define UWROSV2_UBTECH_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_UBTECH_PROFILE_TK_SDK_1_0_0 UINT32_C(4288009472)
#define UWROSV2_UBTECH_WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE UINT32_C(1)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND INT32_C(0)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK INT32_C(1)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH INT32_C(2)
#define UWROSV2_UBTECH_CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT INT32_C(0)
#define UWROSV2_UBTECH_CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT INT32_C(1)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION INT32_C(1)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON INT32_C(1)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED INT32_C(1)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP INT32_C(3)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY INT32_C(2)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE INT32_C(3)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF INT32_C(0)
#define UWROSV2_UBTECH_CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE INT32_C(0)

#if defined(__wasm__)
# define U2ROS_UBTECH_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.ubtech.v1"), import_name(name)))
#else
# define U2ROS_UBTECH_IMPORT(name)
#endif
U2ROS_UBTECH_IMPORT("version") uint32_t u2ros_ubtech_version(void);
U2ROS_UBTECH_IMPORT("profile") uint32_t u2ros_ubtech_profile(void);
U2ROS_UBTECH_IMPORT("wire.decode") uint32_t u2ros_ubtech_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_UBTECH_IMPORT("wire.encode") uint32_t u2ros_ubtech_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_UBTECH_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_UBTECH_IO(name, symbol) U2ROS_UBTECH_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_UBTECH_IO("feedback.submit", u2ros_ubtech_feedback_submit);
U2ROS_UBTECH_IO("feedback.take", u2ros_ubtech_feedback_take);
U2ROS_UBTECH_IO("command.submit", u2ros_ubtech_command_submit);
U2ROS_UBTECH_IO("command.result", u2ros_ubtech_command_result);
#undef U2ROS_UBTECH_IO
#undef U2ROS_UBTECH_IMPORT

static const uint8_t uwrosv2_ubtech_observation_template[126] = {
    0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xc0, 0x3f, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x40, 0x3f, 0x06, 0x00, 0x00, 0x00,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00
};

typedef struct {
    float confidence;
    double pose_pose_position_z;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[2];
} uwrosv2_ubtech_observation_t;

static inline void uwrosv2_ubtech_observation_init(uwrosv2_ubtech_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->confidence = 0.75f;
    rec->pose_pose_position_z = 0.125;
}
static inline uwrosv2_ubtech_observation_t uwrosv2_ubtech_observation_sample(void) {
    uwrosv2_ubtech_observation_t rec;
    uwrosv2_ubtech_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_ubtech_observation_decode(const uint8_t *data, size_t size, uwrosv2_ubtech_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[2];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)14u, (size_t)0u },
        { (size_t)8u, (size_t)0u },
    };
    uint64_t bits[2];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_ubtech_observation_layout, sizeof uwrosv2_ubtech_observation_layout / sizeof uwrosv2_ubtech_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->confidence, &w_, sizeof w_); }
    { const uint64_t w_ = (uint64_t)bits[1]; memcpy(&out->pose_pose_position_z, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_ubtech_observation_encode(const uwrosv2_ubtech_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_ubtech_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 112u;
    if (at0 > n || 4u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 60u;
    if (at1 > n || 8u > n - at1) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_ubtech_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->confidence), 4);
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
        uint64_t _bits = 0; memcpy(&_bits, &(rec->pose_pose_position_z), 8);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at1]), &_bits, 8u);
        #else
        (&(out[at1]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at1]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at1]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at1]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        (&(out[at1]))[4] = (uint8_t)((_bits >> 32) & 0xffu);
        (&(out[at1]))[5] = (uint8_t)((_bits >> 40) & 0xffu);
        (&(out[at1]))[6] = (uint8_t)((_bits >> 48) & 0xffu);
        (&(out[at1]))[7] = (uint8_t)((_bits >> 56) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 4u; ++j) {
            uint8_t t = out[at1 + j];
            out[at1 + j] = out[at1 + 7u - j];
            out[at1 + 7u - j] = t;
        }
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_ubtech_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_ubtech_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_ubtech_client_t;

static inline uwrosv2_ubtech_client_t uwrosv2_ubtech_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_ubtech_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_ubtech_client_version(void) { return u2ros_ubtech_version(); }
static inline uint32_t uwrosv2_ubtech_client_profile(void) { return u2ros_ubtech_profile(); }

static inline uint32_t uwrosv2_ubtech_client_encode_wire_at(const uwrosv2_ubtech_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ubtech_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ubtech_client_decode_wire_at(const uwrosv2_ubtech_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ubtech_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ubtech_client_feedback_submit_at(const uwrosv2_ubtech_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ubtech_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ubtech_client_feedback_take_at(const uwrosv2_ubtech_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ubtech_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ubtech_client_command_submit_at(const uwrosv2_ubtech_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ubtech_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ubtech_client_command_result_at(const uwrosv2_ubtech_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_ubtech_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_ubtech_client_encode_wire(const uwrosv2_ubtech_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_UBTECH_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ubtech_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ubtech_client_decode_wire(const uwrosv2_ubtech_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_UBTECH_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ubtech_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ubtech_client_feedback_submit(const uwrosv2_ubtech_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ubtech_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ubtech_client_feedback_take(const uwrosv2_ubtech_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ubtech_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ubtech_client_command_submit(const uwrosv2_ubtech_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ubtech_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ubtech_client_command_result(const uwrosv2_ubtech_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_ubtech_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_ubtech_client_submit_command_seq(const uwrosv2_ubtech_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_ubtech_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_ubtech_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_ubtech_client_submit_feedback_seq(const uwrosv2_ubtech_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_ubtech_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_ubtech_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_ubtech_client_encode_observation_wire(const uwrosv2_ubtech_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_ubtech_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_ubtech_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_ubtech_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_ubtech_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_ubtech_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",grab_demo_msgs/GraspCandidate,grab_demo_msgs/msg/GraspCandidate,walker_msgs/msg/JointState,walker_msgs/msg/JointCommand,walker_msgs/msg/WalkCommand,walker_msgs/msg/HandStatus,walker_msgs/msg/PowerState,walker_msgs/srv/TaskCall_Request,walker_msgs/srv/TaskCall_Response,walker_msgs/srv/GetGaitState_Request,walker_msgs/srv/GetGaitState_Response,walker_msgs/msg/BimanualPose,walker_msgs/msg/ImuFeedback,walker_msgs/srv/SetControlMode_Request,walker_msgs/srv/SetControlMode_Response,walker_msgs/msg/WalkStatus,walker_msgs/msg/DualArmTrajectory,walker_msgs/msg/GripperStatus,"
    };
    return uwrosv2_ubtech_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_ubtech_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/ubtech/read,/ubtech/call,/ubtech/publish,"
    };
    return uwrosv2_ubtech_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_ubtech_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/ubtech/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/ubtech/call,/ubtech/publish,"
    };
    if (uwrosv2_ubtech_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_ubtech_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_ubtech_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_ubtech_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_ubtech_agp_page_t;

static inline size_t uwrosv2_ubtech_agp_encode_page(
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

static inline int uwrosv2_ubtech_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_ubtech_agp_page_t *out) {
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

/* Vendor Domain SDK: UBTECH Walker Humanoid + TK_SDK (32 DOF @ 500 Hz) */
#define UWROSV2_UBTECH_DOMAIN_DOF 32u
#define UWROSV2_UBTECH_DOMAIN_CONTROL_HZ 500u
#define UWROSV2_UBTECH_WALKER_GAIT_STAND INT32_C(0)
#define UWROSV2_UBTECH_WALKER_GAIT_WALK INT32_C(1)
#define UWROSV2_UBTECH_WALKER_GAIT_CROUCH INT32_C(2)
#define UWROSV2_UBTECH_WALKER_LIMB_UPPER INT32_C(1)
#define UWROSV2_UBTECH_WALKER_LIMB_LOWER INT32_C(2)
#define UWROSV2_UBTECH_WALKER_HAND_LEFT INT32_C(0)
#define UWROSV2_UBTECH_WALKER_HAND_RIGHT INT32_C(1)
#define UWROSV2_UBTECH_WALKER_SERVO_ENABLED INT32_C(1)

static inline void uwrosv2_ubtech_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_ubtech_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* WalkerGaitModeCmd: Walker bipedal gait mode and servo enable transition command */
typedef struct {
    int32_t gait_mode_code; /* enum [0..5] */
    int32_t servo_power_bit; /* bool [0..1] */
    int32_t walk_step_hz_x10; /* 0.1Hz [5..30] */
    int32_t step_length_mm; /* mm [0..450] */
    int32_t watchdog_ms; /* ms [10..5000] */
} uwrosv2_ubtech_walker_gait_mode_cmd_t;
static inline uwrosv2_ubtech_walker_gait_mode_cmd_t uwrosv2_ubtech_walker_gait_mode_cmd_sample(void) {
    uwrosv2_ubtech_walker_gait_mode_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(15), INT32_C(220), INT32_C(100) };
    return r;
}
static inline int uwrosv2_ubtech_walker_gait_mode_cmd_validate(const uwrosv2_ubtech_walker_gait_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->gait_mode_code < INT32_C(0) || r->gait_mode_code > INT32_C(5)) return 0;
    if (r->servo_power_bit < INT32_C(0) || r->servo_power_bit > INT32_C(1)) return 0;
    if (r->walk_step_hz_x10 < INT32_C(5) || r->walk_step_hz_x10 > INT32_C(30)) return 0;
    if (r->step_length_mm < INT32_C(0) || r->step_length_mm > INT32_C(450)) return 0;
    if (r->watchdog_ms < INT32_C(10) || r->watchdog_ms > INT32_C(5000)) return 0;
    return 1;
}
static inline size_t uwrosv2_ubtech_walker_gait_mode_cmd_encode(const uwrosv2_ubtech_walker_gait_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_ubtech_walker_gait_mode_cmd_validate(r)) return 0u;
    uwrosv2_ubtech_put_i32_le(out, INT32_C(1464999681));
    uwrosv2_ubtech_put_i32_le(out + 4u, r->gait_mode_code);
    uwrosv2_ubtech_put_i32_le(out + 8u, r->servo_power_bit);
    uwrosv2_ubtech_put_i32_le(out + 12u, r->walk_step_hz_x10);
    uwrosv2_ubtech_put_i32_le(out + 16u, r->step_length_mm);
    uwrosv2_ubtech_put_i32_le(out + 20u, r->watchdog_ms);
    return 24u;
}
static inline int uwrosv2_ubtech_walker_gait_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_ubtech_walker_gait_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_ubtech_get_i32_le(data) != INT32_C(1464999681)) return 0;
    out->gait_mode_code = uwrosv2_ubtech_get_i32_le(data + 4u);
    out->servo_power_bit = uwrosv2_ubtech_get_i32_le(data + 8u);
    out->walk_step_hz_x10 = uwrosv2_ubtech_get_i32_le(data + 12u);
    out->step_length_mm = uwrosv2_ubtech_get_i32_le(data + 16u);
    out->watchdog_ms = uwrosv2_ubtech_get_i32_le(data + 20u);
    return uwrosv2_ubtech_walker_gait_mode_cmd_validate(out);
}

/* WalkerLimbJointCmd: 500Hz Walker upper/lower limb joint trajectory command */
typedef struct {
    int32_t limb_group_code; /* enum [1..2] */
    int32_t joint_index; /* joint [0..31] */
    int32_t pos_q_mrad; /* mrad [-3142..3142] */
    int32_t vel_dq_mrad_s; /* mrad/s [-6000..6000] */
    int32_t stiffness_permille; /* 0.1% [0..1000] */
} uwrosv2_ubtech_walker_limb_joint_cmd_t;
static inline uwrosv2_ubtech_walker_limb_joint_cmd_t uwrosv2_ubtech_walker_limb_joint_cmd_sample(void) {
    uwrosv2_ubtech_walker_limb_joint_cmd_t r = { INT32_C(1), INT32_C(6), INT32_C(480), INT32_C(950), INT32_C(750) };
    return r;
}
static inline int uwrosv2_ubtech_walker_limb_joint_cmd_validate(const uwrosv2_ubtech_walker_limb_joint_cmd_t *r) {
    if (!r) return 0;
    if (r->limb_group_code < INT32_C(1) || r->limb_group_code > INT32_C(2)) return 0;
    if (r->joint_index < INT32_C(0) || r->joint_index > INT32_C(31)) return 0;
    if (r->pos_q_mrad < INT32_C(-3142) || r->pos_q_mrad > INT32_C(3142)) return 0;
    if (r->vel_dq_mrad_s < INT32_C(-6000) || r->vel_dq_mrad_s > INT32_C(6000)) return 0;
    if (r->stiffness_permille < INT32_C(0) || r->stiffness_permille > INT32_C(1000)) return 0;
    return 1;
}
static inline size_t uwrosv2_ubtech_walker_limb_joint_cmd_encode(const uwrosv2_ubtech_walker_limb_joint_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_ubtech_walker_limb_joint_cmd_validate(r)) return 0u;
    uwrosv2_ubtech_put_i32_le(out, INT32_C(1464999682));
    uwrosv2_ubtech_put_i32_le(out + 4u, r->limb_group_code);
    uwrosv2_ubtech_put_i32_le(out + 8u, r->joint_index);
    uwrosv2_ubtech_put_i32_le(out + 12u, r->pos_q_mrad);
    uwrosv2_ubtech_put_i32_le(out + 16u, r->vel_dq_mrad_s);
    uwrosv2_ubtech_put_i32_le(out + 20u, r->stiffness_permille);
    return 24u;
}
static inline int uwrosv2_ubtech_walker_limb_joint_cmd_decode(const uint8_t *data, size_t len, uwrosv2_ubtech_walker_limb_joint_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_ubtech_get_i32_le(data) != INT32_C(1464999682)) return 0;
    out->limb_group_code = uwrosv2_ubtech_get_i32_le(data + 4u);
    out->joint_index = uwrosv2_ubtech_get_i32_le(data + 8u);
    out->pos_q_mrad = uwrosv2_ubtech_get_i32_le(data + 12u);
    out->vel_dq_mrad_s = uwrosv2_ubtech_get_i32_le(data + 16u);
    out->stiffness_permille = uwrosv2_ubtech_get_i32_le(data + 20u);
    return uwrosv2_ubtech_walker_limb_joint_cmd_validate(out);
}

/* WalkerHandGraspCmd: UBTECH Walker GraspCandidate pose score and finger grasp */
typedef struct {
    int32_t hand_side_code; /* side [0..1] */
    int32_t candidate_score_permille; /* 0.1% [0..1000] */
    int32_t grasp_width_um; /* um [0..95000] */
    int32_t grasp_force_mn; /* mN [500..30000] */
    int32_t object_class_id; /* id [0..10000] */
} uwrosv2_ubtech_walker_hand_grasp_cmd_t;
static inline uwrosv2_ubtech_walker_hand_grasp_cmd_t uwrosv2_ubtech_walker_hand_grasp_cmd_sample(void) {
    uwrosv2_ubtech_walker_hand_grasp_cmd_t r = { INT32_C(1), INT32_C(880), INT32_C(48000), INT32_C(12000), INT32_C(12) };
    return r;
}
static inline int uwrosv2_ubtech_walker_hand_grasp_cmd_validate(const uwrosv2_ubtech_walker_hand_grasp_cmd_t *r) {
    if (!r) return 0;
    if (r->hand_side_code < INT32_C(0) || r->hand_side_code > INT32_C(1)) return 0;
    if (r->candidate_score_permille < INT32_C(0) || r->candidate_score_permille > INT32_C(1000)) return 0;
    if (r->grasp_width_um < INT32_C(0) || r->grasp_width_um > INT32_C(95000)) return 0;
    if (r->grasp_force_mn < INT32_C(500) || r->grasp_force_mn > INT32_C(30000)) return 0;
    if (r->object_class_id < INT32_C(0) || r->object_class_id > INT32_C(10000)) return 0;
    return 1;
}
static inline size_t uwrosv2_ubtech_walker_hand_grasp_cmd_encode(const uwrosv2_ubtech_walker_hand_grasp_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_ubtech_walker_hand_grasp_cmd_validate(r)) return 0u;
    uwrosv2_ubtech_put_i32_le(out, INT32_C(1464999683));
    uwrosv2_ubtech_put_i32_le(out + 4u, r->hand_side_code);
    uwrosv2_ubtech_put_i32_le(out + 8u, r->candidate_score_permille);
    uwrosv2_ubtech_put_i32_le(out + 12u, r->grasp_width_um);
    uwrosv2_ubtech_put_i32_le(out + 16u, r->grasp_force_mn);
    uwrosv2_ubtech_put_i32_le(out + 20u, r->object_class_id);
    return 24u;
}
static inline int uwrosv2_ubtech_walker_hand_grasp_cmd_decode(const uint8_t *data, size_t len, uwrosv2_ubtech_walker_hand_grasp_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_ubtech_get_i32_le(data) != INT32_C(1464999683)) return 0;
    out->hand_side_code = uwrosv2_ubtech_get_i32_le(data + 4u);
    out->candidate_score_permille = uwrosv2_ubtech_get_i32_le(data + 8u);
    out->grasp_width_um = uwrosv2_ubtech_get_i32_le(data + 12u);
    out->grasp_force_mn = uwrosv2_ubtech_get_i32_le(data + 16u);
    out->object_class_id = uwrosv2_ubtech_get_i32_le(data + 20u);
    return uwrosv2_ubtech_walker_hand_grasp_cmd_validate(out);
}

/* WalkerHumanoidTelemetry: Walker servo temperature, gait phase, and grasp telemetry */
typedef struct {
    int32_t gait_mode_code; /* enum [0..5] */
    int32_t batt_soc_pct; /* pct [0..100] */
    int32_t joint_q_mrad; /* mrad [-3142..3142] */
    int32_t servo_temp_mc; /* mdegC [0..90000] */
    int32_t grasp_contact_bit; /* bool [0..1] */
} uwrosv2_ubtech_walker_humanoid_telemetry_t;
static inline uwrosv2_ubtech_walker_humanoid_telemetry_t uwrosv2_ubtech_walker_humanoid_telemetry_sample(void) {
    uwrosv2_ubtech_walker_humanoid_telemetry_t r = { INT32_C(1), INT32_C(84), INT32_C(479), INT32_C(39500), INT32_C(1) };
    return r;
}
static inline int uwrosv2_ubtech_walker_humanoid_telemetry_validate(const uwrosv2_ubtech_walker_humanoid_telemetry_t *r) {
    if (!r) return 0;
    if (r->gait_mode_code < INT32_C(0) || r->gait_mode_code > INT32_C(5)) return 0;
    if (r->batt_soc_pct < INT32_C(0) || r->batt_soc_pct > INT32_C(100)) return 0;
    if (r->joint_q_mrad < INT32_C(-3142) || r->joint_q_mrad > INT32_C(3142)) return 0;
    if (r->servo_temp_mc < INT32_C(0) || r->servo_temp_mc > INT32_C(90000)) return 0;
    if (r->grasp_contact_bit < INT32_C(0) || r->grasp_contact_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_ubtech_walker_humanoid_telemetry_encode(const uwrosv2_ubtech_walker_humanoid_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_ubtech_walker_humanoid_telemetry_validate(r)) return 0u;
    uwrosv2_ubtech_put_i32_le(out, INT32_C(1464999684));
    uwrosv2_ubtech_put_i32_le(out + 4u, r->gait_mode_code);
    uwrosv2_ubtech_put_i32_le(out + 8u, r->batt_soc_pct);
    uwrosv2_ubtech_put_i32_le(out + 12u, r->joint_q_mrad);
    uwrosv2_ubtech_put_i32_le(out + 16u, r->servo_temp_mc);
    uwrosv2_ubtech_put_i32_le(out + 20u, r->grasp_contact_bit);
    return 24u;
}
static inline int uwrosv2_ubtech_walker_humanoid_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_ubtech_walker_humanoid_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_ubtech_get_i32_le(data) != INT32_C(1464999684)) return 0;
    out->gait_mode_code = uwrosv2_ubtech_get_i32_le(data + 4u);
    out->batt_soc_pct = uwrosv2_ubtech_get_i32_le(data + 8u);
    out->joint_q_mrad = uwrosv2_ubtech_get_i32_le(data + 12u);
    out->servo_temp_mc = uwrosv2_ubtech_get_i32_le(data + 16u);
    out->grasp_contact_bit = uwrosv2_ubtech_get_i32_le(data + 20u);
    return uwrosv2_ubtech_walker_humanoid_telemetry_validate(out);
}

/* WalkerGaitLifecycleClient: Switch Walker locomotion state and enable humanoid servo buses (walker_msgs::srv::TaskCall / GaitMode) */
typedef struct {
    uwrosv2_ubtech_client_t *client;
    uint64_t next_seq;
} uwrosv2_ubtech_walker_gait_lifecycle_client_t;
static inline uwrosv2_ubtech_walker_gait_lifecycle_client_t uwrosv2_ubtech_walker_gait_lifecycle_client_init(uwrosv2_ubtech_client_t *client) {
    uwrosv2_ubtech_walker_gait_lifecycle_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_ubtech_walker_gait_lifecycle_client_switch_walker_gait_mode(uwrosv2_ubtech_walker_gait_lifecycle_client_t *s, const uwrosv2_ubtech_walker_gait_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_ubtech_walker_gait_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_ubtech_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* WalkerLimbMotionClient: Command 32-DOF humanoid upper/lower limb joint trajectories (walker_msgs::msg::JointCommand / MoveL) */
typedef struct {
    uwrosv2_ubtech_client_t *client;
    uint64_t next_seq;
} uwrosv2_ubtech_walker_limb_motion_client_t;
static inline uwrosv2_ubtech_walker_limb_motion_client_t uwrosv2_ubtech_walker_limb_motion_client_init(uwrosv2_ubtech_client_t *client) {
    uwrosv2_ubtech_walker_limb_motion_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_ubtech_walker_limb_motion_client_publish_limb_joint_target(uwrosv2_ubtech_walker_limb_motion_client_t *s, const uwrosv2_ubtech_walker_limb_joint_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_ubtech_walker_limb_joint_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_ubtech_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* WalkerHandGraspClient: Execute visual-guided Walker hand grasps from GraspCandidate (grab_demo_msgs::msg::GraspCandidate) */
typedef struct {
    uwrosv2_ubtech_client_t *client;
    uint64_t next_seq;
} uwrosv2_ubtech_walker_hand_grasp_client_t;
static inline uwrosv2_ubtech_walker_hand_grasp_client_t uwrosv2_ubtech_walker_hand_grasp_client_init(uwrosv2_ubtech_client_t *client) {
    uwrosv2_ubtech_walker_hand_grasp_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_ubtech_walker_hand_grasp_client_execute_grasp_candidate(uwrosv2_ubtech_walker_hand_grasp_client_t *s, const uwrosv2_ubtech_walker_hand_grasp_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_ubtech_walker_hand_grasp_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_ubtech_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* WalkerHumanoidTelemetryClient: Monitor GraspCandidate feedback, battery, and servo thermals (grab_demo_msgs::msg::GraspCandidate / JointState) */
typedef struct {
    uwrosv2_ubtech_client_t *client;
    uint64_t next_seq;
} uwrosv2_ubtech_walker_humanoid_telemetry_client_t;
static inline uwrosv2_ubtech_walker_humanoid_telemetry_client_t uwrosv2_ubtech_walker_humanoid_telemetry_client_init(uwrosv2_ubtech_client_t *client) {
    uwrosv2_ubtech_walker_humanoid_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_ubtech_walker_humanoid_telemetry_client_decode_walker_telemetry(uwrosv2_ubtech_walker_humanoid_telemetry_client_t *s, const uwrosv2_ubtech_walker_humanoid_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_ubtech_walker_humanoid_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_ubtech_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_UBTECH_NATIVE_GROUP_COUNT 3u
#define UWROSV2_UBTECH_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_UBTECH_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_UBTECH_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_UBTECH_MUJOCO_MODEL "mjcf/tienkung.xml"
#define UWROSV2_UBTECH_MUJOCO_JOINT "hip_roll_l_joint"
#define UWROSV2_UBTECH_MUJOCO_ACTUATOR "hip_roll_l_joint1"
#define UWROSV2_UBTECH_MUJOCO_ACTUATION "actuator"
#define UWROSV2_UBTECH_MUJOCO_NQ 27u
#define UWROSV2_UBTECH_MUJOCO_NV 26u
#define UWROSV2_UBTECH_MUJOCO_NU 20u
#define UWROSV2_UBTECH_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_UBTECH_MUJOCO_DIRECT_POS_URAD INT64_C(21905)

static inline int uwrosv2_ubtech_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 32u) return 0;
    static const uint16_t slots[] = {
        8, 0, 0, 3, 0, 0, 0, 0, 0, 16, 0, 0, 2, 1, 9, 5,
        13, 12, 0, 11, 7, 4, 15, 14, 0, 0, 0, 0, 6, 0, 10, 0,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "WalkerSdk::Connect", 18u },
        { "WalkerSdk::EnableServos", 23u },
        { "WalkerSdk::SwitchGaitMode", 25u },
        { "WalkerSdk::SendWalkVelocity", 27u },
        { "WalkerSdk::SendUpperLimbCmd", 27u },
        { "WalkerSdk::SendLowerLimbCmd", 27u },
        { "WalkerSdk::ExecuteGraspCandidate", 32u },
        { "WalkerSdk::OpenHand", 19u },
        { "WalkerSdk::CloseHand", 20u },
        { "WalkerSdk::GetJointState", 24u },
        { "WalkerSdk::GetImuFeedback", 25u },
        { "WalkerSdk::GetPowerState", 24u },
        { "WalkerSdk::Disconnect", 21u },
        { "WalkerSdk::GetGaitState", 23u },
        { "WalkerSdk::StopWalk", 19u },
        { "WalkerSdk::ResetEmergency", 25u },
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
static inline int uwrosv2_ubtech_has_native_method(const char *name) {
    return name && uwrosv2_ubtech_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_ubtech_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",grab_demo_msgs,walker_msgs,tk_sdk,"
    };
    return uwrosv2_ubtech_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_ubtech_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_ubtech_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_ubtech_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_ubtech_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_ubtech_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_ubtech_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_ubtech_put_u64_le(out, seq);
    uwrosv2_ubtech_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_ubtech_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_ubtech_put_u64_le(out + 256u, abits);
    uwrosv2_ubtech_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_ubtech_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_ubtech_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_ubtech_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_ubtech_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
