/** Public realman Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_REALMAN_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.realman.v1"
#define UWROSV2_REALMAN_DEFAULT_VERSION UINT32_C(131584)
#define UWROSV2_REALMAN_DEFAULT_PROFILE_ID UINT32_C(1788676199)
#define UWROSV2_REALMAN_HAS_PROFILE 1
#define UWROSV2_REALMAN_HAS_RT 0
#define UWROSV2_REALMAN_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_REALMAN_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_REALMAN_WIRE_TYPE_COUNT 1u
#define UWROSV2_REALMAN_PROFILE_COUNT 1u
#define UWROSV2_REALMAN_OFFICIAL_RECORD_COUNT 18u
#define UWROSV2_REALMAN_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_REALMAN_ROUTE_COUNT 3u
#define UWROSV2_REALMAN_ROUTE_SAMPLE_COUNT 3u
#define UWROSV2_REALMAN_FEEDBACK_ROUTE_COUNT 1u
#define UWROSV2_REALMAN_COMMAND_ROUTE_COUNT 2u
#define UWROSV2_REALMAN_RT_OP_COUNT 0u
#define UWROSV2_REALMAN_NATIVE_METHOD_COUNT 16u
#define UWROSV2_REALMAN_AGP_HEADER_LEN 24u
#define UWROSV2_REALMAN_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_REALMAN_PROFILE_RM_ROS2_2_2_0 UINT32_C(1788676199)
#define UWROSV2_REALMAN_WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE UINT32_C(1)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65 INT32_C(6)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75 INT32_C(7)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT INT32_C(100)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE INT32_C(350)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN INT32_C(1)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP INT32_C(2)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2 INT32_C(2)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT INT32_C(1)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT INT32_C(20)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED INT32_C(500)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5 INT32_C(5)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10 INT32_C(10)
#define UWROSV2_REALMAN_CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP INT32_C(0)

#if defined(__wasm__)
# define U2ROS_REALMAN_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.realman.v1"), import_name(name)))
#else
# define U2ROS_REALMAN_IMPORT(name)
#endif
U2ROS_REALMAN_IMPORT("version") uint32_t u2ros_realman_version(void);
U2ROS_REALMAN_IMPORT("profile") uint32_t u2ros_realman_profile(void);
U2ROS_REALMAN_IMPORT("wire.decode") uint32_t u2ros_realman_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_REALMAN_IMPORT("wire.encode") uint32_t u2ros_realman_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_REALMAN_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_REALMAN_IO(name, symbol) U2ROS_REALMAN_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_REALMAN_IO("feedback.submit", u2ros_realman_feedback_submit);
U2ROS_REALMAN_IO("feedback.take", u2ros_realman_feedback_take);
U2ROS_REALMAN_IO("command.submit", u2ros_realman_command_submit);
U2ROS_REALMAN_IO("command.result", u2ros_realman_command_result);
#undef U2ROS_REALMAN_IO
#undef U2ROS_REALMAN_IMPORT

static const uint8_t uwrosv2_realman_observation_template[13] = {
    0x00, 0x01, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01,
    0x02
};

typedef struct {
    uint16_t joint_error;
    uint8_t dof;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[2];
} uwrosv2_realman_observation_t;

static inline void uwrosv2_realman_observation_init(uwrosv2_realman_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->joint_error = 258;
    rec->dof = 2;
}
static inline uwrosv2_realman_observation_t uwrosv2_realman_observation_sample(void) {
    uwrosv2_realman_observation_t rec;
    uwrosv2_realman_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_realman_observation_decode(const uint8_t *data, size_t size, uwrosv2_realman_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[2];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)0u, (size_t)1u },
        { (size_t)1u, (size_t)0u },
    };
    uint64_t bits[2];
    if (!uwrosv2_obs_project_batch_at(data, size, 1u, uwrosv2_realman_observation_layout, sizeof uwrosv2_realman_observation_layout / sizeof uwrosv2_realman_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->joint_error = (uint16_t)bits[0];
    out->dof = (uint8_t)bits[1];
    return 1;
}

static inline size_t uwrosv2_realman_observation_encode(const uwrosv2_realman_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_realman_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 10u;
    if (at0 > n || 2u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 12u;
    if (at1 > n || 1u > n - at1) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_realman_observation_template, n);
    int flip = n >= 4u && out[1] == 0u;
    {
        uint16_t _bits = (uint16_t)(rec->joint_error);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at0]), &_bits, 2u);
        #else
        (&(out[at0]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at0]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        #endif
        if (flip) for (size_t j = 0; j < 1u; ++j) {
            uint8_t t = out[at0 + j];
            out[at0 + j] = out[at0 + 1u - j];
            out[at0 + 1u - j] = t;
        }
    }
    {
        out[at1] = (uint8_t)(rec->dof);
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_realman_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_realman_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_realman_client_t;

static inline uwrosv2_realman_client_t uwrosv2_realman_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_realman_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_realman_client_version(void) { return u2ros_realman_version(); }
static inline uint32_t uwrosv2_realman_client_profile(void) { return u2ros_realman_profile(); }

static inline uint32_t uwrosv2_realman_client_encode_wire_at(const uwrosv2_realman_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_realman_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_realman_client_decode_wire_at(const uwrosv2_realman_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_realman_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_realman_client_feedback_submit_at(const uwrosv2_realman_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_realman_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_realman_client_feedback_take_at(const uwrosv2_realman_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_realman_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_realman_client_command_submit_at(const uwrosv2_realman_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_realman_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_realman_client_command_result_at(const uwrosv2_realman_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_realman_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_realman_client_encode_wire(const uwrosv2_realman_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_REALMAN_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_realman_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_realman_client_decode_wire(const uwrosv2_realman_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_REALMAN_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_realman_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_realman_client_feedback_submit(const uwrosv2_realman_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_realman_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_realman_client_feedback_take(const uwrosv2_realman_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_realman_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_realman_client_command_submit(const uwrosv2_realman_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_realman_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_realman_client_command_result(const uwrosv2_realman_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_realman_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_realman_client_submit_command_seq(const uwrosv2_realman_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_realman_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_realman_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_realman_client_submit_feedback_seq(const uwrosv2_realman_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_realman_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_realman_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_realman_client_encode_observation_wire(const uwrosv2_realman_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_realman_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_realman_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_realman_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_realman_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_realman_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",rm_ros_interfaces/Jointerrorcode,rm_ros_interfaces/msg/Jointerrorcode,rm_ros_interfaces/msg/Movej,rm_ros_interfaces/msg/Movel,rm_ros_interfaces/msg/Movec,rm_ros_interfaces/msg/Jointpos,rm_ros_interfaces/msg/Gripperpick,rm_ros_interfaces/msg/Gripperset,rm_ros_interfaces/msg/Handposture,rm_ros_interfaces/msg/Sixforce,rm_ros_interfaces/msg/Armcurrentstate,rm_ros_interfaces/msg/Setrealtimepush,rm_ros_interfaces/msg/Stop,rm_ros_interfaces/msg/Jointspeed,rm_ros_interfaces/msg/Cartepos,rm_ros_interfaces/msg/Liftstate,rm_ros_interfaces/srv/Getarmstate_Request,rm_ros_interfaces/srv/Getarmstate_Response,"
    };
    return uwrosv2_realman_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_realman_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/realman/read,/realman/call,/realman/publish,"
    };
    return uwrosv2_realman_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_realman_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/realman/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/realman/call,/realman/publish,"
    };
    if (uwrosv2_realman_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_realman_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_realman_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_realman_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_realman_agp_page_t;

static inline size_t uwrosv2_realman_agp_encode_page(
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

static inline int uwrosv2_realman_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_realman_agp_page_t *out) {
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

/* Vendor Domain SDK: RealMan RM65 / RM75 Gen3 Robotics SDK (rm_ros2) (7 DOF @ 500 Hz) */
#define UWROSV2_REALMAN_DOMAIN_DOF 7u
#define UWROSV2_REALMAN_DOMAIN_CONTROL_HZ 500u
#define UWROSV2_REALMAN_REALMAN_ARM_DISABLED INT32_C(0)
#define UWROSV2_REALMAN_REALMAN_ARM_ENABLED INT32_C(1)
#define UWROSV2_REALMAN_REALMAN_MOVE_JOINT INT32_C(1)
#define UWROSV2_REALMAN_REALMAN_MOVE_CANFD INT32_C(2)
#define UWROSV2_REALMAN_REALMAN_GRIPPER_RELEASE INT32_C(0)
#define UWROSV2_REALMAN_REALMAN_GRIPPER_PICK INT32_C(1)
#define UWROSV2_REALMAN_REALMAN_COLLISION_STAGE_2 INT32_C(2)
#define UWROSV2_REALMAN_REALMAN_ERR_NONE INT32_C(0)

static inline void uwrosv2_realman_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_realman_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* RealmanArmEnableCmd: RealMan arm power enable, error reset, and collision level */
typedef struct {
    int32_t arm_enable_bit; /* bool [0..1] */
    int32_t clear_err_bit; /* bool [0..1] */
    int32_t collision_stage; /* lvl [0..8] */
    int32_t work_frame_idx; /* frame [0..10] */
    int32_t tool_frame_idx; /* frame [0..10] */
} uwrosv2_realman_realman_arm_enable_cmd_t;
static inline uwrosv2_realman_realman_arm_enable_cmd_t uwrosv2_realman_realman_arm_enable_cmd_sample(void) {
    uwrosv2_realman_realman_arm_enable_cmd_t r = { INT32_C(1), INT32_C(1), INT32_C(3), INT32_C(0), INT32_C(1) };
    return r;
}
static inline int uwrosv2_realman_realman_arm_enable_cmd_validate(const uwrosv2_realman_realman_arm_enable_cmd_t *r) {
    if (!r) return 0;
    if (r->arm_enable_bit < INT32_C(0) || r->arm_enable_bit > INT32_C(1)) return 0;
    if (r->clear_err_bit < INT32_C(0) || r->clear_err_bit > INT32_C(1)) return 0;
    if (r->collision_stage < INT32_C(0) || r->collision_stage > INT32_C(8)) return 0;
    if (r->work_frame_idx < INT32_C(0) || r->work_frame_idx > INT32_C(10)) return 0;
    if (r->tool_frame_idx < INT32_C(0) || r->tool_frame_idx > INT32_C(10)) return 0;
    return 1;
}
static inline size_t uwrosv2_realman_realman_arm_enable_cmd_encode(const uwrosv2_realman_realman_arm_enable_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_realman_realman_arm_enable_cmd_validate(r)) return 0u;
    uwrosv2_realman_put_i32_le(out, INT32_C(1464998145));
    uwrosv2_realman_put_i32_le(out + 4u, r->arm_enable_bit);
    uwrosv2_realman_put_i32_le(out + 8u, r->clear_err_bit);
    uwrosv2_realman_put_i32_le(out + 12u, r->collision_stage);
    uwrosv2_realman_put_i32_le(out + 16u, r->work_frame_idx);
    uwrosv2_realman_put_i32_le(out + 20u, r->tool_frame_idx);
    return 24u;
}
static inline int uwrosv2_realman_realman_arm_enable_cmd_decode(const uint8_t *data, size_t len, uwrosv2_realman_realman_arm_enable_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_realman_get_i32_le(data) != INT32_C(1464998145)) return 0;
    out->arm_enable_bit = uwrosv2_realman_get_i32_le(data + 4u);
    out->clear_err_bit = uwrosv2_realman_get_i32_le(data + 8u);
    out->collision_stage = uwrosv2_realman_get_i32_le(data + 12u);
    out->work_frame_idx = uwrosv2_realman_get_i32_le(data + 16u);
    out->tool_frame_idx = uwrosv2_realman_get_i32_le(data + 20u);
    return uwrosv2_realman_realman_arm_enable_cmd_validate(out);
}

/* RealmanMoveJServoCmd: RealMan MoveJ / MovejCANFD 500Hz joint servo target */
typedef struct {
    int32_t cmd_kind_code; /* enum [1..3] */
    int32_t joint_idx; /* joint [0..6] */
    int32_t angle_mdeg; /* mdeg [-360000..360000] */
    int32_t speed_pct; /* pct [1..100] */
    int32_t follow_flag_bit; /* bool [0..1] */
} uwrosv2_realman_realman_move_j_servo_cmd_t;
static inline uwrosv2_realman_realman_move_j_servo_cmd_t uwrosv2_realman_realman_move_j_servo_cmd_sample(void) {
    uwrosv2_realman_realman_move_j_servo_cmd_t r = { INT32_C(2), INT32_C(2), INT32_C(45000), INT32_C(40), INT32_C(1) };
    return r;
}
static inline int uwrosv2_realman_realman_move_j_servo_cmd_validate(const uwrosv2_realman_realman_move_j_servo_cmd_t *r) {
    if (!r) return 0;
    if (r->cmd_kind_code < INT32_C(1) || r->cmd_kind_code > INT32_C(3)) return 0;
    if (r->joint_idx < INT32_C(0) || r->joint_idx > INT32_C(6)) return 0;
    if (r->angle_mdeg < INT32_C(-360000) || r->angle_mdeg > INT32_C(360000)) return 0;
    if (r->speed_pct < INT32_C(1) || r->speed_pct > INT32_C(100)) return 0;
    if (r->follow_flag_bit < INT32_C(0) || r->follow_flag_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_realman_realman_move_j_servo_cmd_encode(const uwrosv2_realman_realman_move_j_servo_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_realman_realman_move_j_servo_cmd_validate(r)) return 0u;
    uwrosv2_realman_put_i32_le(out, INT32_C(1464998146));
    uwrosv2_realman_put_i32_le(out + 4u, r->cmd_kind_code);
    uwrosv2_realman_put_i32_le(out + 8u, r->joint_idx);
    uwrosv2_realman_put_i32_le(out + 12u, r->angle_mdeg);
    uwrosv2_realman_put_i32_le(out + 16u, r->speed_pct);
    uwrosv2_realman_put_i32_le(out + 20u, r->follow_flag_bit);
    return 24u;
}
static inline int uwrosv2_realman_realman_move_j_servo_cmd_decode(const uint8_t *data, size_t len, uwrosv2_realman_realman_move_j_servo_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_realman_get_i32_le(data) != INT32_C(1464998146)) return 0;
    out->cmd_kind_code = uwrosv2_realman_get_i32_le(data + 4u);
    out->joint_idx = uwrosv2_realman_get_i32_le(data + 8u);
    out->angle_mdeg = uwrosv2_realman_get_i32_le(data + 12u);
    out->speed_pct = uwrosv2_realman_get_i32_le(data + 16u);
    out->follow_flag_bit = uwrosv2_realman_get_i32_le(data + 20u);
    return uwrosv2_realman_realman_move_j_servo_cmd_validate(out);
}

/* RealmanForceGripperCmd: RealMan 6-axis force sensor zeroing, gripper pick, and dexterous hand */
typedef struct {
    int32_t effector_op_code; /* enum [0..3] */
    int32_t gripper_speed_u16; /* spd [1..1000] */
    int32_t gripper_force_u16; /* force [50..1000] */
    int32_t force_zero_bit; /* bool [0..1] */
    int32_t hand_posture_idx; /* id [0..40] */
} uwrosv2_realman_realman_force_gripper_cmd_t;
static inline uwrosv2_realman_realman_force_gripper_cmd_t uwrosv2_realman_realman_force_gripper_cmd_sample(void) {
    uwrosv2_realman_realman_force_gripper_cmd_t r = { INT32_C(1), INT32_C(500), INT32_C(350), INT32_C(1), INT32_C(2) };
    return r;
}
static inline int uwrosv2_realman_realman_force_gripper_cmd_validate(const uwrosv2_realman_realman_force_gripper_cmd_t *r) {
    if (!r) return 0;
    if (r->effector_op_code < INT32_C(0) || r->effector_op_code > INT32_C(3)) return 0;
    if (r->gripper_speed_u16 < INT32_C(1) || r->gripper_speed_u16 > INT32_C(1000)) return 0;
    if (r->gripper_force_u16 < INT32_C(50) || r->gripper_force_u16 > INT32_C(1000)) return 0;
    if (r->force_zero_bit < INT32_C(0) || r->force_zero_bit > INT32_C(1)) return 0;
    if (r->hand_posture_idx < INT32_C(0) || r->hand_posture_idx > INT32_C(40)) return 0;
    return 1;
}
static inline size_t uwrosv2_realman_realman_force_gripper_cmd_encode(const uwrosv2_realman_realman_force_gripper_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_realman_realman_force_gripper_cmd_validate(r)) return 0u;
    uwrosv2_realman_put_i32_le(out, INT32_C(1464998147));
    uwrosv2_realman_put_i32_le(out + 4u, r->effector_op_code);
    uwrosv2_realman_put_i32_le(out + 8u, r->gripper_speed_u16);
    uwrosv2_realman_put_i32_le(out + 12u, r->gripper_force_u16);
    uwrosv2_realman_put_i32_le(out + 16u, r->force_zero_bit);
    uwrosv2_realman_put_i32_le(out + 20u, r->hand_posture_idx);
    return 24u;
}
static inline int uwrosv2_realman_realman_force_gripper_cmd_decode(const uint8_t *data, size_t len, uwrosv2_realman_realman_force_gripper_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_realman_get_i32_le(data) != INT32_C(1464998147)) return 0;
    out->effector_op_code = uwrosv2_realman_get_i32_le(data + 4u);
    out->gripper_speed_u16 = uwrosv2_realman_get_i32_le(data + 8u);
    out->gripper_force_u16 = uwrosv2_realman_get_i32_le(data + 12u);
    out->force_zero_bit = uwrosv2_realman_get_i32_le(data + 16u);
    out->hand_posture_idx = uwrosv2_realman_get_i32_le(data + 20u);
    return uwrosv2_realman_realman_force_gripper_cmd_validate(out);
}

/* RealmanArmTelemetry: RealMan Jointerrorcode, joint state, and 6-axis force telemetry */
typedef struct {
    int32_t arm_err_code; /* err [0..65535] */
    int32_t joint_err_mask; /* mask [0..255] */
    int32_t meas_angle_mdeg; /* mdeg [-360000..360000] */
    int32_t joint_current_ma; /* mA [-20000..20000] */
    int32_t force_fz_mn; /* mN [-200000..200000] */
} uwrosv2_realman_realman_arm_telemetry_t;
static inline uwrosv2_realman_realman_arm_telemetry_t uwrosv2_realman_realman_arm_telemetry_sample(void) {
    uwrosv2_realman_realman_arm_telemetry_t r = { INT32_C(0), INT32_C(0), INT32_C(44990), INT32_C(1600), INT32_C(2400) };
    return r;
}
static inline int uwrosv2_realman_realman_arm_telemetry_validate(const uwrosv2_realman_realman_arm_telemetry_t *r) {
    if (!r) return 0;
    if (r->arm_err_code < INT32_C(0) || r->arm_err_code > INT32_C(65535)) return 0;
    if (r->joint_err_mask < INT32_C(0) || r->joint_err_mask > INT32_C(255)) return 0;
    if (r->meas_angle_mdeg < INT32_C(-360000) || r->meas_angle_mdeg > INT32_C(360000)) return 0;
    if (r->joint_current_ma < INT32_C(-20000) || r->joint_current_ma > INT32_C(20000)) return 0;
    if (r->force_fz_mn < INT32_C(-200000) || r->force_fz_mn > INT32_C(200000)) return 0;
    return 1;
}
static inline size_t uwrosv2_realman_realman_arm_telemetry_encode(const uwrosv2_realman_realman_arm_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_realman_realman_arm_telemetry_validate(r)) return 0u;
    uwrosv2_realman_put_i32_le(out, INT32_C(1464998148));
    uwrosv2_realman_put_i32_le(out + 4u, r->arm_err_code);
    uwrosv2_realman_put_i32_le(out + 8u, r->joint_err_mask);
    uwrosv2_realman_put_i32_le(out + 12u, r->meas_angle_mdeg);
    uwrosv2_realman_put_i32_le(out + 16u, r->joint_current_ma);
    uwrosv2_realman_put_i32_le(out + 20u, r->force_fz_mn);
    return 24u;
}
static inline int uwrosv2_realman_realman_arm_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_realman_realman_arm_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_realman_get_i32_le(data) != INT32_C(1464998148)) return 0;
    out->arm_err_code = uwrosv2_realman_get_i32_le(data + 4u);
    out->joint_err_mask = uwrosv2_realman_get_i32_le(data + 8u);
    out->meas_angle_mdeg = uwrosv2_realman_get_i32_le(data + 12u);
    out->joint_current_ma = uwrosv2_realman_get_i32_le(data + 16u);
    out->force_fz_mn = uwrosv2_realman_get_i32_le(data + 20u);
    return uwrosv2_realman_realman_arm_telemetry_validate(out);
}

/* RealmanArmStateClient: Power RealMan joints, clear joint error bits, and set safety level (rm_ros_interfaces::msg::Setrealtimepush / ClearErr) */
typedef struct {
    uwrosv2_realman_client_t *client;
    uint64_t next_seq;
} uwrosv2_realman_realman_arm_state_client_t;
static inline uwrosv2_realman_realman_arm_state_client_t uwrosv2_realman_realman_arm_state_client_init(uwrosv2_realman_client_t *client) {
    uwrosv2_realman_realman_arm_state_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_realman_realman_arm_state_client_set_arm_power_and_collision(uwrosv2_realman_realman_arm_state_client_t *s, const uwrosv2_realman_realman_arm_enable_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_realman_realman_arm_enable_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_realman_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* RealmanCanfdMoveClient: Send blocking MoveJ or 2ms Movej_CANFD joint stream targets (rm_ros_interfaces::msg::Movej / Jointpos) */
typedef struct {
    uwrosv2_realman_client_t *client;
    uint64_t next_seq;
} uwrosv2_realman_realman_canfd_move_client_t;
static inline uwrosv2_realman_realman_canfd_move_client_t uwrosv2_realman_realman_canfd_move_client_init(uwrosv2_realman_client_t *client) {
    uwrosv2_realman_realman_canfd_move_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_realman_realman_canfd_move_client_send_movej_canfd(uwrosv2_realman_realman_canfd_move_client_t *s, const uwrosv2_realman_realman_move_j_servo_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_realman_realman_move_j_servo_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_realman_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* RealmanForceGripperClient: Actuate force-controlled gripper pick and tare 6-axis FT sensor (rm_ros_interfaces::msg::Gripperpick / Handposture) */
typedef struct {
    uwrosv2_realman_client_t *client;
    uint64_t next_seq;
} uwrosv2_realman_realman_force_gripper_client_t;
static inline uwrosv2_realman_realman_force_gripper_client_t uwrosv2_realman_realman_force_gripper_client_init(uwrosv2_realman_client_t *client) {
    uwrosv2_realman_realman_force_gripper_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_realman_realman_force_gripper_client_pick_gripper_and_zero_force(uwrosv2_realman_realman_force_gripper_client_t *s, const uwrosv2_realman_realman_force_gripper_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_realman_realman_force_gripper_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_realman_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* RealmanRealtimeTelemetryClient: Decode Jointerrorcode array, joint currents, and FT feedback (rm_ros_interfaces::msg::Jointerrorcode / Armstate) */
typedef struct {
    uwrosv2_realman_client_t *client;
    uint64_t next_seq;
} uwrosv2_realman_realman_realtime_telemetry_client_t;
static inline uwrosv2_realman_realman_realtime_telemetry_client_t uwrosv2_realman_realman_realtime_telemetry_client_init(uwrosv2_realman_client_t *client) {
    uwrosv2_realman_realman_realtime_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_realman_realman_realtime_telemetry_client_decode_joint_error_and_state(uwrosv2_realman_realman_realtime_telemetry_client_t *s, const uwrosv2_realman_realman_arm_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_realman_realman_arm_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_realman_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_REALMAN_NATIVE_GROUP_COUNT 3u
#define UWROSV2_REALMAN_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_REALMAN_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_REALMAN_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_REALMAN_MUJOCO_MODEL "urdf/rm_65.urdf"
#define UWROSV2_REALMAN_MUJOCO_JOINT "joint1"
#define UWROSV2_REALMAN_MUJOCO_ACTUATOR ""
#define UWROSV2_REALMAN_MUJOCO_ACTUATION "urdf-joint-effort"
#define UWROSV2_REALMAN_MUJOCO_NQ 6u
#define UWROSV2_REALMAN_MUJOCO_NV 6u
#define UWROSV2_REALMAN_MUJOCO_NU 0u
#define UWROSV2_REALMAN_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_REALMAN_MUJOCO_DIRECT_POS_URAD INT64_C(42)

static inline int uwrosv2_realman_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 32u) return 0;
    static const uint16_t slots[] = {
        0, 0, 0, 0, 14, 0, 0, 13, 4, 10, 0, 7, 0, 0, 0, 2,
        15, 6, 16, 11, 0, 5, 12, 0, 0, 0, 3, 8, 0, 0, 9, 1,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "RM_Arm::rm_create_robot_arm", 27u },
        { "RM_Arm::rm_get_arm_software_info", 32u },
        { "RM_Arm::rm_movej", 16u },
        { "RM_Arm::rm_movel", 16u },
        { "RM_Arm::rm_movec", 16u },
        { "RM_Arm::rm_movej_canfd", 22u },
        { "RM_Arm::rm_movep_canfd", 22u },
        { "RM_Arm::rm_set_arm_stop", 23u },
        { "RM_Arm::rm_clear_system_err", 27u },
        { "RM_Arm::rm_set_gripper_pick", 27u },
        { "RM_Arm::rm_set_gripper_position", 31u },
        { "RM_Arm::rm_set_hand_posture", 27u },
        { "RM_Arm::rm_get_joint_err_flag", 29u },
        { "RM_Arm::rm_get_force_data", 25u },
        { "RM_Arm::rm_zero_force_data", 26u },
        { "RM_Arm::rm_set_collision_stage", 30u },
    };
    uint32_t h = UINT32_C(2166136261);
    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);
    for (unsigned i = 0; i < 2u; ++i) {
        const uint16_t slot = slots[(h + i) & 31u];
        if (!slot) return 0;
        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;
    }
    return 0;
}
static inline int uwrosv2_realman_has_native_method(const char *name) {
    return name && uwrosv2_realman_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_realman_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",rm_ros_interfaces,rm_driver,rm_control,"
    };
    return uwrosv2_realman_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_realman_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_realman_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_realman_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_realman_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_realman_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_realman_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_realman_put_u64_le(out, seq);
    uwrosv2_realman_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_realman_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_realman_put_u64_le(out + 256u, abits);
    uwrosv2_realman_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_realman_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_realman_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_realman_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_realman_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
