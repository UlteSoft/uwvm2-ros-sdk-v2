/** Public trossen Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_TROSSEN_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.trossen.v1"
#define UWROSV2_TROSSEN_DEFAULT_VERSION UINT32_C(65536)
#define UWROSV2_TROSSEN_DEFAULT_PROFILE_ID UINT32_C(2513120984)
#define UWROSV2_TROSSEN_HAS_PROFILE 1
#define UWROSV2_TROSSEN_HAS_RT 0
#define UWROSV2_TROSSEN_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_TROSSEN_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_TROSSEN_WIRE_TYPE_COUNT 1u
#define UWROSV2_TROSSEN_PROFILE_COUNT 2u
#define UWROSV2_TROSSEN_OFFICIAL_RECORD_COUNT 19u
#define UWROSV2_TROSSEN_OFFICIAL_CONSTANT_COUNT 13u
#define UWROSV2_TROSSEN_ROUTE_COUNT 6u
#define UWROSV2_TROSSEN_ROUTE_SAMPLE_COUNT 6u
#define UWROSV2_TROSSEN_FEEDBACK_ROUTE_COUNT 2u
#define UWROSV2_TROSSEN_COMMAND_ROUTE_COUNT 4u
#define UWROSV2_TROSSEN_RT_OP_COUNT 0u
#define UWROSV2_TROSSEN_NATIVE_METHOD_COUNT 16u
#define UWROSV2_TROSSEN_AGP_HEADER_LEN 24u
#define UWROSV2_TROSSEN_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_TROSSEN_PROFILE_INTERBOTIX_ROS2_2_0_0 UINT32_C(3548952230)
#define UWROSV2_TROSSEN_PROFILE_INTERBOTIX_1_0_0 UINT32_C(2513120984)
#define UWROSV2_TROSSEN_WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS UINT32_C(1)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION INT32_C(0)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION INT32_C(1)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY INT32_C(2)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM INT32_C(3)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP INT32_C(0)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE INT32_C(1)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C INT32_C(80)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM INT32_C(250)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT INT32_C(4)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS INT32_C(5)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C INT32_C(70)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM INT32_C(150)
#define UWROSV2_TROSSEN_CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM INT32_C(350)

#if defined(__wasm__)
# define U2ROS_TROSSEN_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.trossen.v1"), import_name(name)))
#else
# define U2ROS_TROSSEN_IMPORT(name)
#endif
U2ROS_TROSSEN_IMPORT("version") uint32_t u2ros_trossen_version(void);
U2ROS_TROSSEN_IMPORT("profile") uint32_t u2ros_trossen_profile(void);
U2ROS_TROSSEN_IMPORT("wire.decode") uint32_t u2ros_trossen_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_TROSSEN_IMPORT("wire.encode") uint32_t u2ros_trossen_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_TROSSEN_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_TROSSEN_IO(name, symbol) U2ROS_TROSSEN_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_TROSSEN_IO("feedback.submit", u2ros_trossen_feedback_submit);
U2ROS_TROSSEN_IO("feedback.take", u2ros_trossen_feedback_take);
U2ROS_TROSSEN_IO("command.submit", u2ros_trossen_command_submit);
U2ROS_TROSSEN_IO("command.result", u2ros_trossen_command_result);
#undef U2ROS_TROSSEN_IO
#undef U2ROS_TROSSEN_IMPORT

static const uint8_t uwrosv2_trossen_observation_template[36] = {
    0x02, 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e,
    0x74, 0x30, 0x06, 0x00, 0x00, 0x00, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x31,
    0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x29, 0x00, 0x00, 0x00
};

typedef struct {
    int32_t temps;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[1];
} uwrosv2_trossen_observation_t;

static inline void uwrosv2_trossen_observation_init(uwrosv2_trossen_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->temps = 41;
}
static inline uwrosv2_trossen_observation_t uwrosv2_trossen_observation_sample(void) {
    uwrosv2_trossen_observation_t rec;
    uwrosv2_trossen_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_trossen_observation_decode(const uint8_t *data, size_t size, uwrosv2_trossen_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[1];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)1u, (size_t)1u },
    };
    uint64_t bits[1];
    if (!uwrosv2_obs_project_batch_at(data, size, 0u, uwrosv2_trossen_observation_layout, sizeof uwrosv2_trossen_observation_layout / sizeof uwrosv2_trossen_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    { const uint32_t w_ = (uint32_t)bits[0]; memcpy(&out->temps, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_trossen_observation_encode(const uwrosv2_trossen_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_trossen_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 32u;
    if (at0 > n || 4u > n - at0) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_trossen_observation_template, n);
    {
        uint32_t _bits = (uint32_t)(rec->temps);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at0]), &_bits, 4u);
        #else
        (&(out[at0]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at0]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at0]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at0]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_trossen_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_trossen_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_trossen_client_t;

static inline uwrosv2_trossen_client_t uwrosv2_trossen_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_trossen_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_trossen_client_version(void) { return u2ros_trossen_version(); }
static inline uint32_t uwrosv2_trossen_client_profile(void) { return u2ros_trossen_profile(); }

static inline uint32_t uwrosv2_trossen_client_encode_wire_at(const uwrosv2_trossen_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_trossen_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_trossen_client_decode_wire_at(const uwrosv2_trossen_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_trossen_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_trossen_client_feedback_submit_at(const uwrosv2_trossen_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_trossen_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_trossen_client_feedback_take_at(const uwrosv2_trossen_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_trossen_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_trossen_client_command_submit_at(const uwrosv2_trossen_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_trossen_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_trossen_client_command_result_at(const uwrosv2_trossen_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_trossen_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_trossen_client_encode_wire(const uwrosv2_trossen_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_TROSSEN_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_trossen_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_trossen_client_decode_wire(const uwrosv2_trossen_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_TROSSEN_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_trossen_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_trossen_client_feedback_submit(const uwrosv2_trossen_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_trossen_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_trossen_client_feedback_take(const uwrosv2_trossen_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_trossen_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_trossen_client_command_submit(const uwrosv2_trossen_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_trossen_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_trossen_client_command_result(const uwrosv2_trossen_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_trossen_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_trossen_client_submit_command_seq(const uwrosv2_trossen_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_trossen_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_trossen_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_trossen_client_submit_feedback_seq(const uwrosv2_trossen_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_trossen_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_trossen_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_trossen_client_encode_observation_wire(const uwrosv2_trossen_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_trossen_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_trossen_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_trossen_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_trossen_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_trossen_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",interbotix_xs_msgs/JointTemps,interbotix_xs_msgs/msg/JointTemps,interbotix_xs_msgs/msg/JointGroupCommand,interbotix_xs_msgs/msg/JointSingleCommand,interbotix_xs_msgs/msg/JointTrajectoryCommand,interbotix_xs_msgs/msg/ArmJoy,interbotix_xs_msgs/srv/OperatingModes_Request,interbotix_xs_msgs/srv/OperatingModes_Response,interbotix_xs_msgs/srv/TorqueEnable_Request,interbotix_xs_msgs/srv/TorqueEnable_Response,interbotix_xs_msgs/srv/RegisterValues_Request,interbotix_xs_msgs/srv/RegisterValues_Response,interbotix_xs_msgs/srv/RobotInfo_Request,interbotix_xs_msgs/srv/RobotInfo_Response,interbotix_xs_msgs/msg/TurretJoy,interbotix_xs_msgs/msg/LocobotJoy,interbotix_xs_msgs/msg/HexJoy,interbotix_xs_msgs/srv/Reboot_Request,interbotix_xs_msgs/srv/Reboot_Response,"
    };
    return uwrosv2_trossen_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_trossen_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/trossen/read,/trossen/read,/trossen/publish,/trossen/call,/trossen/call,/trossen/publish,"
    };
    return uwrosv2_trossen_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_trossen_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/trossen/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/trossen/publish,/trossen/call,"
    };
    if (uwrosv2_trossen_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_trossen_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_trossen_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_trossen_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_trossen_agp_page_t;

static inline size_t uwrosv2_trossen_agp_encode_page(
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

static inline int uwrosv2_trossen_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_trossen_agp_page_t *out) {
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

/* Vendor Domain SDK: Trossen Robotics Interbotix X-Series Arm SDK (6 DOF @ 200 Hz) */
#define UWROSV2_TROSSEN_DOMAIN_DOF 6u
#define UWROSV2_TROSSEN_DOMAIN_CONTROL_HZ 200u
#define UWROSV2_TROSSEN_INTERBOTIX_OP_POSITION INT32_C(0)
#define UWROSV2_TROSSEN_INTERBOTIX_OP_EXT_POSITION INT32_C(1)
#define UWROSV2_TROSSEN_INTERBOTIX_OP_VELOCITY INT32_C(2)
#define UWROSV2_TROSSEN_INTERBOTIX_OP_PWM INT32_C(3)
#define UWROSV2_TROSSEN_INTERBOTIX_TORQUE_ON INT32_C(1)
#define UWROSV2_TROSSEN_INTERBOTIX_TORQUE_OFF INT32_C(0)
#define UWROSV2_TROSSEN_INTERBOTIX_GRIPPER_RELEASE INT32_C(0)
#define UWROSV2_TROSSEN_INTERBOTIX_GRIPPER_GRASP INT32_C(1)

static inline void uwrosv2_trossen_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_trossen_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* InterbotixOperatingModeCmd: Interbotix OperatingModes service and TorqueEnable command */
typedef struct {
    int32_t cmd_target_type; /* enum [0..2] */
    int32_t operating_mode; /* enum [0..5] */
    int32_t torque_enable_bit; /* bool [0..1] */
    int32_t profile_vel_ms; /* ms [0..10000] */
    int32_t profile_acc_ms; /* ms [0..5000] */
} uwrosv2_trossen_interbotix_operating_mode_cmd_t;
static inline uwrosv2_trossen_interbotix_operating_mode_cmd_t uwrosv2_trossen_interbotix_operating_mode_cmd_sample(void) {
    uwrosv2_trossen_interbotix_operating_mode_cmd_t r = { INT32_C(0), INT32_C(0), INT32_C(1), INT32_C(1200), INT32_C(300) };
    return r;
}
static inline int uwrosv2_trossen_interbotix_operating_mode_cmd_validate(const uwrosv2_trossen_interbotix_operating_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->cmd_target_type < INT32_C(0) || r->cmd_target_type > INT32_C(2)) return 0;
    if (r->operating_mode < INT32_C(0) || r->operating_mode > INT32_C(5)) return 0;
    if (r->torque_enable_bit < INT32_C(0) || r->torque_enable_bit > INT32_C(1)) return 0;
    if (r->profile_vel_ms < INT32_C(0) || r->profile_vel_ms > INT32_C(10000)) return 0;
    if (r->profile_acc_ms < INT32_C(0) || r->profile_acc_ms > INT32_C(5000)) return 0;
    return 1;
}
static inline size_t uwrosv2_trossen_interbotix_operating_mode_cmd_encode(const uwrosv2_trossen_interbotix_operating_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_trossen_interbotix_operating_mode_cmd_validate(r)) return 0u;
    uwrosv2_trossen_put_i32_le(out, INT32_C(1464999425));
    uwrosv2_trossen_put_i32_le(out + 4u, r->cmd_target_type);
    uwrosv2_trossen_put_i32_le(out + 8u, r->operating_mode);
    uwrosv2_trossen_put_i32_le(out + 12u, r->torque_enable_bit);
    uwrosv2_trossen_put_i32_le(out + 16u, r->profile_vel_ms);
    uwrosv2_trossen_put_i32_le(out + 20u, r->profile_acc_ms);
    return 24u;
}
static inline int uwrosv2_trossen_interbotix_operating_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_trossen_interbotix_operating_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_trossen_get_i32_le(data) != INT32_C(1464999425)) return 0;
    out->cmd_target_type = uwrosv2_trossen_get_i32_le(data + 4u);
    out->operating_mode = uwrosv2_trossen_get_i32_le(data + 8u);
    out->torque_enable_bit = uwrosv2_trossen_get_i32_le(data + 12u);
    out->profile_vel_ms = uwrosv2_trossen_get_i32_le(data + 16u);
    out->profile_acc_ms = uwrosv2_trossen_get_i32_le(data + 20u);
    return uwrosv2_trossen_interbotix_operating_mode_cmd_validate(out);
}

/* InterbotixJointGroupCmd: Interbotix JointGroupCommand multi-axis target radians */
typedef struct {
    int32_t group_idx; /* group [0..4] */
    int32_t joint_idx; /* joint [0..5] */
    int32_t angle_mrad; /* mrad [-3142..3142] */
    int32_t moving_time_ms; /* ms [10..30000] */
    int32_t accel_time_ms; /* ms [0..10000] */
} uwrosv2_trossen_interbotix_joint_group_cmd_t;
static inline uwrosv2_trossen_interbotix_joint_group_cmd_t uwrosv2_trossen_interbotix_joint_group_cmd_sample(void) {
    uwrosv2_trossen_interbotix_joint_group_cmd_t r = { INT32_C(0), INT32_C(1), INT32_C(520), INT32_C(1500), INT32_C(300) };
    return r;
}
static inline int uwrosv2_trossen_interbotix_joint_group_cmd_validate(const uwrosv2_trossen_interbotix_joint_group_cmd_t *r) {
    if (!r) return 0;
    if (r->group_idx < INT32_C(0) || r->group_idx > INT32_C(4)) return 0;
    if (r->joint_idx < INT32_C(0) || r->joint_idx > INT32_C(5)) return 0;
    if (r->angle_mrad < INT32_C(-3142) || r->angle_mrad > INT32_C(3142)) return 0;
    if (r->moving_time_ms < INT32_C(10) || r->moving_time_ms > INT32_C(30000)) return 0;
    if (r->accel_time_ms < INT32_C(0) || r->accel_time_ms > INT32_C(10000)) return 0;
    return 1;
}
static inline size_t uwrosv2_trossen_interbotix_joint_group_cmd_encode(const uwrosv2_trossen_interbotix_joint_group_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_trossen_interbotix_joint_group_cmd_validate(r)) return 0u;
    uwrosv2_trossen_put_i32_le(out, INT32_C(1464999426));
    uwrosv2_trossen_put_i32_le(out + 4u, r->group_idx);
    uwrosv2_trossen_put_i32_le(out + 8u, r->joint_idx);
    uwrosv2_trossen_put_i32_le(out + 12u, r->angle_mrad);
    uwrosv2_trossen_put_i32_le(out + 16u, r->moving_time_ms);
    uwrosv2_trossen_put_i32_le(out + 20u, r->accel_time_ms);
    return 24u;
}
static inline int uwrosv2_trossen_interbotix_joint_group_cmd_decode(const uint8_t *data, size_t len, uwrosv2_trossen_interbotix_joint_group_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_trossen_get_i32_le(data) != INT32_C(1464999426)) return 0;
    out->group_idx = uwrosv2_trossen_get_i32_le(data + 4u);
    out->joint_idx = uwrosv2_trossen_get_i32_le(data + 8u);
    out->angle_mrad = uwrosv2_trossen_get_i32_le(data + 12u);
    out->moving_time_ms = uwrosv2_trossen_get_i32_le(data + 16u);
    out->accel_time_ms = uwrosv2_trossen_get_i32_le(data + 20u);
    return uwrosv2_trossen_interbotix_joint_group_cmd_validate(out);
}

/* InterbotixGripperPwmCmd: Interbotix WidowX/ViperX PWM gripper grasp/release command */
typedef struct {
    int32_t gripper_mode_code; /* enum [0..2] */
    int32_t pwm_cmd_ticks; /* pwm [-500..500] */
    int32_t delay_ms; /* ms [0..5000] */
    int32_t pressure_permille; /* 0.1% [100..1000] */
    int32_t sleep_pose_bit; /* bool [0..1] */
} uwrosv2_trossen_interbotix_gripper_pwm_cmd_t;
static inline uwrosv2_trossen_interbotix_gripper_pwm_cmd_t uwrosv2_trossen_interbotix_gripper_pwm_cmd_sample(void) {
    uwrosv2_trossen_interbotix_gripper_pwm_cmd_t r = { INT32_C(1), INT32_C(250), INT32_C(400), INT32_C(550), INT32_C(0) };
    return r;
}
static inline int uwrosv2_trossen_interbotix_gripper_pwm_cmd_validate(const uwrosv2_trossen_interbotix_gripper_pwm_cmd_t *r) {
    if (!r) return 0;
    if (r->gripper_mode_code < INT32_C(0) || r->gripper_mode_code > INT32_C(2)) return 0;
    if (r->pwm_cmd_ticks < INT32_C(-500) || r->pwm_cmd_ticks > INT32_C(500)) return 0;
    if (r->delay_ms < INT32_C(0) || r->delay_ms > INT32_C(5000)) return 0;
    if (r->pressure_permille < INT32_C(100) || r->pressure_permille > INT32_C(1000)) return 0;
    if (r->sleep_pose_bit < INT32_C(0) || r->sleep_pose_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_trossen_interbotix_gripper_pwm_cmd_encode(const uwrosv2_trossen_interbotix_gripper_pwm_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_trossen_interbotix_gripper_pwm_cmd_validate(r)) return 0u;
    uwrosv2_trossen_put_i32_le(out, INT32_C(1464999427));
    uwrosv2_trossen_put_i32_le(out + 4u, r->gripper_mode_code);
    uwrosv2_trossen_put_i32_le(out + 8u, r->pwm_cmd_ticks);
    uwrosv2_trossen_put_i32_le(out + 12u, r->delay_ms);
    uwrosv2_trossen_put_i32_le(out + 16u, r->pressure_permille);
    uwrosv2_trossen_put_i32_le(out + 20u, r->sleep_pose_bit);
    return 24u;
}
static inline int uwrosv2_trossen_interbotix_gripper_pwm_cmd_decode(const uint8_t *data, size_t len, uwrosv2_trossen_interbotix_gripper_pwm_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_trossen_get_i32_le(data) != INT32_C(1464999427)) return 0;
    out->gripper_mode_code = uwrosv2_trossen_get_i32_le(data + 4u);
    out->pwm_cmd_ticks = uwrosv2_trossen_get_i32_le(data + 8u);
    out->delay_ms = uwrosv2_trossen_get_i32_le(data + 12u);
    out->pressure_permille = uwrosv2_trossen_get_i32_le(data + 16u);
    out->sleep_pose_bit = uwrosv2_trossen_get_i32_le(data + 20u);
    return uwrosv2_trossen_interbotix_gripper_pwm_cmd_validate(out);
}

/* InterbotixArmTelemetry: Interbotix JointTemps (celsius) and servo load telemetry */
typedef struct {
    int32_t joint_count; /* dof [1..8] */
    int32_t waist_temp_c; /* degC [0..85] */
    int32_t shoulder_temp_c; /* degC [0..85] */
    int32_t meas_q_mrad; /* mrad [-3142..3142] */
    int32_t torque_enabled_bit; /* bool [0..1] */
} uwrosv2_trossen_interbotix_arm_telemetry_t;
static inline uwrosv2_trossen_interbotix_arm_telemetry_t uwrosv2_trossen_interbotix_arm_telemetry_sample(void) {
    uwrosv2_trossen_interbotix_arm_telemetry_t r = { INT32_C(6), INT32_C(41), INT32_C(43), INT32_C(518), INT32_C(1) };
    return r;
}
static inline int uwrosv2_trossen_interbotix_arm_telemetry_validate(const uwrosv2_trossen_interbotix_arm_telemetry_t *r) {
    if (!r) return 0;
    if (r->joint_count < INT32_C(1) || r->joint_count > INT32_C(8)) return 0;
    if (r->waist_temp_c < INT32_C(0) || r->waist_temp_c > INT32_C(85)) return 0;
    if (r->shoulder_temp_c < INT32_C(0) || r->shoulder_temp_c > INT32_C(85)) return 0;
    if (r->meas_q_mrad < INT32_C(-3142) || r->meas_q_mrad > INT32_C(3142)) return 0;
    if (r->torque_enabled_bit < INT32_C(0) || r->torque_enabled_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_trossen_interbotix_arm_telemetry_encode(const uwrosv2_trossen_interbotix_arm_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_trossen_interbotix_arm_telemetry_validate(r)) return 0u;
    uwrosv2_trossen_put_i32_le(out, INT32_C(1464999428));
    uwrosv2_trossen_put_i32_le(out + 4u, r->joint_count);
    uwrosv2_trossen_put_i32_le(out + 8u, r->waist_temp_c);
    uwrosv2_trossen_put_i32_le(out + 12u, r->shoulder_temp_c);
    uwrosv2_trossen_put_i32_le(out + 16u, r->meas_q_mrad);
    uwrosv2_trossen_put_i32_le(out + 20u, r->torque_enabled_bit);
    return 24u;
}
static inline int uwrosv2_trossen_interbotix_arm_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_trossen_interbotix_arm_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_trossen_get_i32_le(data) != INT32_C(1464999428)) return 0;
    out->joint_count = uwrosv2_trossen_get_i32_le(data + 4u);
    out->waist_temp_c = uwrosv2_trossen_get_i32_le(data + 8u);
    out->shoulder_temp_c = uwrosv2_trossen_get_i32_le(data + 12u);
    out->meas_q_mrad = uwrosv2_trossen_get_i32_le(data + 16u);
    out->torque_enabled_bit = uwrosv2_trossen_get_i32_le(data + 20u);
    return uwrosv2_trossen_interbotix_arm_telemetry_validate(out);
}

/* InterbotixModeConfigClient: Set Dynamixel X-Series group operating mode and enable torque (interbotix_xs_msgs::srv::OperatingModes / TorqueEnable) */
typedef struct {
    uwrosv2_trossen_client_t *client;
    uint64_t next_seq;
} uwrosv2_trossen_interbotix_mode_config_client_t;
static inline uwrosv2_trossen_interbotix_mode_config_client_t uwrosv2_trossen_interbotix_mode_config_client_init(uwrosv2_trossen_client_t *client) {
    uwrosv2_trossen_interbotix_mode_config_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_trossen_interbotix_mode_config_client_set_operating_mode_and_torque(uwrosv2_trossen_interbotix_mode_config_client_t *s, const uwrosv2_trossen_interbotix_operating_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_trossen_interbotix_operating_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_trossen_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* InterbotixJointGroupClient: Command synchronized Interbotix arm waist/shoulder/elbow/wrist joints (interbotix_xs_msgs::msg::JointGroupCommand) */
typedef struct {
    uwrosv2_trossen_client_t *client;
    uint64_t next_seq;
} uwrosv2_trossen_interbotix_joint_group_client_t;
static inline uwrosv2_trossen_interbotix_joint_group_client_t uwrosv2_trossen_interbotix_joint_group_client_init(uwrosv2_trossen_client_t *client) {
    uwrosv2_trossen_interbotix_joint_group_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_trossen_interbotix_joint_group_client_publish_joint_group_command(uwrosv2_trossen_interbotix_joint_group_client_t *s, const uwrosv2_trossen_interbotix_joint_group_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_trossen_interbotix_joint_group_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_trossen_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* InterbotixGripperPwmClient: Execute PWM-bounded Interbotix gripper grasp or release (interbotix_xs_msgs::msg::JointSingleCommand) */
typedef struct {
    uwrosv2_trossen_client_t *client;
    uint64_t next_seq;
} uwrosv2_trossen_interbotix_gripper_pwm_client_t;
static inline uwrosv2_trossen_interbotix_gripper_pwm_client_t uwrosv2_trossen_interbotix_gripper_pwm_client_init(uwrosv2_trossen_client_t *client) {
    uwrosv2_trossen_interbotix_gripper_pwm_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_trossen_interbotix_gripper_pwm_client_actuate_gripper_pwm(uwrosv2_trossen_interbotix_gripper_pwm_client_t *s, const uwrosv2_trossen_interbotix_gripper_pwm_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_trossen_interbotix_gripper_pwm_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_trossen_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* InterbotixArmTelemetryClient: Monitor JointTemps array across arm servos (interbotix_xs_msgs::msg::JointTemps) */
typedef struct {
    uwrosv2_trossen_client_t *client;
    uint64_t next_seq;
} uwrosv2_trossen_interbotix_arm_telemetry_client_t;
static inline uwrosv2_trossen_interbotix_arm_telemetry_client_t uwrosv2_trossen_interbotix_arm_telemetry_client_init(uwrosv2_trossen_client_t *client) {
    uwrosv2_trossen_interbotix_arm_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_trossen_interbotix_arm_telemetry_client_read_joint_temps_and_loads(uwrosv2_trossen_interbotix_arm_telemetry_client_t *s, const uwrosv2_trossen_interbotix_arm_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_trossen_interbotix_arm_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_trossen_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_TROSSEN_NATIVE_GROUP_COUNT 2u
#define UWROSV2_TROSSEN_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_TROSSEN_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_TROSSEN_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_TROSSEN_MUJOCO_MODEL "scene.xml"
#define UWROSV2_TROSSEN_MUJOCO_JOINT "waist"
#define UWROSV2_TROSSEN_MUJOCO_ACTUATOR "waist"
#define UWROSV2_TROSSEN_MUJOCO_ACTUATION "actuator"
#define UWROSV2_TROSSEN_MUJOCO_NQ 8u
#define UWROSV2_TROSSEN_MUJOCO_NV 8u
#define UWROSV2_TROSSEN_MUJOCO_NU 7u
#define UWROSV2_TROSSEN_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_TROSSEN_MUJOCO_DIRECT_POS_URAD INT64_C(55154)

static inline int uwrosv2_trossen_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 48u) return 0;
    static const uint16_t slots[] = {
        0, 0, 14, 1, 16, 0, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0,
        12, 8, 10, 7, 0, 11, 0, 2, 4, 5, 6, 3, 0, 0, 15, 13,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "InterbotixManipulatorXS::start_robot", 36u },
        { "InterbotixArmXSInterface::set_ee_pose_components", 48u },
        { "InterbotixArmXSInterface::set_joint_positions", 45u },
        { "InterbotixArmXSInterface::go_to_home_pose", 41u },
        { "InterbotixArmXSInterface::go_to_sleep_pose", 42u },
        { "InterbotixGripperXSInterface::grasp", 35u },
        { "InterbotixGripperXSInterface::release", 37u },
        { "InterbotixRobotXSCore::robot_set_operating_modes", 48u },
        { "InterbotixRobotXSCore::robot_torque_enable", 42u },
        { "InterbotixRobotXSCore::robot_set_motor_registers", 48u },
        { "InterbotixRobotXSCore::robot_get_motor_registers", 48u },
        { "InterbotixRobotXSCore::robot_write_commands", 43u },
        { "InterbotixManipulatorXS::stop_robot", 35u },
        { "InterbotixArmXSInterface::set_joint_velocities", 46u },
        { "InterbotixRobotXSCore::robot_reboot_motors", 42u },
        { "InterbotixGripperXSInterface::set_pressure", 42u },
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
static inline int uwrosv2_trossen_has_native_method(const char *name) {
    return name && uwrosv2_trossen_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_trossen_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",interbotix_xs_msgs,interbotix_xs_modules,"
    };
    return uwrosv2_trossen_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_trossen_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_trossen_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_trossen_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_trossen_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_trossen_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_trossen_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_trossen_put_u64_le(out, seq);
    uwrosv2_trossen_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_trossen_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_trossen_put_u64_le(out + 256u, abits);
    uwrosv2_trossen_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_trossen_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_trossen_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_trossen_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_trossen_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
