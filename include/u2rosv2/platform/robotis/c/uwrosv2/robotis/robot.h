/** Public robotis Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "types.h"
#include "observation.h"

#ifdef __cplusplus
extern "C" {
#endif

#define UWROSV2_ROBOTIS_EXTENSION_MODULE "uwvm_ros_v2.platform_extension.robotis.v1"
#define UWROSV2_ROBOTIS_DEFAULT_VERSION UINT32_C(66054)
#define UWROSV2_ROBOTIS_DEFAULT_PROFILE_ID UINT32_C(169880558)
#define UWROSV2_ROBOTIS_HAS_PROFILE 1
#define UWROSV2_ROBOTIS_HAS_RT 0
#define UWROSV2_ROBOTIS_BIG_ENDIAN_CDR (UINT64_C(1) << 32)
#define UWROSV2_ROBOTIS_RMW_BUFFER (UINT64_C(1) << 33)
#define UWROSV2_ROBOTIS_WIRE_TYPE_COUNT 1u
#define UWROSV2_ROBOTIS_PROFILE_COUNT 2u
#define UWROSV2_ROBOTIS_OFFICIAL_RECORD_COUNT 18u
#define UWROSV2_ROBOTIS_OFFICIAL_CONSTANT_COUNT 16u
#define UWROSV2_ROBOTIS_ROUTE_COUNT 6u
#define UWROSV2_ROBOTIS_ROUTE_SAMPLE_COUNT 6u
#define UWROSV2_ROBOTIS_FEEDBACK_ROUTE_COUNT 2u
#define UWROSV2_ROBOTIS_COMMAND_ROUTE_COUNT 4u
#define UWROSV2_ROBOTIS_RT_OP_COUNT 0u
#define UWROSV2_ROBOTIS_NATIVE_METHOD_COUNT 16u
#define UWROSV2_ROBOTIS_AGP_HEADER_LEN 24u
#define UWROSV2_ROBOTIS_AGP_MAGIC_U32 UINT32_C(0x01504741)

#define UWROSV2_ROBOTIS_PROFILE_TURTLEBOT3_ROS2_2_2_6 UINT32_C(2017983292)
#define UWROSV2_ROBOTIS_PROFILE_TURTLEBOT3_1_2_6 UINT32_C(169880558)
#define UWROSV2_ROBOTIS_WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE UINT32_C(1)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD INT32_C(1)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD INT32_C(2)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF INT32_C(1)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR INT32_C(1)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION INT32_C(1)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 INT32_C(1)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 INT32_C(2)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR INT32_C(1)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR INT32_C(2)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON INT32_C(1)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF INT32_C(2)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE INT32_C(0)
#define UWROSV2_ROBOTIS_CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE INT32_C(1)
#define UWROSV2_ROBOTIS_CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 INT32_C(2)
#define UWROSV2_ROBOTIS_CONST_DYNAMIXEL_SDK_COMM_SUCCESS INT32_C(0)
#define UWROSV2_ROBOTIS_CONST_DYNAMIXEL_SDK_COMM_TX_FAIL INT32_C(-1001)

#if defined(__wasm__)
# define U2ROS_ROBOTIS_IMPORT(name) __attribute__((import_module("uwvm_ros_v2.platform_extension.robotis.v1"), import_name(name)))
#else
# define U2ROS_ROBOTIS_IMPORT(name)
#endif
U2ROS_ROBOTIS_IMPORT("version") uint32_t u2ros_robotis_version(void);
U2ROS_ROBOTIS_IMPORT("profile") uint32_t u2ros_robotis_profile(void);
U2ROS_ROBOTIS_IMPORT("wire.decode") uint32_t u2ros_robotis_decode(uint64_t type, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
U2ROS_ROBOTIS_IMPORT("wire.encode") uint32_t u2ros_robotis_encode(uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size);
#define U2ROS_ROBOTIS_RMW_BUFFER (UINT64_C(1) << 33)
#define U2ROS_ROBOTIS_IO(name, symbol) U2ROS_ROBOTIS_IMPORT(name) uint32_t symbol(uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, uint64_t output, uint64_t capacity, uint64_t result_size)
U2ROS_ROBOTIS_IO("feedback.submit", u2ros_robotis_feedback_submit);
U2ROS_ROBOTIS_IO("feedback.take", u2ros_robotis_feedback_take);
U2ROS_ROBOTIS_IO("command.submit", u2ros_robotis_command_submit);
U2ROS_ROBOTIS_IO("command.result", u2ros_robotis_command_result);
#undef U2ROS_ROBOTIS_IO
#undef U2ROS_ROBOTIS_IMPORT

static const uint8_t uwrosv2_robotis_observation_template[49] = {
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x05, 0x00, 0x00, 0x00, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x03, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x97, 0xff, 0xff, 0xff, 0x2c, 0x01, 0x00, 0x00, 0x00, 0x00, 0x44,
    0x41
};

typedef struct {
    uint8_t bumper;
    int32_t left_encoder;
    int32_t right_encoder;
    float battery;
    /* Own the validated frame, including fields outside the typed projection. */
    uint8_t wire_bytes[2048];
    size_t wire_size;
    size_t wire_positions[4];
} uwrosv2_robotis_observation_t;

static inline void uwrosv2_robotis_observation_init(uwrosv2_robotis_observation_t *rec) {
    memset(rec, 0, sizeof *rec);
    rec->bumper = 3;
    rec->left_encoder = -105;
    rec->right_encoder = 300;
    rec->battery = 12.25f;
}
static inline uwrosv2_robotis_observation_t uwrosv2_robotis_observation_sample(void) {
    uwrosv2_robotis_observation_t rec;
    uwrosv2_robotis_observation_init(&rec);
    return rec;
}

static inline int uwrosv2_robotis_observation_decode(const uint8_t *data, size_t size, uwrosv2_robotis_observation_t *out) {
    if (!data || !out) return 0;
    if (size > sizeof out->wire_bytes) return 0;
    size_t positions[4];
    static const uwrosv2_obs_reading_req reqs[] = {
        { (size_t)4u, (size_t)0u },
        { (size_t)11u, (size_t)0u },
        { (size_t)12u, (size_t)0u },
        { (size_t)13u, (size_t)0u },
    };
    uint64_t bits[4];
    if (!uwrosv2_obs_project_batch_at(data, size, 0u, uwrosv2_robotis_observation_layout, sizeof uwrosv2_robotis_observation_layout / sizeof uwrosv2_robotis_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;
    /* Publish only after validation. The source may alias the previous record. */
    memmove(out->wire_bytes, data, size);
    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);
    memcpy(out->wire_positions, positions, sizeof positions);
    out->wire_size = size;
    out->bumper = (uint8_t)bits[0];
    { const uint32_t w_ = (uint32_t)bits[1]; memcpy(&out->left_encoder, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[2]; memcpy(&out->right_encoder, &w_, sizeof w_); }
    { const uint32_t w_ = (uint32_t)bits[3]; memcpy(&out->battery, &w_, sizeof w_); }
    return 1;
}

static inline size_t uwrosv2_robotis_observation_encode(const uwrosv2_robotis_observation_t *rec, uint8_t *out, size_t capacity) {
    if (!rec || !out) return 0u;
    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_robotis_observation_template);
    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;
    size_t at0 = rec->wire_size ? rec->wire_positions[0] : 21u;
    if (at0 > n || 1u > n - at0) return 0u;
    size_t at1 = rec->wire_size ? rec->wire_positions[1] : 37u;
    if (at1 > n || 4u > n - at1) return 0u;
    size_t at2 = rec->wire_size ? rec->wire_positions[2] : 41u;
    if (at2 > n || 4u > n - at2) return 0u;
    size_t at3 = rec->wire_size ? rec->wire_positions[3] : 45u;
    if (at3 > n || 4u > n - at3) return 0u;
    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_robotis_observation_template, n);
    {
        out[at0] = (uint8_t)(rec->bumper);
    }
    {
        uint32_t _bits = (uint32_t)(rec->left_encoder);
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
        uint32_t _bits = (uint32_t)(rec->right_encoder);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at2]), &_bits, 4u);
        #else
        (&(out[at2]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at2]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at2]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at2]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    {
        uint32_t _bits = 0; memcpy(&_bits, &(rec->battery), 4);
        #if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        memcpy(&(out[at3]), &_bits, 4u);
        #else
        (&(out[at3]))[0] = (uint8_t)((_bits >> 0) & 0xffu);
        (&(out[at3]))[1] = (uint8_t)((_bits >> 8) & 0xffu);
        (&(out[at3]))[2] = (uint8_t)((_bits >> 16) & 0xffu);
        (&(out[at3]))[3] = (uint8_t)((_bits >> 24) & 0xffu);
        #endif
    }
    return n;
}

/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */
static inline size_t uwrosv2_robotis_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {
    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(out, &sequence, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);
#endif
    if (payload_len) memcpy(out + 8u, payload, payload_len);
    return 8u + payload_len;
}

static inline int uwrosv2_robotis_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {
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
typedef struct { uint32_t memory_index; uint64_t capability; } uwrosv2_robotis_client_t;

static inline uwrosv2_robotis_client_t uwrosv2_robotis_client_init(uint32_t memory_index, uint64_t capability) {
    uwrosv2_robotis_client_t c; c.memory_index = memory_index; c.capability = capability; return c;
}

static inline uint32_t uwrosv2_robotis_client_version(void) { return u2ros_robotis_version(); }
static inline uint32_t uwrosv2_robotis_client_profile(void) { return u2ros_robotis_profile(); }

static inline uint32_t uwrosv2_robotis_client_encode_wire_at(const uwrosv2_robotis_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_robotis_encode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_robotis_client_decode_wire_at(const uwrosv2_robotis_client_t *client, uint64_t selector, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_robotis_decode(selector, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_robotis_client_feedback_submit_at(const uwrosv2_robotis_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_robotis_feedback_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_robotis_client_feedback_take_at(const uwrosv2_robotis_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_robotis_feedback_take(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_robotis_client_command_submit_at(const uwrosv2_robotis_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_robotis_command_submit(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_robotis_client_command_result_at(const uwrosv2_robotis_client_t *client, uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written) {
    if (!client) return UINT32_C(22);
    return u2ros_robotis_command_result(client->capability, client->memory_index, src, size, dst, capacity, written);
}

static inline uint32_t uwrosv2_robotis_client_encode_wire(const uwrosv2_robotis_client_t *client, uint32_t type_id, int big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_ROBOTIS_BIG_ENDIAN_CDR : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_robotis_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_robotis_client_decode_wire(const uwrosv2_robotis_client_t *client, uint32_t type_id, int rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = src_len ? src : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_ROBOTIS_RMW_BUFFER : UINT64_C(0));
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_robotis_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_robotis_client_feedback_submit(const uwrosv2_robotis_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_robotis_feedback_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_robotis_client_feedback_take(const uwrosv2_robotis_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_robotis_feedback_take(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_robotis_client_command_submit(const uwrosv2_robotis_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_robotis_command_submit(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_robotis_client_command_result(const uwrosv2_robotis_client_t *client, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);
    uint8_t dummy = 0u;
    const uint8_t *sptr = req_len ? req : &dummy;
    uint8_t *dptr = dst_cap ? dst : &dummy;
    uint64_t local_written = 0u;
    uint64_t *wptr = written_out ? written_out : &local_written;
    if (client && client->memory_index != 0u) return UINT32_C(22);
    return u2ros_robotis_command_result(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);
}

static inline uint32_t uwrosv2_robotis_client_submit_command_seq(const uwrosv2_robotis_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_robotis_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_robotis_client_command_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_robotis_client_submit_feedback_seq(const uwrosv2_robotis_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if ((!payload && payload_len) || payload_len > 512u) return 22u;
    uint8_t env[520];
    size_t elen = uwrosv2_robotis_driver_encode_command(seq, payload, payload_len, env, sizeof env);
    if (elen == 0u) return 22u;
    return uwrosv2_robotis_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);
}

static inline uint32_t uwrosv2_robotis_client_encode_observation_wire(const uwrosv2_robotis_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_robotis_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (!rec) return 22u;
    uint8_t raw[2048];
    size_t rlen = uwrosv2_robotis_observation_encode(rec, raw, sizeof raw);
    if (rlen == 0u) return 22u;
    return uwrosv2_robotis_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);
}

static inline int uwrosv2_robotis_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {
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

static inline int uwrosv2_robotis_has_official_record(const char *name) {
    static const char *const chunks[1] = {
        ",turtlebot3_msgs/SensorState,turtlebot3_msgs/msg/SensorState,turtlebot3_msgs/msg/Sound,turtlebot3_msgs/msg/VersionInfo,turtlebot3_msgs/srv/Sound_Request,turtlebot3_msgs/srv/Sound_Response,dynamixel_sdk_custom_interfaces/msg/SetPosition,dynamixel_sdk_custom_interfaces/srv/GetPosition_Request,dynamixel_sdk_custom_interfaces/srv/GetPosition_Response,dynamixel_workbench_msgs/msg/DynamixelState,dynamixel_workbench_msgs/msg/DynamixelStateList,dynamixel_workbench_msgs/srv/DynamixelCommand_Request,dynamixel_workbench_msgs/srv/DynamixelCommand_Response,dynamixel_workbench_msgs/msg/XM,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Request,dynamixel_workbench_msgs/srv/GetDynamixelInfo_Response,turtlebot3_msgs/srv/TakePanorama_Request,turtlebot3_msgs/srv/TakePanorama_Response,"
    };
    return uwrosv2_robotis_chunk_contains(chunks, 1u, name);
}

static inline int uwrosv2_robotis_has_route(const char *endpoint) {
    static const char *const chunks[1] = {
        ",/robotis/read,/robotis/read,/robotis/call,/robotis/call,/robotis/publish,/robotis/publish,"
    };
    return uwrosv2_robotis_chunk_contains(chunks, 1u, endpoint);
}

static inline const char *uwrosv2_robotis_route_role(const char *endpoint) {
    static const char *const fb_chunks[1] = {
        ",/robotis/read,"
    };
    static const char *const cmd_chunks[1] = {
        ",/robotis/call,/robotis/publish,"
    };
    if (uwrosv2_robotis_chunk_contains(fb_chunks, 1u, endpoint)) return "feedback";
    if (uwrosv2_robotis_chunk_contains(cmd_chunks, 1u, endpoint)) return "command";
    return NULL;
}

static inline uint64_t uwrosv2_robotis_agp_page_count(uint64_t total_len, uint32_t page_cap) {
    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);
    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);
}

static inline const char *uwrosv2_robotis_rt_op_name(uint32_t type_id) {
    (void)type_id; return NULL;
}

/* AGP\1 24-byte attachment paging frame: [AGP\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */
typedef struct {
    uint32_t flags;
    uint64_t total_len;
    uint32_t page_offset;
    uint32_t page_len;
    const uint8_t *payload;
} uwrosv2_robotis_agp_page_t;

static inline size_t uwrosv2_robotis_agp_encode_page(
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

static inline int uwrosv2_robotis_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_robotis_agp_page_t *out) {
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

/* Vendor Domain SDK: ROBOTIS Dynamixel SDK 2.0 + TurtleBot3 SDK (6 DOF @ 250 Hz) */
#define UWROSV2_ROBOTIS_DOMAIN_DOF 6u
#define UWROSV2_ROBOTIS_DOMAIN_CONTROL_HZ 250u
#define UWROSV2_ROBOTIS_DXL_TORQUE_DISABLE INT32_C(0)
#define UWROSV2_ROBOTIS_DXL_TORQUE_ENABLE INT32_C(1)
#define UWROSV2_ROBOTIS_DXL_MODE_CURRENT INT32_C(0)
#define UWROSV2_ROBOTIS_DXL_MODE_VELOCITY INT32_C(1)
#define UWROSV2_ROBOTIS_DXL_MODE_POSITION INT32_C(3)
#define UWROSV2_ROBOTIS_DXL_MODE_EXT_POSITION INT32_C(4)
#define UWROSV2_ROBOTIS_TB3_BUMPER_NONE INT32_C(0)
#define UWROSV2_ROBOTIS_DXL_COMM_SUCCESS INT32_C(0)

static inline void uwrosv2_robotis_put_i32_le(uint8_t *p, int32_t v) {
    uint32_t u = (uint32_t)v;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 4u);
#else
    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);
    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);
#endif
}
static inline int32_t uwrosv2_robotis_get_i32_le(const uint8_t *p) {
    uint32_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 4u);
#else
    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);
#endif
    return (int32_t)u;
}

/* DynamixelOperatingModeCmd: Dynamixel Protocol 2.0 TorqueEnable and OperatingMode setup */
typedef struct {
    int32_t dxl_motor_id; /* id [1..252] */
    int32_t operating_mode; /* enum [0..16] */
    int32_t torque_enable_bit; /* bool [0..1] */
    int32_t protocol_ver; /* ver [1..2] */
    int32_t baudrate_code; /* enum [0..7] */
} uwrosv2_robotis_dynamixel_operating_mode_cmd_t;
static inline uwrosv2_robotis_dynamixel_operating_mode_cmd_t uwrosv2_robotis_dynamixel_operating_mode_cmd_sample(void) {
    uwrosv2_robotis_dynamixel_operating_mode_cmd_t r = { INT32_C(1), INT32_C(3), INT32_C(1), INT32_C(2), INT32_C(3) };
    return r;
}
static inline int uwrosv2_robotis_dynamixel_operating_mode_cmd_validate(const uwrosv2_robotis_dynamixel_operating_mode_cmd_t *r) {
    if (!r) return 0;
    if (r->dxl_motor_id < INT32_C(1) || r->dxl_motor_id > INT32_C(252)) return 0;
    if (r->operating_mode < INT32_C(0) || r->operating_mode > INT32_C(16)) return 0;
    if (r->torque_enable_bit < INT32_C(0) || r->torque_enable_bit > INT32_C(1)) return 0;
    if (r->protocol_ver < INT32_C(1) || r->protocol_ver > INT32_C(2)) return 0;
    if (r->baudrate_code < INT32_C(0) || r->baudrate_code > INT32_C(7)) return 0;
    return 1;
}
static inline size_t uwrosv2_robotis_dynamixel_operating_mode_cmd_encode(const uwrosv2_robotis_dynamixel_operating_mode_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_robotis_dynamixel_operating_mode_cmd_validate(r)) return 0u;
    uwrosv2_robotis_put_i32_le(out, INT32_C(1464998401));
    uwrosv2_robotis_put_i32_le(out + 4u, r->dxl_motor_id);
    uwrosv2_robotis_put_i32_le(out + 8u, r->operating_mode);
    uwrosv2_robotis_put_i32_le(out + 12u, r->torque_enable_bit);
    uwrosv2_robotis_put_i32_le(out + 16u, r->protocol_ver);
    uwrosv2_robotis_put_i32_le(out + 20u, r->baudrate_code);
    return 24u;
}
static inline int uwrosv2_robotis_dynamixel_operating_mode_cmd_decode(const uint8_t *data, size_t len, uwrosv2_robotis_dynamixel_operating_mode_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_robotis_get_i32_le(data) != INT32_C(1464998401)) return 0;
    out->dxl_motor_id = uwrosv2_robotis_get_i32_le(data + 4u);
    out->operating_mode = uwrosv2_robotis_get_i32_le(data + 8u);
    out->torque_enable_bit = uwrosv2_robotis_get_i32_le(data + 12u);
    out->protocol_ver = uwrosv2_robotis_get_i32_le(data + 16u);
    out->baudrate_code = uwrosv2_robotis_get_i32_le(data + 20u);
    return uwrosv2_robotis_dynamixel_operating_mode_cmd_validate(out);
}

/* DynamixelSyncGoalCmd: 250Hz GroupSyncWrite GoalPosition / TurtleBot3 velocity command */
typedef struct {
    int32_t servo_count; /* cnt [1..12] */
    int32_t target_motor_id; /* id [1..252] */
    int32_t goal_tick_pos; /* ticks [-1048575..1048575] */
    int32_t profile_vel_ticks; /* ticks/s [0..32767] */
    int32_t goal_current_ma; /* mA [-5000..5000] */
} uwrosv2_robotis_dynamixel_sync_goal_cmd_t;
static inline uwrosv2_robotis_dynamixel_sync_goal_cmd_t uwrosv2_robotis_dynamixel_sync_goal_cmd_sample(void) {
    uwrosv2_robotis_dynamixel_sync_goal_cmd_t r = { INT32_C(4), INT32_C(2), INT32_C(2048), INT32_C(150), INT32_C(600) };
    return r;
}
static inline int uwrosv2_robotis_dynamixel_sync_goal_cmd_validate(const uwrosv2_robotis_dynamixel_sync_goal_cmd_t *r) {
    if (!r) return 0;
    if (r->servo_count < INT32_C(1) || r->servo_count > INT32_C(12)) return 0;
    if (r->target_motor_id < INT32_C(1) || r->target_motor_id > INT32_C(252)) return 0;
    if (r->goal_tick_pos < INT32_C(-1048575) || r->goal_tick_pos > INT32_C(1048575)) return 0;
    if (r->profile_vel_ticks < INT32_C(0) || r->profile_vel_ticks > INT32_C(32767)) return 0;
    if (r->goal_current_ma < INT32_C(-5000) || r->goal_current_ma > INT32_C(5000)) return 0;
    return 1;
}
static inline size_t uwrosv2_robotis_dynamixel_sync_goal_cmd_encode(const uwrosv2_robotis_dynamixel_sync_goal_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_robotis_dynamixel_sync_goal_cmd_validate(r)) return 0u;
    uwrosv2_robotis_put_i32_le(out, INT32_C(1464998402));
    uwrosv2_robotis_put_i32_le(out + 4u, r->servo_count);
    uwrosv2_robotis_put_i32_le(out + 8u, r->target_motor_id);
    uwrosv2_robotis_put_i32_le(out + 12u, r->goal_tick_pos);
    uwrosv2_robotis_put_i32_le(out + 16u, r->profile_vel_ticks);
    uwrosv2_robotis_put_i32_le(out + 20u, r->goal_current_ma);
    return 24u;
}
static inline int uwrosv2_robotis_dynamixel_sync_goal_cmd_decode(const uint8_t *data, size_t len, uwrosv2_robotis_dynamixel_sync_goal_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_robotis_get_i32_le(data) != INT32_C(1464998402)) return 0;
    out->servo_count = uwrosv2_robotis_get_i32_le(data + 4u);
    out->target_motor_id = uwrosv2_robotis_get_i32_le(data + 8u);
    out->goal_tick_pos = uwrosv2_robotis_get_i32_le(data + 12u);
    out->profile_vel_ticks = uwrosv2_robotis_get_i32_le(data + 16u);
    out->goal_current_ma = uwrosv2_robotis_get_i32_le(data + 20u);
    return uwrosv2_robotis_dynamixel_sync_goal_cmd_validate(out);
}

/* DynamixelRegisterIoCmd: Dynamixel control-table register R/W and TurtleBot3 LED/sound */
typedef struct {
    int32_t reg_addr; /* addr [0..650] */
    int32_t reg_width_bytes; /* bytes [1..4] */
    int32_t reg_val; /* val [-1000000..1000000] */
    int32_t tb3_sound_id; /* id [0..6] */
    int32_t led_status_bit; /* bool [0..1] */
} uwrosv2_robotis_dynamixel_register_io_cmd_t;
static inline uwrosv2_robotis_dynamixel_register_io_cmd_t uwrosv2_robotis_dynamixel_register_io_cmd_sample(void) {
    uwrosv2_robotis_dynamixel_register_io_cmd_t r = { INT32_C(116), INT32_C(4), INT32_C(2048), INT32_C(1), INT32_C(1) };
    return r;
}
static inline int uwrosv2_robotis_dynamixel_register_io_cmd_validate(const uwrosv2_robotis_dynamixel_register_io_cmd_t *r) {
    if (!r) return 0;
    if (r->reg_addr < INT32_C(0) || r->reg_addr > INT32_C(650)) return 0;
    if (r->reg_width_bytes < INT32_C(1) || r->reg_width_bytes > INT32_C(4)) return 0;
    if (r->reg_val < INT32_C(-1000000) || r->reg_val > INT32_C(1000000)) return 0;
    if (r->tb3_sound_id < INT32_C(0) || r->tb3_sound_id > INT32_C(6)) return 0;
    if (r->led_status_bit < INT32_C(0) || r->led_status_bit > INT32_C(1)) return 0;
    return 1;
}
static inline size_t uwrosv2_robotis_dynamixel_register_io_cmd_encode(const uwrosv2_robotis_dynamixel_register_io_cmd_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_robotis_dynamixel_register_io_cmd_validate(r)) return 0u;
    uwrosv2_robotis_put_i32_le(out, INT32_C(1464998403));
    uwrosv2_robotis_put_i32_le(out + 4u, r->reg_addr);
    uwrosv2_robotis_put_i32_le(out + 8u, r->reg_width_bytes);
    uwrosv2_robotis_put_i32_le(out + 12u, r->reg_val);
    uwrosv2_robotis_put_i32_le(out + 16u, r->tb3_sound_id);
    uwrosv2_robotis_put_i32_le(out + 20u, r->led_status_bit);
    return 24u;
}
static inline int uwrosv2_robotis_dynamixel_register_io_cmd_decode(const uint8_t *data, size_t len, uwrosv2_robotis_dynamixel_register_io_cmd_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_robotis_get_i32_le(data) != INT32_C(1464998403)) return 0;
    out->reg_addr = uwrosv2_robotis_get_i32_le(data + 4u);
    out->reg_width_bytes = uwrosv2_robotis_get_i32_le(data + 8u);
    out->reg_val = uwrosv2_robotis_get_i32_le(data + 12u);
    out->tb3_sound_id = uwrosv2_robotis_get_i32_le(data + 16u);
    out->led_status_bit = uwrosv2_robotis_get_i32_le(data + 20u);
    return uwrosv2_robotis_dynamixel_register_io_cmd_validate(out);
}

/* DynamixelBusTelemetry: TurtleBot3 SensorState encoders, bumper, cliff, and battery telemetry */
typedef struct {
    int32_t bumper_state_mask; /* mask [0..15] */
    int32_t batt_voltage_mv; /* mV [9500..13200] */
    int32_t left_enc_ticks; /* ticks [-10000000..10000000] */
    int32_t right_enc_ticks; /* ticks [-10000000..10000000] */
    int32_t hw_err_status; /* mask [0..255] */
} uwrosv2_robotis_dynamixel_bus_telemetry_t;
static inline uwrosv2_robotis_dynamixel_bus_telemetry_t uwrosv2_robotis_dynamixel_bus_telemetry_sample(void) {
    uwrosv2_robotis_dynamixel_bus_telemetry_t r = { INT32_C(0), INT32_C(11800), INT32_C(4096), INT32_C(4100), INT32_C(0) };
    return r;
}
static inline int uwrosv2_robotis_dynamixel_bus_telemetry_validate(const uwrosv2_robotis_dynamixel_bus_telemetry_t *r) {
    if (!r) return 0;
    if (r->bumper_state_mask < INT32_C(0) || r->bumper_state_mask > INT32_C(15)) return 0;
    if (r->batt_voltage_mv < INT32_C(9500) || r->batt_voltage_mv > INT32_C(13200)) return 0;
    if (r->left_enc_ticks < INT32_C(-10000000) || r->left_enc_ticks > INT32_C(10000000)) return 0;
    if (r->right_enc_ticks < INT32_C(-10000000) || r->right_enc_ticks > INT32_C(10000000)) return 0;
    if (r->hw_err_status < INT32_C(0) || r->hw_err_status > INT32_C(255)) return 0;
    return 1;
}
static inline size_t uwrosv2_robotis_dynamixel_bus_telemetry_encode(const uwrosv2_robotis_dynamixel_bus_telemetry_t *r, uint8_t *out, size_t cap) {
    if (!out || cap < 24u || !uwrosv2_robotis_dynamixel_bus_telemetry_validate(r)) return 0u;
    uwrosv2_robotis_put_i32_le(out, INT32_C(1464998404));
    uwrosv2_robotis_put_i32_le(out + 4u, r->bumper_state_mask);
    uwrosv2_robotis_put_i32_le(out + 8u, r->batt_voltage_mv);
    uwrosv2_robotis_put_i32_le(out + 12u, r->left_enc_ticks);
    uwrosv2_robotis_put_i32_le(out + 16u, r->right_enc_ticks);
    uwrosv2_robotis_put_i32_le(out + 20u, r->hw_err_status);
    return 24u;
}
static inline int uwrosv2_robotis_dynamixel_bus_telemetry_decode(const uint8_t *data, size_t len, uwrosv2_robotis_dynamixel_bus_telemetry_t *out) {
    if (!data || !out || len != 24u) return 0;
    if (uwrosv2_robotis_get_i32_le(data) != INT32_C(1464998404)) return 0;
    out->bumper_state_mask = uwrosv2_robotis_get_i32_le(data + 4u);
    out->batt_voltage_mv = uwrosv2_robotis_get_i32_le(data + 8u);
    out->left_enc_ticks = uwrosv2_robotis_get_i32_le(data + 12u);
    out->right_enc_ticks = uwrosv2_robotis_get_i32_le(data + 16u);
    out->hw_err_status = uwrosv2_robotis_get_i32_le(data + 20u);
    return uwrosv2_robotis_dynamixel_bus_telemetry_validate(out);
}

/* DynamixelTorqueModeClient: Set Dynamixel 2.0 operating mode and arm bus torque (dynamixel::PacketHandler::write1ByteTxRx) */
typedef struct {
    uwrosv2_robotis_client_t *client;
    uint64_t next_seq;
} uwrosv2_robotis_dynamixel_torque_mode_client_t;
static inline uwrosv2_robotis_dynamixel_torque_mode_client_t uwrosv2_robotis_dynamixel_torque_mode_client_init(uwrosv2_robotis_client_t *client) {
    uwrosv2_robotis_dynamixel_torque_mode_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_robotis_dynamixel_torque_mode_client_set_operating_mode_and_torque(uwrosv2_robotis_dynamixel_torque_mode_client_t *s, const uwrosv2_robotis_dynamixel_operating_mode_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_robotis_dynamixel_operating_mode_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_robotis_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* DynamixelSyncWriteClient: Execute synchronized multi-axis Dynamixel 2.0 GoalPosition packets (dynamixel::GroupSyncWrite::txPacket) */
typedef struct {
    uwrosv2_robotis_client_t *client;
    uint64_t next_seq;
} uwrosv2_robotis_dynamixel_sync_write_client_t;
static inline uwrosv2_robotis_dynamixel_sync_write_client_t uwrosv2_robotis_dynamixel_sync_write_client_init(uwrosv2_robotis_client_t *client) {
    uwrosv2_robotis_dynamixel_sync_write_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_robotis_dynamixel_sync_write_client_group_sync_write_goal_positions(uwrosv2_robotis_dynamixel_sync_write_client_t *s, const uwrosv2_robotis_dynamixel_sync_goal_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_robotis_dynamixel_sync_goal_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_robotis_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* DynamixelControlTableClient: Access arbitrary Dynamixel control-table registers & TB3 sound (dynamixel_sdk_custom_interfaces::srv::SetPosition / Sound) */
typedef struct {
    uwrosv2_robotis_client_t *client;
    uint64_t next_seq;
} uwrosv2_robotis_dynamixel_control_table_client_t;
static inline uwrosv2_robotis_dynamixel_control_table_client_t uwrosv2_robotis_dynamixel_control_table_client_init(uwrosv2_robotis_client_t *client) {
    uwrosv2_robotis_dynamixel_control_table_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_robotis_dynamixel_control_table_client_write_control_table_register(uwrosv2_robotis_dynamixel_control_table_client_t *s, const uwrosv2_robotis_dynamixel_register_io_cmd_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_robotis_dynamixel_register_io_cmd_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_robotis_client_submit_command_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* DynamixelBusTelemetryClient: Decode TurtleBot3 SensorState encoders, bumper, and battery (turtlebot3_msgs::msg::SensorState / SyncRead) */
typedef struct {
    uwrosv2_robotis_client_t *client;
    uint64_t next_seq;
} uwrosv2_robotis_dynamixel_bus_telemetry_client_t;
static inline uwrosv2_robotis_dynamixel_bus_telemetry_client_t uwrosv2_robotis_dynamixel_bus_telemetry_client_init(uwrosv2_robotis_client_t *client) {
    uwrosv2_robotis_dynamixel_bus_telemetry_client_t s; s.client = client; s.next_seq = UINT64_C(1); return s;
}
static inline uint32_t uwrosv2_robotis_dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state(uwrosv2_robotis_dynamixel_bus_telemetry_client_t *s, const uwrosv2_robotis_dynamixel_bus_telemetry_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {
    if (written_out) *written_out = UINT64_C(0);
    if (!s || !s->client || !cmd) return 22u;
    uint8_t wire24[24];
    if (uwrosv2_robotis_dynamixel_bus_telemetry_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;
    uint64_t seq = s->next_seq++;
    return uwrosv2_robotis_client_submit_feedback_seq(s->client, seq, wire24, 24u, dst, dst_cap, written_out);
}

/* Official Upstream Native Methods (16) & MuJoCo 3.9.0 Simulation Protocol */
#define UWROSV2_ROBOTIS_NATIVE_GROUP_COUNT 3u
#define UWROSV2_ROBOTIS_MUJOCO_SUBMIT_BYTES 288u
#define UWROSV2_ROBOTIS_MUJOCO_RESULT_BYTES 40u
#define UWROSV2_ROBOTIS_MUJOCO_STATUS_OUT_OF_RANGE 13u
#define UWROSV2_ROBOTIS_MUJOCO_MODEL "scene.xml"
#define UWROSV2_ROBOTIS_MUJOCO_JOINT "head_pan"
#define UWROSV2_ROBOTIS_MUJOCO_ACTUATOR "head_pan_act"
#define UWROSV2_ROBOTIS_MUJOCO_ACTUATION "actuator"
#define UWROSV2_ROBOTIS_MUJOCO_NQ 27u
#define UWROSV2_ROBOTIS_MUJOCO_NV 26u
#define UWROSV2_ROBOTIS_MUJOCO_NU 20u
#define UWROSV2_ROBOTIS_MUJOCO_DIRECT_STEPS 128u
#define UWROSV2_ROBOTIS_MUJOCO_DIRECT_POS_URAD INT64_C(4465)

static inline int uwrosv2_robotis_has_native_method_n(const char *name, size_t n) {
    if (!name || n == 0u || n > 31u) return 0;
    static const uint16_t slots[] = {
        16, 6, 7, 13, 0, 0, 5, 0, 2, 0, 0, 0, 0, 1, 4, 0,
        0, 9, 8, 15, 0, 0, 11, 12, 0, 0, 14, 3, 0, 0, 0, 10,
    };
    static const struct { const char *text; uint8_t length; } keys[] = {
        { "PortHandler::openPort", 21u },
        { "PortHandler::setBaudRate", 24u },
        { "PacketHandler::ping", 19u },
        { "PacketHandler::write1ByteTxRx", 29u },
        { "PacketHandler::write4ByteTxRx", 29u },
        { "PacketHandler::read4ByteTxRx", 28u },
        { "GroupSyncWrite::addParam", 24u },
        { "GroupSyncWrite::txPacket", 24u },
        { "GroupSyncRead::txRxPacket", 25u },
        { "GroupBulkWrite::txPacket", 24u },
        { "GroupBulkRead::txRxPacket", 25u },
        { "TurtleBot3::drive", 17u },
        { "TurtleBot3::setSound", 20u },
        { "TurtleBot3::getSensorState", 26u },
        { "PortHandler::closePort", 22u },
        { "PacketHandler::getRxPacketError", 31u },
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
static inline int uwrosv2_robotis_has_native_method(const char *name) {
    return name && uwrosv2_robotis_has_native_method_n(name, strlen(name));
}
static inline int uwrosv2_robotis_has_native_group(const char *name) {
    static const char *const chunks[1] = {
        ",dynamixel_sdk,turtlebot3_msgs,dynamixel_workbench_msgs,"
    };
    return uwrosv2_robotis_chunk_contains(chunks, 1u, name);
}
static inline void uwrosv2_robotis_put_u64_le(uint8_t *p, uint64_t u) {
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(p, &u, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);
#endif
}
static inline uint64_t uwrosv2_robotis_get_u64_le(const uint8_t *p) {
    uint64_t u = 0u;
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    memcpy(&u, p, 8u);
#else
    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);
#endif
    return u;
}
static inline int uwrosv2_robotis_mujoco_admit_target_mrad(int32_t angle_mrad) {
    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;
}
static inline int32_t uwrosv2_robotis_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {
    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;
    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;
    int64_t q = num / INT64_C(1000);
    if (q > INT64_C(1000)) q = INT64_C(1000);
    if (q < INT64_C(-1000)) q = INT64_C(-1000);
    return (int32_t)q;
}
static inline size_t uwrosv2_robotis_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {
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
    if (!out || cap < 288u || !uwrosv2_robotis_mujoco_admit_target_mrad(angle_mrad)) return 0u;
    memcpy(out, tmpl, 288u);
    uwrosv2_robotis_put_u64_le(out, seq);
    uwrosv2_robotis_put_u64_le(out + 8u, deadline_ns);
    uwrosv2_robotis_put_u64_le(out + 32u, seq);
    double angle = (double)angle_mrad / 1000.0;
    uint64_t abits = 0u;
    memcpy(&abits, &angle, 8u);
    uwrosv2_robotis_put_u64_le(out + 256u, abits);
    uwrosv2_robotis_put_u64_le(out + 280u, deadline_ns);
    return 288u;
}
static inline int uwrosv2_robotis_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {
    if (!frame || len < 24u) return 0;
    if (status_out) *status_out = uwrosv2_robotis_get_u64_le(frame);
    if (body_len_out) *body_len_out = uwrosv2_robotis_get_u64_le(frame + 8u);
    if (seq_out) *seq_out = uwrosv2_robotis_get_u64_le(frame + 16u);
    return 1;
}

#ifdef __cplusplus
}
#endif
